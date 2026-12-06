Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541534;
	b=rgkRriHq0/84RlJOYxIDwf6oEMfS/uHZoCylvaSfmiFw8kslafCbO7jo239W8Vr+loU+
	 XrgJdbZ+W3rrEi8dpvrlNsAyxjttfXN5Ypo2ZBulItQ4qXQrgmq0mJpzInc1iBxHZgGGK
	 uR6Hh+mvULj71GSUHHBadvLVMrIwgTlgqMBpgYOaFfo7OaekjPtVe/pAh4vyDA+T8LeHF
	 NfhdeWIrWZfabNCNcO/Pll/z/f8u7UN6kopxacr8IxlNLkz9lJILYp4ooU+QOj6w3LXhL
	 FeuKa7iP6/pzYuzaOIj20oFgqo0r9n6bUz2KKPKIgJeiTowTZLE9UTw9WfMYt7l08LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cz64MCEy6EW3Ae3GtbUJF87pHvVf/uuRZkYwWe/eLB0=;
	b=e1utpqZZg/ZW65xpMrxYDC1jYqATlXsLwCEGYBd5Oqh9OutpalXwGK1vWq7oBtVq6FRg
	 Hyqb6juztHW5TgdX2dQj3sSdzeCia8/sPZolz6BxTFY6Wsd4qVLb1vnFz6IUfPC3OZbT2
	 TNfbPNLx2rWvGwZCKie9G1YCGsBuEUgsc7lS9gbPATV8ShAnCY6V6Mr6+XROkwFjrk/1O
	 ctUuGxVSUoSJUlWYVUd6B2x+9MtT+flEFcgt2gYtSq1OmGbDc72Cv9r/k3VfSjlxK+MFO
	 vRjatNBJuFrmmjMJ2NUOvDCisYzDEjDQu9H9bxzQ0yHPwsbs3JTrKMH9LQSEKy8j76Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pfzL412v;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D4D606A322;
	Sun,  6 Dec 2026 07:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09D4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pfzL412v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cz
	64MCEy6EW3Ae3GtbUJF87pHvVf/uuRZkYwWe/eLB0=; b=pfzL412v3/Kx5KaH2m
	gNuTHM3IIEDHZbWM2jzhOIhE8O1bumdnQ+3qGaRVsrhP3pLeKAzbPA8o/n88Di7R
	UOFhYBLa3Vcu/kfPxKiCMZxrwzjF/UTHb9e1UDB/ZV9j3BMe0gH3tvDzSu5hYWlk
	UPWokBfp3zfH3sjpKbQYa/z/A=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDXnMxHDBVrCL7iMQ--.4993S2;
	Sun, 06 Dec 2026 15:18:32 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Andy Walls <awalls@md.metrocast.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: ivtvfb: fix integer overflow and access_ok() check in ivtvfb_prep_frame()
Date: Sun,  6 Dec 2026 15:18:30 +0800
Message-ID: <20261206071830.83639-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:_____wDXnMxHDBVrCL7iMQ--.4993S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxur4rCrW3uFW7Gw17GF4rZrb_yoW5WrWUpa
	95KrZ0yr18Xry2qw4qkws5GFyFvan5J3y5Kr17Jw13ZFWaqr1Yqay8C34Ygr47Gr92vr1I
	gFn8WryxZF4kWa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07juFALUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Qg1hWsVDEiJMQAA3X

In ivtvfb_prep_frame(), called from the IVTVFB_IOC_DMA_FRAME ioctl with
user-controlled source, dest_offset, and signed int count:

1. Only count == 0 is rejected, allowing negative count values to pass.
2. (dest_offset + count) > oi->video_buffer_size can overflow unsigned
   long when dest_offset is large (or count is negative and sign-extended),
   bypassing the framebuffer size limit and passing an unbounded count to
   ivtv_udma_setup() -> pin_user_pages_unlocked(), which overflows the
   fixed-size dma->map[IVTV_DMA_SG_OSD_ENT] array.
3. access_ok(source + dest_offset, count) validates the wrong user address
   (source + dest_offset instead of source, which is what
   ivtvfb_prep_dec_dma_to_device() actually pins).

Reject count <= 0, perform an overflow-safe bounds check against
oi->video_buffer_size, and validate access_ok(source, count).

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 32db77545281 ("V4L/DVB (5902): Add ivtv-fb framebuffer driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/media/pci/ivtv/ivtvfb.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/media/pci/ivtv/ivtvfb.c b/drivers/media/pci/ivtv/ivtvfb.c
index 4f55b4473..a5d7d538b 100644
--- a/drivers/media/pci/ivtv/ivtvfb.c
+++ b/drivers/media/pci/ivtv/ivtvfb.c
@@ -326,15 +326,18 @@ static int ivtvfb_prep_frame(struct ivtv *itv, int cmd, void __user *source,
 	struct osd_info *oi = itv->osd_info;
 
 	/* Nothing to do */
-	if (count == 0) {
-		IVTVFB_DEBUG_WARN("ivtvfb_prep_frame: Nothing to do. count = 0\n");
+	if (count <= 0) {
+		IVTVFB_DEBUG_WARN("%s: Nothing to do. count = %d\n",
+				  __func__, count);
 		return -EINVAL;
 	}
 
 	/* Check Total FB Size */
-	if ((dest_offset + count) > oi->video_buffer_size) {
-		IVTVFB_WARN("ivtvfb_prep_frame: Overflowing the framebuffer %ld, only %d available\n",
-			dest_offset + count, oi->video_buffer_size);
+	if (dest_offset > oi->video_buffer_size ||
+	    (unsigned long)count > oi->video_buffer_size - dest_offset) {
+		IVTVFB_WARN("%s: Overflowing framebuffer (offset %lu, count %d, size %u)\n",
+			    __func__, dest_offset, count,
+			    oi->video_buffer_size);
 		return -E2BIG;
 	}
 
@@ -350,7 +353,7 @@ static int ivtvfb_prep_frame(struct ivtv *itv, int cmd, void __user *source,
 		IVTVFB_WARN("ivtvfb_prep_frame: Count not a multiple of 4 (%d)\n", count);
 
 	/* Check Source */
-	if (!access_ok(source + dest_offset, count)) {
+	if (!access_ok(source, count)) {
 		IVTVFB_WARN("Invalid userspace pointer %p\n", source);
 
 		IVTVFB_DEBUG_WARN("access_ok() failed for offset 0x%08lx source %p count %d\n",

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe
-- 
2.43.0

