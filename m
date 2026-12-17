Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518120;
	b=4az3YaBBW/K/2CCIiB4M2D7oXGpb/YNHX8VtahXDcyC9rrpE6mvNPDJ6NesFoebb0Tqy
	 yrlVuALVldBQNy59+TM63vOxyeMSlRkrtbXTXXi1wcQQnuAT+6qUYZ10XzC3wXO64fe3D
	 eID2GA/sft+ViFbCSjRwYjDCHOeOekK/yASLp8iIToTi9aSmHTyTQxH2iqFGuLiF+JVW7
	 XwfjtVzVPmK7nEGKi/nOwGN9Sqr1g5YJXe+ffJh8i2zyPP2ves1ziRPblCaN7aXGDByGh
	 Y7SVuUef3XSAMkDxLaZDXnSmTO/hBZ8JX7CstuBBE8oRk856DkP6H9nyJYejBKCpDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oqwwvmHs2MFIogfVxJwnvAHK4n5UiU7TttLVtedDZfo=;
	b=uMBMBcCfP5noQvxZW5X+miuq4YHR8B5RgLUD7bh6ypxUdI3GAabD0CZhikKI5PcoR5pB
	 1xfgU2GAeSjCY66MPU6Mbkw7VZmA7F/or0RtB/Ea/ZW6RrUM36xAH2OOjrc+2e2+WEyoY
	 Fe/OZu5YRetrLIeJjGEESVh1pXgI4BWyeb3ScxZQMA3/yX4GV9vefkqTkjnzpJ+du0Xo4
	 VjMCrmbH8mPqZWegFBnyjlBeyL3sbdehWGoK/33w9I+BSyAxi0UqKmY5OG0X5HSI4k/8z
	 iTMhQu/jT5ar1fqfz1qctqY+sqf5UNwf5W3ALHtz1Uhtq/43A+UslMmxC3WFo7UAXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am7YsCkr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6D5606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am7YsCkr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A471F01564;
	Thu, 17 Dec 2026 14:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518120;
	bh=oqwwvmHs2MFIogfVxJwnvAHK4n5UiU7TttLVtedDZfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Am7YsCkr1wHkwRwKXfSi3qQWIikNW59rNSQsmnvZtTpU1DxyRautAxf7OmGkf2HWM
	 aQ1HbZABo8xKD9cLXvegpWp8qGCqIUFv79wQUW2FqX+yeKGd/bsjw6GH6y2alOHVV7
	 J67ElywVechLClWND/njeOvdLCpy7c4M4lmZB3CGCCPE2iXEgOyMlCFBgU0HksrpNI
	 cko0L8tBTe/XUY+OxuDfN4+9pHN/syCKIxzgyTPFCRHREIYhPAN3zXAej+wnuowfZq
	 tp/ydfNsSUVbWjsyeGGlSKLD1Cff0nMAzzMG0TfEbbXt1gm14N5kpUxp1E54VIn6Nz
	 F6SpLmoO4/+Fw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Novak <artem122novak@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] mmc: bcm2835: restore scatterlist after DMA setup failure
Date: Thu, 17 Dec 2026 09:35:18 -0500
Message-ID: <20261217143455.2930745-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217143455.2930745-1-sashal@kernel.org>
References: <2026121659-irate-retract-b962@gregkh>
 <20261217143455.2930745-1-sashal@kernel.org>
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

From: Artem Novak <artem122novak@gmail.com>

[ Upstream commit 428260df6b8740cfbcbd83c6279109c996366d08 ]

The DMA preparation path shortens the final scatterlist entry
to reserve space for FIFO drain words.

If DMA mapping or descriptor preparation fails, the request
falls back to PIO, but the shortened scatterlist entry is left
unchanged. As a result, the PIO transfer may omit part of the
data, potentially causing corrupted or incomplete I/O.

Restore the entry's original length and clear drain_words
before returning to the fallback path.

This issue was found while investigating a kernel panic on
my Raspberry Pi server.

Fixes: 660fc733bd74 ("mmc: bcm2835: Add new driver for the sdhost controller.")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Novak <artem122novak@gmail.com>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/bcm2835.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
index 53e11dfdc3c1c..00afe17c70340 100644
--- a/drivers/mmc/host/bcm2835.c
+++ b/drivers/mmc/host/bcm2835.c
@@ -453,6 +453,8 @@ static
 void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 {
 	int sg_len, dir_data, dir_slave;
+	struct scatterlist *trimmed_sg = NULL;
+	unsigned int original_len = 0;
 	struct dma_async_tx_descriptor *desc = NULL;
 	struct dma_chan *dma_chan;
 
@@ -484,6 +486,8 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 		for_each_sg(data->sg, sg, data->sg_len, i) {
 			if (sg_is_last(sg)) {
 				WARN_ON(sg->length < len);
+				trimmed_sg = sg;
+				original_len = sg->length;
 				sg->length -= len;
 				host->drain_page = sg_page(sg);
 				host->drain_offset = sg->offset + sg->length;
@@ -499,14 +503,21 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 				     &host->dma_cfg_tx);
 
 	sg_len = dma_map_sg(host->dma_dev, data->sg, data->sg_len, dir_data);
-	if (!sg_len)
+	if (!sg_len) {
+		if (trimmed_sg)
+			trimmed_sg->length = original_len;
+		host->drain_words = 0;
 		return;
+	}
 
 	desc = dmaengine_prep_slave_sg(dma_chan, data->sg, sg_len, dir_slave,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 
 	if (!desc) {
 		dma_unmap_sg(host->dma_dev, data->sg, data->sg_len, dir_data);
+		if (trimmed_sg)
+			trimmed_sg->length = original_len;
+		host->drain_words = 0;
 		return;
 	}
 
-- 
2.53.0

