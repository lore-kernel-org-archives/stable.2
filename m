Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453627;
	b=D759HDUPIpKiv2oa1N0+06yyMxXsx00GhNoo/67dkbA2p/30Zy3OjN513xrrY4FdFGfF
	 prcuoIkmGeIhEgUf9fAZN8ud7ZaVsopUteDz+L9aQv2i0E4y93TeXf7uwIRKFs2cmtTFH
	 1Tg/0HCHaDGEhkoofeYWaPunCUGYQLPAuV9PaXElmGx6uYpj6HZsqN1YFAfgyJzPt7xvH
	 f75Dj9i9qqpTQHG7TD6L2Um5A2pariTrYGxFC7nldRz9Fo17bZZMaP8qPdvma+i4n2gm6
	 F1OyDdyeENzYnErqE0DWmT2skyDoK87526uen2hAYyACQ/uirxqcwLhdiPzj7OlDevA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MECUfGgcEd3mwb+q21PQRh4PK9kakqvDYX1Wo7faYYM=;
	b=dIkcaEjEXyQVGUepCuBnAJ1HY1hyvDJoLfguFMWcLZzW1fPUYx5Y2a69vd3lrMHr++Ks
	 hc0ixBDlDRMIVc1Sn5vQYJXtGG6TAxwXczKV94bmi4iRgHQvWzZFvCCw7ktoMKf2eiT6S
	 90IPXsKiPwl59NRq2a6RPrT1QwNhQrgN8LHlKaOl62whwJMv9eX9h2ZR+5bTxdzLQxw/0
	 ftNKkssGdQrjUTTGcpRr7GExPkwJRIyCS2IaF0BDxugcPxJ78Fp7j3cFveFRhAwXKgO6v
	 GooLoE9txQmad9PWzq5hVPSjIQSOBN3HhzkqSq9EpCHOCVBjpNy1sZK8XotGuSMmPcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEVKS4a8;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B19606A33F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 06:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B19606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEVKS4a8
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4a451915d8aso1313690b6e.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 22:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453625; x=1797058425; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MECUfGgcEd3mwb+q21PQRh4PK9kakqvDYX1Wo7faYYM=;
        b=UEVKS4a8tDEdUhd+V0yeNhnxmtrErVu4uKqUeh5RMZVUCZP569TT0bjhqAijAXo53q
         PLqQbOKNnpMC/brKJAlvdGFE5DiT5iy4Me7Fi+rJULJuqs176NQjgZpZbbmBtPWN+wdH
         Y+0IIstZpGiAsvrZ5JRR69ZjKPyO8iij1zr/sjvqF4E6Snx5zJAztJk5bUf0rIYi3y/q
         90Z7iDV+najWPP355aDfY2RKLpQ1vCBzdI98v/hZ2lrZf+7xYWKQXPeOvpn/SE+R6KXZ
         G45jNWlYgOHU73eq2UbNbSuEV/uSqtul2XGifAa1YaQ4RnESMMIRJ1r8HzMoVGWrOaTo
         C+gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453625; x=1797058425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MECUfGgcEd3mwb+q21PQRh4PK9kakqvDYX1Wo7faYYM=;
        b=aTgumPc25BlHYlcWduYAGxXiy7NJ1IV4BkQ6Sookj80uyMcicq9/0UVjKbNmyPrC2/
         Gs+lBTwRKLbxiVpqanLYro9SgWSmnW0SaiEce5KGRpCeCP3EfnKO0qvvalqNmNbJBxiy
         NytVFk5wC2RcQXsS9Rqi/+pqX7iJusOSGvErjyWGB1zDc48tyu5lp+PFBX5Yo3iFUr7t
         J6L38ArntPerEXWHGKtx+TS3YZk7hi1ZhcVicS99G6g/joDD/IuuB5cqHBEBru8BvBWo
         k83wG707YMSdksSPbfLdEXKwzonoZxq2IzgwuHw5z4OXRjyXvEh0cHBIND3X5MT8/Mv1
         pYtg==
