Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862556;
	b=WV036OO08Wx4/8YbY5HwbZzJVm/SlGBYWI+IHwlzl+M83AJWxW+n3O+/DNZjgIJnxhTq
	 LbbHrPZTM3NmVv5AhxPaYA5BLlTiHana5WwEKClKQzI7J9NdbBsZWB7hTY3HLnTwwjxP9
	 fVLXs6pdmglpkUZfxFb6Grd1MoWxYAmJfVQF1NmgM0xMIWLHwU1CiMD80SOZc11Ptxlbh
	 q43fKBDZ9qFeFOxlXhqCrmYcrLLF9dlI6YzQKasncA84CSV7y8EdE/Kf/8u+ZT29slu5k
	 Xwk8sfUbxzqkIwVDuX9J+GOp7RVokH7PNWJdFZaaj/5qNHtICH6gml8p9EoFhrOfscA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
	b=3KA4F+sc3ZcBL6XCJns0XVG4F34VZBqxKntZcUNd2PkN6F5Oz5P0uTJ6/a4PmGrxV4G8
	 jcSTm5hTDDUJbhlBlZorewePGLbEj7hsaaU7BqWo0mL12AnIqbEA/gMC68JiRRAIrArZF
	 H1DKCK/6L5mBIus9JCbuaY4OqxjaDd/HAM45YzQ13peRaMBehvoKVUVHQ4m/9wzMvRLKj
	 iMSQnhy9MCJJ05BOG1Wuc0u9oB6eN3Vd6BXAMA9i6Et+QF4U/zdBdPotXoqxVlossWppa
	 2ueaIHySvI2FbgPRb2nPhyrrBIqBxojYAx57MNh58YbsiKjFq9m1LnBFAl1ch8ABYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zryzsCwG;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15D3606A690
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15D3606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zryzsCwG
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-716b58a4365so852163eaf.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862554; x=1797467354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=zryzsCwGi4iZrY1mwAi6umEOpGSp0ZC/vKYs81I2JP/83uyaw6UdAl63TO6Xtxo+X7
         SiMF0+vPv31BgSr+wYgMqK1VffcMxa5HIEpEWQtGzbG/YhIzlCV7apBYbtjDJ5JdV1z9
         YcEIPlvtcm9auapzvLuQVaacCPtcCmH8kQfWKpO5AELr2Qc3tksuvB0J+ZnJ4EIduK9/
         uLXxPKh4GnVqC4XtE/5NJFupvj+vrC/1HHXuAMIt05bBoSdW9Zor62vmVrCVcWwEQmuf
         31lmDxu6qSkLOAIAwIT2oAmUOEvRvD7vHzSgIssfO1zYGFst8FKHiKBR5Ot3+9ythxm4
         1skQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862554; x=1797467354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=KiKCcqFznAvjMdWqioSZEDJtU4Pm7a0gxL7MTpQus9LAFPBD1+/8C13oHLrtDkzq1g
         fEmly1IZ6IXK7upyvYVvRuz5qh6y0OSyRZPq7ARSi0Yv+dHYX+7qS3nSLSgypywDhMVx
         y7abOl21Waxks7c8aTYDYTdqekJQRJMYKIjx0Kjol134tDM1fwAZF13B/zFowLXuLY6P
         FEQ/UY8KV/f/E+zT3jDaRb55+XrA8E7Gr11BOpDkOh61U2QKk+Z4wvgDhWY1bvkbltlp
         FlLXxbtI1mOjVhiLWwU0zxidua2kTU7b3gfgNOI18C4Gk80V6K+BIpYa8KYpl4CoBDoJ
         Rnuw==
X-Forwarded-Encrypted: i=1; AL+hErGSwn+hFj0fQD5J60EQ1KyNI7xDYFL3C9LzJemuaw7m7hijHh6G9TkWZnxkpFRlBgyJ4wCzHeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hB10u21NLTlQZobOxHFZXc+RJLVJpMzx4WBIN16dhdBDuOUVy
	yU0laDL9dvXZUf8mR1EFkKX1nwX86nwqVQeXFMHTOljZ2wkIkifDqMAo
