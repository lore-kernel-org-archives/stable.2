Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902662;
	b=KOd4Q1gPkIORGSzDZGyzbYvJX+oalCXZP9PhyAeB0cGS0q6kibGscIT3gsd+bpAgsYIQ
	 xiV8ZLL+UURmAG79MbJ8l3BCeuOk3yH0Dyl0VnTcj+PtJIC+rutbzHq4Rm4xoi1raBxIC
	 vZiONzA5J0bWXQQRT1bVICnUxxzvbZOsTKuC2F4Eb+Onz/YeFavpyulSSB1pkkVsDQWF2
	 lVYsIA2pgqZFoTEqYFpnSBEEt0iKRy8AfpfMmi2uI+uBoUYjFK7ioswAFerRl3DLUdk9F
	 gfYBuOPaS0EkEKzLs0DBjoR8DN9LrZs+Z4SKWwIXz97119i+a5kSTYPAuXVvTtHXNxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902662;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7hb1rB15u7jkZNjdtuuBN+WvBJ8jwagn/VjCC2dqXco=;
	b=WOR9JKrBfov6oRKCW6TFVvqoHv07sv8VRLlMWkZ5uN9ju3hfPHBJrYQhLXgICJahg1q1
	 L490hYSM9ifgjEg0+4MPT3NumZGK5xRIVyzu6mVgtzsxw+t6pUo26oCkRsTQsWJyG56YV
	 pWp0t+OAqH40hiK4t/ZALY9MbsWoawo2VX86ZB9VrO3q62GqTLbVq5VHkgaHlb//uspo3
	 Q7skhprZKUSOxNIK8k/p7mvEiH5Eoz6b0cNPnkI1AUtz86lLywsXRH/iIKswONwuRKaJN
	 qo4FWvvyuiQ95uN1IWxeIOpQhV+D5swsxG7XvWRdeglmfez1MERQgBZgou44moJYg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xk7bYgAn;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45ED606A33B;
	Thu, 10 Dec 2026 11:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D45ED606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xk7bYgAn
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7BA9F1A1A16;
	Thu, 10 Dec 2026 11:37:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 49A39604ED;
	Thu, 10 Dec 2026 11:37:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 729C211ED1B60;
	Thu, 10 Dec 2026 12:37:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902659; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7hb1rB15u7jkZNjdtuuBN+WvBJ8jwagn/VjCC2dqXco=;
	b=Xk7bYgAnmCra0jurOifE26BRp4Oda+s0rS2FP3ugKI4NElJjPDYfKAc7kPjaOQ3PVMWL1i
	hjadI4k/kQPeoFifmV9HDYlxLnhJl0wmr8+rjzW6N8Dgz+I+9Ar3se2gIEyK/XW5py4bpF
	rabx3uhAhhodpogDAMyVTujpaSGOi4TulWGE6kMNjQ65c6J/W3ATq91JzaDbE2HHLwQcGe
	3R/mR+P+xOm1HSgyN2B81rF54gxmD5GBNNzKjQGRw7LtQ/lgxzqkltLCBPZAz1cQNMgdzO
	Qwcf88clPiWC022QhhHZ54jwPQC3HuaCXj6uyURLa9gcr7/LE4SBt871EMvZfg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 12:37:22 +0100
Subject: [PATCH v4 2/4] mtd: rawnand: cadence: Only copy the delivered OOB
 bytes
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
Message-Id: <20261210-perso-upstreaming-rawnand-fixes-v4-2-242fb5974d29@bootlin.com>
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

In the bounce read path, the controller transfers writesize +
avail_oob_size bytes into the scratch buffer, but the driver then
copies mtd->oobsize bytes into oob_poi. The bytes past the transferred
data were never written by the controller. Only copy avail_oob_size
bytes out of the bounce buffer.

Make sure the unwritten bytes remain 0xFF which is the default value for
non programmed bytes, which applies for both path (bounce buffer or not).

Fixes: ec4ba01e894d ("mtd: rawnand: Add new Cadence NAND driver to MTD subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index 6828fced8291..346d4775f6ef 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -1713,11 +1713,14 @@ static int cadence_nand_read_page(struct nand_chip *chip,
 
 		memcpy(buf, cdns_ctrl->buf, mtd->writesize);
 		if (oob_required)
-			memcpy(chip->oob_poi,
-			       cdns_ctrl->buf + mtd->writesize,
-			       mtd->oobsize);
+			memcpy(chip->oob_poi, cdns_ctrl->buf + mtd->writesize,
+			       cdns_chip->avail_oob_size);
 	}
 
+	if (oob_required)
+		memset(chip->oob_poi + cdns_chip->avail_oob_size, 0xFF,
+		       mtd->oobsize - cdns_chip->avail_oob_size);
+
 	switch (status) {
 	case STAT_ECC_UNCORR:
 		mtd->ecc_stats.failed++;

-- 
2.56.0

