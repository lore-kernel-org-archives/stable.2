Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008200;
	b=jQbehyHoqkmpbDff8lLW7TE+PVdlrcqJZ72nEx4pxdN/k0DGWJKaqB3NI99DhWnxNWbl
	 ZFSYxkc+H3rqqISqDmkVRAPwno2cfqLHSO28G02WGerPbtRRcqtRUkonVvH9xM/1xxT5v
	 rtEpLSOnUY/eJ8AamzRMTvNMn37Lm/xhzZBVs9oLBrVcllH5WMzOW6NxyoRFmSLQ7/KiM
	 1RXuXPA8FTihrNBU7rURJLM0MKyzbbksyl6+vuOzsb9rBsb9x30bVyhAGVRYPo39qQyRI
	 l6oWJ5aXGwHeis0XVz7b9si9U0v5WiMxTVOMQJ1qZXysTzX0yUODBM/OUC1GdJXvrCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008200;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=4yBV8jMBr9pbrXqXIn6yqcEWpR82ccam33aVm2fFj+8=;
	b=Otiz2/t8BhtXi9lT1D7K+vQwSYcEs4v/WoqaVRifGBbtzxLgnzowijb3d7zWvdtMRF62
	 7zEg4vbHNVhoripnx8CA5V2LgxRjtZx0X6rEzezrj4hOxjgLLHcFuKINELXWdbSFDCl89
	 w4WdDPi0GdBSw1zb+MQbefFZRYAN6Gq8yjihQ9SeNwt/WAL/82lVBJtElL/1v4tcRUBRl
	 qIUYQnWuhqZIUog+AK1tbqw0zD3WNLgSi8z7IhKC3uxW/LqqeGScWFSj647h895PPxHZA
	 dytlLX9XqB7NgpF+i8DxnzXVnKumDfSQT0d8PrqLUsUfTjlXifMNok6niR7EXZ1tZ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gSVGIIDz;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A14606A31A;
	Fri, 11 Dec 2026 16:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gSVGIIDz
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a09a03a;
	Sat, 12 Dec 2026 00:56:32 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Sangyun Kim <sangyun.kim@snu.ac.kr>,
	Kyungwook Boo <bookyungwook@gmail.com>
Subject: [PATCH] media: ngene: initialize locks before requesting the IRQ
Date: Sat, 12 Dec 2026 00:56:24 +0800
Message-ID: <20261211165630.1905331-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26608f30803a1kunmfc1680ade758b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTEIdVkoeShoeHk0aSx9PTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gSVGIIDzj0uPLdWSD7rbtm8QDqWHFOfI4aqUwux1+ggVADaUOo8nxM0tFUKVzZuvv63ZSJ+pesM8nre5jluqGWKRkHkGvWfwJsI46NYTBTlmjATZVKmLKop7AjvRMXOp5mUBnRSgJ16pVE/M1cb6Fd+ZGox28Swr6K665zp8bnk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=4yBV8jMBr9pbrXqXIn6yqcEWpR82ccam33aVm2fFj+8=;
	h=date:mime-version:subject:message-id:from;

ngene_start() registers irq_handler with request_irq() before it
initializes dev->cmd_wq, dev->cmd_lock and the per-channel state locks.
IRQF_SHARED makes __setup_irq() enable the interrupt line before
request_irq() returns, so on a shared line an interrupt from any device
can run irq_handler() while those fields are still zero-initialized (the
ngene struct is vzalloc()ed). With BootFirmware == 0 the handler
immediately takes spin_lock(&dev->cmd_lock) on that uninitialized lock:
under lockdep this triggers "INFO: trying to register non-static key",
under CONFIG_DEBUG_SPINLOCK it triggers "BUG: spinlock bad magic", and
on production kernels the handler silently operates on an
uninitialized lock and waitqueue.

Trace from a v7.3 lockdep test kernel with an unmodified ngene module
bound to a QEMU e1000 PCI stub via new_id; a test module raised INTx on
the shared line while request_irq() was registering the handler:

 INFO: trying to register non-static key.
 CPU: 0 UID: 0 PID: 95 Comm: sh Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <IRQ>
  register_lock_class+0x6ae/0x7a0
  __lock_acquire+0xa1/0x1c40
  lock_acquire+0x187/0x2f0
  _raw_spin_lock+0x31/0x40
  irq_handler+0xed/0x360 [ngene]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_fasteoi_irq+0x15f/0x3d0
  common_interrupt+0x79/0x90
  </IRQ>
  <TASK>
  __setup_irq+0x6f2/0xd60
  request_threaded_irq+0x152/0x210

The lock at irq_handler+0xed is dev+0x410, offsetof(struct ngene,
cmd_lock), reached while __setup_irq() was still running, i.e. before
spin_lock_init() executed.

Move the waitqueue and spinlock initialization block above
request_irq() so the locks are valid before the handler can run. The
request_irq() failure path is unchanged (it still returns before any
further setup).

Reported-by: Sangyun Kim <sangyun.kim@snu.ac.kr>
Reported-by: Kyungwook Boo <bookyungwook@gmail.com>
Link: https://lore.kernel.org/all/20260610111812.669938-1-jjy600901@snu.ac.kr/
Fixes: dae52d009fc9 ("V4L/DVB: ngene: Initial check-in")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/pci/ngene/ngene-core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

Tested on the v7.3 shared forensic kernel (commit c03c1a14507d, KASAN +
lockdep + CONFIG_DEBUG_SPINLOCK), with the ngene module built
out-of-tree with DVB support: with the unmodified module the interrupt
hit irq_handler() before spin_lock_init() and produced "INFO: trying to
register non-static key" in 3/3 runs; with the patched module the same
setup produced no such report in the negative-control run. No kernel
code was modified during reproduction. On torvalds/master
(b83b037f934ea2bc) only git am and checkpatch.pl were run.

A reproducer is available privately on request.

diff --git a/drivers/media/pci/ngene/ngene-core.c b/drivers/media/pci/ngene/ngene-core.c
index db6796240bce..2a5fb19ffb0d 100644
--- a/drivers/media/pci/ngene/ngene-core.c
+++ b/drivers/media/pci/ngene/ngene-core.c
@@ -1314,12 +1314,6 @@ static int ngene_start(struct ngene *dev)
 	pci_set_master(dev->pci_dev);
 	ngene_init(dev);
 
-	stat = request_irq(dev->pci_dev->irq, irq_handler,
-			   IRQF_SHARED, "nGene",
-			   (void *)dev);
-	if (stat < 0)
-		return stat;
-
 	init_waitqueue_head(&dev->cmd_wq);
 	init_waitqueue_head(&dev->tx_wq);
 	init_waitqueue_head(&dev->rx_wq);
@@ -1330,6 +1324,12 @@ static int ngene_start(struct ngene *dev)
 	spin_lock_init(&dev->cmd_lock);
 	for (i = 0; i < MAX_STREAM; i++)
 		spin_lock_init(&dev->channel[i].state_lock);
+	stat = request_irq(dev->pci_dev->irq, irq_handler,
+			   IRQF_SHARED, "nGene",
+			   (void *)dev);
+	if (stat < 0)
+		return stat;
+
 	ngwritel(1, TIMESTAMPS);
 
 	ngwritel(1, NGENE_INT_ENABLE);
-- 
2.43.0

