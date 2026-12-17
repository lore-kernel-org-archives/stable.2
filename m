Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521655;
	b=f/32orafHlWcCpm1jNfBiBfhjKnS9IdSeULKX7Wrk/wrBr1KKfHKhM7gFO3oebFeKQ5W
	 HMYAbisOC4O38mg2B/xdzgwuG38wPk/aOWQc5InLUmzbqGWSCoeLxRQKpMtidKZ02H1sm
	 AcFjlsCcKN4TtcEvR+ZAv5xCEhsWQ0480y7ZmXpBqY464EsCpMpD75dZN5Ga43yX4F8k4
	 a9a3Nw/cRilOrQOwVQDB7zHaSVxd1TF+YuGE/a0HlT9f2Vw+VbedcFFvKJvJWEcgVcRRv
	 DIJpLAcWK/d/OtWJSK9BFD1HDqtqTZfDY0y2jWr2ytb7UEYe7hg6K+NG+KwRfSQsakA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MKnYzZ16OiGz+2i1tKBWN8UAH+bYH8KHDTP9+cWAUWk=;
	b=YXtKuf4aW2ZoJohelm08v8hwweE302e6vN5DVX2wNzJzzksA1GBJ3SARKlC8uiUvqlGP
	 Yhjol2BhF5WLbAudifblBhr/F/7QNAlefB+rXM2jgJ8xV0q7/9lyn4/SlFlCrdt1ZRLgE
	 OTx0Md1lHUlEyZ4C8J5lciG5Ecjl5em3FXEcoPsOgDCh/olu3Y/sHsd9Uz5+DYaIgXM10
	 88d4xAVCTeIsC27cLb+FFVAuc81C22XY0lZHpXTxoTDADxaDJ04Nq31F6SH2b7yH4JWZ3
	 V473Bt1m9qDlVVCBrLq2E6TsXsHHGZuIaZs1rAUaJYzpcKUk6P4hCrnzHOmDdnOUzIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMpJw2tU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58F9606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMpJw2tU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AF31F000D9;
	Thu, 17 Dec 2026 15:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521655;
	bh=MKnYzZ16OiGz+2i1tKBWN8UAH+bYH8KHDTP9+cWAUWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cMpJw2tUnYJRPC1OGariPlXr01/WjO816dB5hWD1jWLbF/M1pN1nHtsGiCt29CClq
	 ZpkFzHrGzc/oiT9bgrn3vBjcoGAGR889lE3Jo5a+30FU0nv3pYJdLtPD7sSW8HQ0eL
	 nncFJh9dxKdKTciUpaEpeCOOE8pGGzMe4QEaWXy+wdSTtSBLLgwF+cU2EqMwOG2YU1
	 q3XVSLUweWoRQD+n4cm2kwQEYGelf4D8LaG0VRKwgPmXjYgG9YBgyHOM/DEnQoHVRE
	 xOvC5BkD6id1p99Yjdy0eT7/Z/jLL/uazcMNmD2LrXIVbMWTsEV6U5CdA1itsJo2yr
	 iyJ7k8pXOqXpg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] nvmem: core: reject reads and writes beyond the device size
Date: Thu, 17 Dec 2026 10:34:14 -0500
Message-ID: <20261217153330.3164344-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121604-turbulent-upstage-c286@gregkh>
References: <2026121604-turbulent-upstage-c286@gregkh>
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
[ sashal: Moved the bounds check from nvmem_access_locked() into both nvmem_reg_read() and nvmem_reg_write(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index c2c404c47d2c7..ae7edd4a884ae 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -146,6 +146,9 @@ static int nvmem_access_with_keepouts(struct nvmem_device *nvmem,
 static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 			  void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_read(nvmem, offset, val, bytes);
 
@@ -155,6 +158,9 @@ static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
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

