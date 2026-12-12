Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049106;
	b=z1DVabEQEwjFlA3A+plU8BuvTmQ450qRDyNcOpQVfPAOuSRfiVP7xdBWo6MlhvyZzAzK
	 8fCc3Yf3NjtVMdiy0URKz/hVygQyVuC8MQZMaIvCP7Md7V2fhi4ZMG1VjtOl6FSS6NWrR
	 1exa5aqGBtsEHmxXq4Mxc3uR6rBBPCxzVYTab9P14dGl3sAbPid2KBETQypBM9WFlywpF
	 cB1Jzl6L9wH/L3/DJFlp9yOfzkH3m0qqULpnYOAAnWE1K961lH+n+XKHNjgl9DnSrORfI
	 IPA+rzZtATWW4ZXniYwq0N32E2WJLSYZ4ZJV3lxbAn1w+EwE2FoaHmh1CHtb634x1nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049106;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=EY45hIrCio0nuX4GA/Sbm5+Ul+4vgaYf0Px7sfkuACk=;
	b=dDXGM31vq2eXOMg2GWRm5Ffp3KCofJFwAkThNK/jol9GaUUDipK+ZMk17C3X0483WW1R
	 Ej8onzCpFv+DkrHksoW3fJekbBaT1qWgzvGlZ13lRE99kUXScq3aeITJvAMX9QzvRPfl7
	 Ht/Cpo3MBlQKBsrPJkt3HUjkTqN5n+xQHCihSw7d5tvFUQPmr/GBIkbgtRXVrPjLQT+Bu
	 0wxiOqQPGolATD13INQO5l27Dh9mJIMrOnNYwHIbBa9QPaxJ3oqAcMJMcO3oDffcKh7sh
	 zl9Wx08KAN2tXcDp9udHHSHCoJxfYtUF5Z2T4OViHT70w9S4tBoN707hCVlE0XRkqBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LrH+DSFN;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C6C606A31A;
	Sat, 12 Dec 2026 04:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LrH+DSFN
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9db2e6;
	Sat, 12 Dec 2026 12:18:21 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: stable@vger.kernel.org,
	kees@kernel.org,
	rosenp@gmail.com,
	maxime.chevallier@bootlin.com,
	horms@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: ucc_geth: init priv fields before register_netdev
Date: Sat, 12 Dec 2026 12:18:17 +0800
Message-ID: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa268792d4303a1kunm75a896691022af
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTxhIVkxJQhoZSh4dHUkdTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=LrH+DSFNK1EgiisvhATlJKm33wxBF/xoIrFGLZglgr7krkhpizGk5eczjDduiIel0ZhYl6jCNmZEmKmAEU2rbXQGXGhQIh5UdUZBhdhrwSdWOkNOdyD2B2oIo5lcIrUgKeKhMz4oO9yyXvytFBAtc5i1CdvHqK3A2ND5SKkWtHo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=EY45hIrCio0nuX4GA/Sbm5+Ul+4vgaYf0Px7sfkuACk=;
	h=date:mime-version:subject:message-id:from;

ucc_geth_probe() publishes the netdevice with devm_register_netdev(),
which releases RTNL before returning, and only afterwards assigns
ugeth->ug_info, ugeth->dev, ugeth->ndev and ugeth->node.  ugeth comes
from devm_alloc_etherdev(), whose private area is zero-initialized, so
between the registration and the assignments ugeth->ug_info is NULL
while the device is globally visible and usable by name.

During that window an ethtool rings read (ETHTOOL_GRINGPARAM over
SIOCETHTOOL, or ETHTOOL_MSG_RINGS_GET over netlink; neither requires
CAP_NET_ADMIN) reaches uec_get_ringparam(), which dereferences
ug_info->bdRingLenRx[0] with ug_info == NULL:

  BUG: KASAN: null-ptr-deref in uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
  Read of size 2 at addr 00000000000001a8 by task trigger/77
  CPU: 1 UID: 0 PID: 77 Comm: trigger
  Call Trace:
   <TASK>
   kasan_report+0x96/0xd0
   uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
   dev_ethtool_locked+0x735/0x3a30
   dev_ethtool+0x5c6/0x710
   dev_ioctl+0x1a5/0x7a0
   sock_do_ioctl+0x147/0x190
   sock_ioctl+0x2f6/0x410
   __x64_sys_ioctl+0xc6/0x110
   do_syscall_64+0x116/0x5f0
  </TASK>

The crash happens while the trigger holds RTNL, so networking
configuration also hangs afterwards.  The ndo_open path cannot reach
the uninitialized fields before the MAC is written, because
eth_validate_addr() rejects the all-zero address; after
of_get_ethdev_address() writes the MAC only a few instructions remain
before the assignments.

Fix this by moving the four assignments before devm_register_netdev().
All right-hand sides (ug_info, device, dev, np) are already available
at that point, and no failure or remove path depends on the fields
staying NULL until after registration.

Found by a static analysis of probe() ordering in network drivers.

Fixes: ce973b141dfa ("[PATCH] Freescale QE UCC gigabit ethernet driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on the shared x86 forensic kernel (Linux v7.3, KASAN + LOCKDEP).  The
window is only a few instructions wide, so a kprobe module (included with the
private reproducer) delays the return of register_netdev() by 1500 ms to
widen it, and the device is a synthetic platform_device whose OF node matches
the driver, built out-of-tree with a compat shim for the PPC big-endian
accessors; the driver sources were byte-identical copies of v7.3
(ucc_geth.c 4a56c99477e4..., ucc_geth_ethtool.c c69d4aa1aa83...,
ucc_geth.h 5fe120ab851d..., each identical to master b83b037f934e).  Before
the patch, 3 out of 3 runs hit "BUG: KASAN: null-ptr-deref in
uec_get_ringparam [ucc_geth_driver]"; after the patch, the same trigger
produced no crash over 10000 ETHTOOL_GRINGPARAM rounds in the same widened
window.  A further unpatched run in which the trigger dropped to uid/gid
65534 immediately before the ioctl hit the same report, with UID: 65534
in the KASAN header (the ioctl itself needs no CAP_NET_ADMIN).
Also builds clean on PPC32 (v7.3, four builds, no new warnings).
On current master the patch was verified with git am and checkpatch only.

A reproducer for this issue can be provided privately on request.
 drivers/net/ethernet/freescale/ucc_geth.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/ethernet/freescale/ucc_geth.c
index 7af4b5e3f38e..0e4427b30c95 100644
--- a/drivers/net/ethernet/freescale/ucc_geth.c
+++ b/drivers/net/ethernet/freescale/ucc_geth.c
@@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device* ofdev)
 
 	ugeth->phylink = phylink;
 
+	ugeth->ug_info = ug_info;
+	ugeth->dev = device;
+	ugeth->ndev = dev;
+	ugeth->node = np;
+
 	err = devm_register_netdev(&ofdev->dev, dev);
 	if (err) {
 		if (netif_msg_probe(ugeth))
@@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device* ofdev)
 	if (err == -EPROBE_DEFER)
 		goto err_destroy_phylink;
 
-	ugeth->ug_info = ug_info;
-	ugeth->dev = device;
-	ugeth->ndev = dev;
-	ugeth->node = np;
-
 	return 0;
 
 err_destroy_phylink:
-- 
2.43.0

