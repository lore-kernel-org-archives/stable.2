Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844949;
	b=nuXT3Ts0WyaH1qqMFV3dFMaNrfHrx0gzgrZmewfCXu/JnkWTh9EB3Np2dBOsqE4aMN8j
	 ZCB7JZLE/uhpSLz40C1Y4Yjadscx0AD1uRsDzHOGhdm/TR7swhZsERDaiIIxh9hXrzF0J
	 Hbr+bkB0OkAq0xqIITGctW8POv4G/J7deyimRearSUZDUQz6/TwbVwXTtrdklPjDJRHxf
	 ncn4Pid8dVm0w59m6g64ytgDSo3YFx7Q+Th8pgVKztvuvW59cTbp8xWYE3ohnkL/yB1zZ
	 ehuNDXwWOhDG9zoHZ1yPssLDXp8i/fFB1PEm3XOKHietT4MeIRyS6uEloRt46TWjr9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IT0cM6qmQ/l4rvJ56pyF2MGNOHf8loMf81MDDye2HME=;
	b=2Yo3ZOJ++Ge92G34BQJP6ox0YbWrovk6HTuRxEWp7+C7KxsGqF0QeSthKN8r01nE9Yfb
	 Irr9lN3mnT+aEHEQn+fnXU2eOt2v0mI4VFQqX4tHUyRgtyn1SMwUck2w7yNJf7rp84OpC
	 brLC4uHOpRm8ErbGm6w/xUCDfzArroYAmAESwxDwX23+fQanXhj01v2LorBpsDNQ+/u/n
	 HXvzWpLWA++eC/EDA8dbAbB1ryjUn2AB5AG7ZooadlT1xjj2+1CKn/CIyErlhWPe9tvZ5
	 tfY9r8pSHMEViLBs/iIKBkst1P5SCr6r949+cYHCcAwnNxF35pGmB6n+G4sbmFliKwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIWSaixn;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C075F606A32A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C075F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIWSaixn
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-703be215729so585224eaf.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844948; x=1797449748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IT0cM6qmQ/l4rvJ56pyF2MGNOHf8loMf81MDDye2HME=;
        b=WIWSaixn561WUC9ndcKl+NIUgi6q9FyOFxGAgNhUjoUYt92SHVwMpP5GplD/3a8OPJ
         Yg/MQ/S3kCaNE1A8cNZcYdrNvZAto7B3BR5hHPBY9OZcVWfZppYYAOMVpmkLYGLCVJQr
         MQgimbvPt/sG9cv7VQv9WMpD48uwDJj2bsEAYMnvgslDqYs9fjxFEmqXqPsIqYPZNDQz
         g8KiP/8dj0TIwBA8Qu9hapyCjyui3zcRUGCpzcd9bcAhx3ylnyHUXZEs362otKZI5DVI
         MvaWQieizeZNj7pRAlebj+YW/gz97h05GUt5UUYuxmeR6CW19qx6aRQeB77Z4ciHrt6V
         QrsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844948; x=1797449748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IT0cM6qmQ/l4rvJ56pyF2MGNOHf8loMf81MDDye2HME=;
        b=gROmqox0QtrCtPDjuRdW1bAutxDlgU++2eef1OHU5h9kJwxItH7NXk0fMhYjaPHyL9
         6oezq9ZwyGN2bTXLE256+yO4h5i8MOkla5sJgDtv5zHEpsWUViu3tCkkP9zNVoWMRedy
         y7bSvXfS52vjI97sIkAKdiEVzHdkf8Ziu1pBBXKrlNZazf/0Yth2WYClRTPBDktD7F/h
         AchyqdBhJLSySR/BvylMqq1HieUxkXIqtn/qH0cGnl8a+R4MM2f6u8qbU8O+WrZ38ABW
         UHDVvdF3d6hb5CvdLnk13wmiNpaMLIAQKvXGEpfMg/dzAptdVzsGrVonaAlMfWRBZNSt
         oPsg==
X-Forwarded-Encrypted: i=1; AL+hErHVuPVKjQF6EaFZ0cL8vAUjtXMoFiTx+9IVpyTkeupFZZt8qKqmIhfVq5qWAOxGLztCAJVg/PQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vndEInuzp96hnUg4vjGWxklE85xi/NGyBv4IsxUdaGLE40urI
	LrxR9t/Ha+EHpooC70mzTjBtApKN6FqJv9wPmbYejiSldqC5jwH+NPEx
