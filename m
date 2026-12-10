Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902661;
	b=iAHX2eC9bAuhUFzB9VHw0tPMpVRvJa2GSwqJFHO3njEvqT5mEi1vRx6mucdGObduvW3a
	 GU1s2iiqnYCrFukntY2RFVddaGOsdbViYddiMmEVC0TQjfiCy8UAcdOxxFYj9qFaTYLGe
	 bG+vPHdcJFc8ItjihQwYti1OxH/7rsG3yMQueaqCvfgFC6H7XPVysf2o5oe+eGTIE7hCz
	 UOrbzrLyZPVkPSjZ3kLLrcqMaQeIXa6fyHxFhozd5bFq0o2ui3uPFOeiw6zF+ALo9USUU
	 XjHrQ7Y7/Z9WSSeuW5GCfhbNYbqiYTHt7aljI6/iZ6NdX2esimqX/ofb5dYadWH1bFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902661;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=oa3ULANzDjG169+BeHh2caaFXpprWS74Lw/lWQ9hmjU=;
	b=ucc0CJIV7uOGBqq/rCIbQDvkTeqoqoUzlICWDQwIso7JZGL5CohSmJ1oEhenXSwoADnu
	 TXdzkVemcsJwYieLL8JoAqpJydSXT0o2hkesTLhUqy9BYKknUDCsC+Pe8i1ZmOGnKol6q
	 b9P2HLSDToOsTVRJcOQn3XBIleln8nFQwHXg0zqeVdLsGiUu4cxFH9RZZUzLbuHCqXmZ0
	 kdT37CADnUBGsC5rXbp1wKbKG2Rbe0nZVQSu0UsmbOGyveHx//O8bq1wQd0fZl9ZcLNPr
	 N+LiPj/LlQWeaFRsJjmGMKKKIbkK1oN+lpN3CZHOUxfzsOOgt+NoEUz9d2dv0aEPa+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="tKm/AGEx";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0114D606A33A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0114D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tKm/AGEx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AA7CAC08CBB;
	Thu, 10 Dec 2026 11:37:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 35109604ED;
	Thu, 10 Dec 2026 11:37:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3B2F011ED2702;
	Thu, 10 Dec 2026 12:37:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902658; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=oa3ULANzDjG169+BeHh2caaFXpprWS74Lw/lWQ9hmjU=;
	b=tKm/AGEx5NjvFN87vePCDXNAawhHvBrkCk1MAsbvyqRyPbO8HinHrSFqxUHyEDENVqyWjZ
	stTYM4UnOxk2yMJ15ZWWQ16rkixnYIU0eI7ZRl9nDfSUvytVI2eu4qeH1IIcMXlGsHzgeS
	efZHqd73MhyE7gr7nca7K+sWqjElGinrKHoWojUEIlFE3mNmCRxOdAQJWMOY7lOU2wogqH
	F6D9r09KTf2fgzny1eW0qgaumLQmBDzm+QWfKep6ojNAaEHHX61BHyDWwgpPEUs3/vjX0s
	kiAZfSiiAeRtjqlzXbvyPtBVfgUQCaLdrrr1oGfg0p6WEZjWJBpmlEEasaikfA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 12:37:21 +0100
Subject: [PATCH v4 1/4] mtd: rawnand: cadence: Fix DMA device dereference
 when DMA is disabled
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
Message-Id: <20261210-perso-upstreaming-rawnand-fixes-v4-1-242fb5974d29@bootlin.com>
References: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
In-Reply-To: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

Move the DMA resource mapping into the has_dma branch and only unmap the
resource when a DMA channel was actually acquired.

Fixes: 5c56bf214af8 ("mtd: rawnand: cadence: fix DMA device NULL pointer dereference")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/all/202603252339.fQzI6oc8-lkp@intel.com/
Reported-by: Dan Carpenter <error27@gmail.com>
Closes: https://lore.kernel.org/all/202609010758.3N8tYZdG-lkp@intel.com/
Cc: stable@vger.kernel.org
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index a22520ee81e4..6828fced8291 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -3168,17 +3168,17 @@ static int cadence_nand_init(struct cdns_nand_ctrl *cdns_ctrl)
 					    "%d: Failed to get a DMA channel\n", ret);
 			goto disable_irq;
 		}
-	}
 
-	dma_dev = dmaengine_get_dma_device(cdns_ctrl->dmac);
-	cdns_ctrl->io.iova_dma = dma_map_resource(dma_dev, cdns_ctrl->io.dma,
-						  cdns_ctrl->io.size,
-						  DMA_BIDIRECTIONAL, 0);
+		dma_dev = dmaengine_get_dma_device(cdns_ctrl->dmac);
+		cdns_ctrl->io.iova_dma = dma_map_resource(dma_dev, cdns_ctrl->io.dma,
+							  cdns_ctrl->io.size,
+							  DMA_BIDIRECTIONAL, 0);
 
-	ret = dma_mapping_error(dma_dev, cdns_ctrl->io.iova_dma);
-	if (ret) {
-		dev_err(cdns_ctrl->dev, "Failed to map I/O resource to DMA\n");
-		goto dma_release_chnl;
+		ret = dma_mapping_error(dma_dev, cdns_ctrl->io.iova_dma);
+		if (ret) {
+			dev_err(cdns_ctrl->dev, "Failed to map I/O resource to DMA\n");
+			goto dma_release_chnl;
+		}
 	}
 
 	nand_controller_init(&cdns_ctrl->controller);
@@ -3204,8 +3204,9 @@ static int cadence_nand_init(struct cdns_nand_ctrl *cdns_ctrl)
 	return 0;
 
 unmap_dma_resource:
-	dma_unmap_resource(dma_dev, cdns_ctrl->io.iova_dma,
-			   cdns_ctrl->io.size, DMA_BIDIRECTIONAL, 0);
+	if (cdns_ctrl->dmac)
+		dma_unmap_resource(dma_dev, cdns_ctrl->io.iova_dma,
+				   cdns_ctrl->io.size, DMA_BIDIRECTIONAL, 0);
 
 dma_release_chnl:
 	if (cdns_ctrl->dmac)

-- 
2.56.0

