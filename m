Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236987;
	b=kzWthnv9OIs3jCE76PLjVD97e429uW6WJCHyQjV0T5QbCK1kfyXWoiVGR1r01f3W5b5A
	 WJj3gbuNz92nH10DGEAzmrjhk2Lk5PQAwuy9a4R5sIX0yJH6oheYOGsBulRVbjkOZPVxL
	 RP6IJVs0ceTtEc5kmFNTYtJuaiDgSsBy8mj+PXdNNi/+IGD0M3vqCVywxVTAcjFwQDRMf
	 zhdqrxr5a0tIs3UhDDM2rPzAyuSDvtaBhaWspSBiYqmH/zImcI+513YMcw6lLeJVC4Fgx
	 cD5/dzdh21FjQnBcNgtEB0/7H6vBEbt9MjEovFqlL1At7V7brTGPZOK8Xul6aRW32vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236987;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=P95ZewKB62xb6tmGwXZNHAhB3SK5OAAdz+KiNqLp3is=;
	b=qBRxT9H/EiBO3bEKf2d4dx0IL7GMkZJaj6D9ecxNx7nsYN9R2aJcwQCJhzs/oGhecVKl
	 v+ukouenISoY69o/w60zTl99c6TxIAwkqZs63mK4x42jNu5dEEQo69WlffBwH1MEF4W0z
	 yFhstUFgb7NRVbSIkyd4hv5zC2yJts6WAy/vWEtfk2QmoWKCpMAnTMcjQKAGTSgY2roSp
	 LKDjyTQPYN14nwUu3/Oq4D73x3f1mBoPv2KkFxMMr/Wn7WxowZq5OF/1HCSIeQFM4sJpk
	 eKZNI89x5/a6IKFJWp06z0zUSmJyZZVdO7637fReCBJifIjdVSzknf1hzkk86cfE4iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aZbUt63C;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D45606A6BD;
	Mon, 14 Dec 2026 08:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D45606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aZbUt63C
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d38a021;
	Mon, 14 Dec 2026 16:29:42 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ethernet: mtk_wed: init queues before requesting IRQ
Date: Mon, 14 Dec 2026 16:29:42 +0800
Message-ID: <20261214082942.2497652-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273ac046503a1kunm1c2e0c851902fd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSUhOVkNJHR0dGR8aSE0fTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=aZbUt63Cc8SKsD1H6IkWiAjwfT8FQQxrpzH9gLLa0iJovgoLS2QeHlsGbojqqzOvDKB2Syxha5G7cavH/VSWmSaYSK0JdiuGHQoueQuiJGGlk0f/RdXu21t8d2kwSmN6BB1gK9AceFyCiiAA+NcwwKF0xAedsPqnlkusxXLVq5I=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=P95ZewKB62xb6tmGwXZNHAhB3SK5OAAdz+KiNqLp3is=;
	h=date:mime-version:subject:message-id:from;

mtk_wed_wo_hardware_init() requests the level-triggered CCIF interrupt
before mtk_wed_wo_queue_alloc() fills in wo->q_rx.n_desc and the queue
buffers.  If an RX-channel interrupt is already pending when
devm_request_irq() returns, the tasklet runs mtk_wed_wo_dequeue(), which
computes (q->tail + 1) % q->n_desc with n_desc == 0 and dies with a
divide error.  Allocate the TX/RX queues before requesting the
interrupt.

Found by static analysis; compile-tested only (no runtime test on
hardware).

Fixes: 799684448e3e ("net: ethernet: mtk_wed: introduce wed wo support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Compile-tested on v7.3 (c03c1a14507d) with the default and W=1
configurations: no new warnings.  The patch applies cleanly to
v7.4-rc6 (292ac9b693fa).  Not runtime-tested: the driver needs an
MT7988 device tree and the WED/WLAN attach path, which this test
environment cannot provide.

 drivers/net/ethernet/mediatek/mtk_wed_wo.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_wed_wo.c b/drivers/net/ethernet/mediatek/mtk_wed_wo.c
index 7063c78bd35f..30deca3ca999 100644
--- a/drivers/net/ethernet/mediatek/mtk_wed_wo.c
+++ b/drivers/net/ethernet/mediatek/mtk_wed_wo.c
@@ -397,12 +397,6 @@ mtk_wed_wo_hardware_init(struct mtk_wed_wo *wo)
 	spin_lock_init(&wo->mmio.lock);
 	tasklet_setup(&wo->mmio.irq_tasklet, mtk_wed_wo_irq_tasklet);
 
-	ret = devm_request_irq(wo->hw->dev, wo->mmio.irq,
-			       mtk_wed_wo_irq_handler, IRQF_TRIGGER_HIGH,
-			       KBUILD_MODNAME, wo);
-	if (ret)
-		goto error;
-
 	regs.desc_base = MTK_WED_WO_CCIF_DUMMY1;
 	regs.ring_size = MTK_WED_WO_CCIF_DUMMY2;
 	regs.dma_idx = MTK_WED_WO_CCIF_SHADOW4;
@@ -412,7 +406,7 @@ mtk_wed_wo_hardware_init(struct mtk_wed_wo *wo)
 				     MTK_WED_WO_CMD_LEN, MTK_WED_WO_TXCH_NUM,
 				     &regs);
 	if (ret)
-		goto error;
+		goto error_put;
 
 	mtk_wed_wo_queue_refill(wo, &wo->q_tx, false);
 	mtk_wed_wo_queue_reset(wo, &wo->q_tx);
@@ -426,18 +420,22 @@ mtk_wed_wo_hardware_init(struct mtk_wed_wo *wo)
 				     MTK_WED_WO_CMD_LEN, MTK_WED_WO_RXCH_NUM,
 				     &regs);
 	if (ret)
-		goto error;
+		goto error_put;
 
 	mtk_wed_wo_queue_refill(wo, &wo->q_rx, true);
 	mtk_wed_wo_queue_reset(wo, &wo->q_rx);
 
+	ret = devm_request_irq(wo->hw->dev, wo->mmio.irq,
+			       mtk_wed_wo_irq_handler, IRQF_TRIGGER_HIGH,
+			       KBUILD_MODNAME, wo);
+	if (ret)
+		goto error_put;
+
 	/* rx queue irqmask */
 	mtk_wed_wo_set_isr(wo, wo->mmio.irq_mask);
 
 	return 0;
 
-error:
-	devm_free_irq(wo->hw->dev, wo->mmio.irq, wo);
 error_put:
 	of_node_put(np);
 	return ret;
-- 
2.43.0

