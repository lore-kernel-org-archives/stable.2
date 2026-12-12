Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046919;
	b=f5lJl9u2UPprvm71A2PGPFs0A22qqW90OP5fo/5z5mHGEm/3Oqz7QV/8AbaV6nRFpCoG
	 DJnS5k0VvspDkMm2KCCLyMJqpFAJGVfYyr7NMUFjh3xuWk50HzlCgelUkutphplicUEip
	 OYxDRhblInp89UiJ5LrShbXXqPNfiLuV5X0icbUPbkfK0fjTidq2laa4Hu/ol0qOVmtGd
	 CucYZkjr09eWMoh59d3P2rBxDVIqgDQR4ojvKHINk4GVbg97JsbHzlQjgrB4Wd6ah6xhk
	 YZ6GkGVRzwSxF9/OjTEE6trHSFxVFGu8uLxK62JheAbQxUe9OIERiZyEbEyQw512lLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046919;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=a9pcPFLuhNtzOQmo9C01J3Oifq2tu6D7CnHass4mrKw=;
	b=HsblBDWBXC2OAQaTg+n4KGJ0smqzP+PNx0oOK3lKOoJz0Jpd2+3C1mvrZgYGVM8wZw15
	 +6jpk481xE/M1aDNuHNeM61IeG6h7x/xgztk4hAjwrdJ0gCqrPN52lQxof7YHlsPJDInS
	 B24glW/Unj03o4V7h74KMh1ULnXeGWI3zpAA7DHtX0VxX6laJyihKCjfFyutFuUZdG5et
	 p0Zc5MjiMz9XF71dPbgMZ0QHKXhAWtxrhAK0PIZ+NGWorQOocHS4WBGbkV4MWCOif88GV
	 p6+LVLmgGbcNF+oILBTIZpj1jeSMxCnfhxbMxbk3L2nyW4muaNlG4FKBzcU2CHxzr2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=XH9zOuG3;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B2E606A31A;
	Sat, 12 Dec 2026 03:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=XH9zOuG3
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9612e0;
	Sat, 12 Dec 2026 11:41:52 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-parisc@vger.kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: tulip: fix NULL deref on early open during probe
Date: Sat, 12 Dec 2026 11:41:41 +0800
Message-ID: <20261212034142.2876402-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26857c6ab03a1kunm9cae97731003cc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGk4eVkxJSUkZTB0YTEwfQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=XH9zOuG3YF0C8StWmDasNIWNuxiF1+YckQDW52qTEiS/j46yRGEYMZb71OIav1EEvujOZg8rpiTvvBtq9mbGfum7g3A2e2VG8qG2wyXo9dsCSjLOT5KPkUKBgE+og+RSd4TacHESFIXmJIpRapWDwPEbOuA+QmL+MAR1XYttcWs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=a9pcPFLuhNtzOQmo9C01J3Oifq2tu6D7CnHass4mrKw=;
	h=date:mime-version:subject:message-id:from;

tulip_init_one() registers the net device before it has stored itself in
the PCI device, and before it has selected the link-change handler:

	i = register_netdev(dev);		/* :1693 */
	if (i)
		return i;

	pci_set_drvdata(pdev, dev);		/* :1697 */
	...
		tp->link_change = ...;		/* :1710-1715 */

register_netdev() takes RTNL, calls register_netdevice(), which adds the
device to dev_base_head (net/core/dev.c:11789), and drops RTNL again
before returning (dev.c:11883).  The probe path itself holds no RTNL, so
from the moment register_netdev() returns the device is visible to user
space while the two lines above have not run yet.  Bringing it up needs
CAP_NET_ADMIN; the probe itself runs when the module is loaded or the
device is bound.

Opening it goes through SIOCSIFFLAGS -> devinet_ioctl()
(net/ipv4/devinet.c:1199 in the v7.3 test kernel) -> dev_change_flags()
-> netif_change_flags() -> __dev_change_flags() -> __dev_open() ->
ndo_open, which is tulip_open().  tulip_open() calls tulip_up()
(tulip_core.c:514) without any state check, and tulip_up() calls

	tulip_set_wolopts(tp->pdev, 0);		/* :300 */

