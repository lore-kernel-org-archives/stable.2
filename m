Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741237;
	b=4tg2cb2dTJO9SJ4mw8r5qVGwYqdZOXAR2FkB1zpR6qHeR47AsTnt6O42UYOHwJrGgOrL
	 7bY3AIgK1jNrACpGKVL1WvOOJWKjYhTmcLFSPpa6HUjq9YPn2IxcEV4onske42Krap5qx
	 10Ps10BgSWu6t9Jak1t/PJgexiuyYSqYOPsqxPH6TQ9QSF4MxIonjyzMsf+nWG1WIlOnv
	 lZYFj2UYfPJwLSas5jMTg68j1nm5l3UFk7MtUSSrOr3dw2ibukHx8B5tiWrn1O9oDif0a
	 ynyx6rIv46cezw0uPf4BW2aLSG1auTZ0GeKCMHzW+Obqtfjc4YJKYv4hTLDbVGJcH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741237;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=aiCCOQciTqwNLnJmsOuFT8bk2dgfzHxnm3e0+IIE+5c=;
	b=NUFTAZX10BAq7WIMVnYeLQ6VLY2PtlJV6vC6Agjs1szhyifIHfUt3xuSplGKqGiLJRD8
	 Z33bCLMiMjveB6Mh7wZ7OxUX/x/EIQPmDrE8rMaEhNsRjBX5DJmf4afsPjDFUT4xE6viP
	 tYuv7/0yJMVzE3lYAXpFcYI+E1exPbTubnSTwJtf8JmzFzksZ/4kIyXDIH+MoS0BmSAnK
	 VgTkAGb4gwmlKQY4gRPMUIjM0YQiyj9zGpZZBUU+ogLV61zQhOnbaj5TYtSRMGgaWmiI2
	 sdiOJwAI5dpUwq4xrhdB4en5VHahvfmUvWUHZ3hAOYam7q4UYOVqLQWYcKqLJPpQNhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="B5LaMq/B";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C3B606A69C;
	Tue,  8 Dec 2026 14:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C3B606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=B5LaMq/B
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702cb7234;
	Tue, 8 Dec 2026 22:47:11 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH net] octeontx2-pf: create the workqueue before
 register_netdev()
Message-Id: <5A84043A-BEF3-4FF5-B361-CA5AFF5C3FFF@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 22:47:00 +0800
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Sunil Goutham <sgoutham@marvell.com>,
 Geetha sowjanya <gakula@marvell.com>,
 Ratheesh Kannoth <rkannoth@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>,
 netdev@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2561f741b03a1kunm487d85c44b2b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGh9MVkgfQhlKTR8fSxkfQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=B5LaMq/BpStnY78+JpCBNb3uTf3/VAsdBR0lwzIp44FnqjmMK6JwRvxJ5QCjcjTFgCkkI1LidACGal6SP+usMoZRnLlHZLjQTi6oljgIlYich8qhU6qU1Bd9Ui0PJ+IRmzQejzV15OYHvcpIZGpLZScLz5GL1S6GiIsYn7iJjQU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=aiCCOQciTqwNLnJmsOuFT8bk2dgfzHxnm3e0+IIE+5c=;
	h=date:mime-version:subject:message-id:from;

otx2_probe() registers the netdevice before it creates the workqueue
that the rx-mode callback needs: register_netdev(netdev) is at
drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:3368 and the
otx2_wq_init() call follows at :3374 (master 292ac9b693fa).
otx2_wq_init() (:3051) is the only place that allocates pf->otx2_wq,
with create_singlethread_workqueue() (:3053), and that initializes
pf->rx_mode_work with INIT_WORK() (:3057); the netdev comes from a
zeroed alloc_etherdev_mqs() allocation, so in between pf->otx2_wq is
NULL.

Once register_netdev() has returned, the interface can be brought up
while the probe is still running.  __dev_open() (net/core/dev.c:1727)
calls otx2_open() (:1764) and, when that succeeds, netif_set_up() and
dev_set_rx_mode() (:1771-1772).  dev_set_rx_mode()
(net/core/dev_addr_lists.c:1616) takes netif_addr_lock_bh() and
__dev_set_rx_mode() (:1588) passes its IFF_UP and present checks (:1594,
:1597) and reaches otx2_set_rx_mode() (:1613), the .ndo_set_rx_mode of
this driver (drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:3035).
It queue_work()s pf->rx_mode_work on pf->otx2_wq (:2404-2408), still
NULL; queue_work() (include/linux/workqueue.h:697) is queue_work_on()
(kernel/workqueue.c:2600) and __queue_work() dereferences wq->flags
before anything else (:2428).  otx2_open() itself never touches
pf->otx2_wq, so an open() that completes inside the window does succeed
and reaches this code.

