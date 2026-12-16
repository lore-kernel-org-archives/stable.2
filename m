Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398764;
	b=3aUntH9mSflvE/nf89NJtdexPbpzvSzZFoTwEudnSw5Vvz/dcSaa7xh0wcrJC3qNulvm
	 1Ao6bF63Kgcd4psOIyS7cC5pf+cT7sr2RykaCaHRy89qZf4EWeYNesFdqwW2UahZc6eQu
	 kvAHC015uq/JluXjXFjWiPk0QSXuohk+gr2VjpgSKLT0oZD3rfP1jfSfetvZSboUvTddC
	 WbR8bUnB2gbOmCkrzHA2ZabOpownQ7mu8VHJ7Aeagk+crbgXgPxZjDFdlF6nsyCVmbh9R
	 wXU5G1eRMLfdQxZlqvt23XJgEMR8vebSGu3SjcxOBZAsyrYtKPjCwRwYg4F85yQi3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=isvFHPtKJR+mmfxNO3EQOxYyPK3uddCicWDyud6/uQk=;
	b=nLzpIxPquHlIhCR55w32Di+rAHeDlk0tfIg5L5dNSY5lQy/AMJis4vw76iGuNWt1MyXD
	 +gEzIuuIrrPNnhDnf+Aro6XCD99Bh9DxFzZy/R+dpWFuR+Ak0SPcaqweiobDEJ0L9QqXy
	 Mr68HD3Y9S3HhD01SLpnmm4itQaHpG7PTXXhjhVVZSwzmv9SMF3tRljZ6pNb8yh2KKiYg
	 eETWjPuo7YBbncPsBBjGTnIe2JwdbSIwYgUqBodgeawcIXjtxga8C6XWQIzixtw0Gkj2o
	 Nxmq/ssZ8mPvT0dMR7uRaA/l43kroINeWP3h9oMxpODdzFNR+sVtxQRw+tzZGhEWTKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxGd5MJ7;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6016E60A2619
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6016E60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxGd5MJ7
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-48e94879f02so594205fac.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398762; x=1798003562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=isvFHPtKJR+mmfxNO3EQOxYyPK3uddCicWDyud6/uQk=;
        b=CxGd5MJ7pwx0hj2CtramDJvGFyxxtvxjx7ZgrZPBQBtcIw9iA1ZWn0HJZEQdLgWxzL
         liy20W6AXgf5Hu0Lj4/QDcvRqM+KcUnEsLLnx3oUyI8WkuAx4ZhxXah30nJYD3awMGBa
         jkZRYKUtm0s0rZ1aS2dLxeI0QhNLHAR+POXBUR1/4YcmmpobVnYLozNKMCUq+1w+yOIg
         /jKYFwYqdKrisxR6z5iI7LLNcVBWvmUfkKsb7MAhROHjtWAH8L24e/nowGSlD1B6clNa
         wkwiRknloOGAfFv26zbU23CuiTBtmnJ4MCfvKGOusNdbtXeeCc8lRO/x4FmP40JWEI45
         frIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398762; x=1798003562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=isvFHPtKJR+mmfxNO3EQOxYyPK3uddCicWDyud6/uQk=;
        b=LIlfJV+fIZo8QGSZ4pIgaFIE+7UdE4JCeVxch16EGetMVwYCttn3mHNQzcPosm4PQB
         6SZb94qKdX3AEEBBl0ABx5WMkxltNclWaUUObsYg72MrEqeEs3rqJ+vbzECC1fRAAEL2
         xGlMAP2cssQbpQW1DlHwQ7b25BTe3YlDcb+5A465b1auOSstVYPjiiRjCeC5cOpUq2Ar
         BvcfGLXTPzJ9bQCMxg6F0dVrwCS7W85TVNaOTikrYSUAhBkspcVkPZnwxnwleQ8ztmDd
         1ys+qXU5LN668sKsHsYxNsOSBEe7py/hHBWGsC0iI1zZNyTJRu+cdb9RusAnupc6Y1YY
         1sig==
