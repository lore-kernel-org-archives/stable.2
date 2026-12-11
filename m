Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016852;
	b=PCM3tJpYvZ9qAQDm2GtUIfVCKwTdTeeYttBhsaMfYsRkW2CEKr8gOPjxxfokOpKnRtLT
	 QvjFDELtpsFw+VMx+fkAcFYshpuhtHHFeQCuqX6iE6ekUlzm4JwuYEXKCsoeQfChVo5Wa
	 xKIT2eJARJuLVeCzLw7G9GQrrEQHjfzKtULnltueaJGw1XP3OckGu5na2uXrcHs6syLgI
	 G27495LI//FbzUBJjH6MrY79iIRdxGzKjamvFYBsw1TmLthORFAVxm5bdX3VYV/xUcaNr
	 mNErdr1vS7z1AHGzFX172PY+WsJdq93dGROARKIfW/klnOc2neyihH7b4B5kDny/YhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016852;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=YxumKE3MGAQmD3OIcuxWTPn3OvmRkIZmidhRVQRLyDc=;
	b=iKRVgEcY57GMVNixqdeE20Evql7+dCXLcFQ3vAz5wYrH4FpV2qbIbYPuxhmUoZa2OXt+
	 sSU8pJukpDhe5xcUI79B5jeKMAHJ10veOTfJI6Q0UMeGGqKRAlHCEXM/Z3NttdOBz8WxA
	 CH4D0dfEpIGETSyId0MoRcYHZwr7rDLqIaA7vpks+fJSMHOxEfD8FzJxDJnItMkVYaVq2
	 a+20pYGwxPzOINmRZW7oldz2VU4NIGsiC407zohc3CBrt57XsgBf/MtSCZRrUyB5TWldG
	 HKR9pGjn2mb6DWFBvbP+0mQ8NAZEMC2sOMlfRdp4StsQ6nkD9sJ0lOCvzTR+Paw2m3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Am9UWKPS;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D21606A31A;
	Fri, 11 Dec 2026 19:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Am9UWKPS
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2c246d;
	Sat, 12 Dec 2026 03:20:46 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: Paul Barker <paul@pbarker.dev>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Sergey Shtylyov <s.shtylyov@omp.ru>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ravb: request the IRQ after driver state is ready
Date: Sat, 12 Dec 2026 03:20:44 +0800
Message-ID: <20261211192045.2237063-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2668d01f703a1kunm8109072bec76b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHkJLVhhOH0sYSU9NSh4aT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Am9UWKPSHmp6RB9OEWTbQqLt7mmKxFGRJdBLwI1sD9Wl9+YnOxhD/HGXc/BHfeNM0rg0j7rEJlP38mlTAaLm47d+KYCGyoPSrLJ7ilHlqeq5cj57Wg4cWjdrBESmqYvA0EVd12SNzc2R+kIkjl0Cmucl0IcuGiq+5q8CYvMz08Q=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=YxumKE3MGAQmD3OIcuxWTPn3OvmRkIZmidhRVQRLyDc=;
	h=date:mime-version:subject:message-id:from;

ravb_probe() calls ravb_setup_irqs() at
drivers/net/ethernet/renesas/ravb_main.c:3060.  That registers
ravb_interrupt() with IRQF_SHARED (:2940, :2948).  priv->addr is
assigned at :3091, priv->lock is initialized at :3100 and
priv->ts_skb_list at :3143, so an interrupt on the shared line can run
the handler before any of them is ready.  The natural window is only
the short interval between the IRQ request and those initializations;
the test widened that interval deliberately to make it deterministic.

