Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083623;
	b=zwnL3SQDIw90XGw16sLXh9EEJbdkMx3gEJQE3LGcb591l5ErvR5XQYYOCKA5JKn4gnIx
	 bsSR+mwepBZ4f5Cdd6MkoKMsEf3zTxWnJ94uPbkTN7qOhB0czwLp4rJF454T2b/+LdkCd
	 j+FjgYV1rH4p2ez1vcFvLO2JNgPX13KgEASDPacSl9NJitxvUQWO21N4n5gLuTCLKxoWK
	 uRCSKLqbD8J48J7NiqFoKrzc8RYTPl13EBGoK9WmrlJvaik9FP6cxRDUhaffb85iaVM5B
	 o7K9kHIO7S0TONyvCFy9ecGnlJok4Xd2mS84QLq0xlL/+swGWMSPLPJ9INz4x/SQhtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083623;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:In-Reply-To:
	 References:To:Cc:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=CswskuVweK/0ZqS6BzfQVomoFU0vB6vvkoN4EMqoKGc=;
	b=M+Icv6VlM8idUnveX1uABG/8n9nLDwm4syCQi8ROhg/xJsJdXI9tRtIhiAsk7hW1f7Zr
	 jOBZ6z21ALIZeE3O7XW15/gT+ZzzfUnmHkwQzKsaTkvJNWIQbedZetZLztt0EGpjHr9GC
	 hwZCmkMiXIGOGeB3SAGlNifJqoqFYey4n8ASUfuNSShQeuo+9GGfcBX9NewvviHU6mhvb
	 KuumCaNEOS+LnUP7Lc49MCvxwzUpnyrkgLE0MR/Ycx63QcyrsWToCdufYml6ElOqUcJLr
	 /OQh54fSD11Fq7sbd5Wdh5RTah6gxkOcs9H9bEoGUtem5x7ztKdscsa4kJ4mCUMwKqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=beSPGUP4;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A30606A31A;
	Sat, 12 Dec 2026 13:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=beSPGUP4
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70afe56fe;
	Sat, 12 Dec 2026 21:53:37 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 21:53:38 +0800
Subject: [PATCH v2] dmaengine: k3dma: set up the tasklet before requesting
 the IRQ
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
Message-Id: <20261212-b177-v2-v2-1-97b903757272@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAOFRHWsC/z2MQQqDMBBFryKzbkJmWiPtynsUF1YndShESYwo4
 t2buujq8z6Pt0PkIBzhUewQeJEoo89AlwK6ofVvVtJnBjJkkZDUC6tKLaTYudK01dVZIsj2FNj
 JepaeTeZB4jyG7Qwv+Hv/DXNDS6jpjnlLhWpLrXdpFa7jnPT0SZr7pDsPzXEcX3IBnrajAAAA
In-Reply-To: <20261212041621.2911625-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212041621.2911625-1-yuanfuxie@stu.pku.edu.cn>
To: dmaengine@vger.kernel.org, Frank.Li@kernel.org, vkoul@kernel.org
Cc: bookyungwook@gmail.com, sangyun.kim@snu.ac.kr, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26a87da0803a1kunmf741eaee11e112
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGkNJVkJNTx1KQh9IHk9CGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=beSPGUP49DhnMrXuBXGBKNpfSmrXub9c23xbRCWdKpbhQs8UAGPp/DMT3SLdYlv/lH+DeV5kANoD/693xEU0f/lHVL821M49vOu5CVJj8Jp2gj2Pc9p7TUUvORUYZXyFDSv9OdvOGCNsHgvxVu4g2O43CjUlklC8XH/mntq3afg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=CswskuVweK/0ZqS6BzfQVomoFU0vB6vvkoN4EMqoKGc=;
	h=date:mime-version:subject:message-id:from;

k3_dma_probe() requests the interrupt with devm_request_irq() at
drivers/dma/k3dma.c:871, before it initializes what k3_dma_int_handler()
and the tasklet it schedules use: d->phy (:885), d->chans (:919), and the
tasklet, which is set up by tasklet_setup(&d->task, k3_dma_tasklet)
(:953).  d comes from devm_kzalloc_obj() (:838), so d->task.func is still
NULL at that point.

