Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060830;
	b=5DGDU6yRvsRJnIhymj2coz056Dq/fEKgXTeBcp1bAK+xUsxTySBdJ9PSahJ4+SJtib/7
	 2YopimEbZfBpHjLABmf8Br34FNPcMy2bFi00V5HX5Hd4xV7StD6oap3nj6+88ikykyLze
	 73xOyrO+twcGGRAWUD08y9rJ28Zq9ZD3cFZz2Kt+acumnKzJZwKh0B6v2H3d1HPTOuIZN
	 5FF/8WxDQywsLFvnkwNz7BgIy9t1t9uTczlOdR5iS9L0rwGzxOx34QQU97IGKuOya9rLg
	 y3FkAOjIU4Q9gq53zt74dM+HgwGvN+3AckcUY/ahUegL2J1O0+u1WTYu1/xmLHxKpRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060830;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=KwZnib8WjO++O35ktkXo7M007E6d1kd8FbJx/n6pzlg=;
	b=L+RtrbyLsAMkLecZ2bauQeVPs+NvF/VbMhWMHcomfru+tJyVwqglHkdDgVYhoSkI+DFu
	 1eugSpLtQq6vNfJqoxq1blOdbgTTNjpYW362nuP8IGbSn0TB9OUE5zRHzQTzQjTXMIgfP
	 NijAgl9+AfFkhdeiHPpLr/ZOdxI6H4w8jKayi9HJMq93XYklFZ9Ev7eYZ5VBVNwvkRH/3
	 CPeYEawm0iSsSv6XWROjsrczgjW7a20b+Bqna3UkMyqRhs15uKIoTJs0kfRV1JPsQqS4P
	 xo7KUIbVuuw8/yHyr2xjIAYYN3+9jh/TMbMy7WANnln0E2qqHyGVJ/HkTES6cdzzkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="ddHpf/dL";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2E6606A31A;
	Sat, 12 Dec 2026 07:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ddHpf/dL
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac35a6d;
	Sat, 12 Dec 2026 15:33:43 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: pl330: initialize the DMAC before the IRQ request
Date: Sat, 12 Dec 2026 15:33:41 +0800
Message-ID: <20261212073342.3130174-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2692c0a9003a1kunm0e56288410b86a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSUJNVkkfSklPGk8fTU8aQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ddHpf/dL/7T5ty0hKstfHYednP3ITv8PaaR7N/LeOACQmKozeKcs5RXmdHveJYEfDrrgYe9vxIVOCjZLbvgPa+kHPJx/LAL8WfliP5QSea+2O5vgrfAngStKTdgoauZXFZ6Mal+OXbdozrg7NOdci9jBUwxHQKUob+Z+quxBgZM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=KwZnib8WjO++O35ktkXo7M007E6d1kd8FbJx/n6pzlg=;
	h=date:mime-version:subject:message-id:from;

pl330_probe() requests the interrupt before it initializes the parts of
the DMAC that the handler uses.  The IRQs are requested at
drivers/dma/pl330.c:3074 and pl330_add() is only called at :3087; it is
the function that does spin_lock_init(&pl330->lock) (:1967) and
tasklet_setup(&pl330->tasks, pl330_dotask) (:1986).  pl330 itself comes
from devm_kzalloc_obj() at :3027, so until pl330_add() runs the lock is a
zeroed spinlock_t and the tasklet has func == NULL.

The IRQs are enabled as soon as devm_request_irq() returns (flags 0, no
IRQF_NO_AUTOEN), so an interrupt delivered in that window reaches
pl330_irq_handler().  pl330_update() takes pl330->lock before it looks
at anything (:1650).  With pl330->pcfg.num_events still 0, the check at
:1676 reduces to "any set ES bit", so a set event bit sets
dmac_tbd.reset_dmac and jumps to updt_exit; :1736 then calls
tasklet_schedule(&pl330->tasks) on a tasklet that was never set up.
When the softirq runs, tasklet_action_common() takes the !use_callback
path and calls t->func(t->data), which is NULL (kernel/softirq.c:999).

