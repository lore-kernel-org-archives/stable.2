Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551160;
	b=XvV3tFpFP2iSp1eKiB+1phbUtU0SInMdhyAs7UFo0ieoICEfOMtlEwjPEsxwhXoUGkid
	 8JE5HXu4OTZloB+H4bnZGNZiNORdHl8+qdmrV9hC8G/QHdFZSMr48J/0fFcAruaoSgMnZ
	 Vsayr58yMkiU76V4bxIOi+77hHdyxDXDKD9z1TFnMKvz9DxHbQPHBptKShfLL5L6fy/LC
	 MdQVOkOmI/278f9BJMkdC6NCLIf5Q4sbVTL0e4EmpTcBiIfN/uUOuFLDOwrXFuwcMkYIF
	 DJex6hMmaMLfyEQehe95RRCkE+kwiSAQD8Itxuf/li2moG0+imh9t+xcBjOmazk/DOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ywTF4Ke8LkKgY383Gp+MpIBM+2gi7lVFz5LbRcIE2/I=;
	b=qPUzzDkflNF8Dwk3wOEslpNF2KSNfteqS0K1HD9/3QWAl6PVijB16MadfLYC146ObkGx
	 GDH8CHxG6cPA0pEs1l+oTK6+HPv9wPTDXHBWXBVm6U0Anv7HVZqxNBPDQSgjHLiIeImp/
	 n5FysegulJG/Zkn4NDNJflhFdNdyfE4gFaTeQJcz/PrdiZONtErx0gjfTlos4wd7PkLm0
	 kZnijlzeRULJcO0FRrY6C0gSnjxjoWBdseSjSxDmYMeOSx5bnrwbrQRKuonrHNF0pngtV
	 UaD01ZiWJB3S+qBPoZy8eWbIf43UqtGZ+dWd2KL5LgivO6q203WgObO1F0t5yiXqtuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUUoeq4a;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110E3606A6BC
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110E3606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUUoeq4a
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-845788309b4so1046884a34.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 01:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551159; x=1797155959; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywTF4Ke8LkKgY383Gp+MpIBM+2gi7lVFz5LbRcIE2/I=;
        b=bUUoeq4a1/9MxqqXYlVQkuu45CWq4nn/aS65pnmy1d0Sx43/EjbxqNvE0mND+NU2Oj
         vXEAiPaKTtZCu8X2E7r/WPpSpT72TfHq2GPLM+uteUxR3nEB/q9+VF+vx+Jtzqe4VE+Z
         ETNcA4LBPB+ui2Zwq0zeMRMrQ2JnlssIX05acyEelI7ggKSYFVXgvFETkS9NZDOMVzGr
         iovQ6NtVS4ZG4eZg0+XGhiGldF/WoHWovFuqFGhMSVhcG1WZTE2ig5MGmS37O547BpPh
         ztJp0tq/t95cek2CaJNRnoNkCUFCCHuyuc4261jJErTFtxglU0oAHP2aE1zNenUyc4sT
         WbjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551159; x=1797155959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywTF4Ke8LkKgY383Gp+MpIBM+2gi7lVFz5LbRcIE2/I=;
        b=vqCyTyL8oUixwp3goEFev5laUjmyuzPF4c1pW9IT7fIaclUHpUSIwPdPkgOV53lL+K
         8BHE0tlSLtTMHKrchMjB9014o9DQYdNgQW0Ul77pfXba6RtBy6Pt9+Kmw1dBljBNMhya
         wVoc3rb9lNTqTwn/CW5+QP94Xwa9mpNzmaYXm27MRql+RNsE949ISe4TcOJzAkH4n/0z
         5N5omD7Hlq8dp70KfQGohAX5vWkQZsAN8nPYc2w4cb8+S1W+1zz3B4g/7kitBiiSzfs8
         08tsyJX+laqNyV6x/IA4UGo1Nci9QIGOBprh4tatCrIlS1wJSW3hMZ0NXPO5kFsqYsu+
         QOTA==
X-Forwarded-Encrypted: i=1; AL+hErEIWjSrSxPYV0KJbpCxK/ANY88BqHAJ0oWTLVr5nct4nxJDEvGcc1DmksYY+il55+GIUcytF4I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WCKn8Wah/b+KwcLMyRINZbLUPub0XlaG2nybpSold79avi7ar
	vEKDdsI/2//KIKnEg1JHnqCW7oAt/IpzDepXnwIUpYjALPk00ERUaqh26iGZxkeI
