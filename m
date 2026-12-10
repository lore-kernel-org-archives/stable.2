Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933299;
	b=dNI//iAbbgLaiBS7hMaiWhuooWKHpJMrRq8XjgTG2mXdbNt2PYXZjQdODRS5tG9xtyCU
	 EBXb6FMuI7BqgHAZ0dsMCeWalXbnqOFOIajCVzN4kPoHKrfvhbHM+lJH5wNNM5EiOZSiR
	 EXSMjRkexDWzDnVcYKyEUepniPHAofMqwTQRpPCrwf1VzcrSEYGqWO0kwCstNSexFYg1s
	 w7aLd/42lIvvfN9I/QnUFoX+Uc0zuAV9zb3x1mXuKFBc5IIegHMSaX3VzY7+M8AIqvu9v
	 Qevzzp8juPfo3qgclhkbCKIP3m2AgIdAmy5ug+zUS7So+0z/W7w1yrmoqbpWp+MzQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JtgPtEUP4X3/m3yixFLbLqkYpKU6ZYvg1Xx25FpMWHc=;
	b=0Ak0e9HIZIkEOx3/rm6E386n9955MlMCSI5Mc/HhLGHGQAPa/uLY9id8ONOAoyN83Y6q
	 hrdcoVMir9Y2ZW0Jwmy6vwsh40H4W+hOcZcHx60rWYfm2las5+wCzvRGyNLb1kTNtxx6U
	 rFijP8uSNFsmM51HkYioG+L0/xxxTVMdNhGLr3Dvvjtaopq7ckeNmzAHLrXlJ86l07xC6
	 9BZ0rlE1sAIjv15EviP0Hu/QrLDAwR21Mt5n1KJor56cz34ijWOBtX5sQl5ltyImZo0Ib
	 2DHDncZSEG6u/Q9gD8qcXjsNrBtLwj+GWL296waInNaZliB968zIN1WL3NTXKrsRCpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GL5i48Ej;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E51606A31D;
	Thu, 10 Dec 2026 20:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GL5i48Ej
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE0B1F0092B;
	Thu, 10 Dec 2026 20:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933299;
	bh=JtgPtEUP4X3/m3yixFLbLqkYpKU6ZYvg1Xx25FpMWHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GL5i48Ej49Pwqx2idn5JrEgiKfs6wzueS0xkLuYhQVyhahT3BBgokkJezyfkcP9yq
	 ux5XZgo4sp9ukR+BEBlvcRL0WIdNqw9OcP+aNr2MI0dkQPz0/hr0cujbw+C/iPM9GI
	 eyWKZ+rHhcqzifa5s1YjKV+vbotmm1gQECexRT/8t8r8XCp4oS4E24Ih1pH1rItAJg
	 +VomX/+bOXV/m6Fao5TSFy4COP3/MdBuG57Rnv5jEvwS1xl7UkKZnAhH4VltCo7cgZ
	 6fc0Ox3bgZkch8qo/TOO+3ibbmb8rrd/4Dq0/yOzPlBN6c71bpUtUd8Sp0+hThpIGQ
	 Qz5eClGI4XuRA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-amlogic@lists.infradead.org,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 06/11] dmaengine: amlogic: Destroy free_wq after devres DMA device unregistration
Date: Thu, 10 Dec 2026 20:06:08 +0000
Message-ID: <20261210200719.3541000-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200719.3541000-1-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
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

aml_dma_probe() registers the DMA device with
dmaenginem_async_device_register(), so dma_async_device_unregister() is
deferred until devres release after aml_dma_remove() returns.  However,
aml_dma_remove() destroys aml_dma->free_wq directly, causing
aml_dma_free_desc() to queue work onto a destroyed workqueue when
channels and descriptors are released during devres teardown, and early
error returns in aml_dma_probe() also leak aml_dma->free_wq.

Allocate aml_dma->free_wq with devm_alloc_ordered_workqueue() so it is
destroyed on probe failure and after dmaenginem_async_device_register()
unwinds on removal.

Fixes: b84b5197e344 ("dmaengine: amlogic: Add general DMA driver for A9")
Closes: https://sashiko.dev/#/bug/linux-c216084a-f89a-48d5-bdea-584522d1bdda
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/dma/amlogic-dma.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dma/amlogic-dma.c b/drivers/dma/amlogic-dma.c
index 684121d13fca..791bd82743d3 100644
--- a/drivers/dma/amlogic-dma.c
+++ b/drivers/dma/amlogic-dma.c
@@ -620,7 +620,7 @@ static int aml_dma_probe(struct platform_device *pdev)
 	if (!aml_dma)
 		return -ENOMEM;
 
-	aml_dma->free_wq = alloc_ordered_workqueue("aml_dma_free", 0);
+	aml_dma->free_wq = devm_alloc_ordered_workqueue(&pdev->dev, "aml_dma_free", 0);
 	if (!aml_dma->free_wq)
 		return -ENOMEM;
 
@@ -712,7 +712,6 @@ static void aml_dma_remove(struct platform_device *pdev)
 		if (aml_chan)
 			tasklet_kill(&aml_chan->vchan.task);
 	}
-	destroy_workqueue(aml_dma->free_wq);
 }
 
 static const struct of_device_id aml_dma_ids[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

