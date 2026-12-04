Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425333;
	b=O1QVcCAfIlwpT0XTBpR+QFKfYFn1UVWlFHS7NxndXSbRWenzfOXxHAAm3fHElfwQ1akH
	 MZKQ7zGPFTK8/EV3uv6oqVz7ELz6S/ab6cqFnw2rrKg4Nj+w6/6W2IuigF/sOnetYxim+
	 II/NuX8LpckIxMJmELpzRMWy3M7CScNy8ouZGeQiWk51vbRBflheue3nhm+OonnIWKNUJ
	 cw7uiYNUwA0IMstuR3HTjcSvAyUpH+NChhvux5BiDLA2pd3ssTK38a7RETeX5L4yXFFww
	 YKpDszc3/Bh2uqVHVu8Kimw02AFPPelrHKZ1ZyOU4/WglcVBm+HiuPQzRtf2FewiAqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=P7NMd0ftiAz7xIzOpXf8ZgfYu7SZCXOOXifOxGQKPes=;
	b=JCc9M8f6dXMhNWIFAvBsskpBQ/qJllqnxTlJ3KvKCGvZvjhHh7aoPrT7zuNVo6zdE3wO
	 VfWVwq7XSGhEI882/AyK75PrZtEL+Rdfho694A9SxSbGw6UYuq88juVpK47IQZDM27mdq
	 A5iRtnV3umQ4NmEfO6GaZ+uLBtzKXezID0eTuuxZkkHXc8YpJOQ6DeZ4bidJEF5y46q7Z
	 S4EsffPY3siWf9rvMoz79lrxF6eLxgMuNCKOXfIlQaHy8GPft+85wS0HoZF6hrCb+U09j
	 XMCQNByHubjF5lcuNas0mMp6N86puBeLuGuKzYxTHnvshg/kObvYqia3y8EdId4mcEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukHMnw2c;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7570606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7570606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukHMnw2c
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-70b875f6f13so1028008eaf.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 15:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425331; x=1797030131; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7NMd0ftiAz7xIzOpXf8ZgfYu7SZCXOOXifOxGQKPes=;
        b=ukHMnw2cgstvMLSfrqsXhnt1paDaTZif1r0la02+J/JC1mSrYEmmYiKe/IJKUEI+AR
         T4Kj8CwYxNcsIKBmLRG7HjO51b/GdYbNRyqV/aZ5SHt3Y1dvwdpl8TZ27VN9LqZPCM6P
         /DzEQqNb3+Lj2NUtritjs8UJnb/8IR666PVctRX8YO9XV7lWCME5VboqnI2aRxy3kSlB
         FTNhAZjH/RjJnch3apV4Aaj32lwoM8+UCGmG5CN5liASBkiAJoj3rDbQaKHpv1hI1IUV
         ENiAqyDz8ucg+fLYHXvsIAnIdSNutlcTC8/byCycsZSkcG8k8lwh8h0bb+FTJ33VuYzY
         90HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425331; x=1797030131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P7NMd0ftiAz7xIzOpXf8ZgfYu7SZCXOOXifOxGQKPes=;
        b=ej7Zom0iT1wwWU6F1vWrUhgICA9UJJz8nBXk4mD35Sg2zTVEok90f67BmeKsQpRuI0
         0RTwMRiF/g/Us9D2a8g8PPf1uiHiTDPRewYenYxGEdEbGZLCnk/e7jg6JxbPq5VAkNwk
         4LZCa+JRy9/IxKu3FCyf6NKF4yeJz+DlIz52cqOHQXtWL3dBun0ITic6lARy+KsJ+geW
         sK1c7KHVJWVor80SWka9y1IJkJlUdEA9ulfronGGyD1+kvYI9sRRVG6Imbe43vqu0D5n
         YQvfHIZR+rm4nExrwABougOVgfzfqGvWgYKcqd6WaPZYo2S3/C1FrU6UdnOeAMteWrHr
         wFgg==
X-Forwarded-Encrypted: i=1; AL+hErEV3hRLtyawDiy5FAXGMlEoNBsJM0Nmo87gChdZnj2CnFoWp1UHB6dGaFzKRzpTo7d+WN94oWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JEtGaplFFnPTIwMUbIyaJeVPN58PZ51Jg4vJnXjsjEWOUAXKt
	brwUSQvlviJqIcLkGkmm17SLlwrtx9ULq+kHPV/ysXi8rZ6IWOQKhZTE