X-Gm-Gg: AZFdTZduNcqqiEJofRMkE7YEjDVwl6VcmdfYIkA50c2vkHGuJ4ZDOM6ybv3SGI0weVe
	qP6InObYV/Y52zeVkdHgyA4Rkkw65ErDu7ACRV56w6f6I6DUyMrmy8RfhJY2LFKKIvOGIUlFJj4
	OeBwLlQk7+9D8MShC2HTtutdmk3MmotMusUHK9wvt0/5uNB+tNSS2Wnqt3R6xmKOBLwMZPTQPql
	en21FO3JP4+bCATx023o1THSTI1SL7pGvXfkNhkelPqcIPJTplKKnqwTJ34oT9Qh+mIK6UX0GR6
	gULDbox5n4tKsk+ezILenhguQ5UuBbhPU2MlHmb1BgGUXgW18pRkWC6Qcektlg2vBHF5GK8OFmo
	g0B5kaixNoYpqX6IaUhjVt32UgjrwfN+Ap2YSIozr0txwYWTflJCHKO+mj8uF7B36nd1plAEmzY
	6ZZevzf4ehMfSzGhv7//eK+s1HvpreTU47M9MhFnsf+v+jeiZYYN+lUV/6THmvEOt9Qc1aEDXd6
	5DBRfBb/oUGBcnNvS2DVW4hgVQYgLpLHszs63ZBkQ3shjeL8jrPL5EyO8ivGZVlESOno5i4IR4O
	ALEfXO/CFeH00FA57gfoeCJbFQeDEgzqbjk5rauy6pUZ1KE500EBjm64h33OHEJzgC3OydhguW8
	/2hzAmCdhftVr9TVPz3gjVFHJsRT12B4VoH13UZ7AaiflAGxoQcRjZyHEYFzAJPHtkqydm+qMX6
	j4TywMt/gDFWAb+U0nXP0zVmIJHfoobZTR7brpqG4UUC1q7CxoP9Ik8d8=
X-Received: by 2002:a05:6830:a8b:b0:863:959c:7994 with SMTP id 46e09a7af769-863f89152dbmr7265971a34.1.1796551159025;
        Sun, 06 Dec 2026 01:59:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:51 -0700
Subject: [PATCH v4 6/9] mtdchar: keep MEMWRITE data and OOB on their
 backing pages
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-6-5b23c7487d38@gmail.com>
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

A combined MEMWRITE can report success after programming only the spare
bytes that fit alongside the data. An OOB-only request can also repeat
pages because the flash offset advances only by main-data bytes.

Bound each write by the current backing member and use its page column
even after the last spare byte. With an unaligned concat boundary, using
the virtual column for a data-only continuation can turn a valid NAND
subpage write into a misaligned one after the prefix was programmed.