X-Gm-Gg: AZFdTZeNcbh14blFxk3WBgJK6hzdTP7AdcZOm2bxBM/1FS1eYvOGG1Zb4e12dEQ9V2C
	5rIS5cFqCD6hrng3XkyEC9o+1tx5dfwfBrOTSdFWv3lgFAFIVnifOn0eNkOmjosP8NnWDDK/ZAw
	MybUsMlVSMEXJSaxQ7/gB91rIWjJryw1SCE/is9gpd07m8zrVhhlDta0K6DNQ6YBK+4LauqhvE4
	6yQLLzGqvnat9BoymYzV19Z9CioHZgx3c6qmCreOtQwQ3sZ/rvnj9449ErwuWqPWn7z2PHWMb1h
	/rkr6P8PvjKwTt7FqWyqD6Z0jhjDqNAD3ZoqX1EOQhpZShBr0pYVwlA63Z2Xxdg/7etkZXjjQ5u
	NmqFC/zOgG7lpIXNHtE9KgoHeb+ZfwfFN6tBkMBxnpyhERruKwFNINfGi45IA4hai/tyjAaWXTk
	7HNtALW0ESoZBchs5zxlG4EipNF2vhrvFJh5SYXcEl+L6svzIYxidgCb+71w8RoFlZ8JydWlLIM
	EX6KYwPFBeIwMoOlVbTJbPHAHFlNMkuaPIUp5Aoa5UZe7ku851bGL2qd7B1UzmdVSBZ3H5XLoPE
	1PkiEY8PKQMvDx4hNq0WUWTcaRZpl0k2M21T2rbvQ4yh+ceXQEX7eitmUoQfftgDzcWlGuugFil
	hw9NOlZX5N49/jaQyb6Ztr2/mvDGaH6roF0aEmQLIb/wgvup7OwxP29bCrGI56Ng4dqMnAU6bdu
	7ssUwlzU/NXZeBYe05nnbhH/m6LLTLImV7oAgLu/2Ci5GHSGA+RZiMfz4=
X-Received: by 2002:a05:6820:a70d:10b0:716:c021:56eb with SMTP id 006d021491bc7-71c2973ddb9mr2472089eaf.28.1796862554563;
        Wed, 09 Dec 2026 16:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:06 -0700
Subject: [PATCH v7 3/5] mtdchar: reject OOB requests that run past the end
 of the device
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-3-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD whose spare bytes run past the end of the device can read
part of the request before failing with -EINVAL. An OOB-only MEMREAD or
MEMWRITE of that kind can instead succeed. MEMREAD and MEMWRITE check
the data length of the whole request, but the spare bytes only one
chunk at a time, when each mtd_read_oob() or mtd_write_oob() call
checks its own range from the offset where the chunk starts.

Check the spare bytes of the whole request against the spare areas from
its start to the end of the device before transferring anything, as
mtd_check_oob_ops() does for a single call. A combined MEMWRITE whose
spare bytes run past the end, including any spare bytes in a mode that
has none available, now fails as a single mtd_write_oob() call does,
instead of dropping them.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 283c649af76c..7e1ea2f7584e 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -595,6 +595,19 @@ static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			    (end_page - start_page + 1) * oob_per_page);
 }
 
+/*
+ * Check the spare bytes of a whole request against the spare areas from its
+ * start to the end of the device, as mtd_check_oob_ops() does for one call.
+ */
+static bool mtdchar_oob_fits(struct mtd_info *mtd, u64 start, u64 ooblen,
+			     u8 mode)
+{
+	struct mtd_oob_ops ops = { .mode = mode };
+	u64 pages = mtd_div_by_ws(mtd->size, mtd) - mtd_div_by_ws(start, mtd);
+
+	return ooblen <= pages * mtd_oobavail(mtd, &ops);
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -624,7 +637,8 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size)
+	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size ||
+	    !mtdchar_oob_fits(mtd, req.start, req.ooblen, req.mode))
 		return -EINVAL;
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
@@ -731,7 +745,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size) {
+	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size ||
+	    !mtdchar_oob_fits(mtd, req.start, req.ooblen, req.mode)) {
 		ret = -EINVAL;
 		goto out;
 	}

-- 
2.53.0

