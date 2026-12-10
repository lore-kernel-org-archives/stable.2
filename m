Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862554;
	b=nxqNHrywO8ZqG/Y3VrJ2UGpViLMxE1uBF3W0sXPgO0Qcvn5eCX8tQDHKI7gKw8SGpe7m
	 fWrmZXCp4ve9DuM3Jyw9Pnq+/645pwtHiQ9yYwvnVAVV7igi/+BuduKh4WjxyvhKd13+m
	 Cd8pHKx5wZeZQwDHzbRwEBxT22GrGkfm9Wl1UHaaopp261q8SC4HM/IxLgXVeKxxQWMps
	 jiTaeHus8zQXwOc4i9SGuGkoIU65AAaH7+QcN5VlQQSU5FDJHYE8r9FRHO8AuVYbvWX1a
	 RrwCXx1sEj9XF3/j+mSD2QawZF3LO1mJPtZsPsIBuj75fetnnermHZdBTmZ6s1Dmexw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cXf7hTGbiPlUHe5KjvVuvvkPzjbvOiDFYsUrpGz5mV4=;
	b=oetkklCN0gDgB+b7yQV21wtvH2sdweL2NxORJ/ruUfYEoW3SOVRnwtwRqMIgG5fJiax6
	 5IJM6My70ugYH/bOQ7vVSwaye1le81c4BqALUu1YeWeK4ZLaX4JEYMk2vb/cOzzon0IfK
	 jDrZNT77sO0q04WiKXSE5UZ4O8pYcnibDrnfH0pX0+OQCYKWcKcJCLmAkUX6f+OXO4rn4
	 FkY5wsMVg8F+Yg2tZgcqtwx9GVAGqIImWkjw8f7ny8hAkWKMJRjqJDATNc92g6j/IQINt
	 mIYtWwsOfAmqds5wJslUoMpNplBOqZWs4M9ZSUOcADmOpdO1bQ71BMcgO9EGnrq6kEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTu0KEAd;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C698606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C698606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTu0KEAd
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4cde21f3efcso962983fac.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862552; x=1797467352; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXf7hTGbiPlUHe5KjvVuvvkPzjbvOiDFYsUrpGz5mV4=;
        b=UTu0KEAdhu4VhgIKLtr5/woAxnu2GEVzW8ibhEShp2Z6rbfSYIr+WrmN9R9DzS/AKo
         5Bmkk/1T9K//+GY8Id24jho1anOyKmEeHyAVIT6J9E3bF6dBM31nXQX7aPU4ICtscYWQ
         Mk3nTIVLZiAfUeYdV/GHI6isScXxBxkKT0/emzYIBa5LC/2MnlX7ScYDCZq6Gk0E5MyD
         PIgpjKOJbxjaDBT7PBiZatPTR2oyHZ3YjXE/ZuKxdxiQkyYqb1j6G/58NZpKN9vgw1BK
         xmTQvGK4JBRetElZWSRjuzWY+0GJMpgdYwOQnL9cKAc2YnQG0XUYs4SaVxdVcTmmcDza
         gH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862552; x=1797467352;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXf7hTGbiPlUHe5KjvVuvvkPzjbvOiDFYsUrpGz5mV4=;
        b=fkoXv9y2dwRZuF5ViFdrBzned4d1Fe3CvLeQyms+asUM8P32FO7Je+IamfaFL/VBp0
         4j10H6InOOJ57L3xwD5FHHuxFz8uPLteKRJQgY5wDX02gb8jnnCnqaYdcM0a2+pN/Krb
         vhbvK6kE5qE7FqpWppOrjYSOPOOPH5wHKZxcCen5hTn6FdOZiPRlBmoTm98fh2lmdbJG
         qAwhWmsWbgrSxxJ8Vw1eR7HleXKfYgzT8K/kVHoLIxbFp64O82+uF/4vy9hNgIxtyJW7
         hPc7ochE5n5rK97aNClxTc691uwPmpO0Q6elzpRhZthsHnXOPnjDf620JItBGOLsOO20
         /j7Q==
X-Forwarded-Encrypted: i=1; AL+hErF4M4K/uijum/XO0BX9ymknMu8oL2+ItnqRXOxW+qnL7GmIa6IFAmaRWps0EQEuu/bz7wJf464=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DpcvvtBORhUzQg6qEDfYQKgzWh4nhWAH0LYe60BuPtfpqA9ET
	LLeBffbSAM0e1/ac+SyNFNmlcz2DSiOgtfDwUtfsdOhehcbmgtofK1tb
