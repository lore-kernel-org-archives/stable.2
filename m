Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083634;
	b=U0jvYou5wXAD7Tmne+wmw8r+40Jo6Pr/CefuTi29X6uoNfhapbRCI5RXvWdsoYb4Ygtd
	 +/JPZwcKNqUkWzI8+Kl2jC+8fxUtkKhgLuvLZjqauiAG3sN2aTvjY0eTlPCMfzEKexhvU
	 BhUBancdl+boGIvhS2Pm6lx2o5RwikjSpia+vWFns+b4cGLv6YCs+2Gu1YZnq667H0L9N
	 NCoUtfhz5sHap28/eFvjCTW1qmz20bkjPhBLgFq7E5pHye0KnFlRSpa3r5sA7lmpxfpni
	 j/BBREfWJ3G9uZClx5p1qfi8kdNyY5USq6DGKODMubVMZ8RVvrSeMP2qs/r54rb6t/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083634;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:In-Reply-To:
	 References:To:Cc:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=vRV8bsVtuqE58WCDmKZc+Vt0bcVhOT7NLfrzFsYY1HA=;
	b=hgmiq5h5+KWyh5Dr9EdKAZ8m8AWj+wlFS8h7JzdIaJke4Uj5G6e/5IGXh2q2YNVlflFI
	 JxBhqrn90Lq5oNelc/plXm8HzrUToqjON6txhszejst/AMA4wMkGm2tI2o1nR2e/XJXHH
	 kTMFXiiHeRvMnwJvKdxifOhfy2jTxVBXrihZdk+5jh2QehcE8s2siD6T373hbignn5Pk7
	 LjGIbwBlOJeLYLwq/C1uwwYNfyZ5cVG1FMjcEGPG8IcfXq4lOGB1ud5mKZuCaBndpYP6h
	 qZWdgUwroeOuswd24BQGDjKcrSGwopWUK0rM7FtUctViwv/2nzjHfbYqPaAXDD5NLSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BT+fpnxP;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F83606A32D;
	Sat, 12 Dec 2026 13:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F83606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BT+fpnxP
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70afe69ad;
	Sat, 12 Dec 2026 21:53:49 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 21:53:49 +0800
Subject: [PATCH v2] dmaengine: mv_xor_v2: fix NULL tasklet on early
 interrupt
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
Message-Id: <20261212-b180-v2-v2-1-fa6b6770d473@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAO1RHWsC/zWMQQqDMBBFryKzbkJmKiV21XsUFzaOdShESUxQx
 Ls3Fbr58D6Pt0PkIBzhXu0QOEuUyRegSwVu7PyblfSFgQzdkJDUC61RmZRxHV/RNmaoHRR7Djz
 IepaebeFR4jKF7Qxn/L3/BmJDVFtdxjTGKlRb6vyQVuFHXJKeP0lzn7Tz0B7H8QVtqmvKowAAA
 A==
In-Reply-To: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>
To: dmaengine@vger.kernel.org, vkoul@kernel.org
Cc: stable@vger.kernel.org, Frank.Li@kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26a8806c203a1kunma0026ee811e135
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGksYVkgdSxhJHk0YH0JKSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BT+fpnxPihdfeVxay1Lb8IA810POMV+qqp/l1PxSXp8oJAcYU5zTzjA5cZ8Qy0ks6fusyhLgA4wFAHxG1yyQpLjbaNnxohLS/H6oxBpJVC8LORFJx3je/lj90m3HIszBD2snRRAiU5A9X2h4lrAkw8NFDPjz92+gNTGwkq72Xv0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=vRV8bsVtuqE58WCDmKZc+Vt0bcVhOT7NLfrzFsYY1HA=;
	h=date:mime-version:subject:message-id:from;

mv_xor_v2_probe() requests the interrupt at drivers/dma/mv_xor_v2.c:757
and only then sets up the tasklet the handler schedules at :763.
devm_request_irq() activates and starts the MSI line, so the handler can
run on another CPU as soon as the call returns, while irq_tasklet is
still all zeroes from the devm_kzalloc_obj() at :724.  Nothing in the
driver quiesces the engine before that point.

mv_xor_v2_interrupt_handler() reads DESQ_DONE and calls
tasklet_schedule() at :294 when the engine reports pending descriptors;
it consults no software state.  A zeroed tasklet passes both the
TASKLET_STATE_SCHED test in tasklet_schedule() and the count test in
tasklet_action_common(), whose use_callback is also false, so the
softirq calls the NULL func pointer and faults on instruction fetch.
The fault happens in interrupt context, so the kernel panics with
"Fatal exception in interrupt".

Requesting the IRQ later is not enough on its own: until the descriptor
queue is set up, the engine still reports whatever DESQ_DONE held before
probe, and mv_xor_v2_tasklet() would walk a zeroed ring, read desc_id 0
and list_add() sw_desq[0] onto free_sw_desc a second time, cycling the
free list.  Stop the unit before its registers are touched, give back
the completions DESQ_DONE still reports, and program the interrupt
message threshold and the descriptor queue before arming the MSI line,
so that an early interrupt finds a started tasklet, an allocated and
linked descriptor set and a queue this driver owns.  A failed
devm_request_irq() stops the engine again before the free_hw_desq path
frees the coherent descriptor ring and falls through to free the MSI
interrupts.

