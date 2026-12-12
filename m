Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048990;
	b=pdmPNRzh/1dU3K10n7OTPBd6WstGR5FnXnwKjNbBMOTA91T4PJqq+BYDaBtcLG2y3Ssl
	 fvKLrzrDGZrioFVK2AJrHjfzyNI5s+jip4hwm1vo46kLgYYDD9laM4MdWEu2Hr4Hg59hQ
	 5nWWIboM7xkygRRQ+K8A7OK5K3yF7asTp2SmW622SO/vqY8UdbovUl1LHPnty4IywDv2g
	 PnD3yKPS/bDkfxpnUxmgFRbltEhKINUT5LpmSOhtq8nJvT07b9VSq+MSoK53/cQC8PlGQ
	 ttFEnw4Z7cQCctgq+0C8gebI8hLb2Kl+h1BgcmzQvvZACvnvWu4hfWuZCKuXQQLrMTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048990;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=gZ/10aHrqlTAPVSC4iKiTdM1/EXTMT0+w06yJr2E3AM=;
	b=DZs96u5nU5XwUJ9EsgwGhjUwAeLNIqJy3OsreaMOajhYo0X7iAE4rz0gdc83a+LMVne/
	 MTQqvCzpChprKgMMgt1hEho2qytVvjoBB+KYK/XdqiTooQLVEH2Fty85YK9+BDVUBnnGh
	 7lTPMH4ihEXHcmkpvwkiVbB1P7UFQItPzMJSFkZyku9NcYpz+wQFtAMXUY0HRotVV5GWV
	 D1j341hQepnYGpmqXJfc4Xi2nVHuGbbZwI0PIvnjdVbEUAB0DyGCaz90HtcHGgK8IfcIe
	 dIFncehSxc5qBCIxmprZ/W4mrFESBgJUzEZdO2xLvH9B9+OMHZwXxPRwELe0/g6z3qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TUg3weU+;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF82E606A31A;
	Sat, 12 Dec 2026 04:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF82E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TUg3weU+
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9d4735;
	Sat, 12 Dec 2026 12:16:23 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Sangyun Kim <sangyun.kim@snu.ac.kr>,
	Kyungwook Boo <bookyungwook@gmail.com>
Subject: [PATCH] dmaengine: k3dma: set up the tasklet before requesting the IRQ
Date: Sat, 12 Dec 2026 12:16:20 +0800
Message-ID: <20261212041621.2911625-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26877606803a1kunm220daa52102134
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaThlLVhhLSxhDGUNKSBpDSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TUg3weU+BD9zepOR9jfLG/+Xq/ijM/j4c/UNfuYsVB5j3C0mnJf5T5PotU8Pw1jKVHba7aICEEbwmKaCJkbyhO8pVQxnvioIuXvbBgHAsr4g+3GIj0KxFaGEFOG1gfM5MNS370ADMXrQ5ivXfHSYcUMmfNpwxycbYGp/g4ICDLw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=gZ/10aHrqlTAPVSC4iKiTdM1/EXTMT0+w06yJr2E3AM=;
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
devm_request_irq(), and move the request, d->irq and the LLI pool below
the channel initialization, so that every field the handler and the
tasklet touch is ready before the line is unmasked.  The failure paths
are unchanged: a failed request still returns before the clock is
enabled, and a failure after it releases the IRQ through devres as
before.  The same window also covers the d->phy access at :226-227,
which alone would still leave d->task.func NULL.

Fixes: 8e6152bc660e69f526c6bf163ff0ebfdab90f6cf ("dmaengine: Add hisilicon k3 DMA engine driver")
Reported-by: Sangyun Kim <sangyun.kim@snu.ac.kr>
Link: https://lore.kernel.org/all/20260610104713.591381-1-jjy600901@snu.ac.kr/
Reported-by: Kyungwook Boo <bookyungwook@gmail.com>
Link: https://lore.kernel.org/all/20260610104713.591381-1-jjy600901@snu.ac.kr/
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/k3dma.c | 35 ++++++++++++++++++-----------------
 1 file changed, 18 insertions(+), 17 deletions(-)

Tested on v7.3 with KASAN and lockdep: the module under test was built
from the unmodified source, and a test module created the platform
device and the interrupt controller and injected one completion
interrupt while the probe was held after dma_async_device_register().
Without this change the guest died in tasklet_action_common() calling
through NULL in 4/4 runs; with this change the same injection produced
no report and the probe completed, in 1/1 run.  checkpatch --strict
reports no errors or warnings; the two alignment checks are on the moved
statements, whose indentation was left as it was.  This patch is the same
change as the version tested, applied to master b3b75d4f18c4; on master
only git am and checkpatch were run.

A reproducer is available privately on request.

diff --git a/drivers/dma/k3dma.c b/drivers/dma/k3dma.c
index 079dda13cf0c..1e07756e666f 100644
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
@@ -930,6 +916,24 @@ static int k3_dma_probe(struct platform_device *op)
 		vchan_init(&c->vc, &d->slave);
 	}
 
+	spin_lock_init(&d->lock);
+	INIT_LIST_HEAD(&d->chan_pending);
+	tasklet_setup(&d->task, k3_dma_tasklet);
+
+	irq = platform_get_irq(op, 0);
+	ret = devm_request_irq(&op->dev, irq,
+			k3_dma_int_handler, 0, DRIVER_NAME, d);
+	if (ret)
+		return ret;
+
+	d->irq = irq;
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
@@ -948,9 +952,6 @@ static int k3_dma_probe(struct platform_device *op)
 	if (ret)
 		goto of_dma_register_fail;
 
-	spin_lock_init(&d->lock);
-	INIT_LIST_HEAD(&d->chan_pending);
-	tasklet_setup(&d->task, k3_dma_tasklet);
 	platform_set_drvdata(op, d);
 	dev_info(&op->dev, "initialized\n");
 
-- 
2.43.0

