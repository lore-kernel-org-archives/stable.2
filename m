Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517388;
	b=F8oQ9ZmWi1BXV96cm1mc7VjxRRPCb2BvxOLuHZzRl2AHxEI+TWN85tG9cP5pGoannYTc
	 64KTRkO2z17YUlhN9jBZlChazropeXssrKUSwe9yADKc9e3a2PGL08KmRaOaQuhlc/bMw
	 L68INKIeFEAidXGB+2BHfoMigNUj/nyGmrEzNooRAWR7/H9zZQT2OSOp+qJxMkNaZMhvA
	 RVkmVbW4qQCD6C98FrpGozyCGFRsvuWnlV2fQYNPobqbF7F5KBR8evfpndCKiSdd/7ylN
	 qTaW+esOpKcDxRbF3qUQNfJacy09iJquYBdJMY/ygEqXt/zyNw3ovnydFG/Yl4jqu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LyBW/iddJDrgowNsWvZR/NnPZCjw7DdJVTYRPnSP0X8=;
	b=E4a8hEPQvuiFccyS8FHSpzK0r+vdL9Ae6pSXrNw+47XqRV5JS4gNJhi6Dghv/eimVmo8
	 hjUfYNqjcCY85cFvO61or4jM7oQGoDRqLGyN86RhnWUn4AVpfF3DyZmm9LvlYFlmq4uKY
	 1btnptwstFYYqlNj4pHFtMTDCtwQhbpMZmAjvnFoVN41or6/T5uhCEj46k9rNbCmYDFY8
	 xqLRsOs13h2CjibA2Y13MqiIjHMkrznf4/zTnmaOb0lVEO3Q5Xti8XnWOuxArXDEzgo5S
	 4DAqS+frlWmuHmpy4hKFCPKWFk/s2mWsx/9ieqzxHFrS02WPlP+Wy0b5KtJ3ydyLuug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFh8Tk3R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BA2606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFh8Tk3R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2733E1F01567;
	Thu, 17 Dec 2026 14:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517387;
	bh=LyBW/iddJDrgowNsWvZR/NnPZCjw7DdJVTYRPnSP0X8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nFh8Tk3RtTpzMddM5vpDp/tCFZ37Am3AQdAOhne1cOr6xYVaO+cnnSj5MQGiM5dxk
	 2Pr9S8X5JTaTk3Dce0OLnuwZ6RKQWIfVH4l2gmD6OaLIjRM+Xxuu6OlyYsAbqspDzi
	 AQ7mcFurTkS6SYDoIZpFKraX53SA3/iz5DncBJXvOo9P0kTjpbHAaKcnb4kHrZ1PgS
	 YPR7LUcmnEqEfHl+sMeU/+DLIWi6AlnE6p+DODw+ai4IPYLu72zX0mR0NJX46l6MLw
	 DZH3aT99FiaU4+x3L09bGxcRHIn2XQVYB1Wubff3//fkaKZwyHis3RRUzfKWG77xSz
	 vykdxPQFsorVA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: John Garry <john.g.garry@oracle.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] mmc: bcm2835: DMA mapping improvements
Date: Thu, 17 Dec 2026 09:23:05 -0500
Message-ID: <20261217142255.2920074-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121658-statutory-seventy-a4a6@gregkh>
References: <2026121658-statutory-seventy-a4a6@gregkh>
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

From: John Garry <john.g.garry@oracle.com>

[ Upstream commit 5608386899d9de8030980bce3d05bded28f9bfb8 ]

As pointed out by sashiko bot in [0], recent proposed changes to
dma_max_mapping_size() may affect the driver.

While the issue reported may be a false positive, Robin pointed out some
other DMA-related issues in the driver which are addressed here:
- the DMA max mapping size is irrelevant for the programmed IO mode of
  operation
- we should not call dma_max_mapping_size() on the MMC host platform
  device, but rather the DMA engine device

In addition, it's better to use the device returned from
dmaengine_get_dma_device() for dma_umap_sg() and dma_unmap_sg(), and not
reference the DMA channel device directly.

[0] https://lore.kernel.org/linux-scsi/d82926fe-4557-401d-ae58-4302fef5657c@oracle.com/#t

