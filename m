Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521434;
	b=dts+TwxBtGRHALzn32SN64ZyH1LrKQ6dI0twsUO3vcsNffkijdXY8RP2+5TQ234rrqoD
	 PqOSpsLDs0Xf2hxbsZYNNiSEP2eeASlLby269+JRnzjqQjgYZq+Zax2Vd7rB4XwgM5YYi
	 zmKThRZyXODIY6Irle0iPO9YKj5OrPy7UsxjM4xOCUhzMDXmoyEKo3An3s4OqrzYfY2j3
	 xyax1jenqb6ECXEESoougb1Y4hY2bvk45lKEDreo/LoM9e2Xy1/xT2vl/B1vL51k12OV8
	 4eFYl/8mOQmXDw/zPk9H38KtlSJedfs9gH90EHd1rafHZfqfysRm36puJGsDUpNHDSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vXHFillsJOMEUzOFkY2v/IQIzjeqzVmvZNqtnKKikC4=;
	b=ZApQGWlE6RM3Inms21BdXsiqDHdPjogwYP2yzcydAaJUU0sTIkvMqiTlR15QlHKXHuJ3
	 uDFPq4zs3lJhWgTCa3cHFp6wACdvbx4JtJCjo/RXp7lNE1SAZd9OGrYXDwlCwQsyv0Oxz
	 ioGGeaULiEW+tJ2J4iI83Zn3MIDxndBs1IiXC70/nX4Bx0UdIQiyd3qrQ7W9n1KSjXPxs
	 r/aZMJN4Q1mkw7rwYUu1tUHggryH3bvPpdBvlQF/iiXBAHWKtflRTFv0yHbEgswH7Bfht
	 TtnC0gCmyFVACNW7cthUfI8deP5biz45kq0jbLkeQFYGybDRX0xQJVWDMZ49Ps8AzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+He4+Kf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F20B606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+He4+Kf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02C31F000D9;
	Thu, 17 Dec 2026 15:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521434;
	bh=vXHFillsJOMEUzOFkY2v/IQIzjeqzVmvZNqtnKKikC4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A+He4+Kf2SQ9m6Puqds3A+UXynJ0PPuVlt2yuziKFeTIcZqoU+J89PMOezxwKd/TF
	 6KW6dQLLXfZyH9gt/8cotzzi4kzI6dfw+UpO2g3OHejaa2QTM5xz5PKV9Ff42fvxci
	 0LyG0AtTqwayGZYGkxTG4EEgEXp3W2/20inU04/OxeLBqu2MzoH9b7p68bX2E6bvbd
	 hSYU4drVDbbs4oaG5GOraxzlCGvkEDE4svSwhHm2aAJQG2HTxnV+WbpXyGOuZQcTOK
	 Jpu3KUV+snH2R15EXTtmvzdNuuulSop78/jt59iPWuE7Jrdx2FwxVEj3/bIHFeivg6
	 Adqs6HMr+xmWA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] nvmem: core: reject reads and writes beyond the device size
Date: Thu, 17 Dec 2026 10:30:32 -0500
Message-ID: <20261217152937.3148867-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121604-equivocal-wiring-9810@gregkh>
References: <2026121604-equivocal-wiring-9810@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Sanman Pradhan <psanman@juniper.net>

[ Upstream commit ae35ac13e1a527e9daae791598cbb1c11e0026f9 ]

The nvmem core passes the requested offset and length to the provider
callbacks without checking them against the device size. The sysfs
binary attribute is bounded by its size, but the in-kernel device and
cell APIs are not, so a caller can request a range that extends past
the end of the device.

Add a bounds check to nvmem_access_locked(), the common entry point for
device and cell reads and writes, so out-of-range requests are rejected
before keepout processing or provider access, rather than relying on
each provider to validate. The subtraction-based test avoids an
offset + bytes overflow.

Fixes: 69aba7948cbe ("nvmem: Add a simple NVMEM framework for consumers")
Suggested-by: Srinivas Kandagatla <srini@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-10-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: placed the check in nvmem_reg_read() and nvmem_reg_write() because nvmem_access_locked() is missing ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 5e2e56e7258ed..a348078b55291 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -143,6 +143,9 @@ static int nvmem_access_with_keepouts(struct nvmem_device *nvmem,
 static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 			  void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_read(nvmem, offset, val, bytes);
 
@@ -152,6 +155,9 @@ static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 static int nvmem_reg_write(struct nvmem_device *nvmem, unsigned int offset,
 			   void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_write(nvmem, offset, val, bytes);
 
-- 
2.53.0

