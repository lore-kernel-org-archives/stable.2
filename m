Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741288;
	b=RJ8Z2794S4iUCIxWr8uSE80q28gqAzBz9C1Kjhi8gE/DwdJGgSer5pMl+l1GReubbciA
	 mjzwmiSHAm4Ov53XKxaCl8yOA6EeFKl7LrNoGqETEt2cSa0441eMN65zF38XeWhMIv14A
	 PDCB2Qk/ArMEuTUzBRur2nw0zUJdl9FK09fj36oTa3W96JiGefjJUHB8HDOQn95u8nBfp
	 LK1DC7eNWksxGvUKQdHLyukQC2yg61P/HWNenCiZ3rw5r9w4lYnXv7Aaju8QzTKeGZy5P
	 QLD3T62aF69aRsFCsc+Jv8Dln0bReQJKJBh+a5VH0H5Mi8nwp7W64g0uJWleS/J8gxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741288;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=PpkDNq8QEl3pzRIF4pbk3AO0wjVmp8BtKplJyIZQhvg=;
	b=AgOziBKSfhD9jxxZnW77urwle9mgEp2dpF2wtgU8fj+c5/5jul14dkB8CaYKbHKZN80X
	 Ow+8z/F/JxaFDxFFFlQgFrFIenG4L7a65L1qe9dsFbBkB0Msgjxp6srgfbeA1HOotXXvK
	 OaJvXPKB9b9B82C/0zuVHZ6RvJFYKDcT3FCJaUkjMD/l4gw4PYyESv2NqT+BPs9xyu97W
	 Yt5RpvzznBUbDrkQ00ao9C1dE8TK+9DzFnAupwrzZ/StuhZU1+55ilXG8h+HwVV7f1Kv+
	 ZN0BxrKT1qkwdLyDNRlzFM3UfaskJfYbBQ1JrB9mCHOlI4V+89M2nZVs7NfN0R0Fcbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SCNoliuz;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644AB606A32D;
	Tue,  8 Dec 2026 14:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SCNoliuz
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702cba169;
	Tue, 8 Dec 2026 22:47:57 +0800 (GMT+08:00)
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
Subject: [PATCH net] net: mvpp2: create stats workqueue before registering
 ports
Message-Id: <3E63DD79-6039-4CFA-9C8A-A49CD75A6047@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 22:47:46 +0800
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Marcin Wojtas <marcin.s.wojtas@gmail.com>,
 Russell King <linux@armlinux.org.uk>,
 netdev@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2562025ea03a1kunm487d85c44ba5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGEMaVh9CTBhCTBoeHRpLH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZS1VLVUtVS1
	kG
DKIM-Signature: a=rsa-sha256;
	b=SCNoliuz7YnbJAaNo64XflbtpEhSY1ooJdifFnm0C4XgGSI6ensxvcZ68HrMHkm3iIWwMWkr0rxkYn6eHGCN3PEbvZd3HoGq/2uuHlGcn1TDCHivDBRYRhCq8MX9qWY/HmZl2CdEA7NVWkU+ANgmN3qRRFTE5nGxBy4dPOWQ8l8=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PpkDNq8QEl3pzRIF4pbk3AO0wjVmp8BtKplJyIZQhvg=;
	h=date:mime-version:subject:message-id:from;

mvpp2_probe() registers the network devices before it creates the
workqueue their open path needs: the port loop at
drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c:7771-7776 (master
292ac9b693fa) calls mvpp2_port_probe(), which ends in register_netdev()
(:7169), while priv->stats_queue is only created after the loop, at
mvpp2_main.c:7793.  priv comes from a zeroed devm allocation (:7582), so
the field is NULL until then.

Once register_netdev() has returned, the interface can be brought up,
and mvpp2_open() (mvpp2_main.c:4790, .ndo_open at :5811) reaches
queue_delayed_work(priv->stats_queue, &port->stats_work,
MVPP2_MIB_COUNTERS_STATS_DELAY) (:4884-4885) with no NULL check on the
queue.  queue_delayed_work_on() (kernel/workqueue.c:2766 on master) runs
__queue_delayed_work() (:2709), which stores the NULL queue in dwork->wq
(:2731) and arms the 1 s timer
(drivers/net/ethernet/marvell/mvpp2/mvpp2.h:997), so the open itself
does not crash.  One second later delayed_work_timer_fn()
(kernel/workqueue.c:2700) passes dwork->wq to __queue_work() (:2705) in
timer softirq context, and __queue_work() (:2416) reads wq->flags
(:2428) -- a read through the NULL workqueue pointer.

Trace from a v7.3 KASAN test kernel with an unmodified mvpp2 module. The
probe thread was held for 8 s right after register_netdev() by a
kretprobe test module, eth1 was brought up from a second CPU inside the
hold, and the crash below is the stats timer firing about a second
later:

 BUG: KASAN: null-ptr-deref in __queue_work+0x96/0x970
 Read of size 4 at addr 00000000000001c0 by task swapper/0/0
 CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Tainted: G           O        =
