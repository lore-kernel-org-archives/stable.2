Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086762;
	b=kl153MTxMQH5efdZDX7iP0oktu/g5FAAMQw3bvtp4mtsQ3uEi8/gbsYNQWzQHmqOZFKY
	 J1dy3srVIB1KMc2/Y3REQkamfAJ2hnWaaFRVqVjpHiZFfAxVpW7OepQzTTsoa3ulUMb4C
	 nmr0XOm7ofkuPBGHJ4Iuw3HeO0aczgJ3EMT6kzUJfam9/WiZTituQUVflRsqby7rQFDUZ
	 oTMNF7nhw+zbW22FDeV9GPkr4f4sT3d8S+1Mg0pBv9x5hEHOFA10izNP1se1d8U/T00wr
	 X93JDkmr4VoozgMuT629o13h4qWs5PZ6e0QpiSunwv2sW5ollQJKACq/LJjmo3hS6WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086762;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=zkdWbqSmpr7J8kyqUMBQG2gT+XXLkvMnaL33Lk1VWKE=;
	b=TlZYJTHUrzkjMp9k3HH0jTKaGHFQAWXIeKm7czm/h+bC3ctDiIWVpv/tGW+3y9C4YZmu
	 35XkKi71GzlAQwDwShrX5GLkj1WCDoGVIMNWeQ5AGgefLPmhbWFfbcjoDC2fPNv5Z49qZ
	 lC3pFVW3oA2o20UwbuKl+fwneeU8/+KTZBu6FDud8Gdrpw74mAedWdILbsgwoUSQS10y5
	 bCm+txw27hDfAW7tgQCnhuODfxFiOxabTlpz7osh/xGRw/Gm3i0R27tJbvyTGEbK1g6Bl
	 LKkQasLB0SEZYakQO/T8rkVGXFf3x0rccydUnbh7eLZmHYEPZkbG/9apparmNbQUK+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=RUu7qcEq;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664ED606A31A;
	Sat, 12 Dec 2026 14:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=RUu7qcEq
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b04b95a;
	Sat, 12 Dec 2026 22:45:57 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: mv_xor: initialize locks and lists before request_irq()
Date: Sat, 12 Dec 2026 22:45:54 +0800
Message-ID: <20261212144555.3793122-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ab7c05503a1kunm1a3092801203b7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCH0gYVktJTR5NTUxOTxlDTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=RUu7qcEqX2Ei1hjaEf/r3URitPR3sGyQRRTvCUwAVuPcTdOXz6452Hggo/xlyii6M4sLKc3jSomc1DxKUokvE0GMu2B5mO3zbyvounXx7wtmVqEBJiiz/+ljYiqoOvCVporhKkvIFi2APMP1GjqTTygDOBJmy/+ULNlnNLAsWyU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=zkdWbqSmpr7J8kyqUMBQG2gT+XXLkvMnaL33Lk1VWKE=;
	h=date:mime-version:subject:message-id:from;

mv_xor_channel_add() requests the channel IRQ and unmasks the XOR engine
interrupt before it initializes the spinlock and the descriptor lists
that the interrupt path uses.  mv_xor_interrupt_handler() schedules
irq_tasklet unconditionally, and mv_xor_tasklet() takes chan->lock and
walks completed_slots.  If an interrupt is delivered in that window,
lockdep reports the zeroed spinlock and the list walk dereferences the
zeroed completed_slots head:

 BUG: KASAN: null-ptr-deref in mv_chan_slot_cleanup+0xff
 Read of size 8 at addr 0000000000000000 by task sh/81
 Call Trace:
  <IRQ>
  mv_chan_slot_cleanup
  mv_xor_tasklet
  tasklet_action_common
  handle_softirqs
  </IRQ>

Initialize the lock, the list heads, the channel device pointer and the
dma cookie before the IRQ is requested and the hardware interrupt is
unmasked.

Fixes: ff7b04796d98 ("dmaengine: DMA engine driver for Marvell XOR engine")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/mv_xor.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

Tested on a v7.3 KASAN+LOCKDEP x86_64 kernel with the driver built as a
module.  A virtual platform device and an IRQ injected right after
request_irq() returns reproduce the window: the unpatched driver reports
"INFO: trying to register non-static key." and a KASAN null-ptr-deref in
mv_chan_slot_cleanup() from mv_xor_tasklet() 3/3 times; with this patch
applied the same injection produces no warning and probe completes 1/1.
drivers/dma/mv_xor.o builds with W=1 without new warnings and
checkpatch --strict is clean.  Applies to b3b75d4f18c4; not tested on
hardware, where the interrupt must come from the XOR engine.

diff --git a/drivers/dma/mv_xor.c b/drivers/dma/mv_xor.c
index 92fb996f5b3f..e9bca5c038d9 100644
--- a/drivers/dma/mv_xor.c
+++ b/drivers/dma/mv_xor.c
@@ -1114,6 +1114,14 @@ mv_xor_channel_add(struct mv_xor_device *xordev,
 	mv_chan->mmr_high_base = xordev->xor_high_base;
 	tasklet_setup(&mv_chan->irq_tasklet, mv_xor_tasklet);
 
+	spin_lock_init(&mv_chan->lock);
+	INIT_LIST_HEAD(&mv_chan->chain);
+	INIT_LIST_HEAD(&mv_chan->completed_slots);
+	INIT_LIST_HEAD(&mv_chan->free_slots);
+	INIT_LIST_HEAD(&mv_chan->allocated_slots);
+	mv_chan->dmachan.device = dma_dev;
+	dma_cookie_init(&mv_chan->dmachan);
+
 	/* clear errors before enabling interrupts */
 	mv_chan_clear_err_status(mv_chan);
 
@@ -1129,14 +1137,6 @@ mv_xor_channel_add(struct mv_xor_device *xordev,
 	else
 		mv_chan_set_mode(mv_chan, XOR_OPERATION_MODE_XOR);
 
-	spin_lock_init(&mv_chan->lock);
-	INIT_LIST_HEAD(&mv_chan->chain);
-	INIT_LIST_HEAD(&mv_chan->completed_slots);
-	INIT_LIST_HEAD(&mv_chan->free_slots);
-	INIT_LIST_HEAD(&mv_chan->allocated_slots);
-	mv_chan->dmachan.device = dma_dev;
-	dma_cookie_init(&mv_chan->dmachan);
-
 	list_add_tail(&mv_chan->dmachan.device_node, &dma_dev->channels);
 
 	if (dma_has_cap(DMA_MEMCPY, dma_dev->cap_mask)) {
-- 
2.43.0