X-Forwarded-Encrypted: i=1; AL+hErFCv69mXnsI5zFecLyaqH8b5mCsIbHRvbHC7W9YZ1yFAnGMUH12pztX5hSXUyf7ceevr8L0KbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrbpTASyoMlrruLC1aaxt+Bn/iqCxDbgDypxSODgkfNTDjF/to
	naj63j7kisGvyl+A+dkBbBmBOyS6SaxJ5BK8ykwrCG57pdb+1g6uJ2vf
X-Gm-Gg: AZFdTZd+6gYeMhRRc7mxU+pRopueyJC/67ZMZbKDs4G6+/CdIfOZyBQ36rln34UNSOP
	tfLxnlyGSaqszSHeH2Cvf8zd6bYvVxSHy3iXM3UqCYr37ZPizuVCSHb5FMzuygaLXZTpFr5+eOX
	BIu9qVMLk7aAfwvt8FltGbpOaake53yKdkUSXOKxOQuZSrnPKHT/BEksppKR0XLbBwRmwmaN/3r
	BUB8DccEgfJyrWzYYe69UC2s1bhNg/YsjAciSoxU+KKAcVL4XywOEObKgkz5uVSYjM8laOIN4f/
	f46Bspwq3xsN9sg0EXW6f66FMcAwm31VFxps8KfJBdj8z6ltPC1C20/9bl0O3xdr1osFDOuo+i5
	vDphCyPQ3bii9b7ozKt8gNsL4fIulKRpZkQOZgqfaWWJY6MYD7rNBQ7yKOEqco5DaHdsjFjHCO0
	rMGLfF4O5LIo3TbWj5PlQ+WQG5UZm8e2J3e36aDzWS/5KFqvBdg1RZjcwX/MFHnmrppcUQ2aqyW
	Df95q3ufCzi+qY4XI99ycL2R4z3rBtRIExyAxuRjoHLsGNyCrf8xrsv6VWp3GNIyvih+gYVAhOp
	tzGu/bUJ2brua6JE1XABE0G5pfGieDYWZQghCIopZMUVGh4XAUYW1e7FE7DPU/4fNZh++kMJ8Op
	eC4dPKO2wwHEzhoofw+OMwN69Qkz7GVYgePNVO6Wk6lYHzVSbrMqIVcMd4V7OQTFRrxF/xuYcb7
	loL9ZjiR5I5AWUvh/MHbqNJK4ZxUTX0c3Lvo1S8y7CGn3JPEVzbVTwvzDuz5Uf1ykOo9430VaLz
	Zln
X-Received: by 2002:a05:6820:99b:b0:71e:458:1915 with SMTP id 006d021491bc7-71ff46c3d7emr981974eaf.49.1797398762359;
        Tue, 15 Dec 2026 21:26:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:59 -0700
Subject: [PATCH v10 7/9] dmaengine: dw-axi-dmac: serialize interrupt status
 with channel reuse
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-7-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

The interrupt handler reads and acknowledges channel status before taking
the channel lock. Termination can finish and a new transfer can start
before the handler takes that lock. The saved completion or error status
then applies to the new descriptor, stopping it and completing its cookie
before its DMA transfer has finished.

Termination also leaves completion and error status pending. A subsequent
interrupt can consume that status after the channel has been reused, even
if no handler was running when the old transfer was stopped.

Read and acknowledge status under the channel lock and keep it held while
processing the event. Move locking out of the completion and error helpers
into their sole caller, and clear all channel status after a successful
stop. Status collection, descriptor ownership and channel reuse then share
the same serialization.

Initialize the virtual channels before requesting the shared IRQs so every
lock is ready before the interrupt handler can run.

Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 31 ++++++++++++--------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 3ea291e8a553..61880143468a 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -21,6 +21,7 @@
 #include <linux/iopoll.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/kernel.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_dma.h>
