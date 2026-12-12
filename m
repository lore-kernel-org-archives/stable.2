Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047437;
	b=AnlNjjXULlrN7uzimfkvJYwDJ8Krlk2q8vh5zTv7MhMOdlIDFdXb2VjCOc5DJzllQ9eM
	 3sQfIXNBZIkUHvH/+VOh1i9fWITOeC5wGRKbOD1THecSjxq6AMUV3SUzdWpPrXg/DA4va
	 iYj9qFPnQL2znAgrCDCKh+WIAfyMeQip7k2P2jWoKM88KO42TaBBl2FWl5iTgS22inqf2
	 Qjnz9kLI0EFdR7/64dNh76W0RcgazsGLKROrXi5kCIuUIFAvjXB9JhdcFIA/xXEH+SprF
	 yfr1AkqXcf56FQX8m3sg85zh6vbdH6arqnnsIUnaVIn3IHcQXJheQ75obnPa0gONdOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047437;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=FZF6Pl5AZednAWHj8UiQrwFHeWShbMIrWh/BeLxn64w=;
	b=awgi5fbcEoLx+3a9ZCct9Nk1BdZU9tlyPwSHhNR7JI5p7E0szYHPpyRvtkRfu1YeO9cW
	 zxb8S+uVwbG0Sgg/2pt5vrC66bOwzyBkvXk9qE3M6IUrVYqBiZRBVqhZhZ9aUXJ9YvUT1
	 82B1L7SU0xDkzW1/yZL6mxbi1E0hmlal1iKG/7ZAlKXFBexZnOv3ad8FLMRg0NXcbkHdm
	 P2S31QsE+h1m9VV0mNct8lE9h2HdDwSStUab1evHyR1NoRjW2x7m7ucBaw2Q2Sdp2zVaa
	 h4SvW4pRrCSNHthakhJjP+OkLBJgyuqZe7Z6cDK8U2Dx4F/QsCT30iJgLWdI9xEjiKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YvyBvmNA;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE52B606A327;
	Sat, 12 Dec 2026 03:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE52B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YvyBvmNA
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a97c61b;
	Sat, 12 Dec 2026 11:50:32 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: ti: vpe: request IRQ after the slice is initialized
Date: Sat, 12 Dec 2026 11:50:29 +0800
Message-ID: <20261212035030.2885262-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2685fb43b03a1kunmb9bf8207100ace
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT0JLVh5PQxgdSB8YHR8aH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=YvyBvmNAQ7Di8kmykeVpyqfywPm1qwuWzx1f8rcyqYZQLA+hcmpxcRiLgeGNi2Cy6CbMPHoI3FQsBrQl1MFVLw13X/qlbRc1UDZg8oQSXnVye4+LHA9kAYHmFr8xlP8OmBISbIJgPYFNcmrfDgXSTxGIXBHvKsalwWc2/i3uVyg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=FZF6Pl5AZednAWHj8UiQrwFHeWShbMIrWh/BeLxn64w=;
	h=date:mime-version:subject:message-id:from;

vip_probe_slice() registers vip_irq() with devm_request_irq() before it
fills in the slice data that the handler reads:

	ret = devm_request_irq(&pdev->dev, dev->irq, vip_irq, 0, ...)  :3502
	...
	dev->shared = shared;                                          :3515
	vip_top_reset(dev);                                            :3518
	dev->parser = parser;                                          :3530

The IRQ is requested without IRQF_NO_AUTOEN, so __setup_irq() starts it
and the handler can run on another CPU as soon as devm_request_irq()
returns.  vip_irq() only checks dev->shared (:1189), which is set at
:3515, so between :3515 and :3530 the handler passes that check while
dev->parser is still NULL.  If the slice status register has the parser
interrupt bit set, vip_irq() calls handle_parser_irqs() (:1203), which
does reg_read(parser, VIP_PARSER_FIQ_STATUS) at :1090 and dereferences
the NULL dev->parser:

 BUG: KASAN: null-ptr-deref in vip_irq+0x239/0xe80 [ti_vip]
 Read of size 8 at addr 0000000000000000 by task vip_irq_fire/80

 Call Trace:
  <TASK>
  vip_irq+0x239/0xe80 [ti_vip]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  </TASK>

Nothing in vip_probe_slice() disables the slice interrupt source or
clears its status word, so the handler sees whatever the reset default or
the bootloader left enabled and pending.  A parser interrupt that is both
pending and enabled when devm_request_irq() returns is delivered to the
handler inside the window above.

Request the IRQ at the end of vip_probe_slice(), after the parser,
scaler and CSC blocks of the slice have been allocated and published, so
that the handler cannot run before those are set and the 200-250 us wait
in vip_top_reset() no longer overlaps a live handler.  dev->ports[] is
filled later, from vip_probe_complete() through alloc_port(), and is not
covered by this change.  Earlier allocation failures now happen before
the IRQ exists, so probe has nothing extra to unwind; a failing
devm_request_irq() returns the error and the driver core releases the
devres allocations as before.

Line numbers above are v7.3 line numbers; the same statements sit at the
same line numbers on master b3b75d4f18c4.

Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
ti-vip.ko built out of tree from the unmodified v7.3 sources.  The device
is synthetic: a reserved MMIO page (memmap=64K$0x10000000) holding the
VIP PID and a latched parser status bit, two virtual IRQs from
irq_alloc_descs(), and a CPU1 kthread raising the slice-0 IRQ through
generic_handle_irq().  The stub never writes VIP_INT0_ENABLE0, so the
line stands for a source that is both pending and enabled.  The
unmodified module produced the report above in 4/4 runs.

Those runs also loaded a 2000 ms kretprobe (max_hits=2) on
usleep_range_state().  Hit #1 is the return of its call in
vip_top_vpdma_reset() (vip.c:524), before any slice is probed; hit #2 is
the return of its call in vip_top_reset() (vip.c:502) inside the window.
In all four runs the report came after hit #1 resumed and before hit #2
fired, i.e. from the natural 200-250 us wait with no stall active; no run
without kprobe_widen.ko was made.

With this patch applied, the same test ran the full IRQ storm with no
report in 1/1 run, and hit #2 did fire and stall the rest of the window.
Both builds are warning-free with W=1.  On master b3b75d4f18c4 the patch
applies cleanly and checkpatch --strict reports nothing for the diff.

A reproducer is available privately on request.

 drivers/media/platform/ti/vpe/vip.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
index 9f71cf0ffa6a..2ebc5f7af522 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3499,11 +3499,6 @@ static int vip_probe_slice(struct platform_device *pdev, int slice)
 	if (dev->irq < 0)
 		return dev->irq;
 
-	ret = devm_request_irq(&pdev->dev, dev->irq, vip_irq,
-			       0, VIP_MODULE_NAME, dev);
-	if (ret < 0)
-		return ret;
-
 	spin_lock_init(&dev->slock);
 	mutex_init(&dev->mutex);
 
@@ -3553,6 +3548,11 @@ static int vip_probe_slice(struct platform_device *pdev, int slice)
 	csc->pdev = pdev;
 	dev->csc = csc;
 
+	ret = devm_request_irq(&pdev->dev, dev->irq, vip_irq,
+			       0, VIP_MODULE_NAME, dev);
+	if (ret < 0)
+		return ret;
+
 	return 0;
 }
 
-- 
2.43.0

