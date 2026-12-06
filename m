Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541051;
	b=LDyp+e7CIEGeyUlsz8b9Fk+svm7zK2y9JoBf0emtqUGtkLknnLcKQnWMC+FKDRXdQXp+
	 ZgahcPxHAdcBbNTUlyaWV+UaZxX7DjQjhb/bugVJyFSTmoq/o2DCkOzIs29y2uu45aE+j
	 7lqWbR/YjZceTYSXxX3NO8WLsh0VBFjKTK/+otA0kPeojwBQlKE1IQHoFqlT2FE3hbgYr
	 PttSMmLfcECHYjtd012qwfhqNRnqAEeSTDoHuznKGPmAU3CgP7q1XGAHol9Bwz3MZOlQI
	 XXcmFpbnMt8ctYuJw1GPNDFHPnVMm9ZIqYPEZ1on8e1DlzDI/UX5ilZ7eMSxYygDHIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IV2ree8FicoCivp8ZFL9NG6uw+eG1oqtYO5QeT4XHv8=;
	b=2DBd2AZ+6cJ6BO5YBYpxADzCUVDE1U36tHKU8yT0IEqLmdbgUtiSYEYHp3auHPp3RaI+
	 RcYjD+B5lIX88EG5M/7KZ/vtUc/gMjSymXvGXimeqI2kai9kl66pCTckcDEIsCSdKLmoi
	 eB4hVIvTv8ev9khcuLz00O75f8Hgu6E7iOfKl4Y9ZEsw7pfzhK+NzVKYhWZXzM65JaHyn
	 1caJo9Cjc0vGskMS12spfhsnOobiJrQQyQKDQyii4RnF8e5A2RrjtcsQPxXXyDjSFRHii
	 M+v59cNgIkSKEnujDVhrp4kZ9dbE1dqj/QcALsY350DV3K0AC1h7CO8JS2OUh1BOdqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SqBoznc/";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80760606A339
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 07:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80760606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqBoznc/
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8633b750a12so1134220a34.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 23:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541049; x=1797145849; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IV2ree8FicoCivp8ZFL9NG6uw+eG1oqtYO5QeT4XHv8=;
        b=SqBoznc/CTuvdy9Kvs0HnOKqLJmsuazdtwIt9iXe4djI1i7g+WhaeO/LvmUNEgbVtj
         jHsQigA8LW6/i8tORRW87EYe3o5KbHcumjv+E41BllSBRWWUy9xsy92C6azSTK/+5p4r
         ApXwRzmJ44HUWqRXQo7XVSKZ+6RQe6NP7LBWtIAAYGkL46KblRQJcskMSyFbjaKku/A9
         4A5CXOOxBV/Bp9cL52m6RZ3r3QSfNIJ9SXnE2KBZBsTGgsUvCFkfR0VYxGdcPDkUQX+T
         H9zu2Weuig823xGuhgoJxMUIZ815oBCypC9oZ1mIKmUPg4IqVEpJ64qW/+mMCD12sR50
         Ic9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541049; x=1797145849;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IV2ree8FicoCivp8ZFL9NG6uw+eG1oqtYO5QeT4XHv8=;
        b=Xjjv0mB2yy/fRvW8o6FXxajiflVVbPZrk9eRWAwskf3aWZOM+HqQPBrSRojWDUw8Cp
         pJGHLiEkS/i6K+CoXQ6f3XnFinjZ5zC5ng3/VAVMzrK7+uYUadb8I7BvNwdQ5hYXAzxx
         eLPvzWADSaqtlpd4UtfmBuxrtsy5IBIgIXnMnHCjh9nsuoKZg9rPT9ysRdbTy4/l639/
         FegsZfoGaQbI2UtRxmC3ZEMzIbt0MIm0YPC/8EbRLXIdCk7xnxU9Tsuo5WWN48GESJN8
         USy5oVdcJFCrHmKvwOSM8DiNAWpiJmtjzamwRY5CpnjgVtYI+9DK73Qi9CaAW4f87WKM
         wWQQ==
X-Forwarded-Encrypted: i=1; AL+hErHmn19xjYUIk6ROos99g4lPRax3GzvP+MZG+YBzivt8D8fTM7gSOZxOXUvkLkSaVwVKRX6EGQw=@vger.kernel.org
X-Gm-Message-State: APuU4Z++4BqrwTM7JspUmZqguz/R9Uzn3G2Poj+D1Otx95WzJnFJ24f2
	yAUwhMr/NS8kFNdkjVxRxzlZPIWHNJkwy7iMwTgjOnxRfaBsv5jieQgc
