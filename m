Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449777;
	b=bpCQn+W8GDoDc3LlJ8SKLHwzgq7d8gTa2c7LzDuw8zN2q7NBppWmm4gTvLjSIZBX+OCU
	 oo636VXCgmZlSbsrOcp9fwszBJNtcLUmk5TUXr4cov3UmvCTGhicAB/d8CieFAEh7y/4H
	 V4/n26W67h0uJINhg8puH7F6fjXwoofP2Iz4Ww3dODaH0nnIFUmuksa9Wyp3HD+lMmSzq
	 zesWS3w6y8InNRXOG7hUXXaims0VCrU5ub/PO+MOD5+gem4gnoPHAa3RiAljzjImN/kG4
	 RLSJutnSHwJxw1KO244nunKCwRMPIy0LNM4bwy8aMSZgcDB7ay+abDIS7yxL7HAhM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UOhi69jd8BaOTTRO/E3rxQ+KbdDbRXiUs2TfqSkS9XM=;
	b=ro66n45ghUg0+nEFccpl1F10YE5adw2NvOwtI/zmWoMqNcj4DEfzbXCEgcNZfjZSiXYB
	 GH8r7Z/dTH9nl1fgue3SB8uXhJkSke/Ccj5vkzIVEQTlVRNLUMk0/OdB6L44yuaLrkrBT
	 nH5iGZ87ULsRduFreP3NVLUgQgBwHkFBpY+9nvUi7pygjrol881dYPHCgIU4cJ4xme9oS
	 +YfTut2zKte2nLZsVJFPev+vOgOqKPi2JQ3P780UNSNc/oKl/X2mIUhDHUi3kmqjMQVfA
	 dcpwAq61s3Vo3jfV+zbZYT0+iBzdi2O3cB1cPeoDX8vgPCWzyjTXgVcz9k7BGLq1l1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rt8DF9ch;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC785606A334
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 05:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC785606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rt8DF9ch
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8253bc5a613so1177004a34.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 21:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449776; x=1797054576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOhi69jd8BaOTTRO/E3rxQ+KbdDbRXiUs2TfqSkS9XM=;
        b=rt8DF9chGUicK8RzZ3mhwRP+TNBVuCIEfnFxpIpy/WapLu7nKryjTDvoIjBSSzMzkU
         uCBGQFY7nTdnbAY2uhlcViO3sBP10pZDlYuaM3eZOSU147wAD9Pg0rWrkF+PrZqKJ2G+
         S0SagF6FPrd2yiSmXDnjtoeJlxzAniS+Jm8VdOP7L0dUSYyKgNNQNP5HtM3adt5Fakoy
         uDPHLi49yR2fI289b9u08kl+BItsS/+DFIP2AoAOUBlodJCG5d20ot2ys4NezJjJuVsK
         Ohvn1zAh6mNrv8xMshea7QUH56zDQLWt7GFNEs3SGrfCFk75pE3034adl1mZOKoi+kvE
         8/pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449776; x=1797054576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOhi69jd8BaOTTRO/E3rxQ+KbdDbRXiUs2TfqSkS9XM=;
        b=dNEtkrj+TLSQQywjbk7QIhksDYjI5ewMCa/P34Z4jGhlQ1jv8pHEUWfT9yguHUEQHu
         U8w6TlteWMfjCElAyc1+0RPOKepCahxU5uJEaSqjUxTn+InUCrhbk4JWP1RkMlxKC2/g
         ppS1qAvTywDvZnMkkJeCRI4d/qickWI3bgKkmK5cS0fskToo282t5hdCXkAt54/KvRpp
         ayLv9dZzLn4tCeRRkxB/k2voFTwQwNcWSi9IQ6c+9J/7afq2o4/AtZCqMqlv6NDwBDi+
         pZ6XLdshdjx7Az4rqwmdxtR7gNt5PtDcz/S5E7k+4Z8QuxcLDaJPUVMtCEySDlo8raae
         fqvw==
X-Forwarded-Encrypted: i=1; AL+hErH0Kx1sxrG2ZqebbCJdMnVJJjL6pzW5eSvWZbcOGb9M/Av49QeH3skiFD487TOa7RBdWRkYKcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UQYuU3+5/LnhLNhymNd56c5NBwmPSgVyKaA7Gu19oCBplqNdr
	d2tiLHBkJNkkOaLy0Vh7cicaMww0YO1jrAV/Oh4zMF0WMxCd5MXOQeih
