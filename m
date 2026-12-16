Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415134;
	b=q4StzAeZHQD8rNxystdXq6tx+DSlsV9SoDV7Bsr3hN0Dk+nw6gwz2Xam9MQqZvRX2UwG
	 3TWuhi/PvJSw0gNiFTTkOVaJRNDw43PkISBakRZCCtoYLRS+1t6tSnX2NAZCfJhQ8iaww
	 Pn7XCC6FA/8H+x3f1jOAlmEficSASFHbnUs4CZ8RE4Nym/6cZE7X0wDDVPj1S7EaxnpwV
	 GpGKDWe3hUG7uFAbPMtpODJ4twGKqPWZKmb/YlWR7WXCe4TcdLmpDNaIt9p5RbmDUwtzW
	 9LXQjySMS7GNjC0uZckKg34aaYuLCnT6+XLGvDTuL7SmmaK1WP8V6uATTvl/XEtJFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415134;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7hb1rB15u7jkZNjdtuuBN+WvBJ8jwagn/VjCC2dqXco=;
	b=HKDDkA/p2iTMxfQNAvQj13tkSP/cLqDfyfV5mVyK5+fZEqogvWg0bNc0ODj6jvhi2roO
	 RrzT8EhhLOoSeHI4u1r/vUd37s/64xGr9c8zCstzkhSgGscIIfGcNCHUU7MD/NSfEZojq
	 x6/H7pBzavDW40KLSzNMIrDBebv1UgA17PExgLAwl/jFYyhWwcanEzI85gHIJmiw5fi3b
	 r/no63mzUEmLk/xIc1PUkjnWy+0Rrl/IrNSAmy+v7ywrPYipbz8z6pkpKF1OhksM4BnL0
	 pz5QxWs2iT1LSrf4nEbpudaOoBZV6QQviBdAr2rmR6PSVAmYl5YMrMijaQifVA1gH9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XRWoavPP;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9497606A332
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9497606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XRWoavPP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 716701A1AE0;
	Wed, 16 Dec 2026 09:58:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3ECDD60887;
	Wed, 16 Dec 2026 09:58:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C248E103C1EE0;
	Wed, 16 Dec 2026 10:58:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415131; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7hb1rB15u7jkZNjdtuuBN+WvBJ8jwagn/VjCC2dqXco=;
	b=XRWoavPPeMGEEUS1miSUTddwOq2fbbxku9pHsPRxEIlGU7feJcdyvblAp0YYSYSVf/lq4Q
	+gmp+ZgE3ezSVExT+dKlQLYnhimgguSuLXW292KLK4v5CgL2Llg8VPgOgXTmoCou83P9hG
	MylRBlYvHF6gzrVDIbzOD7aGng6LI4Ud37Eh2i3gpSmIUuMWi4WkdvtL4S+cFCl7vP33PE
	XLc+vL1Dj2PFBo5nhDsIarcdow/mvAcEEF01Da5qI/A1M5M2+neyB9Gu/ZpLPYxA1lR+3v
	MN+qy4qtdcQtAuQVBnGTBf+3XBJYg73diYXpk5be7Sa1YpFzjkrpKKD9LAZPrA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 10:58:27 +0100
Subject: [PATCH v5 2/5] mtd: rawnand: cadence: Only copy the delivered OOB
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
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-2-bf3743f7ce32@bootlin.com>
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

