Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521130;
	b=XC0YTZ0RQnOZ2cigL7D01vi2OftIhC3NsfBlc813LABiQV58PUbqL4J7EQTuGZ1xlglG
	 Xj0sIDmdkLbHVxWUvWbuVS+Ux6xTPV0RhBqswOpnuT9h8VISKTlK/GXrVPpRjMlgV/FC8
	 dMLxhCFeWnsiGUecS4OkTrkGGA3eAcBCirgcxCMBuZzqieKNm8Zm5MwIhuvHYfcp5Cs2P
	 wMSdqm+JnK3JLhOs1NWolkBrwlAjHmhIxJGOH7SLUsEzixxIPouIaKK+ZIGhdvdLBoPwC
	 VkFvkZgkmTx9Xft8b3Sa4cG6WCzS8IhSrKKxmDoj1vlhqz8PwFvIRde+FnUCXeTeJMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521130;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4qLcBvdt6MCiO/mR/J2GkCccjMLEIHkACcyxqyokg28=;
	b=HzxsmsPtcF/IgkBpe3HYQ3hj/APYsRj76DH7HuviZi/n6l2yTASR9xdeZYOouUZIisJq
	 2YKFde87h65akGuxJg0Z3PAKB9zjbX6vnLZGImb+jsTlFgqoZwZ07TTTecqHLQbU7E57z
	 566yF9eZZyVRhsbTx2yhT3yjON+sdtdsACf+wjM/aIFdz6P0FgPVi+p22/bYGa6O4FAiI
	 frQpW3n9SM5+oNSHz08mY7UwWnOX2J9iiII6/oocQuTWaTX6E/XbYi2JRihgtDzirBZ0L
	 B572jY+QJ2LXGps8zN2WHUNTlTDk2SToYGV1mIwGVYtfspsqcF7Xri1teWxDwvLsC4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlBZlacL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48BF606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlBZlacL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE621F000DB;
	Thu, 17 Dec 2026 15:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521130;
	bh=4qLcBvdt6MCiO/mR/J2GkCccjMLEIHkACcyxqyokg28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AlBZlacLuoE3ccny0zTC/s7QaJksErIRHg4hVi4HbK1Dxn0/iULDKR5MNqaPyJlvL
	 4zSFqFM67K6UWRpWireP7ItZs6Yqx4PE3bhsG05e8EAs+PiIwbBax78ZGMzlpNgG4c
	 vb34MeAY4Jc4me99cTwL2agEgfE5nHe+WHA05WRyTlLjsZj99h+teHv3rahIwgid4I
	 XNr0yAShR5v8FJkw1+sLFxdVL1QxAkwEiVhocU74NW61/m+fHS61GdTkYavosiXFMc
	 ujVYB2mZlonsuJD4okQWfYZf86svBc9LBR661Ir7DKqC+S3bjXQhnq0UBmGIKdQYn7
	 25FWp8WWhwiwA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] nvmem: core: reject reads and writes beyond the device size
Date: Thu, 17 Dec 2026 10:25:28 -0500
Message-ID: <20261217152515.3104654-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217152515.3104654-1-sashal@kernel.org>
References: <2026121603-satchel-synthetic-02a7@gregkh>
 <20261217152515.3104654-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 1d6f1b3b6fe3c..10db0003cb8e9 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -93,6 +93,9 @@ static int nvmem_access_locked(struct nvmem_device *nvmem,
 	const struct nvmem_keepout *keepoutend;
 	int rc;
 
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return nvmem_access_chunk(nvmem, ops, offset, val, bytes, write);
 
-- 
2.53.0