Finish excess OOB on subsequent pages, one at a time for raw NAND and
OneNAND. Keep the OOB buffer on the data tail of a combined write so
DiskOnChip G3 cannot use a spare area staged by a separate request.
Check the returned counts before advancing. Stop a short mixed write
if the remaining streams disagree or a retry would reprogram a page.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c                   | 60 ++++++++++++++++++---------------
 drivers/mtd/nand/onenand/onenand_base.c |  1 +
 drivers/mtd/nand/raw/nand_base.c        |  1 +
 include/linux/mtd/mtd.h                 |  2 ++
 4 files changed, 37 insertions(+), 27 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index fe875d2e5f7d..5ff2702d3ac1 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -624,18 +624,19 @@ static void mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
 }
 
 static bool mtdchar_next_offset(const struct mtd_oob_span *span, u64 *start,
-				struct mtd_oob_ops *ops, u64 data_left, u64 oob_left)
+				struct mtd_oob_ops *ops, u64 data_left, u64 oob_left,
+				bool write)
 {
 	struct mtd_info *mtd = span->mtd;
 	u32 avail, column;
 	u64 step = ops->retlen;
 
 	/* A read with only one stream left can revisit the other stream's page. */
-	if (!oob_left) {
+	if (!oob_left && (!write || !ops->oobretlen)) {
 		*start += step;
 		return true;
 	}
-	if (!data_left)
+	if (!write && !data_left)
 		step = 0;
 	column = mtd_oob_page_offset(mtd, span->start);
 	avail = mtd_oobavail(mtd, ops);
@@ -645,6 +646,9 @@ static bool mtdchar_next_offset(const struct mtd_oob_span *span, u64 *start,
 		step = max(step, pages * mtd->writesize - column);
 	}
 	if (ops->retlen != ops->len || ops->oobretlen != ops->ooblen) {
+		/* A mixed write must not program the same page twice. */
+		if (write && mtd_mod_by_ws(step + column, mtd))
+			return false;
 		/* Both remaining streams must resume at this one address. */
 		if (data_left && step != ops->retlen)
 			return false;
@@ -659,7 +663,7 @@ static bool mtdchar_next_offset(const struct mtd_oob_span *span, u64 *start,
 
 static struct mtd_oob_span mtdchar_prepare_chunk(struct mtd_info *mtd, u64 start,
 						 struct mtd_oob_ops *ops,
-						 u64 oob_left)
+						 u64 oob_left, bool write)
 {
 	struct mtd_oob_span span = mtd_oob_span(mtd, start);
 
@@ -674,6 +678,9 @@ static struct mtd_oob_span mtdchar_prepare_chunk(struct mtd_info *mtd, u64 start
 
 	mtdchar_adjust_io_lengths(span.mtd, span.start, ops, oob_left);
 	adjust_oob_length(span.mtd, span.start, ops);
+	if (write && !ops->len && ops->ooblen &&
+	    mtd_get_master(span.mtd)->master.oob_write_per_page)
+		ops->ooblen = min_t(size_t, ops->ooblen, mtd_oobavail(span.mtd, ops));
 
 	return span;
 }
@@ -717,7 +724,8 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			return -ENOMEM;
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -726,32 +734,22 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	while (req.len > 0 || req.ooblen > 0) {
+		struct mtd_oob_span span;
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
+			.datbuf = req.len ? datbuf : NULL,
+			/* DocG3 uses NULL to select a staged spare area. */
 			.oobbuf = oobbuf,
 		};
 
-		/*
-		 * Shorten non-page-aligned, eraseblock-sized writes so that
-		 * the write ends on an eraseblock boundary.  This is necessary
-		 * for adjust_oob_length() to properly handle non-page-aligned
-		 * writes.
-		 */
-		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
-
-		/*
-		 * For writes which are not OOB-only, adjust the amount of OOB
-		 * data written according to the number of data pages written.
-		 * This is necessary to prevent OOB data from being skipped
-		 * over in data+OOB writes requiring multiple mtd_write_oob()
-		 * calls to be completed.
-		 */
-		adjust_oob_length(mtd, req.start, &ops);
+		span = mtdchar_prepare_chunk(mtd, req.start, &ops, req.ooblen, true);
+		if (!ops.len && !ops.ooblen) {
+			ret = -EINVAL;
+			break;
+		}
 
 		if (copy_from_user(datbuf, usr_data, ops.len) ||
 		    copy_from_user(oobbuf, usr_oob, ops.ooblen)) {
@@ -762,13 +760,21 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		ret = mtd_write_oob(mtd, req.start, &ops);
 		if (ret)
 			break;
+		if ((!ops.retlen && !ops.oobretlen) ||
+		    ops.retlen > ops.len || ops.oobretlen > ops.ooblen) {
+			ret = -EIO;
+			break;
+		}
 
-		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
 		req.ooblen -= ops.oobretlen;
 		usr_oob += ops.oobretlen;
+		if (!mtdchar_next_offset(&span, &req.start, &ops, req.len, req.ooblen, true)) {
+			ret = -EIO;
+			break;
+		}
 	}
 
 	kvfree(datbuf);
@@ -850,7 +856,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			.stats = &stats,
 		};
 
-		span = mtdchar_prepare_chunk(mtd, from, &ops, req.ooblen);
+		span = mtdchar_prepare_chunk(mtd, from, &ops, req.ooblen, false);
 		if (!ops.len && !ops.ooblen) {
 			ret = -EINVAL;
 			break;
@@ -889,7 +895,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		req.ooblen -= ops.oobretlen;
 		usr_oob += ops.oobretlen;
-		if (!mtdchar_next_offset(&span, &from, &ops, req.len, req.ooblen)) {
+		if (!mtdchar_next_offset(&span, &from, &ops, req.len, req.ooblen, false)) {
 			if (!mtd_is_eccerr(ret))
 				ret = -EIO;
 			break;
diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index cfd038b5e6cd..8f1f22d3bb19 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -3902,6 +3902,7 @@ int onenand_scan(struct mtd_info *mtd, int maxchips)
 	mtd->_unpoint = NULL;
 	mtd->_read_oob = onenand_read_oob;
 	mtd->_write_oob = onenand_write_oob;
+	mtd->master.oob_write_per_page = true;
 	mtd->_panic_write = onenand_panic_write;
 #ifdef CONFIG_MTD_ONENAND_OTP
 	mtd->_get_fact_prot_info = onenand_get_fact_prot_info;
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index fe8c6dcc9c07..29c2098f1514 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -6430,6 +6430,7 @@ static int nand_scan_tail(struct nand_chip *chip)
 	mtd->_panic_write = panic_nand_write;
 	mtd->_read_oob = nand_read_oob;
 	mtd->_write_oob = nand_write_oob;
+	mtd->master.oob_write_per_page = true;
 	mtd->_sync = nand_sync;
 	mtd->_lock = nand_lock;
 	mtd->_unlock = nand_unlock;
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 2992bbe59b89..e96feae8c82b 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -224,6 +224,7 @@ struct mtd_part {
  *		     not only the master partition list, but also all
  *		     sub-partitions.
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @oob_write_per_page: OOB-only writes must not cross a page boundary
  * @check_oob_write: check a write's mode and geometry without performing I/O;
  *	return 0 or a negative errno. standalone_oob means the entire request
  *	is OOB-only on this device.
@@ -237,6 +238,7 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	unsigned int oob_write_per_page : 1;
 	int (*check_oob_write)(struct mtd_info *mtd, u64 to,
 			       struct mtd_oob_ops *ops, bool standalone_oob);
 	struct mtd_info *(*oob_device)(struct mtd_info *mtd, u64 *start);

-- 
2.53.0

