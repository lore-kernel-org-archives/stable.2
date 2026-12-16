Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415136;
	b=TK1mKLf+hdTB//yR6r5Thv82g4uy1W/TXYiqYwqifcXmy37ECXpTeURNrOkhO5rv7P7a
	 y+cIrycj211J1Ch6wrgP5BgHFZRytzJrPgoU9LBIUBYlXk7AAP9Q/+nm20wLn5887ffvz
	 XN0/VFdyDKIIw3zhxR7JNRnekas9OjpAJfAwZvMBDnZS3bW29cCsN739WEVOTmSalyIVr
	 J+d9yIekdQY7ks0lDAFg9vgW+yCvl7Sxg0QnsXaIjy3cKAytxeZ0DmBcjT4ql3aeMpBBy
	 ewMyJtRzLN0Z+yQryoKyrVNfLAYMdr9gwAlwWAHkpr7HE6oBl1UMXBqW69D9blpe3Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415136;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=WofhM2RvYFc50SWDUsGHYvQz/LDwhRuVI1otjU5tVlE=;
	b=TzJEZtKWYr/g2X3jmLWvLpkuMl0iTT9vf05NkOmi9WY0o7h2jO0COj7bdlDBd2ElydKB
	 +T7V8Gek2tVutMTlY5daWcZrr5acHdVl2fGAcEF80Sxzfon6Cpctn8ZmC1jZXalrK1Mi7
	 A+ndc4DGMc5v28gBCqAKGxDVgWhdAbd/z8Sz6gITtkI3nKu+NjqTVYUg4muOoPa8HqhDK
	 XkHy0y27wKHJSkgqzQ6SWaVUifqrJXCukD44XiAI7iXh1xxBF9maY/reML/4oxa1/S68H
	 esXumVdTfMq+JHH6Ieoyp448q1+j/LwTLVBOZlsd+CzWbnh8Oxa733EhKYxKJ9vwWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cUdDKVs0;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A263606A691;
	Wed, 16 Dec 2026 09:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A263606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cUdDKVs0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5072C4E419E4;
	Wed, 16 Dec 2026 09:58:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2766160887;
	Wed, 16 Dec 2026 09:58:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 84931103C1EAA;
	Wed, 16 Dec 2026 10:58:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415133; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WofhM2RvYFc50SWDUsGHYvQz/LDwhRuVI1otjU5tVlE=;
	b=cUdDKVs0IiMWVJkBXGzBqH7Stvrot463Wtf9CDw8gqFzLLigfdd5PaExU3XrxseNGBwnOC
	cx/ogo3zwO724xrl3BzI4dVvc13CHGzVluJ7oFVkr6sMYa/c95GSz/8hKvyD850Fi0gUak
	5pzJxJKeklT8EqNFAk2tWmq8Zh0ITwtWNMfffadDMy/gsM8K9JoTD+h7VPGAHroqXt0AkE
	9q7laYWPOYG81GTRpB64ZVPKCckF2tMGk7rxokka7bnSZ8JftwKG2njzOw99YD4NdqwdoO
	hR0JsPcY3ds2s3aHiwqvauFNTMg5ckG5G8f2glCzjGrQMMy9csswlpSNzELBNQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 10:58:28 +0100
Subject: [PATCH v5 3/5] mtd: rawnand: cadence: Size the bounce buffer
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
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-3-bf3743f7ce32@bootlin.com>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
In-Reply-To: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lee Jones <lee@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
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

