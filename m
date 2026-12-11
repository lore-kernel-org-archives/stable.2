Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016953;
	b=ByrJ4/AP4V9GaB2YvE2Rnh0qRW+DDFKVt9DNl7nGju0Ujw9DRf5YOnJo0Wtk8j8Y/VSp
	 VkmaH4boSkJKyyAnjhxGb90j2kHwGonm0zTWLXixfeHUDlh8oTp9OsCK0OFyOpT6ySMY3
	 YLaVJtA8w8cNlN5fa/7zbI/+2nKTpIpTjLCaITavBH9gN7lk5IMEvJvQuH0HrTSJuafXA
	 DeRrg9jb6dGyzhHHrIhx3ffuk5MoAbLpV7/bAZoU3FhQe3ZctGp6EQkhw5mv1l7iZecpF
	 kYWS+9F43mkcu850GS78aCr0HoFm5d++N2zBGxAXtwa2EEaOVHSFjWBqjwgM+XtPjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016953;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=trIl4+zq28NGEn7F7u+ReKbjxVpsui6uBhPB8N2RUJY=;
	b=TkygUGU4aLHDf/d9UXQjeSJcQezqjga71QMXDLKa2QOP912aMGrT49zxstzVQ8CLY02y
	 V28NXcIcRIIeyfEugbDIHStgQejgnaPvApItcxzKDqQr3G8ayqrGG1gRzFns//+tIrdMB
	 l/50cgHPopgH5XY8/4C3ROtVgRExg9yeEqwLJvG8fEYbAeUS/d9dx/vMofBjcJKFzKqR1
	 WdpU4e9SCJ1K6VQ/bg7Kmh0GiorcIbbfqNoBc2F3com7sYmfSiaUh8Kn2FU43bVp1wCds
	 HGvW4XqEVUpUjAF8juYKMxxe0bJspNCS6LOKUVVDxJQcpqnoHnGvKadK5YWjX7AjOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=XQjilxQO;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56DA606A31D;
	Fri, 11 Dec 2026 19:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=XQjilxQO
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2c6dd3;
	Sat, 12 Dec 2026 03:22:28 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: mpc512x: request IRQ after channel setup
Date: Sat, 12 Dec 2026 03:22:25 +0800
Message-ID: <20261211192227.2240386-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2668e8e5803a1kunmed81cfdcec877
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSk4ZVkIeQ09JTU0eSRhKSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=XQjilxQOZX2sWuEA1+zylUW5YGn6bk4FGbgXpiTYoNBldkwndL0CcuMQiCatgOvt5+wd8xB7jU5HDfAra/cA0rCeMzNhlHfN1n8TwEBsjWMn6HdnpAxPYlC0t5UpfgAzmI8VK7KhLE7Q884/cdxI2zpajpk9VwCtHuOFW2VwWQs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=trIl4+zq28NGEn7F7u+ReKbjxVpsui6uBhPB8N2RUJY=;
	h=date:mime-version:subject:message-id:from;

mpc_dma_probe() requests both interrupt lines before it initializes the
per-channel lists and locks that mpc_dma_irq() uses. request_irq() at
drivers/dma/mpc512x_dma.c:958 registers mpc_dma_irq(), while
spin_lock_init(&mdma->error_status_lock) is at :975,
INIT_LIST_HEAD(&mchan->active) at :1006, spin_lock_init(&mchan->lock)
at :1009 and tasklet_setup(&mdma->tasklet, ...) at :1013 (master
b3b75d4f18c4). mdma comes from devm_kzalloc_obj() (:910), so the lock,
list and tasklet fields are all zero while the handler is already
reachable.

__setup_irq() starts the line (kernel/irq/manage.c:1773) and publishes
the handler with *old_ptr = new (:1796) before request_threaded_irq()
returns, so an interrupt that arrives in that window runs mpc_dma_irq()
against the zeroed state. The handler takes
mdma->error_status_lock (:356), which lockdep reports as a non-static
key, and then mpc_dma_irq_process() takes mchan->lock (:329) and calls
list_splice_tail_init(&mchan->active, &mchan->completed) (:340). With
active.next == NULL, list_empty() compares it against &active, finds
them different and reports the list as non-empty, so __list_splice()
writes first->prev at include/linux/list.h:577, that is, at address 8.