X-Gm-Gg: AZFdTZc8Np3H+BYo6N0k+rPw0XM5HPynDgB1Ld14Xn97bLePcT3GYMkPK5o1Kf7jhkx
	8YblyKFRBP5q7Luhl+++Jt3e5qJImDNwB5syeFizKyrhqdO57bLaJPNGdqMRKydoFDQF0Pe0mtC
	rfdsqhndEHrvatPUlLQIv7aJOPv7YPykLJCrTc3x2Dd/CC8vujqOStfWouqUs2GZrKZ2/P9Hi/P
	CZpBGBGGeLc9KVupUr2UCYJGAirT9Lfs1yl+mdAQfYu32Lfg71v/QfMPcDhYkkYLD0pAxXtzd6V
	Ic8ju4lF/piMz+JEgPRTANoncx+IkwgaRJ1LsbPW1jOHmIc2SlNLR7V2qyEwnu+5U8Bc5jb3N23
	7X8APqbSgcY85aW35jGL+YMI1GhLCO2EjcDCJC8BrMzI1RpBpNlysQ5/SF3T0BJHiYFljdWMuy7
	X8FR4WoGHO4AZhMhpsPVZr7IX7CBy9VNslM/V+R1zJZ2MRAsp0/EY7rVnmULiMts4csy3KVDA/y
	gJFjWQIXAzcn1Cu6GK3Xu1fnwZPcTCd3B3GywMtVTtym/6/8/rk5xo5DAZZbc3yqIdrB8qT+WLx
	nLmMZUyKz+BHnS831ngaltITatxb6hzqnrHhSiHc9SyDP4eSyx9XPGF0iHcZZ3QVwHzRyQYprOt
	EhrggZxEI2DmbaNhpyTkWCSPkTPOk/FytMRhvDEyLL5oEZL0HGJQNj/lw7GTXShYIoXoY1FUaEC
	oEUHZ8Ui2BZzUnrkvf+Rk31ED4I3HyjEU9JAy5eGlCGzlz9dPUbqok4MM=
X-Received: by 2002:a05:6870:812a:b0:46a:dfdc:c77a with SMTP id 586e51a60fabf-4f510c6cf4emr3679795fac.10.1796862552459;
        Wed, 09 Dec 2026 16:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:04 -0700
Subject: [PATCH v7 1/5] mtd: concat: pass each member only the spare bytes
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-1-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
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

When the request continues on the next member, because its data does
or because it has no data, limit the member to the spare areas of its
pages from the current offset, so that the remaining bytes continue on
the next member. The member where the data ends still receives all
remaining spare bytes and handles them as it would on its own, because
members do not agree on spare bytes past the data: raw NAND transfers
only the spare areas of the data pages, while SPI-NAND continues on the
following pages. As before, it rejects spare bytes that run past its
last page, and so does a member with no spare area left.

Once spare bytes reach a third member, concat_read_oob() would advance
its buffer by the running total rather than by the previous member's
count, and write that member's spare bytes past the end of the caller's
buffer. Advance it by that count, as concat_write_oob() already does.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Fixes: 7014568bad55 ("[MTD] [NAND] remove len/ooblen confusion.")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 35 ++++++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 354cc71cd722..d409b3580a48 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -244,6 +244,31 @@ concat_writev(struct mtd_info *mtd, const struct kvec *vecs,
 	return err;
 }
 
+/*
+ * Limit @devops to the part of the request that @subdev holds from @from.
+ * Spare bytes continue on the next member only with the data, or when
+ * there is no data.
+ */
+static void concat_limit_ops(struct mtd_info *subdev, loff_t from,
+			     struct mtd_oob_ops *devops)
+{
+	u32 pages;
+	u64 avail;
+
+	/* The data ends here: the member handles all remaining spare bytes */
+	if (devops->datbuf && from + devops->len <= subdev->size)
+		return;
+
+	devops->len = min_t(u64, devops->len, subdev->size - from);
+
+	pages = mtd_div_by_ws(subdev->size, subdev) -
+		mtd_div_by_ws(from, subdev);
+	avail = mul_u32_u32(pages, mtd_oobavail(subdev, devops));
+	/* A member with no spare area left rejects the request itself */
+	if (avail)
+		devops->ooblen = min_t(u64, devops->ooblen, avail);
+}
+
 static int
 concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
@@ -261,9 +286,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 			continue;
 		}
 
-		/* partial read ? */
-		if (from + devops.len > subdev->size)
-			devops.len = subdev->size - from;
+		concat_limit_ops(subdev, from, &devops);
 
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
@@ -293,7 +316,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 			devops.ooblen = ops->ooblen - ops->oobretlen;
 			if (!devops.ooblen)
 				return ret;
-			devops.oobbuf += ops->oobretlen;
+			devops.oobbuf += devops.oobretlen;
 		}
 
 		from = 0;
@@ -321,9 +344,7 @@ concat_write_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 			continue;
 		}
 
-		/* partial write ? */
-		if (to + devops.len > subdev->size)
-			devops.len = subdev->size - to;
+		concat_limit_ops(subdev, to, &devops);
 
 		err = mtd_write_oob(subdev, to, &devops);
 		ops->retlen += devops.retlen;

-- 
2.53.0

