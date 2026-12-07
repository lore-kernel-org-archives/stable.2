Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650849;
	b=ML9FMZ13rzMtimYfx53aJyHNLTBEpS+46bpQLhAJ4WIQ/Zw6G7k3VwXupqeC2qykxLYv
	 Vn2cnhNeuKSNw8eOIFXt3ol8pu+9HTZ5H0BOaGHap1nFfJUm1HLVbkicLLWhO8I1b45kG
	 +iAhxGRLd1LOtN+gWHHLd8Q9a6LbuWlIgsOABS1suTv6gpCu1scDOS/03WKm0SojQ207Q
	 wWWb5WwAEzXQ5h05CLkRqdz/YSCWoKCImuqaXJxoQPOZdCIwPb6ku6pE2Vs71zg89haVS
	 WVpspkxjFYWmVNVFNaHU9S7fwA43AksIgjCTVxDy/1pL3pifUQsqqsq2/oSzaKDo4/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JHQElI0Fc0i1IHlzJ+zAn4sRyiRHDfitd5jFDd6Pcug=;
	b=K5FlXFjWPZ1rw5Tb3p0zuuPYY2+S9RfPYc/JYk2o1vAgjeQ0Z18kwlaJ9/6s3Bx73ybf
	 wUaIrndoIHlFBgg7vtPyCLYR5H7k60RtT4t16CuP4vvo40ajOuRRMSfwbUZ0rKjThcpLJ
	 mvYNUR6J+AgZGGZL/85w/YG598HMMTy0VuUlrEtJ12v9ESUdYhvu5O5MUGBME2coyAhgg
	 2kT65/9mhJ0clzrgh37ro8bosYipHAFe0ryVtiu8MMHpFr6zAQxh2SrFfqaCKWucHkpF4
	 6r5xaSIP0rP4SX1wE5GXkFFUqnGHwwpvGHo8Vr+bjeXneeoeJoWhWJrygG4eAqGPlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuWznAv7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AB6606A68F;
	Mon,  7 Dec 2026 13:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuWznAv7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE0AF1F00A07;
	Mon,  7 Dec 2026 13:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650849;
	bh=JHQElI0Fc0i1IHlzJ+zAn4sRyiRHDfitd5jFDd6Pcug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WuWznAv7d3Om2MEQJs4ky3/C343ur2nuzVzDjOzlYq+5xryTJ0zGUIuifkwMEBxIn
	 osiXKZiQJoW6yPgFwLi7rLhPDdd+raB4iTnMi+FkT5UFaZLGh7/1aYTIBuUwieV5Vt
	 njviAcF4EFE3N6tzUIFIJnvnLUTknonMxWa+dlkyWHLSHozAubAjNX3CAo49PdqnJa
	 oU3gYt5jmMsAZfu4ajaQPZ85XZo9cgc17cCCcDrEQMkJzTKo4VKZnjfXBvHTkjdsY+
	 yqi/g1omQcD1bsaEgW8v5hpGrqrfvF99OHr2U1pUFgJ2JNg+y6tZEBgc46itTcOpJ4
	 Ds2l2W0RRWalg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Bastian Hecht <hechtb@googlemail.com>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] mtd: rawnand: sh_flctl: Fix DMA unmap on mapping and prep errors
Date: Mon,  7 Dec 2026 13:39:01 +0000
Message-ID: <20261207133948.3527519-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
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
2.56.1.915.g69d5ec7298-goog

