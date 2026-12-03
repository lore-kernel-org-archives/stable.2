Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286505;
	b=0amVJR2yw0H0XCv9TwmpYn/NNDWRDtLr095YuoiQ+YvJkDUiuhpANBAYPHqQAaxPFPaK
	 smnVvuOc+EEJ/J8yC5DTMmCWZh/eGoUaRfRtDkZyupaHNjK9yyVV9IUkmhygVBXdcXU5U
	 /1kMXbtqBw1Szvb19/yfRJf9mRzhYkQOLOHW3dW9y9gwyCMYOX03ByfvKwwRJIOmgXb35
	 C7N2rlHbtx0l4LamxRXRFb7m87X0TSpg6XGi7Px0/SIhjxfiVbjAwyxeK5HsxKQAPY/8D
	 AKHgbKothHKQr7qxMb+2yQ2xn+U0xNMqcGs2La2g9XeTlaGT9uP7GixrUPXIQwb43qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xaymf2czjWBZCE14P5Zb+0dHtLBsLBa4FgLaIef8XGs=;
	b=pVMq/fowt37VA0+5PgfhiQ84UPjYmioAa/4jNNaKPL6/3vPXabSQQv/prd7O4Onribcz
	 E+1KnWvc9npMHeB19KCqosFOx6NFNLyT/vDv+gP5Gp/OZW0jA4Ciaf1daYLJSabrEa241
	 6KT7JEy8HMY+BC+HMGjN+ftr6nASbO2An3sz7bBRM6PKWrGTXeoHjGb3rohwyg60bmGiy
	 AwhZcyxL70H9tPgPw5iYfi6Yp5obTxfpxi+ZL3xJPm2czjfcXY68PK3K6TgxGaVBv/lNU
	 C+Oc2xe3oF/mqEYzaxkOOw/P8B+SKxmVmNsOcgGwCj2czJZVjnoEJ03BpxfxBBrUCbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXzAjXvH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB72606A687;
	Thu,  3 Dec 2026 08:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXzAjXvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB261F0089A;
	Thu,  3 Dec 2026 08:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286505;
	bh=Xaymf2czjWBZCE14P5Zb+0dHtLBsLBa4FgLaIef8XGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dXzAjXvH4mobyheADCLYrZgLWBuE9VieqLDwI1yLWYZk1zZvptcZo1yWxCuofZ7pV
	 MMBWhsmp8/p/ADYAj6HAT6nfsV0Xg5F8XaxNY5ZEzObr5lCBmGVYOaEVURv76dtJ00
	 ootpevmqlBzjD+E5Qnil2MTVHRGs4IoZYQlOjl/zTHgDBy2RnOVH1AEcSszebngeB8
	 fy3fxEcFXKp72WPagXJ+JJ4N9QADLo/cr16FAvlxeQooymL7mItQA3oZcnLOk1iSYY
	 qYgKtyJbGB7h+UAnJbFb/uqpuVRqRSn4hDx/lsyBgLMquxMt7nvCiyjm5zL5UdjV6c
	 iz6uZzB9sdD+Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Pan Chuang <panchuang@vivo.com>,
	Rob Rice <rob.rice@broadcom.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 05/10] mailbox: bcm-pdc: Unregister mailbox controller before destroying DMA pools
Date: Thu,  3 Dec 2026 08:28:05 +0000
Message-ID: <810804021e4a901bab23d7c724a3c020630566d9.1796286447.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286447.git.lee@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pdc_mb_init() registers the mailbox controller with
devm_mbox_controller_register(), whereas pdc_remove() manually destroys
pdcs->rx_buf_pool and pdcs->ring_pool.  Because devres teardown runs
after pdc_remove() returns, mbox_controller_unregister() invokes
pdc_shutdown() and pdc_ring_free() on already-destroyed DMA pools, and
concurrent sends in pdc_rx_list_init() can allocate from the destroyed
rx_buf_pool.

Register the mailbox controller with mbox_controller_register() and
explicitly call mbox_controller_unregister() in pdc_remove() after
disabling the hardware and before destroying the DMA pools.

Fixes: 6267ee6afae0 ("mailbox: bcm-pdc: Use device-managed registration API")
Closes: https://sashiko.dev/#/bug/linux-8e397ec0-b0b5-4a26-b226-828f8b4bad77
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Pan Chuang <panchuang@vivo.com>
Cc: Rob Rice <rob.rice@broadcom.com>
Cc: Thierry Reding <treding@nvidia.com>

 drivers/mailbox/bcm-pdc-mailbox.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mailbox/bcm-pdc-mailbox.c b/drivers/mailbox/bcm-pdc-mailbox.c
index 6fcc4002ad4f..159c2ab17a9d 100644
--- a/drivers/mailbox/bcm-pdc-mailbox.c
+++ b/drivers/mailbox/bcm-pdc-mailbox.c
@@ -1450,7 +1450,7 @@ static int pdc_mb_init(struct pdc_state *pdcs)
 		mbc->chans[chan_index].con_priv = pdcs;
 
 	/* Register mailbox controller */
-	err = devm_mbox_controller_register(dev, mbc);
+	err = mbox_controller_register(mbc);
 	if (err) {
 		dev_crit(dev,
 			 "Failed to register PDC mailbox controller. Error %d.",
@@ -1609,6 +1609,8 @@ static void pdc_remove(struct platform_device *pdev)
 
 	pdc_hw_disable(pdcs);
 
+	mbox_controller_unregister(&pdcs->mbc);
+
 	dma_pool_destroy(pdcs->rx_buf_pool);
 	dma_pool_destroy(pdcs->ring_pool);
 }
-- 
2.56.1.911.g883d8bcb20-goog

