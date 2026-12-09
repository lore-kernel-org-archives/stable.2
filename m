Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800095;
	b=JejXIPoxQcxZYqFDpVUw9asi7wKbhGw1tLfll0S8HpM+sb2CLwlNuyC+c2e4j+IqUUb4
	 Z+dDdqWGJsRnI+ur6kjZ0h9GhbC3L/npzx7Q4rBmIwk89lgoeNfvy3X6WceH5Cx5VqhaO
	 ZVOoCiCtPjtm6Mxdme5uzzoUY0IX/8+/qPSiuVwR3bG4xJJ1aKmQ+UHvD75SS02smHkRd
	 /uGxSEV8M0cddl5YTC5CyER912UlCcfqT9aiKVodiEi+PUDTGXKx1+uF/0DR4xsN4w1jw
	 nqtVRXa2erPJXjb8D2y9qAE25vlTDqJht2OGupqDycGkZNvXHR9/VVx4wUTyrQZeMxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LqUvHdq/CHwb9kC2QQtR8pg3T2f6r8Lz67bDR3eLwsY=;
	b=vyT3BBZZjcSJTZD9HHyYg6y0eO+kRBvGL574leusy9hoybSOTkKjYHVDgV9rCbsBv9cQ
	 EUqSltvm11n9K2LSlbsPGURz4lTeQKf/SmrVUdILTUYU5YPUdMYdUNLZmWkATflu1Y79U
	 YL/KonmcTRQ5xxHFZewTeM/iatA2wcetiI5FFdQt0W8HoY99awnM9nntxokG9hR87V1aN
	 FDrIRtVnkKtB286+9fbAxlmflTf9V94V7WvvZyxWUvRV787QlV6YEX3IUIfYiiKYP4QkS
	 gO66IEnExLFkppnk0jOUabjzhD2dqz+RWp5uY7A8CBWUAh8+mFmCWSihT5ql4UHCClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlPuDify;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D45606A689
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D45606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlPuDify
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862b98b2e47so266736a34.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800094; x=1797404894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqUvHdq/CHwb9kC2QQtR8pg3T2f6r8Lz67bDR3eLwsY=;
        b=jlPuDifyjeFE+0atNB26u7Me9qdOlZtGZamKRQgcsr14egP022Hro58RdjXLkLm+aE
         EmSUx7VQ0oMt1rGNBbu8oQ4QgKbuv+zZyeSp2QHgS8HQZC4w6+kv2uAu5akNHmg+YB5I
         PQbVp3l/Ayer0l5N0AfBIiM72zuXmYtYWfxu7L6vIVh7pYFxKU7kWy8c5IR9icsndiTy
         pn3HczCY7fIsZswCDsTd4n5JRVBS4PooqxYDDfOi7bX78fBUwYWDb8reepAgqgRjXzKx
         1ebR8dAoIphBSaa3AqTsAFJJNhT1H5Cegg6baY9dKeXBaXb1nJFrEakKLwZCgHCP0CNp
         rpbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800094; x=1797404894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqUvHdq/CHwb9kC2QQtR8pg3T2f6r8Lz67bDR3eLwsY=;
        b=ohePE0OKWpbq17EQVFnlQ6JNDos1mC790XhmMAfy6t4/s1REYuVCpM+vk8mWY+Vn/F
         BAOXhGOX7hW0O4eVVZJ5EyB65Klx/yx3sDrKFSOEvG0rBbSXrrOc88zrH1WObChXvqnS
         n3+Y5KpFDYTFxpQk40ICi64NWDYay/A3PsCmhzNsusGRjs0e3EhHxCdnKZhFEmcgp3O0
         CjO04sQ2GPnUpKB2AqeBz3YO6n6uJy7JnujaY5r71Zs87WoSnkws8RgKTGGyp4sqIzbL
         nZsbr8UmrrW93T37EWPXJ4O0bAIDFFYokvtCzB4HQvhrqsrz/HSEwTevEujHm2jYI/8G
         UCwQ==
X-Forwarded-Encrypted: i=1; AL+hErFNqWusdhd440tJdT2InbLYrepdFnDzR/lfJvFIXAmuaWwbegfWrEve9p7gUbCYi34G0M+0zLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rvkog5YXRkmw6703U77GAsJZJNbQn7dMRMEQBp0LHcjl5dUS+
	GghF4w4EqAuCDrPWjDZ0ECX0/Wvg+JFQF5+rbOfmg592kYds4NODCeS3
