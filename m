Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902663;
	b=Hie9zwOCHryeSAgUJs9QoHxNMGXxwRpMQqEqxs3QckO39d368MHdXPeE17+izw4IPoS8
	 yXMTJw+aPoF7/8oZHYGgiMxpHWF6Ag10o5jWvmQHlR9wzQVUFNrcXnS/RThGjb2MH1cXl
	 tXYvqe3ugP0NTXYqSv3jMJh9nizQzlq80ChTlYHFZCATNjjR5A3wyxIGYHOzhxAh+75lb
	 fB0tjox81WmXAZ7Zz0+IjQ+69IEwLKYP8vgu0JVSqtOO+pdksdFSoY4iCVb4g2ipXFwav
	 wSDRt6FbGjJhDyl9SJC5vs2c4Xb+sZbqA5jTcqaJ9Yqp/PAfJcqEgAuwnQUWgskWJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902663;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=WofhM2RvYFc50SWDUsGHYvQz/LDwhRuVI1otjU5tVlE=;
	b=4mrFwJKxBFcIYNCyKTjjYg3XWqrtXkqvLCCKFGZSDZ5GcapZ7V4GxZkk2Azbx7JdK2qr
	 RwCq9bq0SML+148WttM+0RBhiRuYJ/uiivLBxjUqb277lW2sAp6iH8DQ3uaWoMmnENLDD
	 KknHBgFU1r+ZXn+jVRYqjJcIyVIvnXLRup8gdZLvvf/7k55nXFVYpqYOdRPCalixZcG7s
	 b2oiCbtrQRcO9QAz++1RTUp4Z4n11cwXP6ztKfxgzb81xuuLQy+LBrVKwvwJTiNIhkyDk
	 iZmIsRQ0djd4ZJrQVA65AOjv8Az0NvUJxhME15hG1aImk67n3YXOpws9gpDFwmcqgbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v7h0bBvx;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA0F606A338
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA0F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v7h0bBvx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1C71F1A1A12
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:37:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DFED4604ED;
	Thu, 10 Dec 2026 11:37:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E075F11ED2758;
	Thu, 10 Dec 2026 12:37:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902660; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WofhM2RvYFc50SWDUsGHYvQz/LDwhRuVI1otjU5tVlE=;
	b=v7h0bBvxFOIEZV/BS3C80W5PpNve2KUlhZfBmRrx3g0AJ5h5NIvJhnDlivGyoRSLmFpAug
	evLIdTWo8peD5QxK6ubmrBnfVZRoDk0KDFll3cVveAWRFnPwynNOA9RjQ6ppT4XKr6aOhQ
	zekiXH/qoLxyhR47hmcksYoEW5ncuyAkrOkTE+iBK5ZseruKCSzhB3TOnrYS18Ok/oR+01
	AhfnlOPxfU8dNlIyPH/9BiicB5TZgr0RgNGaZN5jZTuJiIHr9fGs6aCGW6X1Uze8rTM1tR
	3oYpmrcW28m0snChmzx5AkhbGjTSEmd9xXAeU1wq5h6d0pkYu6bjyVXMNOeN7A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 12:37:23 +0100
Subject: [PATCH v4 3/4] mtd: rawnand: cadence: Size the bounce buffer
 correctly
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
Message-Id: <20261210-perso-upstreaming-rawnand-fixes-v4-3-242fb5974d29@bootlin.com>
References: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
In-Reply-To: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

A 16kiB default is pretty big. Many devices feature 2 or 4kiB pages,
which would be wasting several kiB or RAM for no good reason.

Even though 16kiB is big, Sahiko complained that this buffer is only
resized after the BBT scan, which might be problematic if a chip had
pages bigger than 16kiB. As of today, I know no device like that, but
keeping this situation is not future proof.

Since this buffer is first used during the identification phase (few
hundred bytes needed), we can use 2kiB as a pretty safe default, which
would also cover all the usual small chips. Resizing this buffer is
therefore only needed for pages > 2kiB (or OOB > 64B) and should happen
before BBT scran.

Fixes: ec4ba01e894d ("mtd: rawnand: Add new Cadence NAND driver to MTD subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index 346d4775f6ef..49c500118819 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -2973,8 +2973,17 @@ static int cadence_nand_attach_chip(struct nand_chip *chip)
 	chip->ecc.read_oob_raw = cadence_nand_read_oob_raw;
 	chip->ecc.write_oob_raw = cadence_nand_write_oob_raw;
 
-	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size)
+	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size) {
+		u8 *buf;
+
+		buf = krealloc(cdns_ctrl->buf, mtd->writesize + mtd->oobsize,
+			       GFP_KERNEL);
+		if (!buf)
+			return -ENOMEM;
+
+		cdns_ctrl->buf = buf;
 		cdns_ctrl->buf_size = mtd->writesize + mtd->oobsize;
+	}
 
 	/* Is 32-bit DMA supported? */
 	ret = dma_set_mask(cdns_ctrl->dev, DMA_BIT_MASK(32));
@@ -3139,7 +3148,12 @@ static int cadence_nand_init(struct cdns_nand_ctrl *cdns_ctrl)
 	if (!cdns_ctrl->cdma_desc)
 		return -ENOMEM;
 
-	cdns_ctrl->buf_size = SZ_16K;
+	/*
+	 * Allocate a scratch buffer for the identification phase which already
+	 * covers the typical case of a 2kiB pages chip. This buffer can (only)
+	 * grow when chips with a bigger geometry are attached.
+	 */
+	cdns_ctrl->buf_size = SZ_2K + SZ_64;
 	cdns_ctrl->buf = kmalloc(cdns_ctrl->buf_size, GFP_KERNEL);
 	if (!cdns_ctrl->buf) {
 		ret = -ENOMEM;
@@ -3197,13 +3211,6 @@ static int cadence_nand_init(struct cdns_nand_ctrl *cdns_ctrl)
 		goto unmap_dma_resource;
 	}
 
-	kfree(cdns_ctrl->buf);
-	cdns_ctrl->buf = kzalloc(cdns_ctrl->buf_size, GFP_KERNEL);
-	if (!cdns_ctrl->buf) {
-		ret = -ENOMEM;
-		goto unmap_dma_resource;
-	}
-
 	return 0;
 
 unmap_dma_resource:

-- 
2.56.0