On a v7.3 test kernel a DMAC that still reports an event bit at probe
time gives:

 INFO: trying to register non-static key.
 ...
  register_lock_class+0x6ae/0x7a0
  lock_acquire+0x187/0x2f0
  _raw_spin_lock_irqsave+0x40/0x60
  pl330_irq_handler+0x41/0x510 [pl330]
 ...
 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor instruction fetch in kernel mode
 Oops: Oops: 0010 [#1] SMP KASAN NOPTI
 RIP: 0010:0x0
 Call Trace:
  <IRQ>
  tasklet_action_common+0x187/0x200
  handle_softirqs+0xf8/0x570
  __irq_exit_rcu+0xf3/0x150
  sysvec_apic_timer_interrupt+0x70/0x80
  </IRQ>

Before f6f2421c0a1c, pl330_update() returned early while pi->pl330_data
was NULL (it is assigned in pl330_add()); that commit removed the early
return together with the struct merge and left the handler running
against a half-initialized DMAC.

Move the pcfg->periph_id assignment and pl330_add() ahead of the IRQ
loop so the handler always finds the lock and the tasklet set up.
pl330_add() only needs pl330->base and pl330->ddma.dev, both set before
this point.  On a failed request, free the IRQs already requested and
then call pl330_del() to undo pl330_add().

Fixes: f6f2421c0a1c ("dmaengine: pl330: Merge dma_pl330_dmac and pl330_dmac structs")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on a v7.3 x86_64 QEMU guest with KASAN, lockdep and CONFIG_DEBUG_LIST.
The test kernel has no CONFIG_ARM_AMBA, so drivers/amba/bus.c was built as a
module (its two initcalls folded into one, three symbols stubbed) and a test
module registered an amba_device for periphid 0x00041330 backed by a reserved
4 KiB page and a fake IRQ line.  drivers/dma/pl330.c was built from the
unmodified tree source (sha256 7241bf8e4258), with -DCONFIG_ARM_AMBA only to
work around the #ifdef in include/linux/amba/bus.h on x86_64.  A kretprobe on
devm_request_threaded_irq held probe for 1500 ms after the handler was
published, and the fake IRQ was raised from a timer/irq_work in hardirq
context throughout: 3/3 runs gave the two reports above, and with this patch
the same setup completed probe ("Loaded driver for PL330 DMAC-41330 ...
Num_Events-1") and powered down in 1/1 run.  Build with W=1 on the same
kernel: no new warnings before or after.  checkpatch --strict is clean.  The
order in pl330_probe() is unchanged on master, where the patch applies.

A reproducer is available privately on request.

 drivers/dma/pl330.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/pl330.c b/drivers/dma/pl330.c
index 977a9fde80ad..be36a5800c1b 100644
--- a/drivers/dma/pl330.c
+++ b/drivers/dma/pl330.c
@@ -3068,26 +3068,33 @@ pl330_probe(struct amba_device *adev, const struct amba_id *id)
 		}
 	}
 
+	pcfg = &pl330->pcfg;
+
+	pcfg->periph_id = adev->periphid;
+	ret = pl330_add(pl330);
+	if (ret)
+		return ret;
+
 	for (i = 0; i < AMBA_NR_IRQS; i++) {
 		irq = adev->irq[i];
 		if (irq) {
 			ret = devm_request_irq(&adev->dev, irq,
 					       pl330_irq_handler, 0,
 					       dev_name(&adev->dev), pl330);
-			if (ret)
+			if (ret) {
+				while (i > 0) {
+					i--;
+					devm_free_irq(&adev->dev, adev->irq[i],
+						      pl330);
+				}
+				pl330_del(pl330);
 				return ret;
+			}
 		} else {
 			break;
 		}
 	}
 
-	pcfg = &pl330->pcfg;
-
-	pcfg->periph_id = adev->periphid;
-	ret = pl330_add(pl330);
-	if (ret)
-		return ret;
-
 	INIT_LIST_HEAD(&pl330->desc_pool);
 	spin_lock_init(&pl330->pool_lock);
 
-- 
2.43.0

