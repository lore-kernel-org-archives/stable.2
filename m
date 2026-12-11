Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016925;
	b=xiDnQgowPs23sqS2OD/4Cm5m/RX9HjBLlAfMr9eKZdJ8P/TlrlI9xW54ThHSd8uRVKeE
	 o45Hp8nB/FDpmAaa5Y0hSs3tIJqRDM5i3MxboO5KFVShqWW9W3pjTJbdmYy5Y+iRnCjjG
	 Y7iPgTS8+ssE+zRSTjbsp7g2QqyVivIzfPBt02bHpkrzNFypfcYlBnxVlL/AG6K/4LYXG
	 fn+/nCT/JxKhLB+Lk5YUbKa+WJYQ+moNO6XQ+4h1XtI4LJlefjVB5eQ8KhNX1XsvUdRyO
	 xjNfUKTkA4zxFmkuWMSuE2be6pFAdayLWTlIkL7TxJEI4udrafUh1V10SC7eSKp2KBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016925;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=0nkrhOF4VqQghw7fyoF6rW/hT1LZ0hq2J5ho9v6SmI0=;
	b=vTN/WRa7eneD6txTjCtJW16GhlUQAJC3rrE1VVhQIazJgtoZbJzdPF9Hb6eBhE3DDdQ/
	 4VgWwNc1WdxTGBrGiPyaa3p85fkZDAeH4LJooBsZJM082cLig7DMbs2dxkEPlnzk9QVQW
	 RztjHlCTr/+PyNcG70pUzM2akd3sLo23md5omsBcScKk3cYN8Po2aU72X1dscm2G6z9om
	 64LvoiQ2UTAEjI1LNJ+finhxVOKPISCC8mlhmVzSq5rFG4ch6YJSeSW49RoafNUAeLqzw
	 DXp7s1BHYWe5lv/RLiv9E6+cUSqEbhgRgrUzH/u55jpjn3c5o4F70p8O3dNwiUlJv8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CnApGT2Q;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A241606A31A;
	Fri, 11 Dec 2026 19:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A241606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CnApGT2Q
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2c45d2;
	Sat, 12 Dec 2026 03:22:00 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: lgm: request the IRQ after the channel setup
Date: Sat, 12 Dec 2026 03:21:58 +0800
Message-ID: <20261211192159.2238842-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2668e230703a1kunmaae17d1aec81a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSRhKVhoZHhlPHhlMGR5NTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CnApGT2QUk4XonwiAfDuB066nSrd0O1wTHk8EpAki/j7QMLMv79syLe5iX7pFAYTzlPsTxjpIuGTw/IIeOsnt/ngyp4W7TSTGiizeBlC19xxDaCASBi3V+NOwscSJyjXvXZppWeccotLpnkp9+Cf7L75gfQaYMU0mmBivjjsfQk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=0nkrhOF4VqQghw7fyoF6rW/hT1LZ0hq2J5ho9v6SmI0=;
	h=date:mime-version:subject:message-id:from;

intel_ldma_probe() calls ldma_init_v22(), which requests the DMA interrupt
at drivers/dma/lgm/lgm-dma.c:1448, before the handler's state exists:
d->wq is allocated at :1453, d->chans at :1649, and each channel's work
and vchan are initialized at :1408 and :1410 by the loop that follows the
allocation.  d comes from devm_kzalloc_obj() at :1570, so d->chans is
still NULL while the handler is live.

devm_request_irq() starts the line and installs the action before it
returns: __setup_irq() calls irq_startup(desc, IRQ_RESEND, IRQ_START_COND)
at kernel/irq/manage.c:1773 and then links the action at :1796.  From that
point until the probe has allocated d->chans, an interrupt on the line
reaches dma_interrupt(): it reads DMA_IRNCR at :1124, takes
c = &d->chans[cid] at :1136, and dma_chan_irq() reads
c->vchan.chan.device at :1103.  With d->chans still NULL this is a NULL
pointer dereference in interrupt context, which kills the interrupted
task and can panic the machine.

 BUG: KASAN: null-ptr-deref in dma_interrupt+0xff/0x230 [glue]
 Read of size 8 at addr 0000000000000278 by task swapper/1/0
 CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <IRQ>
  dma_interrupt+0xff/0x230 [glue]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  handle_irq_desc+0x60/0x80
  fire_in_hardirq+0x21/0x40 [irq_stub]
  irq_work_single+0x94/0x110
  </IRQ>
 BUG: kernel NULL pointer dereference, address: 0000000000000278
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI
 RIP: 0010:dma_interrupt+0xff/0x230 [glue]

Move the request from ldma_init_v22() into intel_ldma_probe(), after
ldma_dev_init() resets the controller and clears the channel interrupts.
The new request is guarded by d->ver == DMA_VER22, the only version that
calls ldma_init_v22().  By this point d->chans, d->wq, every channel's
work and vchan, and the controller state are ready.  A failed request
returns before dma_async_device_register(); devres releases the managed
resources on probe failure as before.

Fixes: 32d31c79a1a4fbc48aab594a4dc9ffa087ab59a3 ("dmaengine: Add Intel LGM SoC DMA support.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/lgm/lgm-dma.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

Tested on the shared v7.3 KASAN + lockdep kernel.  The module was built
out-of-tree from the unmodified lgm-dma.c; the #include wrapper only adds
MODULE_LICENSE.  A stub module supplied a v2.2 controller's register page,
OF node and a virtual IRQ, and a kretprobe held the probe for 1.5 s after
devm_request_threaded_irq() returned while a timer injected channel 1
interrupts on CPU1.  Without this change the guest reported the KASAN
NULL dereference above and panicked in 3/3 runs; with this change the
same test completed 200 injections with no report in 2/2 runs.  The test
is synthetic: it demonstrates the ordering window and its consequence,
not a natural occurrence on hardware.  On master b3b75d4f18c4 the patch
applies with git am and checkpatch --strict reports no errors or
warnings.

A reproducer is available privately on request.


diff --git a/drivers/dma/lgm/lgm-dma.c b/drivers/dma/lgm/lgm-dma.c
index fb024946c8cf..2f72f94007d2 100644
--- a/drivers/dma/lgm/lgm-dma.c
+++ b/drivers/dma/lgm/lgm-dma.c
@@ -1445,11 +1445,6 @@ static int ldma_init_v22(struct ldma_dev *d, struct platform_device *pdev)
 	if (d->irq < 0)
 		return d->irq;
 
-	ret = devm_request_irq(&pdev->dev, d->irq, dma_interrupt, 0,
-			       DRIVER_NAME, d);
-	if (ret)
-		return ret;
-
 	d->wq = alloc_ordered_workqueue("dma_wq", WQ_MEM_RECLAIM |
 			WQ_HIGHPRI);
 	if (!d->wq)
@@ -1694,6 +1689,13 @@ static int intel_ldma_probe(struct platform_device *pdev)
 
 	ldma_dev_init(d);
 
+	if (d->ver == DMA_VER22) {
+		ret = devm_request_irq(&pdev->dev, d->irq, dma_interrupt, 0,
+				       DRIVER_NAME, d);
+		if (ret)
+			return ret;
+	}
+
 	ret = dma_async_device_register(dma_dev);
 	if (ret) {
 		dev_err(dev, "Failed to register slave DMA engine device\n");
-- 
2.43.0