X-Gm-Gg: AZFdTZf7VvymEXGEoDijOhQuS/8rQsbB8l5zKIVoLL/sRy4EyW2hIB5bSSOtcCKBWhd
	wIFRXLgZpW8Q/5uhijZC6IqJwyIHrSd/9fwSu8nI9xEMiX6hvJQBhboAvJWKgSuyzVaZsuhr750
	WGWD42H0xrv18rxvyAA8znkMXh/h9DF5q9Ik51MBWsZvRyGZXZPFtumrK9fru+zjnEiB9is8nbR
	12tPsS/Psnyg9IvHUJXZLRteyg1z/3xHWbYUDqnEJe2xogTqEDz+sZ53NvEo9eBLYTOazkni5B9
	VWh9S0mj6emo5lLv/fvk/QLIk9LXryynKlFD9X/9dWIYrJ4bN5KZTfaO6+I8OaVMp3OGbWKOAtt
	TV2HIUuRbzn5aB1bti72JL6hj2gKR1HJgAnNocZ1GzIciorcQFYoBwAobpwt49QYrNn00xCIhUm
	/GJXSUpQeFaokERBpF+P6RvJgsjAD1bWSJDdmlEJOPNHBXzexJVov/pT042lvjeMD3ue5vNVpyq
	qyCRx6rhtn+nQuC1xVhBt44vALETc1UdYWneGNL6g51lbtBYOfiVO2Ux2/ipP+wogCuFdb+ZkF/
	MShOo9ryF8pBYzo2z5kRg+neGh0eNlmIWjLlkt5wxYQ9WUpaBxxmY4ydznP+BmMU4UDc4MKj9/d
	ip9W4eZ+fplDNM1iL3QNgqiFXco/hde69oB/D//gxaaD8ERij/ng5l2zxx0NBAtB3hNlBg/GD6a
	hgLrhyJbhOHS539KRlhuLZGjAAXjiCQEOmSvOL5BLK7hNQBbw9XlX60w==
X-Received: by 2002:a05:6830:6412:b0:845:8d86:9f7a with SMTP id 46e09a7af769-863f898bf2amr7436103a34.10.1796541049576;
        Sat, 05 Dec 2026 23:10:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:37 -0700
Subject: [PATCH v2 4/5] mtd: docg3: return the requested spare bytes in the
 selected OOB mode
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
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-4-3b0c523d750c@gmail.com>
References: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
In-Reply-To: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

An AUTO read of eight bytes should return the seven page-information
bytes and the final free byte. DiskOnChip G3 instead requires reads in
multiples of 16 and copies physical spare bytes, including ECC. PLACE
reads also apply the spare offset to the destination instead of the page.

Read the physical spare area into a local buffer. Keep the chip's read
and drain phases, including the NOPs issued by an empty phase. Copy
AUTO bytes from the free regions and PLACE or RAW bytes from the
requested physical offset. Apply the offset only to the first page and
reject unknown modes before accessing the chip.

Fixes: efa2ca73a7bc ("mtd: Add DiskOnChip G3 support")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 52 ++++++++++++++++++++++++++++++---------------
 1 file changed, 35 insertions(+), 17 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index c9fdd84353d7..aa43f4b9862b 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -852,6 +852,12 @@ static void calc_block_sector(loff_t from, int *block0, int *block1, int *page,
 		*ofs = 0;
 }
 
