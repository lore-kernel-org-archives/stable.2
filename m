Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001338;
	b=v0UbPfmobGWrmW04b3O1O7kCfP9AcqBldddth0OP+JijdKMTHMsxpIzy+oBXdzCkmVB+
	 x8IVyxsScn56FtLQcg2YHJa4XHuLi7JddlPE+MuOQFGlj27aH6mE/TbRWm09ebgmNUeQY
	 Vlv1DyEchtUCm8fv/SDa99EQya7KzZU8DRUrOHjaWwplQx0+GjsiUVJmBlhdFyFqLExeV
	 raq1NZw8huX7j6Jf91njLQZRRryqkU5gtJrLw4O/eC3Tsycv1Cj4nXB4J/OrByC7jc38/
	 cLfuj5FLqKJvFaV/bVSUw00fcpBLiuFwifVvajKyeH5/0fd0RowiUmwEAGIth6I3W/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001338;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=tLqCsyKaeX0V/bd4qHSy9AbYNPf8UjU8/GqQeyUiwrE=;
	b=WGFO5lJSw6/ivOczLqza6biBoc6J5bS5XqNUcWjI2cjSf2cjQVlyMERliqJ2IweaOvcv
	 VLdRCCnDiw/JazmxTYi6RYyBEbAtaZskowmkaaFGR89wdqMJrFY/zCCxAHy9WQ/R2u6S7
	 /0IYpjFwLmWeHLZjDKU+Q5Zwz4V/n5SQ6Ny6vBNL9CJ7peJl9dOGmmnDL0WhVGwqlSr9v
	 Pb1v7KRAOczdWPpi9/TmZD6KHZxm4ODtHPXEgMP6KJW0dQXT/FFZjSVlWjuDexIAIZLPa
	 uC6lkY0287iYu7YwMdN7FdYCaYyMdTMgzxYxnoFhyOq0HyS5HGN/b4tNCvVd/M6kMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cHebYb0X;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71166606A330;
	Fri, 11 Dec 2026 15:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71166606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cHebYb0X
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709ebd286;
	Fri, 11 Dec 2026 23:02:12 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Suraj Gupta <suraj.gupta2@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Srinivas Neeli <srinivas.neeli@amd.com>,
	Alex Bereza <alex@bereza.email>,
	Marek Vasut <marex@nabladev.com>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: xilinx_dma: request channel IRQ after channel setup
Date: Fri, 11 Dec 2026 23:02:07 +0800
Message-ID: <20261211150211.1670341-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa265a047cc03a1kunm99a01e92e3067
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGUkaVkpPTR1OH04ZQkhCTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=cHebYb0XtjX+cdH2pa2CJifl9wFfS0fTZ17ch2b2yvTunQZ8+Q/p7cuQN3BnIDy8/+smn7lvkMxKifoBsYOP1MnhmdGkl2eq2qYDprO6H49dD+ik0GOYjbVLKxkVEnroBO7Lk2nXBAMvkFvCuKx0n9AHCF8jOidM8ORt0qsJlGw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=tLqCsyKaeX0V/bd4qHSy9AbYNPf8UjU8/GqQeyUiwrE=;
	h=date:mime-version:subject:message-id:from;

xilinx_dma_chan_probe() registers the channel interrupt handler with
request_irq() before chan->start_transfer is assigned and before the
channel tasklet is set up: request_irq() is at
drivers/dma/xilinx/xilinx_dma.c:3133, the start_transfer assignments
at :3141-3150 and tasklet_setup() at :3165 (master b83b037f934e).
From the moment request_irq() returns, xilinx_dma_irq_handler() can
run concurrently with the rest of the probe. If the DMA status
register reports a pending interrupt, for example leftover status
bits on a device after reset, the handler takes the FRM_CNT/DLY_CNT
branch and calls chan->start_transfer(chan) (:2036). That pointer is
still NULL at this point, because the channel is allocated with
devm_kzalloc(), so this is a NULL function pointer call in hard
interrupt context and it crashes the kernel.

Trace from a v7.3 KASAN test kernel with an unmodified xilinx_dma
module, on a synthesized platform device; the test environment
preloaded the channel status register with a pending IRQ bit, held
the probe thread for 3 s right after request_irq() with a kretprobe
and raised the interrupt in that window, as a device with leftover
status bits would:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor instruction fetch in kernel mode
 Oops: Oops: 0010 [#1] SMP KASAN NOPTI
 CPU: 1 UID: 0 PID: 87 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 RIP: 0010:0x0
 Call Trace:
  <IRQ>
  xilinx_dma_irq_handler+0x25c/0x270 [xilinx_dma]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_level_irq+0x120/0x250
  </IRQ>

On a real device the same crash happens whenever the interrupt fires
in this window while the status register carries an IRQ bit.

Move the request_irq() block after the start_transfer assignments and
tasklet_setup(), so the handler is registered only once the state it
uses is ready. The code between the old and the new position has no
failure exits, so the resource state at every existing failure path
is unchanged.

Fixes: c0bba3a99f07 ("dmaengine: vdma: Add Support for Xilinx AXI Direct Memory Access Engine")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/xilinx/xilinx_dma.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
xilinx_dma module built from an unmodified v7.3 source: a test environment
synthesized the platform device, preloaded the channel status register with
a pending IRQ bit, held the probe thread for 3 s right after request_irq()
with a kretprobe and raised the interrupt in that window, producing the
crash above in 3/3 runs.  With this patch applied the same test gave no
oops in 1/1 run and the probe ran to completion; there are no new compiler
warnings with W=1, and checkpatch --strict is clean on master b83b037f934e.

diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
index b89f2c3c1579..39f25e91c0ca 100644
--- a/drivers/dma/xilinx/xilinx_dma.c
+++ b/drivers/dma/xilinx/xilinx_dma.c
@@ -3126,17 +3126,6 @@ static int xilinx_dma_chan_probe(struct xilinx_dma_device *xdev,
 
 	xdev->common.directions |= BIT(chan->direction);
 
-	/* Request the interrupt */
-	chan->irq = of_irq_get(node, chan->tdest);
-	if (chan->irq < 0)
-		return dev_err_probe(xdev->dev, chan->irq, "failed to get irq\n");
-	err = request_irq(chan->irq, xdev->dma_config->irq_handler,
-			  IRQF_SHARED, "xilinx-dma-controller", chan);
-	if (err) {
-		dev_err(xdev->dev, "unable to request IRQ %d\n", chan->irq);
-		return err;
-	}
-
 	if (xdev->dma_config->dmatype == XDMA_TYPE_AXIDMA) {
 		chan->start_transfer = xilinx_dma_start_transfer;
 		chan->stop_transfer = xilinx_dma_stop_transfer;
@@ -3164,6 +3153,17 @@ static int xilinx_dma_chan_probe(struct xilinx_dma_device *xdev,
 	/* Initialize the tasklet */
 	tasklet_setup(&chan->tasklet, xilinx_dma_do_tasklet);
 
+	/* Request the interrupt */
+	chan->irq = of_irq_get(node, chan->tdest);
+	if (chan->irq < 0)
+		return dev_err_probe(xdev->dev, chan->irq, "failed to get irq\n");
+	err = request_irq(chan->irq, xdev->dma_config->irq_handler,
+			  IRQF_SHARED, "xilinx-dma-controller", chan);
+	if (err) {
+		dev_err(xdev->dev, "unable to request IRQ %d\n", chan->irq);
+		return err;
+	}
+
 	/*
 	 * Initialize the DMA channel and add it to the DMA engine channels
 	 * list.
-- 
2.43.0

