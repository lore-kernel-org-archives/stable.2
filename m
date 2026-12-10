Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907026;
	b=Ywy1CijRsJEbtUr2GYWJkbCPi3QMgjaaeupFLMq9GeZjrz3+s9oSCGV/S6fhf7E+Ar61
	 mH0EbCFxltenIiVuGjJoUJ7vtOYX6iazHyiTdHksQ/b7Eql5LY3kh+EYdX1Rc7Zo/T4fo
	 mNF9eGYHxcW1dgGsRb7/BHCrqtK/NqVWcCXaxn67zDBIqqO4XlLVsWvFk4v/fRQHSPPuM
	 VcdVmU0LmiUcVfmKq+xRxDoLsmzoe1iDNnRP+0DHlLo1S5AWdtywyz4k24nlq+PruHU9U
	 5uLhwoi1ONnXDk3JX0AVK+2vOBJyvkG6orV1pFWqdGjPrXI70PXjB/UYRT7uO1v33fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907026;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=bfSjSSMHene8LcgY19iG+/bNQS2opFF79EF7kuQ69qU=;
	b=jFZEhw9ydYjNVRH+gygsfipgEcUUoNgXygoIdX55NG6kdLsTqkz1sgFohcqga0hp0dbz
	 oPZO78yOsxElViVCZgPLJtUvdlpQFoGr9f0jD61kDI/3njFkKeXCbdoLQi5TOd+1WOwwu
	 TnZWG2Vii7MWKj3KUVKZbjlieZyp4P156gOCTqS29am+/y9K4RFrPsS8X8M5a/P9VzbDT
	 xYr5ljOC5of2AMLGpJCweyREI8zLS17M9TP23jxzUmK24GU/AeFMKe+idnflWc0LrkIK2
	 cpeeRGXJT9x6NB9dVumCgVmpIRgPQE0h9Ats+b30iZwagfInVvgRnVNvQeHM2O6tkIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ehBp4+5U;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8338C606A31D;
	Thu, 10 Dec 2026 12:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8338C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ehBp4+5U
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076bd88c;
	Thu, 10 Dec 2026 20:50:20 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH net] net: phy: micrel: init PTP state before registering the PHC
Date: Thu, 10 Dec 2026 20:50:18 +0800
Message-ID: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2600130e203a1kunm6eea7d719380b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTRodVh0fGElISUhMTh1MQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ehBp4+5U1pFkIa+Ipr6FCVR0hbCMfvjAtvHWBAdoL+6lamqYsEt8FUK46whq+MbtQZwE4MzbU+tbWouIWZW4FdmG0qfh0t7CkZxvp/asvUEssHyF5ulGid0pml1bhi5BC01Ij/AhgmKK5nFl4Z7okXCE/gSeRrjsdy1B4FlayMo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=bfSjSSMHene8LcgY19iG+/bNQS2opFF79EF7kuQ69qU=;
	h=date:mime-version:subject:message-id:from;

lan8841_probe() publishes the PTP clock with ptp_clock_register() before
initializing part of the state its callbacks use: ptp_priv->phydev, the
tx queue, ptp_lock and seconds_lock are only set up after the
registration returns. ptp_clock_register() makes /dev/ptpN available to
userspace before it returns, so a clock_gettime() or ioctl() arriving in
that window reaches lan8841_ptp_gettime64() while ptp_priv->phydev is
still NULL (ptp_priv comes from a devm_kzalloc in kszphy_probe()) and
ptp_lock is uninitialized.

Trace from a v7.3 KASAN test kernel with an unmodified micrel module,
probed on a virtual MDIO bus. A test module held the probe thread for
2 s right after ptp_clock_register() with a kretprobe and called
clock_gettime() on the new /dev/ptp1 from userspace in that window:

 BUG: KASAN: null-ptr-deref in phy_write_mmd+0x2b/0x80
 Read of size 8 at addr 00000000000004c0 by task trigger/87
 CPU: 1 UID: 0 PID: 87 Comm: trigger Tainted: G        W  O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  phy_write_mmd+0x2b/0x80
  lan8841_ptp_gettime64+0x52/0x100 [micrel]
  pc_clock_gettime+0x99/0xf0
  __x64_sys_clock_gettime+0xda/0x160
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

phy_write_mmd() reads phydev->mdio.bus at offset 0x4c0 of a NULL
phydev. On a kernel without KASAN the same read is an ordinary
NULL-pointer dereference; only a KASAN kernel was run.

Move skb_queue_head_init(), the phydev assignment and the two lock
initializations before the ptp_clock_info copy and ptp_clock_register().
They need only ptp_priv and phydev, both ready at that point, and need
no unwinding on failure, so the error paths are unchanged.

The ioctl paths for PTP_EXTTS and PTP_PEROUT additionally read
ptp_priv->ptp_clock, which this patch does not touch; it is still
assigned only after ptp_clock_register() returns.

Found by a static analysis of probe() ordering in network drivers.

Fixes: cafc3662ee3fe29a0027e0a947e6c6493cccaf60 ("net: micrel: Add PHC support for lan8841")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/phy/micrel.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
micrel module built from an unmodified v7.3 source and probed on a
virtual MDIO bus answering the LAN8841 PHY ID.  A test module held the
probe thread for 2 s right after ptp_clock_register() with a kretprobe
and called clock_gettime() on the new /dev/ptp1 from userspace in that
window, producing the report above in 3/3 runs.  With this patch applied
the same test gave no report in 1/1 run and clock_gettime() returned
normally.  checkpatch --strict is clean.  The lan8841_probe() order is
the same on master b83b037f934ea2bc, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
index ac3a12d0e088..4954e702a186 100644
--- a/drivers/net/phy/micrel.c
+++ b/drivers/net/phy/micrel.c
@@ -6071,6 +6071,12 @@ static int lan8841_probe(struct phy_device *phydev)
 		p->func = PTP_PF_NONE;
 	}
 
+	/* Initialize the SW */
+	skb_queue_head_init(&ptp_priv->tx_queue);
+	ptp_priv->phydev = phydev;
+	mutex_init(&ptp_priv->ptp_lock);
+	spin_lock_init(&ptp_priv->seconds_lock);
+
 	ptp_priv->ptp_clock_info = lan8841_ptp_clock_info;
 	ptp_priv->ptp_clock_info.pin_config = ptp_priv->pin_config;
 	ptp_priv->ptp_clock = ptp_clock_register(&ptp_priv->ptp_clock_info,
@@ -6084,12 +6090,6 @@ static int lan8841_probe(struct phy_device *phydev)
 	if (!ptp_priv->ptp_clock)
 		return 0;
 
-	/* Initialize the SW */
-	skb_queue_head_init(&ptp_priv->tx_queue);
-	ptp_priv->phydev = phydev;
-	mutex_init(&ptp_priv->ptp_lock);
-	spin_lock_init(&ptp_priv->seconds_lock);
-
 	ptp_priv->mii_ts.rxtstamp = lan8841_rxtstamp;
 	ptp_priv->mii_ts.txtstamp = lan8814_txtstamp;
 	ptp_priv->mii_ts.hwtstamp_set = lan8841_hwtstamp_set;
-- 
2.43.0