Trace from a v7.3 KASAN test kernel with an unmodified rvu_nicpf module.
The open() came from a kernel thread in the guest while the probe thread
was held for 1.5 s right after register_netdev() by a kretprobe test
module; the trace has no otx2 frame because otx2_set_rx_mode()
tail-calls queue_work():

 BUG: KASAN: null-ptr-deref in __queue_work+0x96/0x970
 Read of size 4 at addr 00000000000001c0 by task fake_af_trig/80
 CPU: 1 UID: 0 PID: 80 Comm: fake_af_trig Tainted: G           O        =
7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  __queue_work+0x96/0x970
  queue_work_on+0x7c/0x80
  dev_set_rx_mode+0x4e/0x60
  __dev_open+0x2b0/0x460
  netif_open+0xba/0x110
  trig_fn+0x8a/0xe0 [fake_af]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000001c0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x1c0 is the offset of flags in struct workqueue_struct, which
__queue_work() reads through the NULL pointer (RBX =3D 0 in the dump). =
The
kernel panics instead of only killing the task that brought the
interface up, because the fault happens under netif_addr_lock_bh(), i.e.
with BH disabled: oops_end() treats any fault with in_interrupt() true
as fatal (arch/x86/kernel/dumpstack.c:396).

Found by a static analysis of probe() ordering in network drivers.

Create the workqueue before the netdevice is registered, so that an
interface brought up inside the window always finds a set up
pf->otx2_wq.  otx2_wq_init() only touches pf, so it can run earlier. The
error paths follow the new order: an otx2_wq_init() failure needs
neither an unregister nor a destroy and goes to err_ipsec_clean, a
register_netdev() failure destroys the workqueue at the new
err_destroy_wq label, and the deeper failure labels fall through it, so
the workqueue is destroyed exactly once, the way otx2_remove() already
does it (drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:3628).

Fixes: e99b7c84fd57 ("octeontx2-pf: Fix ndo_set_rx_mode")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/marvell/o...tx2/nic/otx2_pf.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
rvu_nicpf module built from an unmodified v7.3 source.  The test has no
OcteonTX2 hardware: the driver is bound to a QEMU PCI stand-in device
with driver_override, the PF-AF mailbox answers are fabricated by a test
stub, and the stub forces otx2_open() to return 0 because the stand-in
cannot answer the NIX_LF_ALLOC mailbox message (the unmodified open()
returns -ENXIO there).  The probe thread was held for 1.5 s right after
register_netdev() by a kretprobe test module and a kernel thread brought
the interface up (netif_open()) inside the hold: the report above came
out in 3/3 runs; with this patch applied, no report in 1/1 run,
netif_open() returned 0 inside the window and the guest shut down
normally.  checkpatch --strict is clean.  The order in otx2_probe() is
the same on master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c =
b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
index c995f2900859..0446e1e0a9b2 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
@@ -3289,16 +3289,16 @@ static int otx2_probe(struct pci_dev *pdev, =
const
 	if (err)
 		goto err_mcs_free;
=20
+	err =3D otx2_wq_init(pf);
+	if (err)
+		goto err_ipsec_clean;
+
 	err =3D register_netdev(netdev);
 	if (err) {
 		dev_err(dev, "Failed to register netdevice\n");
-		goto err_ipsec_clean;
+		goto err_destroy_wq;
 	}
=20
-	err =3D otx2_wq_init(pf);
-	if (err)
-		goto err_unreg_netdev;
-
 	otx2_set_ethtool_ops(netdev);
=20
 	err =3D otx2_init_tc(pf);
@@ -3346,6 +3346,8 @@ static int otx2_probe(struct pci_dev *pdev, const
 	otx2_mcam_flow_del(pf);
 err_unreg_netdev:
 	unregister_netdev(netdev);
+err_destroy_wq:
+	destroy_workqueue(pf->otx2_wq);
 err_ipsec_clean:
 	cn10k_ipsec_clean(pf);
 err_mcs_free:

