Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363730;
	b=VBPqfd4TMILaLxaGsDpZIjobHcNXfQj6qUpS9YlNeCrYjiVZsQJtyIdJ3H8Olba4NVcf
	 K5+Jzf3eoymaEwZqMFBzU5Hh+xHZ8IlIJwWOjA/7Uxy1SIPxtlTzL8ie6DkRarKBADuSR
	 EOuoO91N4uBPfbMwuI/x5PxeH+HYV+UA9lXE6QmESRNNHoVLIPUCVdLrlbWL83A/uNGDI
	 pvObD/P9t4KAmm5MfLcd8pJ7zPm7iZ+bzMoe8OIaF5A/hyaX7lkiqlQEhJmxwV1A0wlB1
	 4u+wErZ7eLpPqKFke83hVLxgqDwORVOqcsu2T6TLV8QSp+gg2osqJxSbDW5ZqdyPthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ryCexq0HKsOQIkcS4Yj0AlfMj1HSWFONeUiGfUZ/80=;
	b=0fOBKEDBOUC2VY79/jY98IAptGA9yzk3fairpvtulrqI0pX8G0VvagxKrKylSF3HePmW
	 onJpi4PcHx2FCcUEc2+gbfvB0p5ksDra5vFs4PKgLVJC2er7OV1w6rJXAR55xp3BGZD6J
	 SmzQxIcP+w8VeF/MpPPSmPWK+Bg8qCNc1H7ihmwr3uwvTfjqJq9CJD64ZQhVQ06/I/IX6
	 2elHRrNO8o/xwyWTneeB3pfgDAp7VQz8Ev7xpvV1F6FpgRzgY9gqMCKUSd6pbfeXyHeFe
	 Pe3sCoHS6AgUJYp6d2pbNpXGXfjzA7Y+702zYTtuqrmJQaBJho0UDzCXFYDrl5c9LHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOusNBBR;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB03606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB03606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOusNBBR
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b439e37813so413172a91.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 21:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363729; x=1796968529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ryCexq0HKsOQIkcS4Yj0AlfMj1HSWFONeUiGfUZ/80=;
        b=NOusNBBRzFF+dZvmKYug3QC6kX3OF2BuK0ym337D9h+eASidq3CrBVfDIuC/dEUl2z
         UQ7j4zCxEcKpkLAcrhGiIfyEwxxBKboT4f9Jjl1BoQv/yPg5PiFWGG7aDkaHZilMiZ9m
         Sq3F88yzrWSJbnJ89YBC6519r/5msQ7qXDtGmHTYoV4tXSnUv3uO+5qod4BPuViPlRow
         SY7J+enRFf409fS+dI1eGYhHaoQ8y3E7OPJhuGOA+i5t/ObThR9lBNJ6+LC3tJ/eTJMp
         5zJ7MsQpPN7dy/SE+4n3Bv+AXfJooCSPZL80Mu5oyMpzPnemieNOsw3e1BD+IPTOseOW
         hCfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363729; x=1796968529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ryCexq0HKsOQIkcS4Yj0AlfMj1HSWFONeUiGfUZ/80=;
        b=aYh4rTlZlZKTs1YPO/+h0kp8GSLf4MNIYySm9ym+KQOQYD5lB22I6jUb/VxLUMLxVx
         4MAQELSd6zT7DGuHmvVswVT3RYvmQNfo5cocKJF7GmCENKvpKjpHIE+SI8X4oR+I/eyS
         0/l3X0H7vAGCq+C29x1BhNOOQRihbHhISR5bDfz+S6QQHhNnm9ZhdGVdr68aAOs8RwUD
         L4RGPpzaYZQ8u4nZIztBxxt55ykvPAnIb793sr4ngo7kFL8fggEhnvIicBI9yYiMD+HA
         4oByT/7LoMH4dqWLqFZdfJBJQupcaFFluMe4r8VcfO5crNSWohf2bfWipxLtLzwW7KT1
         fODA==
