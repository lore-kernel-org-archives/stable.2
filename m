Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017174;
	b=GsDJbJWfpbKDjT4jS/RdPnLh5aC7mYe6yFuPVJD0uiESh6RvGHF0FSojL/9hWVWFFwST
	 EU+qF8yujylwPaIifzAWMw6vVvoKd2aaEtYfKMsRfzapkEjmiwwLAytDuftZB0z2vMbQP
	 A85xH4ZbYABgTtw9hf2afBnnYBH+4FCyiOrNK2LLPuCZuO75T7xPEOm9v6GVh50MT7Owy
	 lHvtaeiUwjE8Nbsh8ToxD7XKo+Y1M/Z2NGORmXYFZedErc8wEftaLtZZ4Z5gTvCx/f9hB
	 KTNxmlKVjAp+PZdZ+HlFWIqSfZ7QFE4r5ur34LDXMOy2+GVURKg57dvrRrMQ/nWodgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017174;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=enptkCBbgaYuQGBeCz4kHur9aTPUhPKoRsmfxI4zJY0=;
	b=41k6xmaxhH3KkJqzQxmBunNuReCXwweIm+3Z0WoU+kWGNLIM4Km9kcrBZm+/vKB0kbEl
	 WoV2PCF5LwjwcZu/YmAB+nldCsZAc1Lzl/02B3UDbugATl4iTUDuA7S3q4XHRKF0mp5Ew
	 qVSZpkTXdMuUHaDVFJXXy/kEUs+BxIpamwYMKp+PEKzlcFZVRB31ZnfdOhc4/rYhxeB3q
	 Oiz/9+MShuLLLdBkqNkBSqHoq9+ptPJoaupxmebC3aue/KGOtS7gi7967z2cTbTo6WUAB
	 tJmpaxoVpB6mVgZRkdUosjfYEtAkSByx4j+ERKCqdoWKFb0Erwca0szMc0VOPYsX07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UU2LjSlS;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C32606A31A;
	Fri, 11 Dec 2026 19:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UU2LjSlS
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2d33db;
	Sat, 12 Dec 2026 03:26:08 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	linux-kernel@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] mailbox: bcm2835: fix NULL deref in IRQ handler during probe
Date: Sat, 12 Dec 2026 03:26:05 +0800
Message-ID: <20261211192607.2249341-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26691e9e703a1kunm14a3a567eca7e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0gYVh8dHh0aS0xCQxpOQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=UU2LjSlSscQbC7leEbPiis/lzwbNhkJ83l3G3eqwvWz0aHHiZiewtSoBn5RvY6FigHnYMth8wlVI+rY2GtI8J1OuumZJDp4y0V9qxld5Wys9vX/wuN9CZ9CEGgv+sULju0/HRpdVpduX+6+tX7Hm5zIs5wlHfC/GGE9nWmSxa4k=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=enptkCBbgaYuQGBeCz4kHur9aTPUhPKoRsmfxI4zJY0=;
	h=date:mime-version:subject:message-id:from;

bcm2835_mbox_probe() calls devm_request_irq() at
drivers/mailbox/bcm2835-mailbox.c:159 and allocates
mbox->controller.chans at :170 (master b3b75d4f18c4).  The request passes
IRQF_NO_SUSPEND but not IRQF_NO_AUTOEN, so __setup_irq()
(kernel/irq/manage.c:1771) starts the line before devm_request_irq()
returns and the handler can run while probe is still between the two
statements.

bcm2835_mbox_irq() takes &mbox->controller.chans[0] (:70) and hands it
to mbox_chan_received_data() (:75), which dereferences chan->cl
(drivers/mailbox/mailbox.c:152).  chans is NULL in that window, so the
first access is a read of struct mbox_chan.cl at offset 16 of a NULL
pointer:

 BUG: KASAN: null-ptr-deref in mbox_chan_received_data+0x1c/0x50
 Read of size 8 at addr 0000000000000010 by task repro/85
 Call Trace:
  <TASK>
  mbox_chan_received_data+0x1c/0x50
  bcm2835_mbox_irq+0x8b/0xe0 [bcm2835_mailbox]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_level_irq+0x120/0x250
  handle_irq_desc+0x60/0x80
  ...
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

The interrupt is level-triggered and probe neither clears the pending
message nor the receive enable bit, so the window is reached when the
firmware or a previous kernel (kexec) leaves MAIL0_CNF bit0 set and a
message in the FIFO before the driver binds.  Nothing on the path checks
chans, the controller registration or chan->cl; the MAIL0_STA
FIFO-not-empty test (:72) is the condition that lets the handler
proceed, not a guard, and probe and the handler share no lock.  A driver
binding is required, so an unprivileged user cannot reach this.

Moving the allocation earlier is not enough on its own: chan->cl is set
only by __mbox_bind_client() (drivers/mailbox/mailbox.c:367), and no
client can bind before devm_mbox_controller_register() at :174, so cl is
NULL for the whole window wherever chans is allocated.  Clear MAIL0_CNF,
which gates the receive interrupt, before the handler is installed - the
write bcm2835_shutdown() already does at :106 - and move the chans
allocation and the rest of the controller setup ahead of
devm_request_irq().  bcm2835_startup() (:97) enables the interrupt again
once a client is bound, and by then cl is set.

Fixes: 0bae6af6d704 ("mailbox: Enable BCM2835 mailbox support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/mailbox/bcm2835-mailbox.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
bcm2835-mailbox module built out of tree from an unmodified v7.3 source
and bound to a stub platform device.  A kretprobe held the probe for 3 s
right after request_threaded_irq(); inside that window a stub kernel
thread called generic_handle_irq() on the line, the same path into the
driver as a hard interrupt (handle_level_irq -> handle_irq_event ->
__handle_irq_event_percpu -> action->handler).  The report above appeared
in 4/4 runs.  With this patch the same test gave no report in 2/2 runs
(the stub observed MAIL0_CNF cleared by the driver and did not deliver).
The two failure returns left in probe (the chans allocation and
devm_request_irq) both unwind through devm; no new resource needs to be
released by hand.  checkpatch --strict reports 0 errors, 0 warnings and
1 check (the alignment of the moved devm_request_irq() continuation
line), the same check checkpatch reports on the unmodified file.  The
order is the same on master b3b75d4f18c4, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/mailbox/bcm2835-mailbox.c b/drivers/mailbox/bcm2835-mailbox.c
index 0ca75c378a60..8098371e1545 100644
--- a/drivers/mailbox/bcm2835-mailbox.c
+++ b/drivers/mailbox/bcm2835-mailbox.c
@@ -155,11 +155,7 @@ static int bcm2835_mbox_probe(struct platform_device *pdev)
 
 	spin_lock_init(&mbox->lock);
 	mbox->regs = regs;
-
-	ret = devm_request_irq(dev, irq, bcm2835_mbox_irq,
-			IRQF_NO_SUSPEND, dev_name(dev), mbox);
-	if (ret)
-		return ret;
+	writel(0, mbox->regs + MAIL0_CNF);
 
 	mbox->controller.txdone_poll = true;
 	mbox->controller.txpoll_period = 5;
@@ -172,6 +168,11 @@ static int bcm2835_mbox_probe(struct platform_device *pdev)
 	if (!mbox->controller.chans)
 		return -ENOMEM;
 
+	ret = devm_request_irq(dev, irq, bcm2835_mbox_irq,
+			IRQF_NO_SUSPEND, dev_name(dev), mbox);
+	if (ret)
+		return ret;
+
 	return devm_mbox_controller_register(dev, &mbox->controller);
 }
 