X-Gm-Gg: AZFdTZelptHmbGIuW74RyYVLhvd+DdazSFAEozvBmONpPs5747KgsbA2Pwi7aF3R/Dy
	mJ7l0MgXGsCrgG2WaM2aYh5xZCd0aModZmKGoJLyTmoZ16H1RKqUvwSz9d6d63/5wSCOwTIOuxK
	aauI6TBYDL+yDSXPW4mqvSm26htm8BhMn0WTAJBiUyS+wGfkzMtmwwcc91p/OqP/bHhG9OpPrTu
	X4aXbbt2lYUlvqsEk0MfljwPs4j8buasJiRHrmMMpp4Vy6JEJk8FfAe85ZqRWRqeD31SiBe0Buq
	pS7U+E6g58k6U8OVDZ6OyHWy/cq8EmI0wf7tEsyyQy7y37cZrMSyHsIivdxZ7SrsthXTKG6wTFJ
	NYH3Ezq6vm3umR9N/ke3BkYhaXI1cvIpPiZaGcRrSEsooUVl72YTE+IVyp1AareTyDGA0NJ2sQI
	3MZz0wvTWXBiGkPtQYUqyHAvi/r9bdw4rHSEtOoQZRCmLpNE31FPL/x7dOrrZU9urkOe78MUGJQ
	1hMfFJaXER4RQl5LkyfJh/LkkI3HPI99PSlUztq95d7SgFBsPKEqIb/ApXWqDBYSKYC8HRekLZO
	hYGOeTxRrGrx5VEm+jsR4H/rSQrnv87SAqedh8MlcChaUV06qmZFnrstnH5e9yKxrrL/9WAcb6d
	bdvCVwoRMLhdcInyBL536E5s0xbndjFamhZev1dnZRMYQ4ooO+PX4zfwSaLnCsrvXIJvgy6JviI
	P4xyfXnXYJNaNKIKsiSxC3Y+CdnDQvQPgJIQboZZWTigcEevnwZn5+6Xg=
X-Received: by 2002:a05:6830:3e03:b0:862:b15e:243a with SMTP id 46e09a7af769-8643c3b02a7mr1285522a34.17.1796800094012;
        Tue, 08 Dec 2026 23:08:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm1565149a34.25.2026.12.08.23.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:08:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 00:08:04 -0700
Subject: [PATCH v5 2/2] mtdchar: advance OOB-only requests past the pages
 they transfer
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v5-2-bc0f54822071@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

An OOB-only MEMREAD of more than erasesize bytes returns the spare areas
of its first pages again in place of later ones. Where OOB-only writes
can span pages, as on SPI-NAND, an OOB-only MEMWRITE of that size
programs its first pages again and never writes the spare areas of
later pages. Both ioctls report success.

The ioctls split a request into chunks of at most erasesize bytes per
buffer and advance the flash offset by the data bytes each chunk
transfers. An OOB-only request transfers no data, so every chunk starts
at the same page. With 2048-byte pages and 64 spare bytes, both 128 KiB
chunks of a 256 KiB MTD_OPS_RAW request at offset 0 cover pages 0-2047,
and pages 2048-4095 are never accessed.

Advance OOB-only requests by the pages whose spare areas each chunk
transferred, and end every chunk except the last on a page boundary, so
that the next chunk starts at the following page. MEMREAD advances a
private offset, so the start it returns to userspace still counts only
the data bytes.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 39 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index ad8d5cdb79e7..d8deb43aa27e 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -646,6 +646,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			.datbuf = datbuf,
 			.oobbuf = oobbuf,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
@@ -665,6 +666,15 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		 */
 		adjust_oob_length(mtd, req.start, &ops);
 
+		/*
+		 * An OOB-only write advances by the pages whose OOB it wrote,
+		 * so end one that does not complete the request on a page
+		 * boundary. Leave modes without OOB bytes for mtd_write_oob()
+		 * to reject.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen && oob_per_page)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
+
 		if (copy_from_user(datbuf, usr_data, ops.len) ||
 		    copy_from_user(oobbuf, usr_oob, ops.ooblen)) {
 			ret = -EFAULT;
@@ -675,7 +685,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -699,7 +712,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
-	u64 end;
+	u64 end, from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -749,6 +762,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
+	from = req.start;
 	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
@@ -759,6 +773,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
@@ -768,12 +783,21 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		 * multiple mtd_read_oob() calls to be completed.
 		 */
 		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
+			ops.len -= mtd_mod_by_ws(from + ops.len, mtd);
 
 		if (ops.len < req.len)
-			adjust_oob_length(mtd, req.start, &ops);
+			adjust_oob_length(mtd, from, &ops);
+
+		/*
+		 * An OOB-only read advances by the pages whose OOB it read,
+		 * so end one that does not complete the request on a page
+		 * boundary. Leave modes without OOB bytes for mtd_read_oob()
+		 * to reject.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen && oob_per_page)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
 
-		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
+		ret = mtd_read_oob(mtd, (loff_t)from, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
@@ -790,6 +814,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
+		if (usr_data)
+			from += ops.retlen;
+		else
+			from += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
+
 		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;

-- 
2.53.0