X-Gm-Gg: AZFdTZemwcTB3WL9UG1DvHy4UOFMC37PVqAF+TdB6e2OevM2c8M6fe58wdusPjT2V8d
	8pUASjn36My8v/qbUSE3GXcb/n9T4J5UBO6ivtMCGOnQ+9n+rWPyDLgEWBHPYHvqP13YRAzc7RM
	stjrNyBa/T4qc9ss8pIVDjiq3T2uYk2esQkyDnSDsM4jScjopRWyk69U/tyDBAl45V+JU2HM5gQ
	BGI4mI1gwGu7pqf9vtYtSu+qE+X90vgoNrwXRjzKGY9Fn2qI5BYdtVDnYBKo4F5+ihQnZ/XYLP5
	oYYIdYjV2G166uBDnVfKpCykd5+h6Yre933tdYoh0A7Adb29uIelNiREqSqOQOuw5Xb/mQ1eCz0
	ZxZc5bZBqVVZ/WiEIWVpoNNd7rOfXWBm4Mb12IY7CfWytFxG3e83YoOrYlB/RIPSEoRLTxt0ajq
	bI6eAIPPt/37zRdeacrJNxYiUckLcUTOr+a2GvGBU3NRZ5oMFSzYXscp1HpFkzHpo21Ho6VHKq1
	+ssnG5kGNBHZA0+8GWlEdTh4UrjwFLi5PC8YwQhogQiotsExKEdzivEojM6VM10h0geT54pZ/11
	1N582cUmzaa5nEa/z7cdyyAK8wgV1I8LfMO8yWqZP7JKAG6TXYPbybLbcyrgow7LIU+GoZXN3ln
	xmspC+JLyaD1hng7LAlwItyoCbwaqq0brra0IHrOnKdkk58P/UTRlptbIKsR5TG15S1cX+eXsNL
	mfb21+F2HQ9w6P7UXRfVyGKdaUFlYU8eQa5PAel9IYTqbLvY8AAnPjpQ==
X-Received: by 2002:a05:6820:16a5:b0:6fe:a38b:cac2 with SMTP id 006d021491bc7-71bf203da93mr2972648eaf.29.1796425330800;
        Fri, 04 Dec 2026 15:02:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:02:01 -0700
Subject: [PATCH v3 4/4] mtdchar: finish OOB transfers after the data runs
 out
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
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-4-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A combined request can consume all of its data while OOB still needs
another buffer-sized chunk. The ioctl loop then stops because the user
data pointer remains non-NULL. MEMREAD reports a short OOB count and
MEMWRITE can return success without programming the remaining OOB.

Continue until both streams are exhausted. Limit combined operations to
the pages covered by their data and pass a NULL data buffer for the
remaining OOB-only operations. Advance past the pages visited by either
stream, including a final partial data page. Limit OOB-only writes to one
page, as required by the raw NAND write interface.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 41 +++++++++++++++++++++++++----------------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 454ec3ec0c98..575fea4a6230 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -613,6 +613,20 @@ static int mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
 	return 0;
 }
 
+static u64 mtdchar_next_offset(struct mtd_info *mtd, u64 start,
+			       struct mtd_oob_ops *ops)
+{
+	u64 next = start + ops->retlen;
+	u64 pages;
+
+	if (!ops->oobretlen)
+		return next;
+
+	pages = DIV_ROUND_UP_ULL(ops->oobretlen, mtd_oobavail(mtd, ops));
+	return max(next, start - mtd_mod_by_ws(start, mtd) +
+		   pages * mtd->writesize);
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -662,12 +676,12 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	while (req.len > 0 || req.ooblen > 0) {
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
+			.datbuf = req.len ? datbuf : NULL,
 			.oobbuf = oobbuf,
 		};
 
@@ -684,6 +698,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
+		/* Raw NAND accepts only one page per OOB-only write. */
+		if (!ops.len)
+			ops.ooblen = min_t(size_t, ops.ooblen, mtd_oobavail(mtd, &ops));
+
 		/*
 		 * For writes which are not OOB-only, adjust the amount of OOB
 		 * data written according to the number of data pages written.
@@ -703,11 +721,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		if (usr_data)
-			req.start += ops.retlen;
-		else
-			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
-				     mtd->writesize;
+		req.start = mtdchar_next_offset(mtd, req.start, &ops);
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -782,13 +796,13 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	while (req.len > 0 || req.ooblen > 0) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
+			.datbuf = req.len ? datbuf : NULL,
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
@@ -806,8 +820,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		ret = mtdchar_adjust_io_lengths(mtd, req.start, &ops, req.ooblen);
 		if (ret)
 			break;
-		if (ops.len < req.len)
-			adjust_oob_length(mtd, req.start, &ops);
+		adjust_oob_length(mtd, req.start, &ops);
 
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
@@ -826,11 +839,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
-		if (usr_data)
-			req.start += ops.retlen;
-		else
-			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
-				     mtd->writesize;
+		req.start = mtdchar_next_offset(mtd, req.start, &ops);
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 

-- 
2.53.0

