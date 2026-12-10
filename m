Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904316;
	b=EvrkNm26lN39pS3P9V7LxKb+91VkbVdvFOgEFo+o58HqKXJqMXo/LeDaODo0X/QjGC0z
	 eUWiPQ9En4S4J+9S6gO8ceFkbOz5AZHuXUjIWHohhgEmRkhLqsgNb+bRQmShdefDAtJNW
	 KfLKTuXyqPnfmzDwTRh78nBBRhqF2OFPrUsSFILD5z7eW+xTOOOvxcwQ5IJVIyxTUILT/
	 2IAV9D13iG94JJpKVUwH5GrV1cYkWqgQbn2Fe7hqU/rITSFL+4XYj7lMQLSEQ5C/H507/
	 1f2O9qKOG62kYYdZkWkKv9aVPZRJUipfYmkU6Gi+vhMiBq019rF+aLybSU2I2tipl9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mw591Mhu4Na5+RQwxW81s2O5bXDXhGSfxem/UbXuY/I=;
	b=avF1NsRaZAYpnb6bfapNFUoPqU4o2jVn7cDJLSKf9Ot30vkm1FkSgmURBh9PFAIM+AKB
	 rWvnpS/wh+R5g7jWOHM8xJMmegVtLmPesJXJrbOKfG0nL5TcMuE0uG3N4uyF4fH9Z+zKb
	 9zP5PdihcRnc5bC62ORw4wtJZOkzk5eQD9LdhqaOdfVtCYz1+2wtSLduHQm0zhP2f0ICO
	 9f9OBXqv3x2i+ucZOfYkrsIhQgAycJboMumZ+OOT26w2EyeegoCzt7fS9OIecEnTLpoKg
	 7P/VUTD4n1GR8aJQ8hQad7qe5yv3FYk5Ehjsdsjnv/w2n9RT2gQ3FO8PQeJBVckyNtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9zJldyd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BD9606A325;
	Thu, 10 Dec 2026 12:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9zJldyd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BEC1F0092B;
	Thu, 10 Dec 2026 12:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904316;
	bh=mw591Mhu4Na5+RQwxW81s2O5bXDXhGSfxem/UbXuY/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X9zJldydO1dkZZajhXLz0Jzt1VdNJhRLxYLUbXjJzI5/DMAMnDtYNlkqrJicwjPsN
	 N+gGDxfR1L/CLOVvC32Z377BGBtOTinEN6ZtRn9w2+A17TBJtb06vfdmEmRaVhjSJ4
	 XdabmSDaoNK663rAY5jjJf2h54RSQ3vUNCGsL1MVQVi+srAEKFhbCtgwvXyakcfhkb
	 Wp33bblFGp9N2zNtIqNO2gcqKO17oHICseOXastROj1oOWn7SHBKR7RBppnJrCTviV
	 GjwGc/7R38HY5pRGZ+IloqNtVRl7llHoiXoP+6GdygY4a4i86Jey343VPUI1kfrklm
	 WyMl9F5jIkcbA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Bastian Hecht <hechtb@googlemail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 08/10] mtd: rawnand: sh_flctl: Fix DMA unmap on mapping and prep errors
Date: Thu, 10 Dec 2026 12:03:32 +0000
Message-ID: <20261210120417.2190495-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210120417.2190495-1-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In flctl_dma_fifo0_transfer(), a dma_map_single() failure falls into
the else branch, releases the DMA channels, and jumps to out where
dma_unmap_single() is called on DMA_MAPPING_ERROR.  Likewise, a
dmaengine_prep_slave_single() failure releases the DMA channels before
dma_unmap_single() uses dma_dev.

Return early without unmapping on dma_mapping_error(), and unmap the
buffer before calling flctl_release_dma() when descriptor preparation
fails.

Fixes: 83738d87e3a0 ("mtd: sh_flctl: Add DMA capabilty")
Closes: https://sashiko.dev/#/bug/linux-4343bc24-eaed-4c6c-933c-ae63803fc8a5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/sh_flctl.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/raw/sh_flctl.c b/drivers/mtd/nand/raw/sh_flctl.c
index 9e209ae8c25c..4abfcac3b3c5 100644
--- a/drivers/mtd/nand/raw/sh_flctl.c
+++ b/drivers/mtd/nand/raw/sh_flctl.c
@@ -397,10 +397,15 @@ static int flctl_dma_fifo0_transfer(struct sh_flctl *flctl, unsigned long *buf,
 
 	dma_dev = dmaengine_get_dma_device(chan);
 	dma_addr = dma_map_single(dma_dev, buf, len, dir);
+	if (dma_mapping_error(dma_dev, dma_addr)) {
+		flctl_release_dma(flctl);
+		dev_warn(&flctl->pdev->dev,
+			 "DMA mapping failed, falling back to PIO\n");
+		return -EIO;
+	}
 
-	if (!dma_mapping_error(dma_dev, dma_addr))
-		desc = dmaengine_prep_slave_single(chan, dma_addr, len,
-			tr_dir, DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
+	desc = dmaengine_prep_slave_single(chan, dma_addr, len, tr_dir,
+					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 
 	if (desc) {
 		reinit_completion(&flctl->dma_complete);
@@ -422,11 +427,11 @@ static int flctl_dma_fifo0_transfer(struct sh_flctl *flctl, unsigned long *buf,
 		dma_async_issue_pending(chan);
 	} else {
 		/* DMA failed, fall back to PIO */
+		dma_unmap_single(dma_dev, dma_addr, len, dir);
 		flctl_release_dma(flctl);
 		dev_warn(&flctl->pdev->dev,
 			 "DMA failed, falling back to PIO\n");
-		ret = -EIO;
-		goto out;
+		return -EIO;
 	}
 
 	time_left =
-- 
2.56.1.987.g2ec0ab4260-goog

