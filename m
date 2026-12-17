Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517388;
	b=S4IwwTZLeELE0u2zqq3kgEpIRPI2jDOqznXbGg+hHkSls+ilUswf+fm3i4GdrLtaoyXz
	 rMjw4Lq2ZHaXMVNWx+BmkoP4Sjg5GANmKS85NDUZZNNfjD6U+kcQwouWd5kq9VvQEuc4Z
	 fNy61ceWa+OZ2gXAP7mN0TTosTfAgRnnnMuhHMzZ8GcgkaLaVepUIpneoVEhGovIijQkl
	 ZvMRo1guOVdOQ039DhLZSFatK7I+9FbkkiqB4Ih1nS1/IOCwaNYoexUQ9yBOTbJRYji6W
	 vjyYHD3koWbbXRZNWKjsEUF3LVb6SHguImPh44GsvytQFVM5BxtLOqNWJ3/b8FTVUcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0IJ3EoVvy0JA9SbkJ3zCloHk0FheWwcGs5zZjdxiJME=;
	b=wAdLh6XzlXYr+CW0+06WmUqyIa637eXtjyZAMWDzbExWFeWpyLGAGdegTbZQZqjzZ7dV
	 6BAwHkhriNgXqCAcl549K2nG3/h3neTpd+G22QcGIpOZfmZh0QOuyWnzX1Tv5brkNePMN
	 vpvl1IkUxLIuyQ/g93TgbK5y+PWaSe2l7fHTXr9hHMi2QmWvHsMB0Nc2BJL7hjpeFm8at
	 U2bTWKiGAx2sx/e/L4KjW/fNl8o8zDEQRfh5Y8vz0rdopUW/mvYOFB9+m5WNcM+HLxS7S
	 ssgV+NqCqyfJi7gzu8GoWoyWwvyumIFYJJ7MNDht+xcojWNSmfOQFHEY1Bp7TWG7/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqq4CQEb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C330E606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqq4CQEb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0DEF1F01568;
	Thu, 17 Dec 2026 14:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517388;
	bh=0IJ3EoVvy0JA9SbkJ3zCloHk0FheWwcGs5zZjdxiJME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cqq4CQEbBiB6blVcgBY23O/+8KpWmp1vkMa9GH0PGJ5Ot+Is/gY/HdFlWK7rrck34
	 vZA/nHkUbipn8y7LcIucmbxN0n2wfdfdnC0yNp0vdVzmGqFtTE+WnQ9UN+krs9H0AP
	 WgvTaS7syyKA08YqClMGZxgVDsVP6TU6uXguUbKg8vzd9CdFx/+tbJV9JvYcagQBXT
	 Mip9MrXx5hk+E5tsy7SAhZ0a7MqxfX9LP/ltJVixJ3tOkhFymkqSgnCtQ7GlGiylMD
	 4whExe0DNBD6cGP/GxEce3WBa+61LF79Ch3n+zliYZUH/b68Zr4TA8w1fejkmlJrfQ
	 t2Wa3ZoZpv61Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Novak <artem122novak@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] mmc: bcm2835: restore scatterlist after DMA setup failure
Date: Thu, 17 Dec 2026 09:23:06 -0500
Message-ID: <20261217142255.2920074-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217142255.2920074-1-sashal@kernel.org>
References: <2026121658-statutory-seventy-a4a6@gregkh>
 <20261217142255.2920074-1-sashal@kernel.org>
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

