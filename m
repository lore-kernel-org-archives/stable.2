Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448247;
	b=3JEvYWEsreeTeFuW4XbG0T0T+V9dpatDJacUwCMrHSB/QA6Qqe8UtPW9bsFqGY9TAiPr
	 ojTCcDhLhqMDZ48d9yqoFI4pMnoqPEsr3EhlX043zBZ7suQBPs3UXlJneVQ+TzzcFtDhX
	 jfMR8LiTvmqNvbuZG3ILxVXZEDBR8ptY/mNp8Xa2+cnfLq7ztl5+69fztIDUIbW5m6Gdv
	 RVt61tEwYEdQNNUimQM5ODcvKOJqBh1sUNa3dSjtPaF7fcqyoN4+flJYVh2QMIRvIlxQG
	 Zb9PAwM4f/XvTjXUGeq5W1DEnV0hSH+pukWq2M1utnZzsbsewRDqUHLfa7njiwctRVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=95hodPrHLOPeJkF6XUPWqeztrBBIYEGCjkTa+mkNRrI=;
	b=mh1eUkhfOy+Bf2FuBx/wsecwTJTQSdQ0K2FgqGvKLUoUi9MypQmZmuXpI07vgdSkyarc
	 kFTmq/cU+u5BRfHs9BRojzCH8geD2SeaLl/E5ut+zY5Gfn0/PmPTZOPPQ7KWmuSdjPpT4
	 hddhMnkQ2bAY1fV2W0aoFmhyFV/gupQhrhg9X5zYctXXUDim+cXSNu34Fx3RdsBfSBhlq
	 0QCyVzQuTPP5IX4P5TJqwdkNEC9HJQJy0X2XMuZgsMCDUSPqeOctJd90/LRxPpjG7KNoc
	 KKzrc6ItXEsGzOQmEVDt6I2c1yHusQ0mL/yT+YWhgiu5nfMsuHvpWy4niPI4fjO6cNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSwGoeAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67E6606A322;
	Wed, 16 Dec 2026 19:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSwGoeAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 346011F00936;
	Wed, 16 Dec 2026 19:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448247;
	bh=95hodPrHLOPeJkF6XUPWqeztrBBIYEGCjkTa+mkNRrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gSwGoeAN4eLPYf9OLrOTNKQouJ9dNwBdT4+8UilCWQ986L7ih6EenFxvcvSZBwwzd
	 CFbKw2bHdgzqfnQKGR8bumUGWHS0Yvgq2GiTnQ4ffBQeaWEtopfaA6kbEadS6pEA7l
	 jsaQ9Bm/vtJbUqq5dqa8932POBe9mb64jUqF8op2U6O+89+fcFlfnWh92WXGsXhEaS
	 zT0NIlioYa8fwXSWxEoA2/Hcg2nE0WfTdY4EhbkT0dXWo/Nvy4Kdzz9IMfpalHIwyg
	 YntudaDXT3VjEARQpQoSoiPZCRtvj2F20e5k//PGNRrciw0e+rBcwezFDfjbbLnPU6
	 HJqIE7C5a0vTg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-amlogic@lists.infradead.org,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 4/8] dmaengine: amlogic: Allocate free_wq with devm to fix probe leak and remove order
Date: Wed, 16 Dec 2026 19:09:07 +0000
Message-ID: <20261216191002.2963792-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216191002.2963792-1-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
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

aml_dma_probe() allocates aml_dma->free_wq with
alloc_ordered_workqueue() and frees it only in aml_dma_remove().  Every
error return in aml_dma_probe() after allocating free_wq therefore leaks
the workqueue, and on device removal aml_dma_remove() destroys free_wq
before devres frees the IRQ requested via devm_request_irq() and
unregisters the DMA device, allowing an in-flight IRQ or vchan tasklet
to queue aml_dma_free_desc() onto a destroyed workqueue.

Switch to devm_alloc_ordered_workqueue() and drop the explicit
destroy_workqueue() call from aml_dma_remove() so devres LIFO teardown
unregisters the DMA device and frees the IRQ before destroying free_wq,
and cleans up free_wq on probe errors.

Fixes: b84b5197e344 ("dmaengine: amlogic: Add general DMA driver for A9")
Closes: https://sashiko.dev/#/bug/linux-40905249-7176-4810-ad2a-09c510ff3201
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Correct commit message description of devres teardown order (no code change)
 - Fold Reviewed-by from Frank Li

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - No changes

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
2.98.0.rc1.278.g4ba0cf19fe-goog

