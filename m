Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419889;
	b=HzT5X7zjF92/naQQy0SpYwLl0sbYuACAjKaHdju3KOCojexB4ETRNYf8YXPQ8BjWJjT4
	 2XllDcEf9kZs3ovksrTOCdiH1pdAK2dzjfYrnus7x1qqnHjVUwX8NzT3hBlwbZG7JGb9M
	 c93az6DH5mvA9n64rSsOCNVAZDduiApiUCfKdensStbKkETDGKRPlHNFvW24ewV6BvbuK
	 2QbfWe/dvd9QAX+KbSbAS3RPwBIx7f7kQARPYt5rUQcdkev4IwlloZT3cmNRvgOFlixW6
	 gU1Rh7aTx5TGu1L9fCx5XJEraqycJJbue539sRpiBmE4/vSJ+hkHmnn5YgM3ldEryvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419889;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tlaT68hAiuBHrylTDQjDkYUk4zXMHZQ4AkSEKLIm8Hk=;
	b=gSlJyfcj86A8ID9CHlgMAstDKV6nTbr4qvB75K0r/tq7s+zUJeLtlHF9L4+a5Uh/a4Bm
	 4SgZSTw08dhOZO7x2Y4nMilg0R4xjAOFZSLlluoc3n91HGYqH+MdOq/Bk8zCfTRB3W1bb
	 RoLM43c2mYuHUHxtmYWHoZvyhOvDUrIKADV4EhUvY33F6hAkrLHLfA6D71DexhNg6bNJA
	 KdDE0JVxfE7+Ew8XXj1YyIyvdCpcUsQYJsa7M/NU89pzGCAr3KdgRsuHmNXeyMqgawwLH
	 s7WEviaTxOBsL/ks4gFmjpMszcFbgzGUxKrLRuaP5rKWpRDTCiBsyIQBuMaGPBrA2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kMuVA0K9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D45606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kMuVA0K9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DED511F01568;
	Wed, 16 Dec 2026 11:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797419888;
	bh=tlaT68hAiuBHrylTDQjDkYUk4zXMHZQ4AkSEKLIm8Hk=;
	h=Subject:To:Cc:From:Date;
	b=kMuVA0K9Oo0l+7cb2SAzX0jIAhs24UYSAiQLji5Nf4gu2029pL51EojcoNj6+OUDb
	 h2w0I0cGuj1KV2br68mb6g91VUd6TpDQ+tKtmWskYZOPIQk5vTkHRAVQjM8idzQmV0
	 nYE7guyla00tKJKUTiFsBkxAQQboxa0I8upyLYIE=
Subject: FAILED: patch "[PATCH] mmc: bcm2835: restore scatterlist after DMA setup failure" failed to apply to 6.6-stable tree
To: artem122novak@gmail.com,ulfh@kernel.org,wahrenst@gmx.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:36:59 +0100
Message-ID: <2026121659-whinny-evict-0e8a@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 428260df6b8740cfbcbd83c6279109c996366d08
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121659-whinny-evict-0e8a@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 428260df6b8740cfbcbd83c6279109c996366d08 Mon Sep 17 00:00:00 2001
From: Artem Novak <artem122novak@gmail.com>
Date: Sun, 22 Nov 2026 01:58:14 -0600
Subject: [PATCH] mmc: bcm2835: restore scatterlist after DMA setup failure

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

diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
index efd1903c3ccd..49a975e984df 100644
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
 