+static bool doc_oob_mode_valid(unsigned int mode)
+{
+	return mode == MTD_OPS_PLACE_OOB || mode == MTD_OPS_AUTO_OOB ||
+	       mode == MTD_OPS_RAW;
+}
+
 /**
  * doc_read_oob - Read out of band bytes from flash
  * @mtd: the device
@@ -871,6 +877,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	u8 *oobbuf = ops->oobbuf;
 	u8 *buf = ops->datbuf;
 	size_t len, ooblen, nbdata, nboob;
+	unsigned int ooboffs = ops->ooboffs, oobavail = mtd_oobavail(mtd, ops);
 	u8 oob[DOC_LAYOUT_OOB_SIZE] __aligned(2);
 	u8 hwecc[DOC_ECC_BCH_SIZE], eccconf1;
 	struct mtd_ecc_stats old_stats;
@@ -885,12 +892,9 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	else
 		ooblen = 0;
 
-	if (oobbuf && ops->mode == MTD_OPS_PLACE_OOB)
-		oobbuf += ops->ooboffs;
-
 	doc_dbg("doc_read_oob(from=%lld, mode=%d, data=(%p:%zu), oob=(%p:%zu))\n",
 		from, ops->mode, buf, len, oobbuf, ooblen);
-	if (ooblen % DOC_LAYOUT_OOB_SIZE)
+	if (!doc_oob_mode_valid(ops->mode) || (ooblen && ooboffs >= oobavail))
 		return -EINVAL;
 
 	ops->oobretlen = 0;
@@ -900,10 +904,12 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	mutex_lock(&docg3->cascade->lock);
 	old_stats = mtd->ecc_stats;
 	while (ret >= 0 && (len > 0 || ooblen > 0)) {
+		unsigned int spare_len;
+
 		calc_block_sector(from - skip, &block0, &block1, &page, &ofs,
 			docg3->reliable);
 		nbdata = min_t(size_t, len, DOC_LAYOUT_PAGE_SIZE - skip);
-		nboob = min_t(size_t, ooblen, (size_t)DOC_LAYOUT_OOB_SIZE);
+		nboob = min_t(size_t, ooblen, oobavail - ooboffs);
 		ret = doc_read_page_prepare(docg3, block0, block1, page, ofs);
 		if (ret < 0)
 			goto out;
@@ -919,16 +925,16 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		doc_read_page_getbytes(docg3,
 				       DOC_LAYOUT_PAGE_SIZE - nbdata - skip,
 				       NULL, 0, (skip + nbdata) % 2);
-		ret = doc_read_page_getbytes(docg3, nboob, oob, 0, 0);
-		if (ret < nboob)
-			goto err_in_read;
-		doc_read_page_getbytes(docg3, DOC_LAYOUT_OOB_SIZE - nboob,
-				       oob + nboob, 0, nboob % 2);
+		/* Both spare-area phases issue NOPs, even if one is empty. */
+		spare_len = nboob ? sizeof(oob) : 0;
+		doc_read_page_getbytes(docg3, spare_len, oob, 0, 0);
+		doc_read_page_getbytes(docg3, sizeof(oob) - spare_len,
+				       oob + spare_len, 0, 0);
 
 		doc_get_bch_hw_ecc(docg3, hwecc);
 		eccconf1 = doc_register_readb(docg3, DOC_ECCCONF1);
 
-		if (nboob >= DOC_LAYOUT_OOB_SIZE) {
+		if (nboob) {
 			doc_dbg("OOB - INFO: %*phC\n", 7, oob);
 			doc_dbg("OOB - HAMMING: %02x\n", oob[7]);
 			doc_dbg("OOB - BCH_ECC: %*phC\n", 7, oob + 8);
@@ -958,15 +964,28 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			}
 		}
 
-		if (nboob)
-			memcpy(oobbuf, oob, nboob);
+		if (nboob && ops->mode == MTD_OPS_AUTO_OOB) {
+			int err;
+
+			err = mtd_ooblayout_get_databytes(mtd, oobbuf, oob,
+							  ooboffs, nboob);
+			if (err) {
+				ret = err;
+				goto err_in_read;
+			}
+		} else if (nboob) {
+			memcpy(oobbuf, oob + ooboffs, nboob);
+		}
 		doc_read_page_finish(docg3);
 		ops->retlen += nbdata;
 		ops->oobretlen += nboob;
-		buf += nbdata;
-		oobbuf += nboob;
+		if (nbdata)
+			buf += nbdata;
+		if (nboob)
+			oobbuf += nboob;
 		len -= nbdata;
 		ooblen -= nboob;
+		ooboffs = 0;
 		from += DOC_LAYOUT_PAGE_SIZE;
 		skip = 0;
 	}
@@ -1319,8 +1338,7 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
 {
 	u32 avail = mtd_oobavail(mtd, ops);
 
-	if (ops->mode != MTD_OPS_PLACE_OOB && ops->mode != MTD_OPS_AUTO_OOB &&
-	    ops->mode != MTD_OPS_RAW)
+	if (!doc_oob_mode_valid(ops->mode))
 		return false;
 	if (to % DOC_LAYOUT_PAGE_SIZE || ops->len % DOC_LAYOUT_PAGE_SIZE ||
 	    (ops->ooblen && (ops->ooboffs || ops->ooblen % avail)))

-- 
2.53.0