Fixes: 19a340b1a820 ("dmaengine: mv_xor_v2: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- Stop the engine after the clocks are enabled and drain the DESQ_DONE
  backlog before allocating the MSI, so the interrupt line is armed only
  once the queue is in a state this driver owns.
- Program the queue with mv_xor_v2_enable_imsg_thrd() and
  mv_xor_v2_descq_init() before devm_request_irq(), and stop the engine
  again if the request fails.

Link to v1: https://lore.kernel.org/r/20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn

Testing: v2 was re-run twice with the same PoC: 60/60 interrupts were delivered inside the widened window, probe completed, and no target signature appeared (the v1 base panicked in tasklet_action_common()). The stub does not model DEALLOC, so the drain's hardware effect is unverified.

A reproducer is available privately on request.
---
Tested on a v7.3 kernel with KASAN and lockdep, using the driver built
from an unmodified v7.3 source as an out-of-tree module (CONFIG_MV_XOR_V2
is bool and depends on ARM64) on an x86_64 QEMU guest.  A fake MSI parent
domain and a platform device named mv_xor_v2 were used to reach probe();
its two register windows are pages of reserved RAM, and the test module
preset DESQ_DONE to pending = 1 before probe() ran.  A kretprobe held
the probe thread for 3 s right after devm_request_threaded_irq()
returned and an irq_work injected the interrupt in that window:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor instruction fetch in kernel mode
 Oops: Oops: 0010 [#1] SMP KASAN NOPTI
 RIP: 0010:0x0
 Call Trace:
  <IRQ>
  tasklet_action_common+0x187/0x200
  handle_softirqs+0xf8/0x570
  __irq_exit_rcu+0xf3/0x150
  irq_exit_rcu+0xe/0x20
  sysvec_irq_work+0x70/0x80
  </IRQ>
 Kernel panic - not syncing: Fatal exception in interrupt

This reproduced in 3/3 runs on the unmodified driver.  With the
interrupt request moved out of the window the same test completed all 60
injections in 1/1 run, the driver bound and probe finished, and the
guest shut down cleanly.  The engine stop, the DESQ_DONE drain and the
earlier queue setup of this version were added afterwards and were not
part of that run.  The driver builds with no new warnings with W=1 and
with the default options, and checkpatch.pl --strict is clean.

A reproducer is available privately on request.
---
 drivers/dma/mv_xor_v2.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/mv_xor_v2.c b/drivers/dma/mv_xor_v2.c
index cad4d4fb51ac..f65a7acff8f8 100644
--- a/drivers/dma/mv_xor_v2.c
+++ b/drivers/dma/mv_xor_v2.c
@@ -717,6 +717,8 @@ static int mv_xor_v2_probe(struct platform_device *pdev)
 	int i, ret = 0;
 	struct dma_device *dma_dev;
 	struct mv_xor_v2_sw_desc *sw_desc;
+	unsigned int ndescs;
+	u32 reg;
 
 	BUILD_BUG_ON(sizeof(struct mv_xor_v2_descriptor) !=
 		     MV_XOR_V2_EXT_DESC_SIZE);
@@ -747,6 +749,8 @@ static int mv_xor_v2_probe(struct platform_device *pdev)
 	if (IS_ERR(xor_dev->clk))
 		return PTR_ERR(xor_dev->clk);
 
+	writel(0x1, xor_dev->dma_base + MV_XOR_V2_DMA_DESQ_STOP_OFF);
+
 	ret = platform_device_msi_init_and_alloc_irqs(&pdev->dev, 1,
 						      mv_xor_v2_set_msi_msg);
 	if (ret)
@@ -754,12 +758,6 @@ static int mv_xor_v2_probe(struct platform_device *pdev)
 
 	xor_dev->irq = msi_get_virq(&pdev->dev, 0);
 
-	ret = devm_request_irq(&pdev->dev, xor_dev->irq,
-			       mv_xor_v2_interrupt_handler, 0,
-			       dev_name(&pdev->dev), xor_dev);
-	if (ret)
-		goto free_msi_irqs;
-
 	tasklet_setup(&xor_dev->irq_tasklet, mv_xor_v2_tasklet);
 
 	xor_dev->desc_size = mv_xor_v2_set_desc_size(xor_dev);
@@ -834,10 +832,24 @@ static int mv_xor_v2_probe(struct platform_device *pdev)
 	list_add_tail(&xor_dev->dmachan.device_node,
 		      &dma_dev->channels);
 
+	reg = readl(xor_dev->dma_base + MV_XOR_V2_DMA_DESQ_DONE_OFF);
+	ndescs = (reg >> MV_XOR_V2_DMA_DESQ_DONE_PENDING_SHIFT) &
+		 MV_XOR_V2_DMA_DESQ_DONE_PENDING_MASK;
+	if (ndescs)
+		mv_xor_v2_free_desc_from_desq(xor_dev, ndescs);
+
 	mv_xor_v2_enable_imsg_thrd(xor_dev);
 
 	mv_xor_v2_descq_init(xor_dev);
 
+	ret = devm_request_irq(&pdev->dev, xor_dev->irq,
+			       mv_xor_v2_interrupt_handler, 0,
+			       dev_name(&pdev->dev), xor_dev);
+	if (ret) {
+		writel(0x1, xor_dev->dma_base + MV_XOR_V2_DMA_DESQ_STOP_OFF);
+		goto free_hw_desq;
+	}
+
 	ret = dma_async_device_register(dma_dev);
 	if (ret)
 		goto free_hw_desq;

---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261212-b180-v2-0cae31890f4c

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