X-Forwarded-Encrypted: i=1; AL+hErEaHSsxLf6AlNW8sDDgZuolZHcQOPXGmjzR1Eni5/aoUH/iHEeWfMtuFuyASKhcaYEAW4Aidgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PBFdSMVFl5sv1+sMsTiZULtE8OgP3rRgCph/AOO+xneOYwilV
	KB2KPcg4BYGUzhKzFZLQ1GM1pMZPva1M47TgGFdyu4Kl3ifzr2rPsibY
X-Gm-Gg: AZFdTZdHrEzSup/aArzpbRdlR3X1J6u0IZgg5n7zOvi7Unq+ekcLe+diK2uhTF9jeBM
	IsmjNr5u2gyuDZAbcwvgq+nlvZZ4SnB/ZA10rPvW0wXOgT7julNEpTiqrmwmn+2EDUdOT+OqSwP
	R14X48tKBqSVPZKsoxNZZCOglFpPEwSnJXdL5G7BwplOJno800vQ56UsmllSKKZAUTBmKhQTGXa
	T+MawyFdzWRw4ZEWysfpL3oJd8gucAJTTcG/SpZ0Smntp4cTiuJjLtbdkcEz5JE/S54uQV4OxJd
	AD3NwiWOBjmTz/3t95pmFLBfcxuiVUpf3MSI2Z6fSoc1L+cCQqdYOsKsgUZnnBHhRoCzDreJxkI
	pFWY3XS/Vp2zk6GZq2DHEsyTHm5D1u4HM7XcTbiC2rU0Q7P15GUWJ+xHOcecadmeaTJKEYOCYib
	vkatCwmMmo124dsuYXDFKJpbhGZgQ+L7upB+Gl9Ldu1Yxe6zEmOTLBN/kOX+YXg10F8xtaZPqbR
	efF8Ice+3CekfnY5R+0jY/AQTJ0SzgRyqnViYcLE+SNthalt70Z3uEJ32PJa+bCTizIEWSfCGqZ
	8mRLuHj2HLMO+gn8E4s75TqU2gJco+0dCJxxgQVVwzSnQcl/V12LfOfrj9oO6WngQcJnQCk7/+C
	svRJI3E3snuYvzSi2AEzZ865hv5fMV8cyFKmpQFITkGMGV/UqeiMFaWNjOQt6bBw2Rr+yjTefwP
	zQLEHqmr9WP4rVfLyEeG8DZo0HLH+3yw/GKnAaAz6qrtql+nDj+5EB8B0=
X-Received: by 2002:a05:6808:13c1:b0:54f:c850:fa53 with SMTP id 5614622812f47-57f20791eb4mr4491748b6e.17.1796453625146;
        Fri, 04 Dec 2026 22:53:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm3049259fac.0.2026.12.04.22.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:53:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 23:53:34 -0700
Subject: [PATCH 2/2] mtd: onenand: take the spare-area column from the OOB
 request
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
Message-Id: <20261204-submit-onenand-oob-fixes-v1-v1-2-6c68634d239b@gmail.com>
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
In-Reply-To: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Reading spare bytes at an address in the middle of a data page can
return bytes from the wrong column or reject a valid AUTO read. A
combined write can likewise put the spare bytes in the wrong place.
The data address selects the page; ooboffs selects the first spare
byte on that page.

Use ooboffs only while spare bytes remain and start at column zero on
subsequent pages. Read partial spare areas into the chip's existing
buffer before extracting the requested bytes: an odd column is valid
for MTD but not for a 16-bit BufferRAM read. Have the bad-block marker
writer pass its word offset in ooboffs as well.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_base.c | 127 ++++++++++----------------------
 1 file changed, 39 insertions(+), 88 deletions(-)

