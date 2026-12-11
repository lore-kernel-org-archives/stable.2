Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016975;
	b=U8aR1zWEDqJmGLLU9Cp0tJv+ehjaIloQPpnkK9+4K7GTja+EavFB0R8mJFwsq1+GMAms
	 e3ljG81MfZfYBauSQTqKBAFYSLm/AaRIaAjEdsZzMuaimDvNkQxwaNt6dc4uFLNd5WJvA
	 6i6PY0Znc0uTx3jiWcJif4yAHMJf+YDMMvlRnqghlbzNyR2na6CVBjUxh1jARMCVOeaaz
	 GJnqmcfJsVA42lsSaxqpoHri8NBjowNcCmeKScTgr87xMoIi1hXUWuNSEKM+XrKzG8w6I
	 PVpGkyOOemdzRTn4C4US8AIB/g9nS35h7qlA96xJdwpIRl2cSBIoWQOqqKD1d4/vtXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016975;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=+EX6LbxFMiPF0vwjtq7vdDR/JmqnWaeFTPd/X0bBgIE=;
	b=EDM1Nlh0TuEA9tgpjuq46iXgXfiunQpouNewd/U+AH6LD+1yTlRRoFy0Q/XKaAmf+BhY
	 e6HnQ+XFc6TDiuJcQXKQUT7JZEbDXdwGI+jQVA/FxWT4m36oEU+StEaM+9MXYQBgJEmi1
	 THyQ6hvQJabX83ZVMdVQE6USUolOHeLHHh4Za2+204ssvrhQ9+l8NXNRsgTAFlOAUGhpp
	 pZ7xNJqmWj8v3DoarphAlYl2RYRGy19viUH63cN4HlXT9LNTUvQZjuyfWUDxlUDahDBug
	 IhVPtPqi5CEetTdy7hBY/5dj3Qtb3Td2j+m+CdaQkYDIWitR7CPhb0jh4MvkbGzRM1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LrZPn8ex;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E97B606A31A;
	Fri, 11 Dec 2026 19:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E97B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LrZPn8ex
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2c7911;
	Sat, 12 Dec 2026 03:22:50 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: mv_xor_v2: fix NULL tasklet on early interrupt
Date: Sat, 12 Dec 2026 03:22:47 +0800
Message-ID: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2668ee40c03a1kunmc98d502fec8a6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGE0fVk1ITUkZQ05DS08eSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=LrZPn8exWmZRDZymapaOjPDiDaQWmct6S8P2wVKTyvh469VZ7OmtVhgDn3YJq61IXXlDA0NCWpncp7Z8UJa8TZtXAM43nFPRh9nhVEeXgZYGCTruFKhN9eDXiUjFVnPs59+bKwgqy3ILzFpDn5HKWbNzy7XKt1AWb2e95dCy9Ts=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=+EX6LbxFMiPF0vwjtq7vdDR/JmqnWaeFTPd/X0bBgIE=;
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

Request the IRQ after the tasklet, the descriptor rings, the lock, the
free list and the channel have been set up, right before the engine's
interrupt messaging and descriptor queue are enabled.  A failed
devm_request_irq() now takes the free_hw_desq path, which frees the
coherent descriptor ring and then falls through to free the MSI
interrupts; the tasklet has not been scheduled at that point.

Fixes: 19a340b1a820 ("dmaengine: mv_xor_v2: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/mv_xor_v2.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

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

This reproduced in 3/3 runs on the unmodified driver.  With this patch
applied the same test completed all 60 injections in 1/1 run, the driver
bound and probe finished, and the guest shut down cleanly.  The patched
driver builds with no new warnings with W=1 and with the default options.
The patch applies to master b3b75d4f18c4 and checkpatch --strict is
clean; it was not booted on that tree.

A reproducer is available privately on request.

diff --git a/drivers/dma/mv_xor_v2.c b/drivers/dma/mv_xor_v2.c
index 1920dcd5886e..6b91ab42b3e7 100644
--- a/drivers/dma/mv_xor_v2.c
+++ b/drivers/dma/mv_xor_v2.c
@@ -754,12 +754,6 @@ static int mv_xor_v2_probe(struct platform_device *pdev)
 
 	xor_dev->irq = msi_get_virq(&pdev->dev, 0);
 
-	ret = devm_request_irq(&pdev->dev, xor_dev->irq,
-			       mv_xor_v2_interrupt_handler, 0,
-			       dev_name(&pdev->dev), xor_dev);
-	if (ret)
-		goto free_msi_irqs;
-
 	tasklet_setup(&xor_dev->irq_tasklet, mv_xor_v2_tasklet);
 
 	xor_dev->desc_size = mv_xor_v2_set_desc_size(xor_dev);
@@ -833,6 +827,12 @@ static int mv_xor_v2_probe(struct platform_device *pdev)
 	list_add_tail(&xor_dev->dmachan.device_node,
 		      &dma_dev->channels);
 
+	ret = devm_request_irq(&pdev->dev, xor_dev->irq,
+			       mv_xor_v2_interrupt_handler, 0,
+			       dev_name(&pdev->dev), xor_dev);
+	if (ret)
+		goto free_hw_desq;
+
 	mv_xor_v2_enable_imsg_thrd(xor_dev);
 
 	mv_xor_v2_descq_init(xor_dev);
-- 
2.43.0

