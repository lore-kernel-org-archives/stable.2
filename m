Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086783;
	b=UdZq6WjrIqkrPOb46sgF6mFZPwmcRWyEYz4vmtpJcRzHnHTR3CfLTBTxyRu4xot3gAUL
	 NKVjaKJ9H7dZI+sIWtcichcKJWFr0CEqQ5fOoFdJAuB0U1gp96l9kU/yUPzQ3xzaDxEYD
	 69Ey+ga/y13RIASye4Xx3ivkEISqeEu7t7UJrsVDz7PFK5K1yB5tVhCgkXaQiuMkCSXsy
	 73U0HJk5kWlmwsLZzZNBxOGmdgAJ9M8KDms32yZ9SDErzI9CPI29GgqJa3yHr4n92eEjz
	 nP8LRgy7pSShZfF9DSeMUzAS34t9WpmLTfsoP0i3bTJB5tq1XRmo72malr0usUWMbxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086783;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=0q1vPp2G4YmcbrGbXKSa9IRWQ/QoAEdsgMbNmhL6di4=;
	b=XeBcuZvMVnXtzWmHFOMlY6DY6Y7z8Gzshtaq/zGJtPlPatEgW1tJOcxymh14Z6GVOFpm
	 KqgQtQYVBopjvBB60Rw8r5W30JH6JjAh29mXEnVURE76g9/KGGK7L8TMflT/hFj61Ijbr
	 tLDmHo5PzTAFnEsV5P34I1A6WJGwuobc0PdK7/cHMsnXv3RtHjWXOUrfeunNzn/gbdC7r
	 /xrTl7RopGgxqogJczqALXCFCIu0O6O9hYCPmeeGG+CFk+Q3mI053VTiKHYadYTkYeFSU
	 RcGmMXv5yrTeaR5WtjN42U5I4U/ltlEi52CrjXTFGpEQMpb8t9K2oQoMcdYg4Hky3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=inRqktX0;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D85606A31D;
	Sat, 12 Dec 2026 14:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=inRqktX0
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b04bac5;
	Sat, 12 Dec 2026 22:46:16 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: txx9dmac: initialize registers and lists before request_irq()
Date: Sat, 12 Dec 2026 22:46:12 +0800
Message-ID: <20261212144613.3793540-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ab80e1403a1kunme0f271ad1203ea
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTh5NVhodGhpPHkpCThhKSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=inRqktX0bjsx0X9hHsi4AvQQj6isu24/HndbSKVHjy4UbB8jxesnnwSJ3E8WJMDvzwsIEw/+LWdaEekvPX7lgvt0hHj5GfNGCgMKFjVlLvJuO7TAXJPNDi8fPsuag10HEyEiw5cOAVi9c3V23zyCxoeK4kSwTeKjFpaxGq/fkJ0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=0q1vPp2G4YmcbrGbXKSa9IRWQ/QoAEdsgMbNmhL6di4=;
	h=date:mime-version:subject:message-id:from;

txx9dmac_chan_probe() registers the per-channel interrupt while
dc->ch_regs is still NULL: the register base, the lock, the list heads
and the channel reset are set up only after devm_request_irq() returns.
The controller is already enabled (TXX9_DMA_MCR_MSTEN) and the interrupt
handler schedules dc->tasklet unconditionally.  The tasklet reads the
channel CSR through ch_regs before taking dc->lock, so a channel
interrupt in that window dereferences NULL:

 BUG: kernel NULL pointer dereference, address: 000000000000001c
 #PF: supervisor read access in kernel mode
 RIP: txx9dmac_chan_tasklet+0x70/0x90
 Call Trace:
  <IRQ>
  tasklet_action_common
  handle_softirqs
  __irq_exit_rcu
  sysvec_irq_work
  </IRQ>

Move the ch_regs assignment, the lock/list initialization and
txx9dmac_reset_chan() ahead of the interrupt request.

Fixes: ea76f0b37592 ("DMA: TXx9 Soc DMA Controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/txx9dmac.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

Tested on a v7.3 KASAN+LOCKDEP x86_64 kernel with the driver built as a
module.  Two virtual platform devices and an IRQ injected right after
devm_request_irq() returns reproduce the window: the unpatched driver
faults at address 0x1c in txx9dmac_chan_tasklet() 3/3 times; with this
patch applied the same injection produces no warning and probe completes
1/1.  drivers/dma/txx9dmac.o builds with W=1 without new warnings and
checkpatch --strict is clean.  Applies to b3b75d4f18c4; not tested on
hardware.

diff --git a/drivers/dma/txx9dmac.c b/drivers/dma/txx9dmac.c
index 04de7f7ef31d..1b2829cd794c 100644
--- a/drivers/dma/txx9dmac.c
+++ b/drivers/dma/txx9dmac.c
@@ -1104,6 +1104,19 @@ static int __init txx9dmac_chan_probe(struct platform_device *pdev)
 
 	INIT_LIST_HEAD(&dc->dma.channels);
 	dc->ddev = platform_get_drvdata(dmac_dev);
+
+	if (is_dmac64(dc))
+		dc->ch_regs = &__txx9dmac_regs(dc->ddev)->CHAN[ch];
+	else
+		dc->ch_regs = &__txx9dmac_regs32(dc->ddev)->CHAN[ch];
+	spin_lock_init(&dc->lock);
+
+	INIT_LIST_HEAD(&dc->active_list);
+	INIT_LIST_HEAD(&dc->queue);
+	INIT_LIST_HEAD(&dc->free_list);
+
+	txx9dmac_reset_chan(dc);
+
 	if (dc->ddev->irq < 0) {
 		irq = platform_get_irq(pdev, 0);
 		if (irq < 0)
@@ -1121,18 +1134,6 @@ static int __init txx9dmac_chan_probe(struct platform_device *pdev)
 	list_add_tail(&dc->chan.device_node, &dc->chan.device->channels);
 	dma_cookie_init(&dc->chan);
 
-	if (is_dmac64(dc))
-		dc->ch_regs = &__txx9dmac_regs(dc->ddev)->CHAN[ch];
-	else
-		dc->ch_regs = &__txx9dmac_regs32(dc->ddev)->CHAN[ch];
-	spin_lock_init(&dc->lock);
-
-	INIT_LIST_HEAD(&dc->active_list);
-	INIT_LIST_HEAD(&dc->queue);
-	INIT_LIST_HEAD(&dc->free_list);
-
-	txx9dmac_reset_chan(dc);
-
 	platform_set_drvdata(pdev, dc);
 
 	err = dma_async_device_register(&dc->dma);
-- 
2.43.0