X-Gm-Gg: AZFdTZcuTevG9tCx43ImCvJMOBogLXg8Ms566bGvUU9FbaAnorSxsP2+hlUP1SPKbEb
	sAtTn14OCCNHnch9Vdodk1/emyCUjtSyBcbHpaJUK2thn6B30ZY2PXaSanV5yy4+kGyG/5gV2UX
	xVVTYSK00swr0UqHkifZj2sFSeVu5GF7go3NjPwXa50zdshnnRBITHH2nJgGUY4qlHqsdS7xIaI
	LTEf+KNiA4CnCz2wt6YNKh70029vWCn4V7NZumiOYWITh1o/jGhii9q/4maI/qj+ueWmh99D7lG
	0lgzwJWl0EyfDXfeum9VvP7dqVgO1CQ9ystll8NRfV2NV3AKOaaUdMou+RcP2KycXFqSqroAoFV
	fkVVyPcaEcSF9ar2GWJvMpZpxPCgm3E0l7swBZyfC7rNGObSmzoKc5bRgOorrtYnXrBK1A0e64I
	4qFSoGgkKRRx8ciW2gfRKPW8u7Y4y+ssZjvzCx3LhMRcUUjvBIlbi46fDTSZ/bNT4HFv2kLdMgC
	wosBwqPmsqlylNWU9TYaziHqIh/XFJpK4/9QtnepLf8booeS75Apz8UYdXJCNTOoOJr7Br3Y0fJ
	hxGt2Zc/9reAyr7TvXogjTghH9xFuotf4YAwRxLVKM2xPCOr0x+r40wjcxw5s9GhWGLiaE40/wu
	SPuivFVFbU0NKqyqr7jYi0N2SMYm9BKBF3M20MrLIhZaeMmh61S2WuzTdKleXwWzNE2+6jZaGM+
	NcG60Yo2lZT7iOeyb+Lw/L71/1bOTFe4DcMN/haI5vm1BhMToCLrYC+Q==
X-Received: by 2002:a05:6820:c751:b0:717:da:ba24 with SMTP id 006d021491bc7-71c29b95a63mr2173350eaf.76.1796844947701;
        Wed, 09 Dec 2026 11:35:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:37 -0700
Subject: [PATCH v6 1/5] mtd: concat: pass each member only the spare bytes
 of its own pages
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-1-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A read or write whose spare bytes continue into the next member of a
concatenated device fails with -EINVAL, even though the request fits
the concatenated device. concat_read_oob() and concat_write_oob() pass
all remaining spare bytes to the member holding the start of the
request, and mtd_check_oob_ops() rejects them because they do not fit
in that member's own spare areas. For example, with two NAND partitions
joined by part-concat-next, an OOB-only MEMREAD of 64 spare areas that
starts 32 pages before the end of the first partition fails.

Limit each member to the spare areas of its pages from the current
offset, so that the remaining bytes continue on the next member. Once
they reach a third member, concat_read_oob() would advance its buffer
by the running total rather than by the previous member's count, and
write that member's spare bytes past the end of the caller's buffer.
Advance it by that count, as concat_write_oob() already does.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Fixes: 7014568bad55 ("[MTD] [NAND] remove len/ooblen confusion.")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 354cc71cd722..5f53bebe3629 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -244,6 +244,20 @@ concat_writev(struct mtd_info *mtd, const struct kvec *vecs,
 	return err;
 }
 
+/*
+ * Pass a member only the spare bytes of its own pages from @from. The
+ * rest of the spare bytes continue on the following member.
+ */
+static void concat_limit_oob(struct mtd_info *subdev, loff_t from,
+			     struct mtd_oob_ops *devops)
+{
+	u32 pages = mtd_div_by_ws(subdev->size, subdev) -
+		    mtd_div_by_ws(from, subdev);
+
+	devops->ooblen = min_t(size_t, devops->ooblen,
+			       (size_t)pages * mtd_oobavail(subdev, devops));
+}
+
 static int
 concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
@@ -265,6 +279,9 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 		if (from + devops.len > subdev->size)
 			devops.len = subdev->size - from;
 
+		if (devops.ooblen)
+			concat_limit_oob(subdev, from, &devops);
+
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;
@@ -293,7 +310,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 			devops.ooblen = ops->ooblen - ops->oobretlen;
 			if (!devops.ooblen)
 				return ret;
-			devops.oobbuf += ops->oobretlen;
+			devops.oobbuf += devops.oobretlen;
 		}
 
 		from = 0;
@@ -325,6 +342,9 @@ concat_write_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 		if (to + devops.len > subdev->size)
 			devops.len = subdev->size - to;
 
+		if (devops.ooblen)
+			concat_limit_oob(subdev, to, &devops);
+
 		err = mtd_write_oob(subdev, to, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;

-- 
2.53.0

