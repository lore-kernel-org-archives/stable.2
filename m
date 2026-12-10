Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907060;
	b=dposcWfsY/dGpr1PVeqYdNwLZKSA0pQf4gzdd1AldjdcQdogV8EmQhKmYrQGnD86WVm5
	 f4eJAmjdx4xgtP7yer69OWsvnu0PqCbQjc14FQa0Akp/ZYbEOYlQEn+4NwQJYB1ispCT6
	 sbZeJnKbq85vAYMO4g6Kyl72ZA9pyeEhuhM2+SWnwpq+T+9JuthHAFBgxf7/KJMNg7gaD
	 arCFexjIVRUXIn75oS1JYhv9tfWCPgg+68T7E65u7yw2cWPD3PHzX3BZF4Igel2bVQp2Q
	 g2s4daW+GfIxPN4CgsBOnLQf737/wR8uf1xhptYgKPsRM8zyQ5JJZzk3QzGj5UP9BOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907060;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=MNgpsjwaP/l2hDCRzi56bVq7BGMVl/Sl2eKbeDVxrXc=;
	b=kCEDo7daenEvhbb96E41QuNuzx+bjwt2RgVAXWnzJlETqiZh+BRnxpjVR0KGezl7SQBn
	 gE7JGym4FTv7/r5XGg4OQtQzXJ9bdg3Bf6FBMOEum7VxzRbmgKRVqq9rvLxU3SnW0050f
	 aqEvQ5EcdXsuGXUXfy50LatpZPlZWlaR1jDR+4hDmNvTgSaJCLnbtbo/0yPOKm/qsa+6N
	 p+gDKGu0rkGv/4xGyWkRPZFdnr4V1JNsaRZOs5fiaA0xW/JPhwXqh4XUIi9/xdzFrbO/p
	 /PL6ENR+uyDRxX73PpvQpnfO2j1rpXW2k0E7bLKPh34p0IjSBxh74IQiDrrZ5Hj45dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MNkGHim0;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44644606A329;
	Thu, 10 Dec 2026 12:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44644606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MNkGHim0
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076c15a6;
	Thu, 10 Dec 2026 20:50:55 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kees@kernel.org,
	hemanth.selam@gmail.com,
	florian@openwrt.org,
	ralf@linux-mips.org,
	mbizon@freebox.fr,
	jogo@openwrt.org,
	stable@vger.kernel.org
Subject: [PATCH net] bcm63xx_enet: init pdev and net_dev before register_netdev
Date: Thu, 10 Dec 2026 20:50:53 +0800
Message-ID: <20261210125054.982004-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26001babd03a1kunmd9bac0ac93899
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTE1PVktITktMQhoeSUweTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=MNkGHim0Qn9LmftvJzC0uJr67LyetR092YXl95ooRWiq059eV1BCtre+JivHarqDd3z/EBub1PYNPUFd7AgTuPOYQPXWd3FDfqebKOWQPTC3GHYa0DCUxtOakXh7bPpOq004XLKrXD1qxmh0GMZL9nLxJyA2osjZ7SfHSyBNKMY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=MNgpsjwaP/l2hDCRzi56bVq7BGMVl/Sl2eKbeDVxrXc=;
	h=date:mime-version:subject:message-id:from;

bcm_enet_probe() and bcm_enetsw_probe() assign priv->pdev and
priv->net_dev only after register_netdev() returns. register_netdev()
releases the rtnl lock before returning and the new netdev is already
visible in the global device list at that point, so dev_open() on the
interface can reach bcm_enet_open() (or bcm_enetsw_open()) before the
probe assigns these fields.

bcm_enet_open() builds kdev = &priv->pdev->dev and passes it to
dma_alloc_coherent(). With priv->pdev still NULL (the netdev_priv area
comes zeroed from alloc_etherdev(), and nothing else writes these
fields earlier), dma_alloc_attrs() dereferences the bogus device
pointer and faults reading address 0x3e0:

  BUG: KASAN: null-ptr-deref in dma_alloc_attrs+0x7e/0x240
  Read of size 8 at addr 00000000000003e0 by task repro/76
  Call Trace:
   dma_alloc_attrs+0x7e/0x240
   bcm_enet_open+0x496/0x1120 [bcm63xx_enet]
   __dev_open+0x231/0x460
   netif_open+0xba/0x110
   dev_open+0x5c/0x100

Move netif_carrier_off(), platform_set_drvdata() and the priv->pdev /
priv->net_dev assignments before register_netdev() in both probes, so
the netdev is fully initialized before it becomes visible to users.
The four statements depend only on dev, pdev and priv, which are ready
by that point, and none of them allocates a resource that the existing
error paths would need to undo.

Found by a static analysis of probe() ordering in network drivers.

Fixes: 9b1fc55a0500 ("MIPS: BCM63xx: Add integrated ethernet mac support.")
Fixes: 6f00a0229627 ("bcm63xx_enet: add support for Broadcom BCM63xx integrated gigabit switch")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on an x86_64 test kernel (v7.3, KASAN + LOCKDEP, out-of-tree
build of this driver with platform-device stubs): with the unmodified
driver, dev_open() inside the register_netdev() window crashes with a
KASAN null-ptr-deref in dma_alloc_attrs() (read of address 0x3e0,
bcm_enet_open() on the stack), 5/5 runs; with this patch the same
trigger completes dev_open() successfully with no target splat.
MIPS bcm63xx_defconfig builds of the unmodified and the patched driver
(W=1 and default options) produce no new warnings. Against master
b83b037f934ea2 the patch was only applied and checked with checkpatch.
A reproducer is available on request.

 drivers/net/ethernet/broadcom/bcm63xx_enet.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcm63xx_enet.c b/drivers/net/ethernet/broadcom/bcm63xx_enet.c
index f6595fdc888d..a8d19a783092 100644
--- a/drivers/net/ethernet/broadcom/bcm63xx_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm63xx_enet.c
@@ -1866,15 +1866,15 @@ static int bcm_enet_probe(struct platform_device *pdev)
 	dev->max_mtu = BCMENET_MAX_MTU - VLAN_ETH_HLEN;
 	SET_NETDEV_DEV(dev, &pdev->dev);
 
-	ret = register_netdev(dev);
-	if (ret)
-		goto out_unregister_mdio;
-
 	netif_carrier_off(dev);
 	platform_set_drvdata(pdev, dev);
 	priv->pdev = pdev;
 	priv->net_dev = dev;
 
+	ret = register_netdev(dev);
+	if (ret)
+		goto out_unregister_mdio;
+
 	return 0;
 
 out_unregister_mdio:
@@ -2716,15 +2716,15 @@ static int bcm_enetsw_probe(struct platform_device *pdev)
 
 	spin_lock_init(&priv->enetsw_mdio_lock);
 
-	ret = register_netdev(dev);
-	if (ret)
-		goto out_disable_clk;
-
 	netif_carrier_off(dev);
 	platform_set_drvdata(pdev, dev);
 	priv->pdev = pdev;
 	priv->net_dev = dev;
 
+	ret = register_netdev(dev);
+	if (ret)
+		goto out_disable_clk;
+
 	return 0;
 
 out_disable_clk:
-- 
2.43.0