7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <IRQ>
  __queue_work+0x96/0x970
  call_timer_fn+0x125/0x3b0
  __run_timers+0x30f/0x560
  run_timer_softirq+0xa7/0x120
  handle_softirqs+0xf8/0x570
  __irq_exit_rcu+0xf3/0x150
  irq_exit_rcu+0xe/0x20
  sysvec_apic_timer_interrupt+0x70/0x80
  </IRQ>
 BUG: kernel NULL pointer dereference, address: 00000000000001c0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI
 RIP: 0010:__queue_work+0x96/0x970

0x1c0 is the offset of the flags member of struct workqueue_struct in
the test kernel; RBX holds the NULL wq argument and RBP holds the
address of the delayed work that open() queued.  The stack has no mvpp2
frame because open() returned a second before.  The kernel panics
("Fatal exception in interrupt"); on a kernel without KASAN the same
read faults directly.

Found by a static analysis of probe() ordering in network drivers.

Create the stats workqueue before the port loop, so that an interface
can not be brought up while priv->stats_queue is NULL.  The queue is now
named after the platform device instead of the first port's netdev
(netdev_name(priv->port_list[0]->dev) has no port to read from before
the loop), and the error path gains destroy_workqueue() in
err_port_probe, which port probe failures and the port_count =3D=3D 0 =
check
now reach through; a failure of create_singlethread_workqueue() itself
goes to err_axi_clk, where there is nothing to destroy.

Fixes: 118d6298f6f055 ("net: mvpp2: add ethtool GOP statistics")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c | 30 ++++++++--------
 1 file changed, 15 insertions(+), 15 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
mvpp2 module built from an unmodified v7.3 source: bringing eth1 up
inside an 8 s hold right after register_netdev() by a kretprobe test
module produced the report above in 6/6 runs (three on a first pass,
three on a rerun with a rebuilt stand-in); with this patch applied, no
report in 2/2 runs and eth1 came up normally inside the window; the
negative-control module was built from an earlier copy of this patch
whose only difference is one explanatory comment. checkpatch --strict is
clean.  The order in mvpp2_probe() is the same on master 292ac9b693fa,
where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c =
b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
index 848ee655c6ea..3ef958a41545 100644
--- a/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
+++ b/drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c
@@ -7773,19 +7773,6 @@ static int mvpp2_probe(struct platform_device =
*pdev)
 	if (err < 0)
 		goto err_axi_clk;
=20
-	/* Initialize ports */
-	device_for_each_child_node_scoped(&pdev->dev, port_fwnode) {
-		err =3D mvpp2_port_probe(pdev, port_fwnode, priv);
-		if (err < 0)
-			goto err_port_probe;
-	}
-
-	if (priv->port_count =3D=3D 0) {
-		dev_err(&pdev->dev, "no ports enabled\n");
-		err =3D -ENODEV;
-		goto err_axi_clk;
-	}
-
 	/* Statistics must be gathered regularly because some of them =
(like
 	 * packets counters) are 32-bit registers and could overflow =
quite
 	 * quickly. For instance, a 10Gb link used at full bandwidth =
with the
@@ -7793,11 +7780,23 @@ static int mvpp2_probe(struct platform_device =
*pdev)
 	 * 30 seconds. Then, use a workqueue to fill 64-bit counters.
 	 */
 	snprintf(priv->queue_name, sizeof(priv->queue_name),
-		 "stats-wq-%s%s", netdev_name(priv->port_list[0]->dev),
-		 priv->port_count > 1 ? "+" : "");
+		 "stats-wq-%s", dev_name(&pdev->dev));
 	priv->stats_queue =3D =
create_singlethread_workqueue(priv->queue_name);
 	if (!priv->stats_queue) {
 		err =3D -ENOMEM;
+		goto err_axi_clk;
+	}
+
+	/* Initialize ports */
+	device_for_each_child_node_scoped(&pdev->dev, port_fwnode) {
+		err =3D mvpp2_port_probe(pdev, port_fwnode, priv);
+		if (err < 0)
+			goto err_port_probe;
+	}
+
+	if (priv->port_count =3D=3D 0) {
+		dev_err(&pdev->dev, "no ports enabled\n");
+		err =3D -ENODEV;
 		goto err_port_probe;
 	}
=20
@@ -7815,6 +7814,7 @@ static int mvpp2_probe(struct platform_device =
*pdev)
 err_port_probe:
 	for (i =3D 0; i < priv->port_count; i++)
 		mvpp2_port_remove(priv->port_list[i]);
+	destroy_workqueue(priv->stats_queue);
 err_axi_clk:
 	clk_disable_unprepare(priv->axi_clk);
 err_mg_core_clk:

