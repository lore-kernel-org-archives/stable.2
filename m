Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050612;
	b=5XyiU+k5DiQ9x54due50DybC57541kjM/WRGJ2I8nnnbbci41rTYy59PptZfsvAJrt+L
	 6jM41qYn4UnEv7DZkPeKU0CBhcmm6taFLhW6B2OgvJK++Qs7xqsyzNW2qJ2DoJTpcOtBz
	 wMGLlPFBzkQW9CY516D3y4MHUHyIF2c8KXwij5REHfNU5WHbD6pcHP5cs4dKi15ZcV/LX
	 eP0ewgqGankGZkbVXyxf1XEdSqt9w9D+z9K3BHQIiwwj2/y+Du+gFJZaocFfDNrH7cd6p
	 XVX5fHWWxKJLxK1Qfe3O62bFkhGRGGpE93YPIpTjk6z0AEB43xdrPCmkrQvqcmmMZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050612;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Yhho5p2UI5nSnxdoUm/vXreWS7cOCRmCwLk4PgBceZ0=;
	b=DW7jjJcz+XOwx6xZB+Tvp3M8jMZecwzUtRAWEKNZwiB8K7Va0gA8ywPXiGGpcc2j/62Q
	 LpwUZpuOtMX4rgY7DQmIa3i/Ky49UW8ksHjU/UIEHhKykM1hdgNO2UqPqtvJ7zXploOWm
	 jtcYQNy3JnrvVcmjd1XePOAk38sUETVQSnvwKs1gwxgC+pkegIZG8IZN+L8kMfbem7APn
	 5lObTU1ys0SsZu6e1pRYKLZR4U+uLatkwbKNGkrpvLqa1Z1t6RZsPo9Nt1stXHcWsA8Iz
	 bkLZu5n3lC2EpaCidiOWDPP0dTtL7cdKiGhLrplP8V3BRkgI8EPRY3SKcUDmXHJeQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ddrWp8Kx;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98118606A31A;
	Sat, 12 Dec 2026 04:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98118606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ddrWp8Kx
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa25a48;
	Sat, 12 Dec 2026 12:43:27 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: "Maciej W . Rozycki" <macro@orcam.me.uk>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] FDDI: defza: Initialise ring_rmc_tx_size before requesting the IRQ
Date: Sat, 12 Dec 2026 12:43:25 +0800
Message-ID: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26890276b03a1kunm70fca0e2103650
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQhkaVkwaTEsYSRkYGEkZT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ddrWp8Kxnurx2BEVLxGYuLd1XeqKjJZ9qfweU1kY/U94tLfvJoQdHcMcRJawk66g3VQeWB9Aya9HCRfk7F0CwCjdWA8m6ieORZD0KOxea0ArrrNqEbgxXot+qKvAIvl/9K49/G9Buv5eex4j4dxv7vvMuGOsfFMPxCGSbatJjQU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Yhho5p2UI5nSnxdoUm/vXreWS7cOCRmCwLk4PgBceZ0=;
	h=date:mime-version:subject:message-id:from;

fza_probe() requests the shared interrupt handler before it initializes
fp->ring_rmc_tx_size; that field stays 0 until the later assignment of
FZA_RING_TX_SIZE because the netdev private area is zero-initialised at
allocation.  The handler is therefore live during that window with a
zero ring size, and any TX_DONE event delivered in the window (e.g. an
event pending on the line when the handler is installed) makes fza_tx()
execute a division by fp->ring_rmc_tx_size.  The driver's own comment
already notes that transmit done interrupts can trigger during reset,
which is one way a TX_DONE event can be pending at request_irq()
time.  The resulting divide error raises an oops in interrupt context,
which panics the kernel ("Fatal exception in interrupt"):

  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
  CPU: 0 UID: 0 PID: 85 Comm: insmod Tainted: G  O  7.3.0 #1 PREEMPT(lazy)
  RIP: 0010:fza_interrupt+0xf8e/0x1780 [defza]
  RAX: 00000000ffffffff RBX: 0000000000000000
  Call Trace:
   <IRQ>
   __handle_irq_event_percpu+0x115/0x430
   handle_irq_event+0x59/0xc0
   handle_simple_irq+0xdf/0x100
   resend_irqs+0xac/0xe0
   tasklet_action_common+0x187/0x200
   handle_softirqs+0xf8/0x570
   __irq_exit_rcu+0xf3/0x150

  Kernel panic - not syncing: Fatal exception in interrupt

Found by a static analysis of interrupt-request ordering in drivers.

Move the existing initialisation of fp->ring_rmc_tx_size (with its
comment) above the request_irq() call.  The assignment only writes the
constant FZA_RING_TX_SIZE and is later overwritten with the value read
back from the adapter's init command, so moving it changes nothing
else.

Fixes: 61414f5ec983 ("FDDI: defza: Add support for DEC FDDIcontroller 700 TURBOchannel adapter")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on the v7.3-based debugging kernel (KASAN + LOCKDEP) used to
reproduce the bug.  The natural window is only the few microseconds
between request_irq() and the assignment, so the test widens it: a
test-only kprobe module busy-waits 5 s on return from
request_threaded_irq(), and a stub TURBOchannel device raises a
TX_DONE interrupt every 20 ms so one lands inside the window.
Without the patch, three consecutive runs of this test each hit the
divide error in fza_interrupt() shown above and panicked; with only
this change applied, the same run no longer hits it (the probe then
fails on the simulated hardware with the expected -EIO from the reset
timeout).  On torvalds/master b83b037f934ea2bc I
verified that the patch applies and passes checkpatch --strict; the
driver is unchanged there since v7.3.  A reproducer (a stub
TURBOchannel bus module plus a device simulator) can be provided
privately on request.

 drivers/net/fddi/defza.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/fddi/defza.c b/drivers/net/fddi/defza.c
index 9bfecc87d6b2..d3597121e55a 100644
--- a/drivers/net/fddi/defza.c
+++ b/drivers/net/fddi/defza.c
@@ -1365,6 +1365,11 @@ static int fza_probe(struct device *bdev)
 	fza_regs_dump(fp);
 	fza_do_shutdown(fp);
 
+	/* For some reason transmit done interrupts can trigger during
+	 * reset.  This avoids a division error in the handler.
+	 */
+	fp->ring_rmc_tx_size = FZA_RING_TX_SIZE;
+
 	ret = request_irq(dev->irq, fza_interrupt, IRQF_SHARED, fp->name, dev);
 	if (ret != 0) {
 		pr_err("%s: unable to get IRQ %d!\n", fp->name, dev->irq);
@@ -1374,11 +1379,6 @@ static int fza_probe(struct device *bdev)
 	/* Enable the driver mode. */
 	writew_o(FZA_CONTROL_B_DRIVER, &fp->regs->control_b);
 
-	/* For some reason transmit done interrupts can trigger during
-	 * reset.  This avoids a division error in the handler.
-	 */
-	fp->ring_rmc_tx_size = FZA_RING_TX_SIZE;
-
 	ret = fza_reset(fp);
 	if (ret != 0)
 		goto err_out_irq;
-- 
2.43.0