Signed-off-by: John Garry <john.g.garry@oracle.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Stable-dep-of: 428260df6b87 ("mmc: bcm2835: restore scatterlist after DMA setup failure")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/bcm2835.c | 37 +++++++++++++++++++------------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
index f923447ed2ce2..694acd7f8302a 100644
--- a/drivers/mmc/host/bcm2835.c
+++ b/drivers/mmc/host/bcm2835.c
@@ -186,7 +186,7 @@ struct bcm2835_host {
 	u32			drain_words;
 	struct page		*drain_page;
 	u32			drain_offset;
-	bool			use_dma;
+	struct device		*dma_dev;
 };
 
 static void bcm2835_dumpcmd(struct bcm2835_host *host, struct mmc_command *cmd,
@@ -493,8 +493,7 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 				     &host->dma_cfg_rx :
 				     &host->dma_cfg_tx);
 
-	sg_len = dma_map_sg(dma_chan->device->dev, data->sg, data->sg_len,
-			    dir_data);
+	sg_len = dma_map_sg(host->dma_dev, data->sg, data->sg_len, dir_data);
 	if (!sg_len)
 		return;
 
@@ -502,8 +501,7 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 
 	if (!desc) {
-		dma_unmap_sg(dma_chan->device->dev, data->sg, data->sg_len,
-			     dir_data);
+		dma_unmap_sg(host->dma_dev, data->sg, data->sg_len, dir_data);
 		return;
 	}
 
@@ -1056,7 +1054,7 @@ static void bcm2835_dma_complete_work(struct work_struct *work)
 	data = host->data;
 
 	if (host->dma_chan) {
-		dma_unmap_sg(host->dma_chan->device->dev,
+		dma_unmap_sg(host->dma_dev,
 			     data->sg, data->sg_len,
 			     host->dma_dir);
 
@@ -1200,7 +1198,7 @@ static void bcm2835_request(struct mmc_host *mmc, struct mmc_request *mrq)
 		return;
 	}
 
-	if (host->use_dma && mrq->data && (mrq->data->blocks > PIO_THRESHOLD))
+	if (host->dma_dev && mrq->data && (mrq->data->blocks > PIO_THRESHOLD))
 		bcm2835_prepare_dma(host, mrq->data);
 
 	host->use_sbc = !!mrq->sbc && host->mrq->data &&
@@ -1280,10 +1278,7 @@ static int bcm2835_add_host(struct bcm2835_host *host)
 
 	if (!host->dma_chan_rxtx) {
 		dev_warn(dev, "unable to initialise DMA channel. Falling back to PIO\n");
-		host->use_dma = false;
 	} else {
-		host->use_dma = true;
-
 		host->dma_cfg_tx.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
 		host->dma_cfg_tx.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
 		host->dma_cfg_tx.direction = DMA_MEM_TO_DEV;
@@ -1296,15 +1291,21 @@ static int bcm2835_add_host(struct bcm2835_host *host)
 		host->dma_cfg_rx.src_addr = host->phys_addr + SDDATA;
 		host->dma_cfg_rx.dst_addr = 0;
 
-		if (dmaengine_slave_config(host->dma_chan_rxtx,
-					   &host->dma_cfg_tx) != 0 ||
-		    dmaengine_slave_config(host->dma_chan_rxtx,
-					   &host->dma_cfg_rx) != 0)
-			host->use_dma = false;
+		if (!dmaengine_slave_config(host->dma_chan_rxtx,
+					   &host->dma_cfg_tx) &&
+		    !dmaengine_slave_config(host->dma_chan_rxtx,
+					   &host->dma_cfg_rx)) {
+			host->dma_dev =
+				dmaengine_get_dma_device(host->dma_chan_rxtx);
+		}
 	}
 
 	mmc->max_segs = 128;
-	mmc->max_req_size = min_t(size_t, 524288, dma_max_mapping_size(dev));
+	mmc->max_req_size = 524288;
+	if (host->dma_dev) {
+		mmc->max_req_size = min_t(size_t, mmc->max_req_size,
+				dma_max_mapping_size(host->dma_dev));
+	}
 	mmc->max_seg_size = mmc->max_req_size;
 	mmc->max_blk_size = 1024;
 	mmc->max_blk_count =  65535;
@@ -1335,10 +1336,10 @@ static int bcm2835_add_host(struct bcm2835_host *host)
 	}
 
 	pio_limit_string[0] = '\0';
-	if (host->use_dma && (PIO_THRESHOLD > 0))
+	if (host->dma_dev && (PIO_THRESHOLD > 0))
 		sprintf(pio_limit_string, " (>%d)", PIO_THRESHOLD);
 	dev_info(dev, "loaded - DMA %s%s\n",
-		 host->use_dma ? "enabled" : "disabled", pio_limit_string);
+		 host->dma_dev ? "enabled" : "disabled", pio_limit_string);
 
 	return 0;
 }
-- 
2.53.0