X-Gm-Gg: AZFdTZc/sO4UfuPnb4H+7jzOt9GgX+1UkYh9PQPW1HP4+XNcxhnxKeyrdO9MrPjihsv
	LMdGwbkFNtpJH92VWMIjiGfp+dlzlNpimfQAOKzDop49+WIGv2FyzLeC7iK7q7mXO6bpAAF0pdF
	mf/Wlas4RzSXnGhC7Zet636ro9sGMXKWNRPSZlLAGOZVN/X6zIq6aR02EvW7TCRpHJlCMYDMtp5
	Xk1CkyCTcmhJYEirmeudUDBSm+00g76BvBIZo0kj6eXmSaKYpdS0KV7eCdZQ82VymdTQpA5iIhl
	cpdAh1BdTHersOyeCDe+GFUIB/aFhAk/2hFsTL/apeY++FiguMTMwiFfld+1vVxki3GwM2pJCUc
	AI5TM36aRsvU4d2foJHLolvJAm246gO5dIjiOJNccWaOwMCEaBtaXqaY9Ap4pHFl5T3VC22OvSM
	wf1Z28a3p+AGl8Ow3ZgsLmPuPHkCN69ZUON+2at0eguZqUZohozQ8t4NSZ1RTpExhj7alqLol5o
	Af5ZBjLef3KJueUiCpVtBelrUKnEwo3UWm6v4hPVuWPntELzNthp7SWLTKVu0QeyYAFzNGAVF1k
	68y4ZKMFUZI9DgykahEV+XhWbAzbSVRGVZEiaYc0japFLqB25Ri9n1SZ0aEenyyiW2loYJa3FQC
	Ljmm+Jk1FpOtV2nloHoENRUKZJwsx13tUl0SMuQD3JkACpkEWWZCSGYX12h0XhnNi83c2iwVBtZ
	MyOpBtL7ssXjjIY82SJBykoZmurT1/D0TzkdR1rM5nCy+qRkXBGw5jRX4=
X-Received: by 2002:a05:6830:680f:b0:862:bda5:b88b with SMTP id 46e09a7af769-863f89ba341mr5277615a34.21.1796449775915;
        Fri, 04 Dec 2026 21:49:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:27 -0700
Subject: [PATCH 1/5] mtd: docg3: check whole-page OOB writes in the
 selected mode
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
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-1-ea0bf6c535ca@gmail.com>
References: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
In-Reply-To: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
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

DiskOnChip G3 has eight free bytes in its 16-byte spare area. An
OOB-only AUTO write of all eight bytes fails. A 16-byte request
succeeds, but the driver stages and reports only the first eight bytes.

Require one page's worth of spare bytes in the selected mode for a
staged write. MEMWRITE supplies the data and OOB lengths separately:
two data pages can have spare bytes for only the first. Require a data
page for each supplied spare area, not a spare area for every data
page. Reject partial spare areas and nonzero spare offsets instead of
using the offset to index the caller's buffer.

Fixes: fb50b58e488d ("mtd: docg3: add write functions")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 117 +++++++++++++-------------------------------
 1 file changed, 35 insertions(+), 82 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 1f0b1b0f4a83..9617b1ebba0f 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -1288,30 +1288,6 @@ static int doc_write_page(struct docg3 *docg3, loff_t to, const u_char *buf,
 	return ret;
 }
 
-/**
- * doc_guess_autoecc - Guess autoecc mode from mbd_oob_ops
- * @ops: the oob operations
- *
- * Returns 0 or 1 if success, -EINVAL if invalid oob mode
- */
-static int doc_guess_autoecc(struct mtd_oob_ops *ops)
-{
-	int autoecc;
-
-	switch (ops->mode) {
-	case MTD_OPS_PLACE_OOB:
-	case MTD_OPS_AUTO_OOB:
-		autoecc = 1;
-		break;
-	case MTD_OPS_RAW:
-		autoecc = 0;
-		break;
-	default:
-		autoecc = -EINVAL;
-	}
-	return autoecc;
-}
-
 /**
  * doc_fill_autooob - Fill a 16 bytes OOB from 8 non-ECC bytes
  * @dst: the target 16 bytes OOB buffer
@@ -1324,9 +1300,26 @@ static void doc_fill_autooob(u8 *dst, u8 *oobsrc)
 	dst[DOC_LAYOUT_OOB_UNUSED_OFS] = oobsrc[DOC_LAYOUT_OOB_PAGEINFO_SZ];
 }
 
+static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops *ops)
+{
+	u32 avail = mtd_oobavail(mtd, ops);
+
+	if (ops->mode != MTD_OPS_PLACE_OOB && ops->mode != MTD_OPS_AUTO_OOB &&
+	    ops->mode != MTD_OPS_RAW)
+		return false;
+	if (to % DOC_LAYOUT_PAGE_SIZE || ops->len % DOC_LAYOUT_PAGE_SIZE ||
+	    (ops->ooblen && (ops->ooboffs || ops->ooblen % avail)))
+		return false;
+
+	if (!ops->len)
+		return ops->ooblen == avail;
+
+	return ops->ooblen / avail <= ops->len / DOC_LAYOUT_PAGE_SIZE;
+}
+
 /**
  * doc_backup_oob - Backup OOB into docg3 structure
- * @docg3: the device
+ * @mtd: flash device
  * @to: the page offset in the chip
  * @ops: the OOB size and buffer
  *
@@ -1338,30 +1331,18 @@ static void doc_fill_autooob(u8 *dst, u8 *oobsrc)
  *
  * The only reliable way would be for userland to call doc_write_oob() with both
  * the page data _and_ the OOB area.
- *
- * Returns 0 if success, -EINVAL if ops content invalid
  */