request_irq() unmasks the line before it returns, and the handler has no
check for a half-initialized device.  If INT_STAT carries a completion
bit when an interrupt arrives in the window, k3_dma_int_handler() sets
irq_chan and calls tasklet_schedule(&d->task) (:254-255).  Scheduling
succeeds on the zeroed tasklet, and the next softirq runs
tasklet_action_common(), which loads t->func and calls it
(kernel/softirq.c:999): a call through NULL.  The same window also
reaches the handler with d->phy still NULL; the dereference is
c = p->vchan at :227.

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor instruction fetch in kernel mode
 Oops: Oops: 0010 [#1] SMP KASAN NOPTI
 CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 RIP: 0010:0x0
 Call Trace:
  <IRQ>
  tasklet_action_common+0x187/0x200
  handle_softirqs+0xf8/0x570
  __irq_exit_rcu+0xf3/0x150
  irq_exit_rcu+0xe/0x20
  sysvec_irq_work+0x70/0x80
  </IRQ>

+0x187 is the return address of the indirect call at +0x182, which
dispatches t->func loaded from the zeroed tasklet.

Move the spinlock, the pending list and tasklet_setup() above
devm_request_irq(), move the LLI pool and the clock enable above it as
well, and request the IRQ only after the physical and virtual channel
setup, so that every field the handler and the tasklet touch is ready
before the line is unmasked.  A failed request disables the clock again,
and the two failure paths left after it free the IRQ and kill the
tasklet, as k3_dma_remove() does: free_irq() waits for the handler but
not for a tasklet the handler already scheduled, and d is freed once
probe returns.  The same window also covers the d->phy access at
:226-227, which alone would still leave d->task.func NULL.

Fixes: 8e6152bc660e69f526c6bf163ff0ebfdab90f6cf ("dmaengine: Add hisilicon k3 DMA engine driver")
Reported-by: Sangyun Kim <sangyun.kim@snu.ac.kr>
Link: https://lore.kernel.org/all/20260610104713.591381-1-jjy600901@snu.ac.kr/
Reported-by: Kyungwook Boo <bookyungwook@gmail.com>
Link: https://lore.kernel.org/all/20260610104713.591381-1-jjy600901@snu.ac.kr/
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- Move dmam_pool_create() and clk_prepare_enable() before
  devm_request_irq(), so the handler and tasklet only see initialized state
  and devres cannot free the pool before free_irq() runs.
- Free the IRQ and kill the tasklet on the post-request failure paths,
  matching the order used by k3_dma_remove().

Link to v1: https://lore.kernel.org/r/20261212041621.2911625-1-yuanfuxie@stu.pku.edu.cn

Testing: v2 was re-run with the probe-window PoC: the trigger fired and the v2 module produced no target signature (the v1 base still panicked in tasklet_action_common()). The new error-path teardown was not exercised.

A reproducer is available privately on request.
---
 drivers/dma/k3dma.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/drivers/dma/k3dma.c b/drivers/dma/k3dma.c
index 079dda13cf0c..5b60be8f4cd1 100644
--- a/drivers/dma/k3dma.c
+++ b/drivers/dma/k3dma.c
@@ -867,20 +867,6 @@ static int k3_dma_probe(struct platform_device *op)
 		}
 	}
 
-	irq = platform_get_irq(op, 0);
-	ret = devm_request_irq(&op->dev, irq,
-			k3_dma_int_handler, 0, DRIVER_NAME, d);
-	if (ret)
-		return ret;
-
-	d->irq = irq;
-
-	/* A DMA memory pool for LLIs, align on 32-byte boundary */
-	d->pool = dmam_pool_create(DRIVER_NAME, &op->dev,
-					LLI_BLOCK_SIZE, 32, 0);
-	if (!d->pool)
-		return -ENOMEM;
-
 	/* init phy channel */
 	d->phy = devm_kzalloc_objs(&op->dev, struct k3_dma_phy, d->dma_channels);
 	if (d->phy == NULL)
@@ -930,6 +916,16 @@ static int k3_dma_probe(struct platform_device *op)
 		vchan_init(&c->vc, &d->slave);
 	}
 
+	spin_lock_init(&d->lock);
+	INIT_LIST_HEAD(&d->chan_pending);
+	tasklet_setup(&d->task, k3_dma_tasklet);
+
+	/* A DMA memory pool for LLIs, align on 32-byte boundary */
+	d->pool = dmam_pool_create(DRIVER_NAME, &op->dev,
+					LLI_BLOCK_SIZE, 32, 0);
+	if (!d->pool)
+		return -ENOMEM;
+
 	/* Enable clock before accessing registers */
 	ret = clk_prepare_enable(d->clk);
 	if (ret < 0) {
@@ -937,6 +933,14 @@ static int k3_dma_probe(struct platform_device *op)
 		return ret;
 	}
 
+	irq = platform_get_irq(op, 0);
+	ret = devm_request_irq(&op->dev, irq,
+			k3_dma_int_handler, 0, DRIVER_NAME, d);
+	if (ret)
+		goto request_irq_fail;
+
+	d->irq = irq;
+
 	k3_dma_enable_dma(d, true);
 
 	ret = dma_async_device_register(&d->slave);
@@ -948,9 +952,6 @@ static int k3_dma_probe(struct platform_device *op)
 	if (ret)
 		goto of_dma_register_fail;
 
-	spin_lock_init(&d->lock);
-	INIT_LIST_HEAD(&d->chan_pending);
-	tasklet_setup(&d->task, k3_dma_tasklet);
 	platform_set_drvdata(op, d);
 	dev_info(&op->dev, "initialized\n");
 
@@ -959,6 +960,9 @@ static int k3_dma_probe(struct platform_device *op)
 of_dma_register_fail:
 	dma_async_device_unregister(&d->slave);
 dma_async_register_fail:
+	devm_free_irq(&op->dev, d->irq, d);
+	tasklet_kill(&d->task);
+request_irq_fail:
 	clk_disable_unprepare(d->clk);
 	return ret;
 }

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b177-v2-eff50a73f622

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

