Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517844;
	b=mpWGDOduHvVWhRJ/Vl/wvJTZIEkkTAPQhWmAKBggX7G2b7APmGHyRNHggZb6TqxwxRKk
	 nkDvKPLpKGRdY0fvy2kKENpYOpPpGplvrj18KxbNEHhSy+UB6bUur0aIU9QxaUzK8DS1O
	 oH90kAQd9ml1CQIRd+/6+e1Gm9NUpG9hl5BS9BTwDTF/trJ4KnjiMRLrq39nA4aerLrcB
	 KM7/8kLO3nlTdZ4a6GmrsodDTMDpF86yX8QiiTUdwYmzzXslKe654UiBDITMcGiLeXTQY
	 THWg/GqhdLX/eOpk4Q1OEIv9aaWkxIwolQ4fA6zTmIsFr3itorLDg1cc1s+95fStYmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0IJ3EoVvy0JA9SbkJ3zCloHk0FheWwcGs5zZjdxiJME=;
	b=aJQg04xCm7Q9ph90l7VLlxu7esDCpAEfPjoloL0kMVxJSKsG2XVv5HeL+YsZnYSOxEg/
	 GC3xSmU5ZFStFv+UvwHiCCjqz2z0+h4OH4rzXaD0cfNIPE6UkdwZnnScTqMbEe6PNhVcQ
	 5E6iXkPQYpc1nJR59usRXoFx7M7CJEqbuyeDWMc5aIcbAEJDVQBN61rYLT43bsW7eVgmO
	 ZBZvx8RU2BZHDQCPlAL/wumFzQLTQsO2MPTtQ7C9EIuCuAlUdEcecC+0hew+AmG/4L4Ff
	 dVfJdmn2Fqrgwu3CMen0xzujQsXdj/Eohxuwi+C5JUvpWjbYzLyC7iDtFar4++u5Oog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfIrQWTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF981606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfIrQWTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DE9C1F01568;
	Thu, 17 Dec 2026 14:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517844;
	bh=0IJ3EoVvy0JA9SbkJ3zCloHk0FheWwcGs5zZjdxiJME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OfIrQWTVtXgVtW0lTIWlucAU0CcgS1PgYHGYDoPRBQOIrYGce5TynqDifGFgatPpn
	 rFgLILuxg1ufMqF68FaydzZxKSfbwDFW3UTU8A3SzVC1dJI3uxmY/SSA+VMx3Wg6ym
	 5qUmI35C4FXbkEs3CdVpMiOca1zQAS5V3WgL+BATF7nToV7YNN9veQD4JHxehaaXBg
	 YTnhjvfM6SBV679Ul1FcRX7auVhVd5ZY9L2a9RGRgdYEnW9DdC+MXvSytpqff7U5zY
	 FqRJ7D4XqLZZ/l8/jtYyXxRYuRf+wrJYMbbhSsQlPQT5kNeIXFycoIrgFHI/rh1/O6
	 GjClNYWH58zkg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Novak <artem122novak@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] mmc: bcm2835: restore scatterlist after DMA setup failure
Date: Thu, 17 Dec 2026 09:30:42 -0500
Message-ID: <20261217143022.2924292-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217143022.2924292-1-sashal@kernel.org>
References: <2026121659-whinny-evict-0e8a@gregkh>
 <20261217143022.2924292-1-sashal@kernel.org>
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
index 694acd7f8302a..88e3b299f0ecc 100644
--- a/drivers/mmc/host/bcm2835.c
+++ b/drivers/mmc/host/bcm2835.c
@@ -448,6 +448,8 @@ static
 void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 {
 	int sg_len, dir_data, dir_slave;
+	struct scatterlist *trimmed_sg = NULL;
+	unsigned int original_len = 0;
 	struct dma_async_tx_descriptor *desc = NULL;
 	struct dma_chan *dma_chan;
 
@@ -479,6 +481,8 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 		for_each_sg(data->sg, sg, data->sg_len, i) {
 			if (sg_is_last(sg)) {
 				WARN_ON(sg->length < len);
+				trimmed_sg = sg;
+				original_len = sg->length;
 				sg->length -= len;
 				host->drain_page = sg_page(sg);
 				host->drain_offset = sg->offset + sg->length;
@@ -494,14 +498,21 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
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

