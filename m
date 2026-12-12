Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050442;
	b=qiLpHUXmfp/CpRMOr2YT8g8FB/bnqLN9v3gtLwJWQekcAu9RZbypqke36IeSluorLw/S
	 jxXcetAym8xrnJUJPD/scEhfSyMKMqLES3zi6NDOtfxyTnYpvULgHL6cVOEsxFeZ96pv2
	 /axecGo6E9O30yOkEXUsyaIY3/U3aBWVRUNE0qDBXOyUu2TPsk9f+wQzXQqA88VXsVBZT
	 r8ozpCJx6Z4lbcBBnwB7PMwk9rqrB2Js/yEtspP8nPCLJUL6YMPmzX/G72jiZ91ZenlUQ
	 +aCW7KS9V3agMyI2449FsSEeHQPZBpkxp/KctNpdhoB1xZqFQtfg9SbsxjrEFFgt7+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050442;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=vIR2saoGOc3xbrEhG6Z+zuKp3aJZF2JGb1Hb7oBKkuI=;
	b=UsCmbko+Hi4M9GKkQGEeXppFywWFBBLKRZANnkLrn9Pwh3KzwCygSTBSqS0oRbrAtk6X
	 0mAQSQCIRKwH98ictr9SqOcPyqFmJYGQAIF7TTVATf8CzTHpeY2bVX6FtOWR2wGLJyW5/
	 tH11EHfzn/MIt6t9ehIH/MMVp8gi6XFrfLtC71SVwcju9InhvxpoZ/93pAVa/XHeQN3Jj
	 CilGvPQm4p8QeIG1p0VE5DLliJVzBD0Vg+qY4jdx+pjAyx46kxNCtYND4OKgD3kGPW/bE
	 qcB17c4m2OVw5TkGwIw7zwyqNezfi6Ac10Q6BKC3dxE5DWWbtSXZG92KRox5K8Tzfqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="g9mj2WN/";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140D7606A31A;
	Sat, 12 Dec 2026 04:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=g9mj2WN/
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa1e087;
	Sat, 12 Dec 2026 12:40:37 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Kees Cook <kees+treewide@kernel.org>,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	linux-can@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] can: peak_canfd: initialize tx_lock before register_candev()
Date: Sat, 12 Dec 2026 12:40:36 +0800
Message-ID: <20261212044036.2934315-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688d912003a1kunmb26c38f4103421
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQh9OVk1CTkkeQ01IHhlKSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=g9mj2WN/8Aukcb9k/7h2MlprUs3emYtLcj2l4+OLkXj69TxJkT3o39fYFlfo5eXNTOE42KwqWJgwtib4JpmFVuQXB6GbLPFPksIt+dOScWFMkwPGjIS2PqykVERYJ8c0/R25rLpIMce5xGSFqcKQ4IzOrNirmK4SJxudsz/7WYk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=vIR2saoGOc3xbrEhG6Z+zuKp3aJZF2JGb1Hb7oBKkuI=;
	h=date:mime-version:subject:message-id:from;

pciefd_can_probe() calls register_candev() before spin_lock_init() on
priv->tx_lock. register_netdev() completes the registration of the netdev
by the time it returns, so once register_candev() returns the interface
can already be brought up and used, while priv->tx_lock is still the
zero-filled value from alloc_candev(). In that window a user who sets a
bitrate, brings the interface up and transmits reaches
pciefd_alloc_tx_msg(), which locks tx_lock under spin_lock_irqsave().

With CONFIG_PROVE_LOCKING=y (or CONFIG_DEBUG_SPINLOCK=y) the kernel
reports the uninitialized lock:

  INFO: trying to register non-static key.
  CPU: 1 UID: 0 PID: 99 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
  Call Trace:
   <TASK>
   lock_acquire+0x187/0x2f0
   _raw_spin_lock_irqsave+0x3b/0x60
   pciefd_alloc_tx_msg+0x66/0x220 [peak_pciefd]
   peak_canfd_start_xmit+0x189/0x640 [peak_pciefd]
   dev_hard_start_xmit+0xd0/0x3a0
   sch_direct_xmit+0x17d/0x420
   __dev_queue_xmit+0xaa2/0x1d00
   </TASK>

Without lock class debugging the bug is silent: locking an all-zero
spinlock does not dereference anything invalid, it just works on an
uninitialized lock.

Move spin_lock_init(&priv->tx_lock) ahead of register_candev(). The
statement has no failure path and does not depend on anything set after
register_candev().

Found by a static analysis of probe() ordering in CAN drivers.

Fixes: 8ac8321e4a79 ("can: peak: add support for PEAK PCAN-PCIe FD CAN-FD boards")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a v7.3 forensic kernel (commit c03c1a14507d, CONFIG_PROVE_LOCKING=y,
CONFIG_DEBUG_SPINLOCK=y) in QEMU with a PCI stand-in device (e1000, 8086:100e)
bound to the unmodified driver via driver_override; the window was widened by
a kretprobe on register_candev() busy-waiting 4000 ms after it returns (the
natural window was not tried). Bringing can0 up and sending on it inside the
widened window reported "INFO: trying to register non-static key" in
pciefd_alloc_tx_msg() with the unmodified driver in 7 of 7 runs; with the
module rebuilt with only this change, the same trigger completed with no
report in 3 of 3 runs.
On torvalds/master b83b037f934ea2bc the patch was only applied ("git am") and
checked with checkpatch --strict; it was not compiled there.

 drivers/net/can/peak_canfd/peak_pciefd_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/peak_canfd/peak_pciefd_main.c b/drivers/net/can/peak_canfd/peak_pciefd_main.c
index 4eb51b6a701f..e5f9324285fd 100644
--- a/drivers/net/can/peak_canfd/peak_pciefd_main.c
+++ b/drivers/net/can/peak_canfd/peak_pciefd_main.c
@@ -666,6 +666,8 @@ static int pciefd_can_probe(struct pciefd_board *pciefd)
 
 	SET_NETDEV_DEV(ndev, &pciefd->pci_dev->dev);
 
+	spin_lock_init(&priv->tx_lock);
+
 	err = register_candev(ndev);
 	if (err) {
 		dev_err(&pciefd->pci_dev->dev,
@@ -673,8 +675,6 @@ static int pciefd_can_probe(struct pciefd_board *pciefd)
 		goto err_free_candev;
 	}
 
-	spin_lock_init(&priv->tx_lock);
-
 	/* save the object address in the board structure */
 	pciefd->can[pciefd->can_count] = priv;
 
-- 
2.43.0

