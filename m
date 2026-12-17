Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517110;
	b=pkyEQgJ2uDANCehN4kKVzqHN9VM7kdz3Y2rQdnDbJ1MKtTMUSX71PIDmjKWNlEF49oqF
	 pmKgzpPepaQCQznM+igNmm3PkYYMf0i7gRrj5mQp5fne05BCQDakzMUZqMtMwo/WEDbVY
	 Bx07qTWmGy+iIgiUvUUKl4rr4Ib8YqFCtOIyjqhB4a/y2GU3x4ik1CFDj4tni2exPsI2F
	 0neLrW7nqXrLf+sswq6E1En2CbW9HXiVx8qKKvH31YJnAMWSD4XYNiHTr+BYOjrnei/US
	 AlN8TFM+4ttfSObQG6Expn/6QADYrjejQdQsMGqLPd8BmdixcsK4fha58rI5l6eVvGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CdV3gCmbD4GHhrlNiKa2doqL//I2pjq7HklMdB62UfQ=;
	b=d9hsmbiG4tk5HEHX7RvNjCCYnm6AxcasQQ10IqF/Dmhh9801Lo3+rR2HdAasyTkmhLSm
	 r1xEsD5aTF0c6UjWFmttE01TE1Gv9Cxr6NMPzq7V8Acdibzd5XvxIAMdxsOpkU5Z1fbdE
	 EOxDbwRjvJHCq3j3jJloyaLYqAeO8OGfBEsLlm5DzI5UEISO9Mbm4/IGUITILzqEXymTM
	 V7vkl2EQp8FQfCm0atPz8t1+Qfumhx+jG+k9YP44/RVFXxNwSBu1I1EVcWgaXKG/AZ7yB
	 fCv7rqaLglesYGxPq149y7/cTejn0yVdk4PMTF3xIaO4kXGL+7IOmQ6RgeeMdVl21pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGhthh11;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283C8606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGhthh11
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5096D1F01564;
	Thu, 17 Dec 2026 14:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517109;
	bh=CdV3gCmbD4GHhrlNiKa2doqL//I2pjq7HklMdB62UfQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JGhthh11GjCzjI0oul2u5rVfuUe4QaM2SsoeAEbT51vbLDDKRvVbr8ZxxGIZH1THb
	 F+nNcb8IjEzVbLT4TZVwjio+zX5xn+tPS9PtceMWrteDhxQGx02KMETgYpv42aIMXl
	 VjBuvTMSS2fDPtkaRBSahV0IpRdDshGLd1dv0h1vz9g3fbKV3SQNPrzOdXzpWjlhJE
	 +QvCDynXUBzmueli2RA7UXB28st/deawQJVMmNFZYFPMz79hv1CqhhwkzdPWyNzx1A
	 HNATGMAl9j4INJ56xJriOgmqs9w5fZOqgd4YTbJvfb31sgYtj0EI3C3VIVS0OtL+MQ
	 CLH2c9KgJwISg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Artem Novak <artem122novak@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] mmc: bcm2835: restore scatterlist after DMA setup failure
Date: Thu, 17 Dec 2026 09:18:27 -0500
Message-ID: <20261217141811.2916154-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217141811.2916154-1-sashal@kernel.org>
References: <2026121658-t-shirt-slouchy-d50f@gregkh>
 <20261217141811.2916154-1-sashal@kernel.org>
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
index c949a3eaae794..972070e5c1d3a 100644
--- a/drivers/mmc/host/bcm2835.c
+++ b/drivers/mmc/host/bcm2835.c
@@ -449,6 +449,8 @@ static
 void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 {
 	int sg_len, dir_data, dir_slave;
+	struct scatterlist *trimmed_sg = NULL;
+	unsigned int original_len = 0;
 	struct dma_async_tx_descriptor *desc = NULL;
 	struct dma_chan *dma_chan;
 
@@ -480,6 +482,8 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 		for_each_sg(data->sg, sg, data->sg_len, i) {
 			if (sg_is_last(sg)) {
 				WARN_ON(sg->length < len);
+				trimmed_sg = sg;
+				original_len = sg->length;
 				sg->length -= len;
 				host->drain_page = sg_page(sg);
 				host->drain_offset = sg->offset + sg->length;
@@ -495,14 +499,21 @@ void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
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

