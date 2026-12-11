Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995578;
	b=RHervuLYk0rqdIdlzCORwC2swqROKq+pbRWn0Pg0d2kuac2JmeQI1EyMPiNAETh5YxpY
	 SrBRcu/lLzAV7V9sZEcHuZRSUOLo3GOAMEaSYVirI8QSDsdDNutlTFsZF7jAkoN3feN5O
	 6re8hJog8g3vDbKCOKUW6721uBcUD6d+y2GFOHzHjiCPa5yjB+i2kkPhz7GYKuavz76sR
	 M8xZsmIvlnNIMtE1GC++u/2BYENDye67CwsSZtZPX1qPZHaFl/iCmpqcrqURwIMk05Efk
	 YSbTA8r2oFx/pS+ATnjzoeGoCJvvFPFLNHax+VITX2Z7fR6ri9tiPqEvCpZrrnmuRlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995578;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=aXXqOhukkXIVkQhXL071VoA75A4Xhstn1XV1RsVway8=;
	b=MU2sHFzeK1nwN0j/hMH9DIjWJf/Db5A5XL9E14auSpKgbS6IF4GtjkBsdqbhMdtVbVem
	 0iDnz76btuEVITKnucu+OyvIEVpazi4J0uzHZC9K802aH5sRs1zXEjiA0QpPpqUe+P9Oi
	 pYgnyI0y+/DAD51NKa80awLL6TnqJTSB4r+BPldt+DUqRkLjPY8f9z0Uxea7LMvZ7ZHAs
	 j7K4l/ThxioyWfYUn1st9U2UdtPUuo0t4dWYUw0GnmKmgLsPZgH9uE545YSDo9BcrF1oX
	 BPZyLiYUsPG7s4jQqLfBn3Tu/O//veL1QjB6bE430IjjDmqXPmjCGXlhv0vvEkHKyeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Jooz8ZR4;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C1A606A31A;
	Fri, 11 Dec 2026 13:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Jooz8ZR4
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709cf938c;
	Fri, 11 Dec 2026 21:26:12 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Sean Wang <sean.wang@mediatek.com>,
	dmaengine@vger.kernel.org
Cc: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: mtk-cqdma: initialize channels before enabling interrupts
Date: Fri, 11 Dec 2026 21:26:07 +0800
Message-ID: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2654863c203a1kunm23c4115ddedd4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSB9PVh0eGBkZTh0eGUtNTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Jooz8ZR4f0P0wpSOHiF/Z/uMlJbOfFm3MccMew/D0Apc0dEy0JYEuLL3RagNDm1XtcFREqfVsxt3S4/69CpjGkepxuWE+XPMdIfKAP750lqsmVdZrd577PaFSCuDNEiLV+RH6AJXw4p3vL6DEwPU5O2Op6WTfGYXHtNoXUJSQ+c=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=aXXqOhukkXIVkQhXL071VoA75A4Xhstn1XV1RsVway8=;
	h=date:mime-version:subject:message-id:from;

mtk_cqdma_probe() requests the IRQ of each PC inside the channel
allocation loop. When the first devm_request_irq() returns, the
remaining PCs have not been allocated yet and the tasklets are only
set up at the end of the probe. If the interrupt fires in that
window, mtk_cqdma_irq() dereferences a NULL cqdma->pc[i], or
schedules a tasklet whose function pointer is still NULL.

Allocate all the PCs and initialize their tasklets first, then request
the interrupts in a second loop.

The crash seen when the interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in range [0x60-0x67]
 Call Trace:
  <IRQ>
  __kasan_check_byte+0x14/0x50
  lock_acquire+0x106/0x2f0
  _raw_spin_lock+0x31/0x40
  mtk_cqdma_irq+0xb0/0x1d0 [mtk_cqdma]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100

Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/mediatek/mtk-cqdma.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
driver bound to a stub platform device (hand-built OF node, virtual
IRQs, memmap register page). Injecting the interrupt right after the
first devm_request_irq() dereferences a NULL cqdma->pc[i] in
mtk_cqdma_irq() (3/3 runs); with this change applied the same
injection produces no warning and the driver registers. Both the
unmodified and the patched module build with W=1 without new warnings;
checkpatch --strict is clean.

diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
index a7000608ddea..1c96879c0f20 100644
--- a/drivers/dma/mediatek/mtk-cqdma.c
+++ b/drivers/dma/mediatek/mtk-cqdma.c
@@ -824,6 +824,10 @@ static int mtk_cqdma_probe(struct platform_device *pdev)
 			return err;
 		cqdma->pc[i]->irq = err;
 
+		tasklet_setup(&cqdma->pc[i]->tasklet, mtk_cqdma_tasklet_cb);
+	}
+
+	for (i = 0; i < cqdma->dma_channels; ++i) {
 		err = devm_request_irq(&pdev->dev, cqdma->pc[i]->irq,
 				       mtk_cqdma_irq, 0, dev_name(&pdev->dev),
 				       cqdma);
@@ -868,10 +872,6 @@ static int mtk_cqdma_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, cqdma);
 
-	/* initialize tasklet for each PC */
-	for (i = 0; i < cqdma->dma_channels; ++i)
-		tasklet_setup(&cqdma->pc[i]->tasklet, mtk_cqdma_tasklet_cb);
-
 	dev_info(&pdev->dev, "MediaTek CQDMA driver registered\n");
 
 	return 0;
