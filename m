Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541048;
	b=Tyv+DNYezx6s6cUkrURL3hu4pDYZysdu8uSskjW/H0s38RnAD2YWaaNSP3AZtkWKAbLC
	 3nnOASPZvRnHxDkcnb6U79O3gMNcfgRu5fU8cS0aBOMdPzIZ0BhC8WZpZGjyCIMZsdbQ5
	 4JZTteB7cFC4vnq/mpSG6NDEmyk6bfUQpN+WPGGSTuymdYatv5x1PoG5uBhRUJXAN9397
	 DBVHOPPjg1R9daXP5g87PABqaEQw0Pm8mFfd8G9l+IA2/2YDxmuxWFgppIi8hvWYuzQ31
	 JMEXpan1C21pO1NUahtvvZ4Sm7Rlzu8snqmhGcMN0jdZtUJjQi/Rfjl6g2jxIOIUF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DzYCK0e6DQ6lofgpYs1k7qFDreSzd/lNbpWNeFSvRMA=;
	b=yP+C1TISyepWzCjnCv+KWnP4meAG2w9j3ZiyhbQhcNgUzi7Mxu0Tw9IXXYUS3fnBf1HT
	 QuxDVAujwqbZKHitCbuId0/7JGo59KvxjWJ3iJvIe6MZKJQNp1Kd/DrZFFvCSjjbFRqUL
	 C6RiEqLqFhSCXJH12wDDtHbHwchryDDZkPyvcEnuYgD/n7N60Q9INZTdlNWzHf7SQnblV
	 hQ3E1GQ87NNvmnrQmT8CWp0BVmFkkKcHrUhnDahsXgLVhYudjrabCabfD6Zync2eKQSfv
	 8Q1oDt314VfmO4vQXMmdl+/GvH2WLcJWvuPjLc1qd21J3lcS9vcmEK8idUvIEDe12kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGOPNqS9;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDC1606A680
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 07:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EDC1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGOPNqS9
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ad1db7e31so2196791eaf.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 23:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541046; x=1797145846; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzYCK0e6DQ6lofgpYs1k7qFDreSzd/lNbpWNeFSvRMA=;
        b=BGOPNqS9DbHV5/nknX+K2+pkU8mk4mzIk5mEI4OlEJHaEEHgV2xBOMqEQqGFkeYAYC
         EbIvWyeNQhbOKzpmPsdHl/IqNu7+CIUnXRizYJ1I5sEB740mgkytCqkYGvh88KWJLSGt
         pCpi3RKlJlrpuR8vBEf8YLUVnv2a5eAdT/Yb8hHNNTrFslwo8BDfxaqk0Zl+qwbHL64T
         dPdElCR5KofZ4wVMM1alSFj2+8xeLmSIzd1a4S5bfYJefIiumMafhbqWh96J/4hjNVLX
         OHh/j3FR52eCGydIPncpwoA6zQ8DIrekgPC+RaiB76xTJC8BYVJn9DsjmWcXGeesi2b/
         wNKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541046; x=1797145846;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DzYCK0e6DQ6lofgpYs1k7qFDreSzd/lNbpWNeFSvRMA=;
        b=Pd+a2nAyD2AppBGASA0agppX5111BHoYFEfcM1FNWee2SHQZg9Mh/msqTN+Z0LORE0
         g6pE3ujJNmWl2bZGe2UrrCLUgrRdqxNcTBhUXPWq2CfcDWzPZUOpDaUmjDZTuXY0JnUP
         p0Qp6wNsTM4BYDIq0Dh7+Q98ejQzpQcny0+V/uGMvqV7c0fNT6BOx3asdeZ13BeguW+1
         7Z1le2eO5EGstiv9OvH3AjXCHzUbDM0fPRjFnTWt9E8JuQGracdRxIDcD4lSNHPcBMY+
         DkJ/AD7H4kcziD4000JwyHZfq0AAW2GU4gp1sxLwwl++23HCzIdxyG5VEzg/+Tm31S+C
         zRYQ==
X-Forwarded-Encrypted: i=1; AL+hErFq6oXCHmzSDOGWZ+k+5kOzrjNNIvQMl016uXyWQ0RCzIu/QephOeQV/g+LmZokp2v+hY40lnQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7fUYfBzmmQvHsi3GuqjhL7ncuf4oQpnNTFnthboOfvCClodqj
	ApAhZG/XS5y+qrs33+i6b01oAV0sGUdxzlfz62dj442GYEJhoPaWIt0T