X-Forwarded-Encrypted: i=1; AL+hErEZ+FfmeCao6gMhJPjLy+DwOcTSXdZ817u6Eg6JbRQCNyVnRnnH83IyEuLfaEUVlA1pDcI+0RI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DA4oCr7ggQ0OkE4NPcQSBHMw2e0Vx8jv+nN77itN9EClZRiSI
	iVHBRYP7QtbOlEorMl0ds1A32tbnmK2djPShKdikgkEYh0AerSwucxOR
X-Gm-Gg: AZFdTZeIoJnELYImbDNX4FhaPAdOnTMJvz4vXv0kZsZmrzs4OcCB64vgrvN/b3DEP7B
	bkZYayhbirH0hA66uBwdSOryfBxxdLBZoB8ro5w8cicnpdwhBjrGJ5NH4zmhH/5MBa2bYKXL/Md
	V/xhRrw/zFIQd25BY4X3w+cUok6a704ocuUeOoepoSV5JPNjYpd3g8WxLaaRCDz0DLXXypHlGrY
	vL+/q7/wsyQv36NRtiH6HFu0DINCZu8GfnPpvNEsEF//eBg6ABU//GNrRD9GOkym3W9nx85nlx7
	u2Jmthbd9jPm9pxsguajKPuSNl5Zwod7X9UC47R4vyg+9HtWYEuo2z9t7HnvoNK31PT2Wgl1QX7
	I1LWSBBGgHBja9XIsZa0xLmlO4Rr/68LQ0dSWrvO99GF9gF7yRjhoVLkwP7jYQC9W79S0ldq3mU
	gz73sPsPEd79IaE6jQWJSYpnldyMuBXE6v/K6/UcBjjCm5gETFKZm3oQaSDtIRv1GY58hMfDJO6
	z8Uch0o2ZcCq7kiofbVXarfFBs1bKsOw5USZw3uTehtGlHC1z2JdRl+a1uexLITCbUT+jmjsRsu
	VzxNBi/UaZawT7yd6YnucJc7BL8TSbxM3ZgIqM4C9aJGLn1bFjWd64xXZdkBYWNRF96yBAo=
X-Received: by 2002:a17:90b:55c8:b0:3ac:6fcf:81a2 with SMTP id 98e67ed59e1d1-3b5e064fd47mr656671a91.57.1796363729275;
        Thu, 03 Dec 2026 21:55:29 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc16c86sm2094802a91.4.2026.12.03.21.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:55:27 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 4/4] ntfs: treat compression blocks beyond EOF as sparse
Date: Fri,  4 Dec 2026 14:54:42 +0900
Message-ID: <20261204055442.3619912-4-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204055442.3619912-1-hyc.lee@gmail.com>
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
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

nr_cbs is derived from the page range and ignores i_size, while a
compressed file is only allocated up to round_up(i_size, cb_size).

The runlist walk for such a block reaches the LCN_ENOENT terminator
and the read fails with -EIO. Every compressed file whose
round_up(i_size, cb_size) is not a multiple of PAGE_SIZE fails to read
its last page whenever PAGE_SIZE > cb_size.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index b3fb72761c6b..375c49949ce1 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -609,8 +609,15 @@ int ntfs_read_compressed_block(struct folio *folio)
 	cb_end = cb + cb_size;
 
 	rl = NULL;
-	for (vcn = start_vcn, start_vcn += cb_clusters; vcn < start_vcn;
-			vcn++) {
+	vcn = start_vcn;
+	start_vcn += cb_clusters;
+	/*
+	 * A cb starting at or after EOF may be unallocated, so treat it
+	 * as sparse rather than failing the runlist lookup below.
+	 */
+	if (ntfs_cluster_to_bytes(vol, vcn) >= i_size)
+		goto sparse_cb;
+	for (; vcn < start_vcn; vcn++) {
 		bool is_retry = false;
 
 		if (!rl) {
@@ -669,6 +676,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 		cb_pos += vol->cluster_size;
 	}
 
+sparse_cb:
 	/* Release the lock if we took it. */
 	if (rl)
 		up_read(&ni->runlist.lock);
-- 
2.43.0