The result is a NULL pointer write on the interrupt path. Trace from
the v7.3 test kernel with an unmodified mpc512x_dma module and the
interrupt injected as described below:

  BUG: KASAN: null-ptr-deref in mpc_dma_irq_process+0xc2/0x240 [mpc512x_dma]
  Write of size 8 at addr 0000000000000008 by task kworker/1:2/58
  Call Trace:
  <TASK>
  mpc_dma_irq_process+0xc2/0x240 [mpc512x_dma]
  mpc_dma_irq+0xb0/0x170 [mpc512x_dma]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_level_irq+0x120/0x250
  handle_irq_desc+0x60/0x80
  kick_work_fn+0x69/0x80 [kicker]
  process_one_work+0x59e/0xd00
  </TASK>
  BUG: kernel NULL pointer dereference, address: 0000000000000008
  Oops: Oops: 0002 [#1] SMP KASAN NOPTI

0x8 is the offset of prev in struct list_head; without KASAN the same
store faults and the kernel oopses.

Move both request_irq() calls to just after tasklet_setup() and before
the DMA registers are configured, so all the state the handler uses is
initialized first. The error paths stay valid: a failure in either
request_irq() reaches err_dispose2 or err_free1 before any register is
written, and err_free2 still frees both lines when
dma_async_device_register() fails.

Fixes: 0fb6f739bb612bc989d295056877374b749e721b ("dma: Add MPC512x DMA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep. The
driver is PowerPC-only, so mpc512x_dma was built out of tree on x86_64
from the unmodified v7.3 source, with out_8()/in_be32()/out_be32()
supplied by a compatibility header that is forced in with -include; the
driver source itself is not modified. The test uses a reserved page
(memmap=4K$0x10000000) as the eDMA register block, pre-filled with one
pending channel bit, a stub module that creates the device tree node
and an IRQ domain, and an interrupt injected from a work item through
generic_handle_irq(), which is the same dispatch path a level interrupt
takes but runs in process context. A kretprobe delays the probe for 3 s
after request_threaded_irq() returns, so the interrupt is delivered in
the window between request_irq() and the initialization. Unmodified
driver: the report above in 3/3 runs. With this patch applied the same
interrupt was delivered in the same window, mpc_dma_irq_process() was
entered with a nonzero status (is=0x1000000), and there was no report
in 1/1 run. The build has no new warnings, and checkpatch --strict
reports nothing on the diff.

A reproducer is available privately on request.

 drivers/dma/mpc512x_dma.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/dma/mpc512x_dma.c b/drivers/dma/mpc512x_dma.c
index f67421f2d6d3..094d420d1aa9 100644
--- a/drivers/dma/mpc512x_dma.c
+++ b/drivers/dma/mpc512x_dma.c
@@ -955,23 +955,6 @@ static int mpc_dma_probe(struct platform_device *op)
 	mdma->tcd = (struct mpc_dma_tcd *)((u8 *)(mdma->regs)
 							+ MPC_DMA_TCD_OFFSET);
 
-	retval = request_irq(mdma->irq, &mpc_dma_irq, 0, DRV_NAME, mdma);
-	if (retval) {
-		dev_err(dev, "Error requesting IRQ!\n");
-		retval = -EINVAL;
-		goto err_dispose2;
-	}
-
-	if (mdma->is_mpc8308) {
-		retval = request_irq(mdma->irq2, &mpc_dma_irq, 0,
-							DRV_NAME, mdma);
-		if (retval) {
-			dev_err(dev, "Error requesting IRQ2!\n");
-			retval = -EINVAL;
-			goto err_free1;
-		}
-	}
-
 	spin_lock_init(&mdma->error_status_lock);
 
 	dma = &mdma->dma;
@@ -1012,6 +995,23 @@ static int mpc_dma_probe(struct platform_device *op)
 
 	tasklet_setup(&mdma->tasklet, mpc_dma_tasklet);
 
+	retval = request_irq(mdma->irq, &mpc_dma_irq, 0, DRV_NAME, mdma);
+	if (retval) {
+		dev_err(dev, "Error requesting IRQ!\n");
+		retval = -EINVAL;
+		goto err_dispose2;
+	}
+
+	if (mdma->is_mpc8308) {
+		retval = request_irq(mdma->irq2, &mpc_dma_irq, 0,
+				     DRV_NAME, mdma);
+		if (retval) {
+			dev_err(dev, "Error requesting IRQ2!\n");
+			retval = -EINVAL;
+			goto err_free1;
+		}
+	}
+
 	/*
 	 * Configure DMA Engine:
 	 * - Dynamic clock,
-- 
2.43.0