X-Gm-Gg: AZFdTZfCVAi2+zxXGrhssbN2MrTPjN8zyeKIwq00fQF2Jn34XEwGFpQfPFjnm8cr8F5
	6b7j1amiUdYcu+Db2rNrgEbqDSck5t684N/kmP+Hal4WUDJ97fvtwk+P8h66F4VqyIMIrsEvBaZ
	5C7XHRM9FHg/McVvYAnGcr5UlDn3mfD9xO44U5jlbg/xnFHcHCh2rOBhVvrvQ3tRYoSmThwfU1h
	fPKhXR2rXumUDCsPJDA9/BzOzf75fILJSpzbD9PT76iyjyjwz8X09+VO4M+7LoYVYGFXAOioFZ5
	7UdA75DsDJ9uoVqI7r/pRFLJa2T8quFFnALaV5QuS+Ae57iWtcfmREv2+7+EgBmkUaujv3ldnzf
	SDuFuBbhbEpgqmmJi27VIF3CDricIZcgp7ww5rnUGJ2Zat9potitsKWLQ9t8u9U6qXkSOYLnMPa
	D8B7p7ZDJHGcf5X9HWb9K8PVk8SgX/u3ArcEaY1kldLo3Ft2WoFqWyIH1//b2kdMrfjOn0BIwSN
	5PsQCP0VlqGpnknTZuTLXSq0+U96hVkFs+KGErve/TJxwhLWLCFVVQw1MvRRjLQxnHZOZszVPrx
	La9+a0520ySMOAou97q3RH33a7ouE1VQF0wn39G5mvKoGcMa6TulSx+kYRB1YJgwpQCsfO0/B+Y
	8M/xigXjAXok93io9nYe9WbXGAKMoD/jPxh8SStGkM4FMuDPK14RH4Up54noLwRsDL28q1grn7w
	u6UuZwFJYG3fVAUuV21uwPtjQg6T7R09ISCLyAEUFkqlIopyZCSwyOW2+I6AVXiQicca/XKeOpK
	eE=
X-Received: by 2002:a05:6820:1809:b0:70b:8cd5:8925 with SMTP id 006d021491bc7-71bdf63f75amr7079618eaf.12.1796541046528;
        Sat, 05 Dec 2026 23:10:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:35 -0700
Subject: [PATCH v2 2/5] mtd: docg3: invalidate staged OOB on page write and
 block erase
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
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-2-3b0c523d750c@gmail.com>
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

A data-only write can reuse spare bytes from a page's previous program,
even after its block pair has been erased. The slot also starts out
looking valid for page zero, and a concurrent spare-only write can
replace its contents while the page is being programmed.

Start with an empty slot. Hold the cascade lock while staging or using
the spare bytes and their ECC mode. Retire the slot after a successful
program of the matching page and count only pages actually programmed.

Invalidate the slot when issuing the erase command for its block pair.
A timeout or a failure on one plane does not establish that both blocks
are unchanged. If the reset fails before the command, or the erase never
reaches that pair, keep the staged bytes.

Fixes: fb50b58e488d ("mtd: docg3: add write functions")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 65 ++++++++++++++++++++++++++++-----------------
 1 file changed, 41 insertions(+), 24 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index b72b2eab5a9a..06de6d43fe32 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -1133,13 +1133,15 @@ static int doc_write_erase_wait_status(struct docg3 *docg3)
  * @docg3: the device
  * @block0: the first block to erase (leftmost plane)
  * @block1: the second block to erase (rightmost plane)
+ * @clear_oob: whether the staged spare bytes belong to this block pair
  *
  * Erase both blocks, and return operation status
  *
  * Returns 0 if erase successful, -EIO if erase issue, -ETIMEOUT if chip not
  * ready for too long
  */