The handler's early-out is !pm_runtime_active() (:1270).  A device
starts with disable_depth == 1 (drivers/base/power/runtime.c:1864) and
pm_runtime_active() is true while disable_depth is non-zero
(include/linux/pm_runtime.h:170-171), so the guard lets the handler
through.  The handler then takes the zeroed priv->lock (:1273) and reads
ISS through ravb_read() -> ioread32(priv->addr + ISS) with priv->addr
still NULL (ravb.h:1175).  In the test kernel below, which uses the
generic iomap path, that read warns and returns 0xffffffff; the
all-ones status then reaches ravb_timestamp_interrupt() (:1247) and
ravb_get_tx_tstamp() (:721), which walks the never initialized
priv->ts_skb_list (:741) and dereferences NULL:

  BUG: KASAN: null-ptr-deref in ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
  Read of size 8 at addr 0000000000000000 by task repro/82
  Call Trace:
   <IRQ>
   ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
   ravb_interrupt+0x13b/0x1e0 [ravb]
   __handle_irq_event_percpu+0x115/0x430
   handle_irq_event+0x59/0xc0
   handle_simple_irq+0xdf/0x100
   </IRQ>
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
  CR2: 0000000000000000

On R-Car hardware ioread32() is a direct read of priv->addr + ISS, so
the same path faults at that read.

Found by a static analysis of probe() ordering in this driver.  The
test used loadable modules and did not modify the driver or the rest of
the kernel.

Move ravb_setup_irqs() after netif_napi_add() and before
register_netdev(), so priv->addr, priv->lock, priv->ts_skb_list and both
NAPI instances are ready before the handler can run.  A failure now
goes to out_napi_del, which undoes the NAPI registrations, the MDIO bus
and the coherent descriptor memory exactly like the existing
register_netdev() failure path.  INIT_LIST_HEAD(&priv->ts_skb_list)
moves next to spin_lock_init() so the list is initialized with the
lock.

Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) with KASAN, lockdep and
DEBUG_SPINLOCK, using an unmodified out-of-tree build of ravb and the
fixed build.  The test used loadable modules and did not modify the
driver or the rest of the kernel:

- Unpatched: the report above appeared in 5 of 5 boots (19, 20 and the
  earlier runs 07-09).
- Patched: no report in 1 of 1 boot (18), and probe completed and
  printed the base address.
- Module build with W=1 and with default options: no new warnings.
  checkpatch.pl --strict is clean apart from the expected Missing
  Signed-off-by on this unsigned draft.  The patch applies to master
  b3b75d4f18c4, and the ordering is unchanged from 7.4-rc6 to master.
- Normal traffic was not exercised: the test used a simulated device.
  With CONFIG_DEBUG_SHIRQ the probe error path replays the handler after
  free_netdev(); that is a separate pre-existing devres ordering problem,
  and the negative control above covers only the success path.

A reproducer is available privately on request.
---
 drivers/net/ethernet/renesas/ravb_main.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 5a07cc0180d8..ddbf6004bdc7 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -3057,10 +3057,6 @@ static int ravb_probe(struct platform_device *pdev)
 		priv->num_rx_ring[RAVB_NC] = NC_RX_RING_SIZE;
 	}
 
-	error = ravb_setup_irqs(priv);
-	if (error)
-		goto out_reset_assert;
-
 	priv->clk = devm_clk_get(&pdev->dev, NULL);
 	if (IS_ERR(priv->clk)) {
 		error = PTR_ERR(priv->clk);
@@ -3099,6 +3095,7 @@ static int ravb_probe(struct platform_device *pdev)
 
 	spin_lock_init(&priv->lock);
 	INIT_WORK(&priv->work, ravb_tx_timeout_work);
+	INIT_LIST_HEAD(&priv->ts_skb_list);
 
 	error = of_get_phy_mode(np, &priv->phy_interface);
 	if (error && error != -ENODEV)
@@ -3139,9 +3136,6 @@ static int ravb_probe(struct platform_device *pdev)
 	for (q = RAVB_BE; q < info->dbat_entry_num; q++)
 		priv->desc_bat[q].die_dt = DT_EOS;
 
-	/* Initialise HW timestamp list */
-	INIT_LIST_HEAD(&priv->ts_skb_list);
-
 	/* Debug message level */
 	priv->msg_enable = RAVB_DEF_MSG_ENABLE;
 
@@ -3180,6 +3174,10 @@ static int ravb_probe(struct platform_device *pdev)
 			netif_threaded_enable(ndev);
 	}
 
+	error = ravb_setup_irqs(priv);
+	if (error)
+		goto out_napi_del;
+
 	/* Network device register */
 	error = register_netdev(ndev);
 	if (error)
-- 
2.43.0

