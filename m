Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551162;
	b=V6GE0VA/9kubR48z3lnm9+mALEaDTzKBK7S4yigjU8sYL95SDzi5hcvadWWe8m1h5mrr
	 FHzSJnOOpCcbWD3huHMOwNSb82sKtW3L6gNZjhaQpI36EEjtSqxLtRVlaXs2hoB8+hjPG
	 IHlj03UPQvbTj74ItcPnJAACotS66n63XO1wnQ7bgEpbjlPKItYYJgjCXCl7FNTkRip5i
	 8uhI5btHHGHnZClnjSBDixNSobCCkzeamOnSWOdv5XnLE6SOmrw2HiaM86Yr+8A84NNIk
	 zkWSseThZKHim6QL6fvtC4cKk33+33qHmpBRYdGB5pLWuYa/z6UdrpWciVte8OIcM4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aMiIt2SSv/7BMMMkYkhakkhXW+cM8ujlTjaSV7DevPc=;
	b=fhnVj7OvVoLQTTp3l8+mE4KHyeUa49ZxZq1smJcDVM0Tg9miuNnO7aBuJoTmZECgh0sk
	 sLJnTeXWSGylBD8ESf4ZBdsua2jDBDQBhQSeve7Ny9J2lGsd9xK2++tbKavkI0z8toR/a
	 LACd1ahQ0YGlaUoolXTF026kxu+GoL5xQzM4OxjCNaXMSHL/mgH9Z26OGKjhjmcjLVE9b
	 r4NlGaecKNcdTMQOS/52R25esmnUfdTsT9hdHV5DFjNCCtNcVINiJe8fMb/U9l/KtfqCG
	 LVYJNSVWs1L1Q5Pe5VFeIlyknq1X5v/sv8/Tb1qXYJhCHNesmipJ+f7ChNNMYI0BurA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfqBk8VA;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77396606A69F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77396606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfqBk8VA
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86210f31496so1568908a34.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 01:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551161; x=1797155961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMiIt2SSv/7BMMMkYkhakkhXW+cM8ujlTjaSV7DevPc=;
        b=nfqBk8VAG/dRjNGOcpfkiFDJcrsfdieOFNYZaFpPqhnUnQWHX6QrpJARxdbAoeTVsd
         VHYbIihuEWovti1/2jEhK8zz/x32Xb4/xbFz0cCwE01qGIDmQ42IRgsqlNsromSk3QTT
         IXUM1BIz7ecL8qIEjWXd/CSrVlxHyXgKXZ28ztLAXyAmrA+AZU7IY9Pe65F19uIRrgFC
         XB4QSTLjf8Yoojtp8ApU81sexmczDWTntG0oDhnSrJWCE9ju2URrce/ghrxeBUzBaRpP
         If679rckzCOaXpjcVL0/ug0dh14K7VI7XS88WvlyKJDkNU6uov/K9mjdTCicRKIFQbRD
         l5kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551161; x=1797155961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMiIt2SSv/7BMMMkYkhakkhXW+cM8ujlTjaSV7DevPc=;
        b=TlIwf15NOc2lzwmlteHzYRrF2b0OP0QYn5y/mtElkwBG+NMpiphld6//bQ1GRpaqat
         Aj3deVtOOhUWdy3xeCM6G1aQSS6BgC6B5unH0sXUDyrjrlXbQbJaBV2OT5p5A8Mr9a8j
         +R+Ama6ftUWN5WBcSRRAE8oSTEBPNIDRl6RU49SO6bWOfmUcf0EETAbpYvIcMFQeQ1lL
         BJL6yLhtd41aGJvpepkwmJnv08KFLRXnQPCk+XrZ/BiytilWq8+G7NNvVtIzCVjduR6v
         Jh3SfS3S9rIryIF5vgaQbSBxqzplIc+D/lyeG/U4kL9FQbh9J9MYP4AG+J7UNemscU+b
         0VfA==
X-Forwarded-Encrypted: i=1; AL+hErE6Sl4RkD3jKYbcLkOr8RttLRqk2XTuAuoU6UBrMVDpprzwyqL8HpIge1t3Ub/QJCvnlbE7TCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lPs5RTTHvz+SKK+5L+M87Zv9AE8V4l2YisJJyXf7mr+s7gfOv
	UMd3OpuFZGgP5506C8Y/NbQxvZu19zFnPUwUEBzfaiXiavdfej9nZBZ9
X-Gm-Gg: AZFdTZcjyN8KW7kGROedVqioklRKHdbPIon0uyLiRGkJc+lJ3IhuqytfsvzBlTGLVqp
	lpHUCUofnghSu8/EnR50mndSyRoxaXH3c4Py1YwX/wxOabFT/HPf00MS+6CSTR0fOwrOiHUWlpu
	SBpd3yrp0BrDBoeNKdq2ihDVmrtPfXPC2mER/343ExSefwzf7Wy8qIXlktZKEwQeQpsTD/6UUBL
	FxtX3f3qoZYgV8tF6092LE+K62MzBrSKkq/zrByOt6FNhMn/AqoXwbdueA7vI714pLc1o8wCvnL
	1Pwg2Az9iJai0PqfKaxpKCM5giEVmkjZtGa97+/VzKL20qJQFOv2oeKfFcL7NlJeSlFIfDo8Gn1
	tMDLwVB3G524cA5NgAtpNi6KIRx8Vnwd/Ava03evWIHh2w1Dj/C9DeLW9BI6TfWa9170Vmme93A
	CLXPD5M9doHesBm3my2j5IWVv31py/yjcUc+OFquushgXqHX7yx91HDZKRhHJGYXhPL5KlnHUDb
	T6i8dR4KKdtweE/xDuD9qd6cGAwFbvp3h5UyTCgOg37fPBP500GRfmvjUJnH489ft27Fg5C64i0
	z1/XQSAkk44i2B/Fvyi2ROwfLuWVuszhAq2Q/JDuyNfppjIQj7jDvjsZ/6pl9zLb4NkvicMKavy
	rFwimUF50wa0SQYeQWel9f2F6xZI2xT9yvC23dWokL/DtFsEsgvOIzqRtz88PTe9bCGM5pNWKxm
	jraCGudDEBWckqQAwmsMOKDfkWaiSOW9UB3Qz2tJ8rWHJnL5kfp+zd6FE=
X-Received: by 2002:a05:6830:640c:b0:824:e29:e00e with SMTP id 46e09a7af769-863f89bfa34mr7656235a34.20.1796551161572;
        Sun, 06 Dec 2026 01:59:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:53 -0700
Subject: [PATCH v4 8/9] mtd: concat: return a short OOB write before
 advancing to another member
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-8-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

If a member reports a successful but short write, concat_write_oob()
can program the next member with bytes that belonged to the first one.
This can happen even if the original request fits in the first member.

Return the counts accumulated so far when either stream falls short.
Let the caller decide whether it can resume at the reported position.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 4dec8cc067cc..648136711e44 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -363,6 +363,10 @@ concat_write_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 		if (err)
 			return err;
 
+		/* Return a short write before moving to the next member. */
+		if (devops.retlen != devops.len || devops.oobretlen != devops.ooblen)
+			return 0;
+
 		if (devops.datbuf) {
 			devops.len = ops->len - ops->retlen;
 			if (!devops.len)

-- 
2.53.0