diff --git a/drivers/mtd/nand/onenand/onenand_base.c b/drivers/mtd/nand/onenand/onenand_base.c
index 810966b75aa4..cfd038b5e6cd 100644
--- a/drivers/mtd/nand/onenand/onenand_base.c
+++ b/drivers/mtd/nand/onenand/onenand_base.c
@@ -1042,21 +1042,34 @@ static void onenand_release_device(struct mtd_info *mtd)
 }
 
 /**
- * onenand_transfer_auto_oob - [INTERN] oob auto-placement transfer
+ * onenand_transfer_oob - copy spare bytes from the current BufferRAM
  * @mtd:		MTD device structure
- * @buf:		destination address
- * @column:	oob offset to read from
- * @thislen:	oob length to read
+ * @ops:	OOB read request
+ * @read:	number of spare bytes already copied
+ *
+ * Return: Number of bytes copied from this page.
  */
-static int onenand_transfer_auto_oob(struct mtd_info *mtd, uint8_t *buf, int column,
-				int thislen)
+static size_t onenand_transfer_oob(struct mtd_info *mtd, struct mtd_oob_ops *ops, size_t read)
 {
 	struct onenand_chip *this = mtd->priv;
+	unsigned int column = read ? 0 : ops->ooboffs;
+	size_t len = min_t(size_t, mtd_oobavail(mtd, ops) - column, ops->ooblen - read);
+	u8 *buf = ops->oobbuf + read;
+
+	if (ops->mode == MTD_OPS_PLACE_OOB && len == mtd->oobsize) {
+		this->read_bufferram(mtd, ONENAND_SPARERAM, buf, 0, len);
+		return len;
+	}
 
+	/* BufferRAM is word-addressed; a spare byte can start at any column. */
 	this->read_bufferram(mtd, ONENAND_SPARERAM, this->oob_buf, 0,
 			     mtd->oobsize);
-	return mtd_ooblayout_get_databytes(mtd, buf, this->oob_buf,
-					   column, thislen);
+	if (ops->mode == MTD_OPS_AUTO_OOB)
+		mtd_ooblayout_get_databytes(mtd, buf, this->oob_buf, column, len);
+	else
+		memcpy(buf, this->oob_buf + column, len);
+
+	return len;
 }
 
 /**
@@ -1117,20 +1130,15 @@ static int onenand_mlc_read_ops_nolock(struct mtd_info *mtd, loff_t from,
 	struct onenand_chip *this = mtd->priv;
 	struct mtd_ecc_stats stats;
 	size_t len = ops->len;
-	size_t ooblen = ops->ooblen;
 	u_char *buf = ops->datbuf;
-	u_char *oobbuf = ops->oobbuf;
 	int read = 0, column, thislen;
-	int oobread = 0, oobcolumn, thisooblen, oobsize;
+	size_t oobread = 0;
 	int ret = 0;
 	int writesize = this->writesize;
 
 	pr_debug("%s: from = 0x%08x, len = %i\n", __func__, (unsigned int)from,
 			(int)len);
 
-	oobsize = mtd_oobavail(mtd, ops);
-	oobcolumn = from & (mtd->oobsize - 1);
-
 	/* Do not allow reads past end of device */
 	if (from + len > mtd->size) {
 		printk(KERN_ERR "%s: Attempt read beyond end of device\n",
@@ -1165,18 +1173,8 @@ static int onenand_mlc_read_ops_nolock(struct mtd_info *mtd, loff_t from,
 		}
 
 		this->read_bufferram(mtd, ONENAND_DATARAM, buf, column, thislen);
-		if (oobbuf) {
-			thisooblen = oobsize - oobcolumn;
-			thisooblen = min_t(int, thisooblen, ooblen - oobread);
-
-			if (ops->mode == MTD_OPS_AUTO_OOB)
-				onenand_transfer_auto_oob(mtd, oobbuf, oobcolumn, thisooblen);
-			else
-				this->read_bufferram(mtd, ONENAND_SPARERAM, oobbuf, oobcolumn, thisooblen);
-			oobread += thisooblen;
-			oobbuf += thisooblen;
-			oobcolumn = 0;
-		}
+		if (oobread < ops->ooblen)
+			oobread += onenand_transfer_oob(mtd, ops, oobread);
 
 		read += thislen;
 		if (read == len)
@@ -1218,20 +1216,15 @@ static int onenand_read_ops_nolock(struct mtd_info *mtd, loff_t from,
 	struct onenand_chip *this = mtd->priv;
 	struct mtd_ecc_stats stats;
 	size_t len = ops->len;
-	size_t ooblen = ops->ooblen;
 	u_char *buf = ops->datbuf;
-	u_char *oobbuf = ops->oobbuf;
 	int read = 0, column, thislen;
-	int oobread = 0, oobcolumn, thisooblen, oobsize;
+	size_t oobread = 0;
 	int ret = 0, boundary = 0;
 	int writesize = this->writesize;
 
 	pr_debug("%s: from = 0x%08x, len = %i\n", __func__, (unsigned int)from,
 			(int)len);
 
-	oobsize = mtd_oobavail(mtd, ops);
-	oobcolumn = from & (mtd->oobsize - 1);
-
 	/* Do not allow reads past end of device */
 	if ((from + len) > mtd->size) {
 		printk(KERN_ERR "%s: Attempt read beyond end of device\n",
@@ -1283,18 +1276,8 @@ static int onenand_read_ops_nolock(struct mtd_info *mtd, loff_t from,
 		this->read_bufferram(mtd, ONENAND_DATARAM, buf, column, thislen);
 
 		/* Read oob area if needed */
-		if (oobbuf) {
-			thisooblen = oobsize - oobcolumn;
-			thisooblen = min_t(int, thisooblen, ooblen - oobread);
-
-			if (ops->mode == MTD_OPS_AUTO_OOB)
-				onenand_transfer_auto_oob(mtd, oobbuf, oobcolumn, thisooblen);
-			else
-				this->read_bufferram(mtd, ONENAND_SPARERAM, oobbuf, oobcolumn, thisooblen);
-			oobread += thisooblen;
-			oobbuf += thisooblen;
-			oobcolumn = 0;
-		}
+		if (oobread < ops->ooblen)
+			oobread += onenand_transfer_oob(mtd, ops, oobread);
 
 		/* See if we are done */
 		read += thislen;
@@ -1346,28 +1329,16 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 {
 	struct onenand_chip *this = mtd->priv;
 	struct mtd_ecc_stats stats;
-	int thislen, column, oobsize;
 	size_t read = 0, len = ops->ooblen;
-	unsigned int mode = ops->mode;
-	u_char *buf = ops->oobbuf;
 	int ret = 0, readcmd;
 
-	from += ops->ooboffs;
-
 	pr_debug("%s: from = 0x%08x, len = %i\n", __func__, (unsigned int)from,
 			(int)len);
 
 	/* Initialize return length value */
 	ops->oobretlen = 0;
 
-	if (mode == MTD_OPS_AUTO_OOB)
-		oobsize = mtd->oobavail;
-	else
-		oobsize = mtd->oobsize;
-
-	column = from & (mtd->oobsize - 1);
-
-	if (unlikely(column >= oobsize)) {
+	if (unlikely(len && ops->ooboffs >= mtd_oobavail(mtd, ops))) {
 		printk(KERN_ERR "%s: Attempted to start read outside oob\n",
 			__func__);
 		return -EINVAL;
@@ -1380,8 +1351,6 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 	while (read < len) {
 		cond_resched();
 
-		thislen = min_t(size_t, oobsize - column, len - read);
-
 		this->command(mtd, readcmd, from, mtd->oobsize);
 
 		onenand_update_bufferram(mtd, from, 0);
@@ -1396,24 +1365,9 @@ static int onenand_read_oob_nolock(struct mtd_info *mtd, loff_t from,
 			break;
 		}
 
-		if (mode == MTD_OPS_AUTO_OOB)
-			onenand_transfer_auto_oob(mtd, buf, column, thislen);
-		else
-			this->read_bufferram(mtd, ONENAND_SPARERAM, buf, column, thislen);
-
-		read += thislen;
-
-		if (read == len)
-			break;
-
-		buf += thislen;
-
-		/* Read more? */
-		if (read < len) {
-			/* Page size */
+		read += onenand_transfer_oob(mtd, ops, read);
+		if (read < len)
 			from += mtd->writesize;
-			column = 0;
-		}
 	}
 
 	ops->oobretlen = read;
@@ -1799,7 +1753,7 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 	struct onenand_chip *this = mtd->priv;
 	int written = 0, column, thislen = 0, subpage = 0;
 	int prev = 0, prevlen = 0, prev_subpage = 0, first = 1;
-	int oobwritten = 0, oobcolumn, thisooblen, oobsize;
+	size_t oobwritten = 0;
 	size_t len = ops->len;
 	size_t ooblen = ops->ooblen;
 	const u_char *buf = ops->datbuf;
@@ -1824,8 +1778,6 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 	/* Check zero length */
 	if (!len)
 		return 0;
-	oobsize = mtd_oobavail(mtd, ops);
-	oobcolumn = to & (mtd->oobsize - 1);
 
 	column = to & (mtd->writesize - 1);
 
@@ -1835,7 +1787,6 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 			u_char *wbuf = (u_char *) buf;
 
 			thislen = min_t(int, mtd->writesize - column, len - written);
-			thisooblen = min_t(int, oobsize - oobcolumn, ooblen - oobwritten);
 
 			cond_resched();
 
@@ -1851,7 +1802,11 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 
 			this->write_bufferram(mtd, ONENAND_DATARAM, wbuf, 0, mtd->writesize);
 
-			if (oob) {
+			if (oobwritten < ooblen) {
+				unsigned int oobcolumn = oobwritten ? 0 : ops->ooboffs;
+				size_t thisooblen = min_t(size_t, ooblen - oobwritten,
+							  mtd_oobavail(mtd, ops) - oobcolumn);
+
 				oobbuf = this->oob_buf;
 
 				/* We send data to spare ram with oobsize
@@ -1864,7 +1819,6 @@ static int onenand_write_ops_nolock(struct mtd_info *mtd, loff_t to,
 
 				oobwritten += thisooblen;
 				oob += thisooblen;
-				oobcolumn = 0;
 			} else
 				oobbuf = (u_char *) ffchars;
 
@@ -1985,8 +1939,6 @@ static int onenand_write_oob_nolock(struct mtd_info *mtd, loff_t to,
 	const u_char *buf = ops->oobbuf;
 	unsigned int mode = ops->mode;
 
-	to += ops->ooboffs;
-
 	pr_debug("%s: to = 0x%08x, len = %i\n", __func__, (unsigned int)to,
 			(int)len);
 
@@ -1998,7 +1950,7 @@ static int onenand_write_oob_nolock(struct mtd_info *mtd, loff_t to,
 	else
 		oobsize = mtd->oobsize;
 
-	column = to & (mtd->oobsize - 1);
+	column = ops->ooboffs;
 
 	if (unlikely(column >= oobsize)) {
 		printk(KERN_ERR "%s: Attempted to start write outside oob\n",
@@ -2448,7 +2400,8 @@ static int onenand_default_block_markbad(struct mtd_info *mtd, loff_t ofs)
 		.mode = MTD_OPS_PLACE_OOB,
 		.ooblen = 2,
 		.oobbuf = buf,
-		.ooboffs = 0,
+		/* Write both bytes of the word containing the marker. */
+		.ooboffs = this->badblockpos & ~1,
 	};
 	int block;
 
@@ -2457,8 +2410,6 @@ static int onenand_default_block_markbad(struct mtd_info *mtd, loff_t ofs)
         if (bbm->bbt)
                 bbm->bbt[block >> 2] |= 0x01 << ((block & 0x03) << 1);
 
-        /* We write two bytes, so we don't have to mess with 16-bit access */
-        ofs += mtd->oobsize + (this->badblockpos & ~0x01);
 	/* FIXME : What to do when marking SLC block in partition
 	 * 	   with MLC erasesize? For now, it is not advisable to
 	 *	   create partitions containing both SLC and MLC regions.

-- 
2.53.0