unconditionally.  tulip_set_wolopts() starts with
dev = pci_get_drvdata(pdev) (:1776), which returns NULL in this window,
so netdev_priv(dev) evaluates to NULL + offsetof(struct net_device, priv)
and the following read of tp->flags (:1780) dereferences the resulting
address.  The thread that opened the interface faults and is killed by
the Oops:

 BUG: KASAN: user-memory-access in tulip_set_wolopts+0x2d/0xb0 [tulip]
 Read of size 4 at addr 00000000000018b8 by task busybox/209
 Call Trace:
  <TASK>
  tulip_set_wolopts+0x2d/0xb0 [tulip]
  tulip_up+0x106/0x1040 [tulip]
  tulip_open+0x489/0x4f0 [tulip]
  __dev_open+0x231/0x460
  __dev_change_flags+0x2e9/0x390
  netif_change_flags+0x5e/0xc0
  dev_change_flags+0x64/0x110
  devinet_ioctl+0x959/0xbe0
  __x64_sys_ioctl+0xc6/0x110
  </TASK>
 BUG: unable to handle page fault for address: 00000000000018ba
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x18b8 is offsetof(struct net_device, priv) (0xdc0 in this build) plus
offsetof(struct tulip_private, flags) (0xaf8); 0x18ba is the third byte
of that int, which is what the generated testb reads.

Store the driver data and pick the link-change handler before
register_netdev() instead, so everything the open path touches is in
place before the device becomes visible.  Both depend only on pdev, dev,
tp->chip_id and tp->flags, all of which are set earlier in the probe.
The failure path keeps its behaviour: pci_set_drvdata() cannot fail, the
link-change selection is a plain assignment, and a failing
register_netdev() still returns before the device is usable.

Found by a static analysis of probe() ordering in network drivers.

Fixes: db6f30078dcb ("tulip: implement wake-on-lan support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/dec/tulip/tulip_core.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, on the
guest's tulip PCI device (QEMU -device tulip, 1011:0019), with the
tulip module built out of tree from unmodified v7.3 sources.  The window
is a few instructions wide there; a kretprobe held register_netdev() for
3 s so that a second CPU could open eth0 inside it, which gave the
report above in four complete runs out of five (the remaining run was
cut short after the Oops).  With this patch applied the same setup gave
no report in 2/2 runs and the interface came up.  The diff is clean
under checkpatch --strict, and tulip_init_one() is unchanged on master
b3b75d4f18c4, where this patch applies.

A reproducer is available privately on request.

diff --git a/drivers/net/ethernet/dec/tulip/tulip_core.c b/drivers/net/ethernet/dec/tulip/tulip_core.c
index a7200eb66594..8d2dc22850a5 100644
--- a/drivers/net/ethernet/dec/tulip/tulip_core.c
+++ b/drivers/net/ethernet/dec/tulip/tulip_core.c
@@ -1690,12 +1690,19 @@ static int tulip_init_one(
 #endif
 	dev->ethtool_ops = &ops;
 
+	pci_set_drvdata(pdev, dev);
+
+	if (tp->chip_id == PNIC2)
+		tp->link_change = pnic2_lnk_change;
+	else if (tp->flags & HAS_NWAY)
+		tp->link_change = t21142_lnk_change;
+	else if (tp->flags & HAS_PNICNWAY)
+		tp->link_change = pnic_lnk_change;
+
 	i = register_netdev(dev);
 	if (i)
 		return i;
 
-	pci_set_drvdata(pdev, dev);
-
 	dev_info(&dev->dev,
 #ifdef CONFIG_TULIP_MMIO
 		 "%s rev %d at MMIO %#llx,%s %pM, IRQ %d\n",
@@ -1707,13 +1714,6 @@ static int tulip_init_one(
 		 eeprom_missing ? " EEPROM not present," : "",
 		 dev->dev_addr, irq);
 
-        if (tp->chip_id == PNIC2)
-		tp->link_change = pnic2_lnk_change;
-	else if (tp->flags & HAS_NWAY)
-		tp->link_change = t21142_lnk_change;
-	else if (tp->flags & HAS_PNICNWAY)
-		tp->link_change = pnic_lnk_change;
-
 	/* Reset the xcvr interface and turn on heartbeat. */
 	switch (chip_idx) {
 	case DC21140:
-- 
2.43.0