-static int doc_backup_oob(struct docg3 *docg3, loff_t to,
-			  struct mtd_oob_ops *ops)
+static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 {
-	int ooblen = ops->ooblen, autoecc;
-
-	if (ooblen != DOC_LAYOUT_OOB_SIZE)
-		return -EINVAL;
-	autoecc = doc_guess_autoecc(ops);
-	if (autoecc < 0)
-		return autoecc;
+	struct docg3 *docg3 = mtd->priv;
 
 	docg3->oob_write_ofs = to;
-	docg3->oob_autoecc = autoecc;
-	if (ops->mode == MTD_OPS_AUTO_OOB) {
+	docg3->oob_autoecc = ops->mode != MTD_OPS_RAW;
+	if (ops->mode == MTD_OPS_AUTO_OOB)
 		doc_fill_autooob(docg3->oob_write_buf, ops->oobbuf);
-		ops->oobretlen = 8;
-	} else {
+	else
 		memcpy(docg3->oob_write_buf, ops->oobbuf, DOC_LAYOUT_OOB_SIZE);
-		ops->oobretlen = DOC_LAYOUT_OOB_SIZE;
-	}
-	return 0;
+	ops->oobretlen = ops->ooblen;
 }
 
 /**
@@ -1372,12 +1353,12 @@ static int doc_backup_oob(struct docg3 *docg3, loff_t to,
  * @ops: the mtd oob structure
  *
  * Either write OOB data into a temporary buffer, for the subsequent write
- * page. The provided OOB should be 16 bytes long. If a data buffer is provided
- * as well, issue the page write.
+ * page. An OOB-only write supplies one page in the selected mode. If a data
+ * buffer is provided as well, issue the page write.
  * Or provide data without OOB, and then a all zeroed OOB will be used (ECC will
  * still be filled in if asked for).
  *
- * Returns 0 is successful, EINVAL if length is not 14 bytes
+ * Returns 0 on success or a negative error code.
  */
 static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 			 struct mtd_oob_ops *ops)
@@ -1386,52 +1367,24 @@ static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 	int ret, autoecc, oobdelta;
 	u8 *oobbuf = ops->oobbuf;
 	u8 *buf = ops->datbuf;
-	size_t len, ooblen;
+	size_t len = ops->len, ooblen = ops->ooblen;
 	u8 oob[DOC_LAYOUT_OOB_SIZE];
 
-	if (buf)
-		len = ops->len;
-	else
-		len = 0;
-	if (oobbuf)
-		ooblen = ops->ooblen;
-	else
-		ooblen = 0;
-
-	if (oobbuf && ops->mode == MTD_OPS_PLACE_OOB)
-		oobbuf += ops->ooboffs;
-
 	doc_dbg("doc_write_oob(from=%lld, mode=%d, data=(%p:%zu), oob=(%p:%zu))\n",
 		ofs, ops->mode, buf, len, oobbuf, ooblen);
-	switch (ops->mode) {
-	case MTD_OPS_PLACE_OOB:
-	case MTD_OPS_RAW:
-		oobdelta = mtd->oobsize;
-		break;
-	case MTD_OPS_AUTO_OOB:
-		oobdelta = mtd->oobavail;
-		break;
-	default:
-		return -EINVAL;
-	}
-	if ((len % DOC_LAYOUT_PAGE_SIZE) || (ooblen % oobdelta) ||
-	    (ofs % DOC_LAYOUT_PAGE_SIZE))
-		return -EINVAL;
-	if (len && ooblen &&
-	    (len / DOC_LAYOUT_PAGE_SIZE) != (ooblen / oobdelta))
+	if (!doc_oob_write_valid(mtd, ofs, ops))
 		return -EINVAL;
 
 	ops->oobretlen = 0;
 	ops->retlen = 0;
 	ret = 0;
-	if (len == 0 && ooblen == 0)
-		return -EINVAL;
-	if (len == 0 && ooblen > 0)
-		return doc_backup_oob(docg3, ofs, ops);
+	if (!len) {
+		doc_backup_oob(mtd, ofs, ops);
+		return 0;
+	}
 
-	autoecc = doc_guess_autoecc(ops);
-	if (autoecc < 0)
-		return autoecc;
+	oobdelta = mtd_oobavail(mtd, ops);
+	autoecc = ops->mode != MTD_OPS_RAW;
 
 	mutex_lock(&docg3->cascade->lock);
 	while (!ret && len > 0) {

-- 
2.53.0