-static int doc_erase_block(struct docg3 *docg3, int block0, int block1)
+static int doc_erase_block(struct docg3 *docg3, int block0, int block1,
+			   bool clear_oob)
 {
 	int ret, sector;
 
@@ -1159,6 +1161,8 @@ static int doc_erase_block(struct docg3 *docg3, int block0, int block1)
 	doc_setup_addr_sector(docg3, sector);
 	doc_delay(docg3, 1);
 
+	if (clear_oob)
+		docg3->oob_write_ofs = -1;
 	doc_flash_command(docg3, DOC_CMD_ERASECYCLE2);
 	doc_delay(docg3, 2);
 
@@ -1186,6 +1190,7 @@ static int doc_erase(struct mtd_info *mtd, struct erase_info *info)
 	struct docg3 *docg3 = mtd->priv;
 	uint64_t len;
 	int block0, block1, page, ret = 0, ofs = 0;
+	int staged_block = -1;
 
 	doc_dbg("doc_erase(from=%lld, len=%lld\n", info->addr, info->len);
 
@@ -1194,13 +1199,19 @@ static int doc_erase(struct mtd_info *mtd, struct erase_info *info)
 	if (info->addr + info->len > mtd->size || page || ofs)
 		return -EINVAL;
 
+	mutex_lock(&docg3->cascade->lock);
+	if (docg3->oob_write_ofs >= 0)
+		calc_block_sector(docg3->oob_write_ofs, &staged_block, &block1,
+				  &page, &ofs, docg3->reliable);
 	calc_block_sector(info->addr, &block0, &block1, &page, &ofs,
 			  docg3->reliable);
-	mutex_lock(&docg3->cascade->lock);
 	doc_set_device_id(docg3, docg3->device_id);
 	doc_set_reliable_mode(docg3);
-	for (len = info->len; !ret && len > 0; len -= mtd->erasesize) {
-		ret = doc_erase_block(docg3, block0, block1);
+	for (len = info->len; len > 0; len -= mtd->erasesize) {
+		ret = doc_erase_block(docg3, block0, block1,
+				      block0 == staged_block);
+		if (ret)
+			break;
 		block0 += 2;
 		block1 += 2;
 	}
@@ -1323,25 +1334,23 @@ static bool doc_oob_write_valid(struct mtd_info *mtd, u64 to, struct mtd_oob_ops
  * @to: the page offset in the chip
  * @ops: the OOB size and buffer
  *
- * As the docg3 should write a page with its OOB in one pass, and some userland
- * applications do write_oob() to setup the OOB and then write(), store the OOB
- * into a temporary storage. This is very dangerous, as 2 concurrent
- * applications could store an OOB, and then write their pages (which will
- * result into one having its OOB corrupted).
- *
- * The only reliable way would be for userland to call doc_write_oob() with both
- * the page data _and_ the OOB area.
+ * Some applications supply spare bytes before writing the page data.
+ * Another spare-only write can replace those bytes between the two calls.
+ * Callers that need the data and OOB to stay together can supply both in
+ * one write.
  */
 static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops)
 {
 	struct docg3 *docg3 = mtd->priv;
 
+	mutex_lock(&docg3->cascade->lock);
 	docg3->oob_write_ofs = to;
 	docg3->oob_autoecc = ops->mode != MTD_OPS_RAW;
 	if (ops->mode == MTD_OPS_AUTO_OOB)
 		doc_fill_autooob(docg3->oob_write_buf, ops->oobbuf);
 	else
 		memcpy(docg3->oob_write_buf, ops->oobbuf, DOC_LAYOUT_OOB_SIZE);
+	mutex_unlock(&docg3->cascade->lock);
 	ops->oobretlen = ops->ooblen;
 }
 
@@ -1352,11 +1361,10 @@ static void doc_backup_oob(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *
  *       size
  * @ops: the mtd oob structure
  *
- * Either write OOB data into a temporary buffer, for the subsequent write
- * page. An OOB-only write supplies one page in the selected mode. If a data
- * buffer is provided as well, issue the page write.
- * Or provide data without OOB, and then a all zeroed OOB will be used (ECC will
- * still be filled in if asked for).
+ * An OOB-only write stages one page's spare bytes. Use them only for a
+ * matching write without an OOB buffer. MEMWRITE retains its OOB buffer
+ * in later chunks after the last spare byte; those pages use a zero-filled
+ * spare area and the requested ECC mode.
  *
  * Returns 0 on success or a negative error code.
  */
@@ -1387,15 +1395,23 @@ static int doc_write_oob(struct mtd_info *mtd, loff_t ofs,
 	autoecc = ops->mode != MTD_OPS_RAW;
 
 	mutex_lock(&docg3->cascade->lock);
-	while (!ret && len > 0) {
+	while (len > 0) {
+		int page_autoecc = autoecc;
+
 		memset(oob, 0, sizeof(oob));
-		if (!ops->oobbuf && ofs == docg3->oob_write_ofs)
-			memcpy(oob, docg3->oob_write_buf, DOC_LAYOUT_OOB_SIZE);
-		else if (ooblen > 0 && ops->mode == MTD_OPS_AUTO_OOB)
+		if (!ops->oobbuf && ofs == docg3->oob_write_ofs) {
+			memcpy(oob, docg3->oob_write_buf, sizeof(oob));
+			page_autoecc = docg3->oob_autoecc;
+		} else if (ooblen && ops->mode == MTD_OPS_AUTO_OOB) {
 			doc_fill_autooob(oob, oobbuf);
-		else if (ooblen > 0)
-			memcpy(oob, oobbuf, DOC_LAYOUT_OOB_SIZE);
-		ret = doc_write_page(docg3, ofs, buf, oob, autoecc);
+		} else if (ooblen) {
+			memcpy(oob, oobbuf, sizeof(oob));
+		}
+		ret = doc_write_page(docg3, ofs, buf, oob, page_autoecc);
+		if (ret)
+			break;
+		if (ofs == docg3->oob_write_ofs)
+			docg3->oob_write_ofs = -1;
 
 		ofs += DOC_LAYOUT_PAGE_SIZE;
 		len -= DOC_LAYOUT_PAGE_SIZE;
@@ -1730,6 +1746,7 @@ static int __init doc_set_driver_info(int chip_id, struct mtd_info *mtd)
 	if (docg3->reliable == 2)
 		mtd->erasesize /= 2;
 	mtd->writebufsize = mtd->writesize = DOC_LAYOUT_PAGE_SIZE;
+	docg3->oob_write_ofs = -1;
 	mtd->oobsize = DOC_LAYOUT_OOB_SIZE;
 	mtd->_erase = doc_erase;
 	mtd->_read_oob = doc_read_oob;

-- 
2.53.0