@@ -1072,9 +1073,8 @@ static void axi_chan_list_dump_lli(struct axi_dma_chan *chan,
 static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
 {
 	struct virt_dma_desc *vd;
-	unsigned long flags;
 
-	spin_lock_irqsave(&chan->vc.lock, flags);
+	lockdep_assert_held(&chan->vc.lock);
 
 	axi_chan_disable(chan);
 
@@ -1083,7 +1083,7 @@ static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
 	if (!vd) {
 		dev_err(vchan_chan_dev(&chan->vc), "BUG: %s, IRQ with no descriptors\n",
 			axi_chan_name(chan));
-		goto out;
+		return;
 	}
 	/* Remove the completed descriptor from issued list */
 	list_del(&vd->node);
@@ -1100,9 +1100,6 @@ static noinline void axi_chan_handle_err(struct axi_dma_chan *chan, u32 status)
 	chan->desc = NULL;
 	chan->cyclic_restart = false;
 	axi_chan_start_first_queued(chan);
-
-out:
-	spin_unlock_irqrestore(&chan->vc.lock, flags);
 }
 
 static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
@@ -1111,11 +1108,11 @@ static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
 	struct axi_dma_hw_desc *hw_desc;
 	struct axi_dma_desc *desc;
 	struct virt_dma_desc *vd;
-	unsigned long flags;
 	u64 llp;
 	int i;
 
-	spin_lock_irqsave(&chan->vc.lock, flags);
+	lockdep_assert_held(&chan->vc.lock);
+
 	if (unlikely(axi_chan_is_hw_enable(chan))) {
 		dev_err(vchan_chan_dev(&chan->vc), "BUG: %s caught DWAXIDMAC_IRQ_DMA_TRF, but channel not idle!\n",
 			axi_chan_name(chan));
@@ -1127,7 +1124,7 @@ static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
 	if (!vd) {
 		dev_err(vchan_chan_dev(&chan->vc), "BUG: %s, IRQ with no descriptors\n",
 			axi_chan_name(chan));
-		goto out;
+		return;
 	}
 
 	desc = vd_to_axi_desc(vd);
@@ -1159,9 +1156,6 @@ static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
 		chan->desc = NULL;
 		axi_chan_start_first_queued(chan);
 	}
-
-out:
-	spin_unlock_irqrestore(&chan->vc.lock, flags);
 }
 
 static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
@@ -1169,6 +1163,7 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 	struct axi_dma_chip *chip = dev_id;
 	struct dw_axi_dma *dw = chip->dw;
 	struct axi_dma_chan *chan;
+	unsigned long flags;
 
 	u32 status, i;
 
@@ -1178,6 +1173,7 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 	/* Poll, clear and process every channel interrupt status */
 	for (i = 0; i < dw->hdata->nr_channels; i++) {
 		chan = &dw->chan[i];
+		spin_lock_irqsave(&chan->vc.lock, flags);
 		status = axi_chan_irq_read(chan);
 		/* Leave suspension status for the pause and resume paths. */
 		status &= ~DWAXIDMAC_IRQ_SUSPENDED;
@@ -1190,6 +1186,7 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 			axi_chan_handle_err(chan, status);
 		else if (status & DWAXIDMAC_IRQ_DMA_TRF)
 			axi_chan_block_xfer_complete(chan);
+		spin_unlock_irqrestore(&chan->vc.lock, flags);
 	}
 
 	/* Re-enable interrupts */
@@ -1226,7 +1223,7 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 		vchan_terminate_engine_owned_descriptors(&chan->vc, NULL,
 							&chan->vc.desc_terminated);
 
-		axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
+		axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_ALL);
 		chan->desc = NULL;
 		chan->pause_requested = false;
 		chan->is_paused = false;
@@ -1605,10 +1602,6 @@ static int dw_probe(struct platform_device *pdev)
 	if (!dw->chan)
 		return -ENOMEM;
 
-	ret = axi_req_irqs(pdev, chip);
-	if (ret)
-		return ret;
-
 	INIT_LIST_HEAD(&dw->dma.channels);
 	for (i = 0; i < hdata->nr_channels; i++) {
 		struct axi_dma_chan *chan = &dw->chan[i];
@@ -1622,6 +1615,10 @@ static int dw_probe(struct platform_device *pdev)
 		vchan_init(&chan->vc, &dw->dma);
 	}
 
+	ret = axi_req_irqs(pdev, chip);
+	if (ret)
+		return ret;
+
 	/* Set capabilities */
 	dma_cap_set(DMA_MEMCPY, dw->dma.cap_mask);
 	dma_cap_set(DMA_SLAVE, dw->dma.cap_mask);

-- 
2.53.0

