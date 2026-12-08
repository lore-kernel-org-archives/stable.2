Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745666;
	b=KrRWgmH/aj+WY+kL0JUPT8XsML2eKtVPy4ESn88EQalZ4VntuOsJYwWOeyEowlCVxNj/
	 P5e00BCvj0eLty0N6o5qiDRtAx6E6UHEywT3oQYHZpr9bUjM4k6R5oWWVF6s1QOP5hsTF
	 6xT7FG5HZtAIK4il8/L6+oMyVQiBvg1kz8MQQsNhs/Ui8Qk9tX/1TimQz8jiu+j4lVJK1
	 abdzD0zQLnJTShp9QL5rNJHKGAiTifZ1lJ4lWyOGPzXVRKvYpJubQuqT+Ra5ncZsmFH3N
	 L8oqqMGj93I6Mozqslo4oIA3bjsX6Il/6zGo0tx2GT0OEGiXjZDaziTaTriX7JgB6Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745666;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=p0KA+2MB5NGajIxQHz8suNTwrb0tR+0D1lDJ5pymlbQ=;
	b=mrZ5Yl90it+ZlR4IJryFEUQ883Y2CgEnUwXOo0CMb0YX2ak8dGtICP0JzyshBIW9lbqy
	 I1V+zbeqohbhCuF6Cky2xyi1cW/rMLSu6zZjofqM+9OmtCqkk2WIP9J/QHbq2YhrVOBxK
	 aPfR6fUNNDwlXhMvsG5ZyYhftLCUAspDaVMNS8ZJTmX+3rAvDrMwOyzrWtH5uuyagd/U3
	 Zak4qVRjJuHKwQbpv/ua+1i0hLim+UNojbnUir1PJVPfttgsUmjOHKkjgsMGyN+2ixgtb
	 0RYzBHrzYAgnBqwyJM4bJJBWsL7A3q+BP5++svb6GBbZZ4oxkvufM1EW4RWTFY0GaYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FoQJMmEx;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CBE606A32D;
	Tue,  8 Dec 2026 16:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CBE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FoQJMmEx
Received: from smtpclient.apple (unknown [IPV6:240e:305:1b9d:c000:5db:6dd7:67ad:3683])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702df84bd;
	Wed, 9 Dec 2026 00:00:59 +0800 (GMT+08:00)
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
Subject: [PATCH net] net: ethernet: sunplus: set mac->comm before
 register_netdev
Message-Id: <B4F737B7-AFFE-40F4-BA72-A5A85D40C8D7@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 00:00:48 +0800
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: netdev@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2566303ac03a1kunm7b2a96117b56
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGh8aVhhLTEpDS09NShgdSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0tBTh8ZQU0fH0xBTUwaH0FITU
	NIWVdZFhoPEhUdFFlBWU9LSFVKS0lITkNDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FoQJMmExTZXXlU0f+U8WiyGmn91wveBpKGgqaxavkQGxCF8n1nCrUzIncYX1+z7/AisdRV9t6CZbJMAnKQooJk0WY+GaN91LmztcXe4CByzMqL3agKoDOEQh+ufQqI31FJFPkefFbjTJg1+4l6QQfmY7D7y6IpCcLuQ4IwYfE1A=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=p0KA+2MB5NGajIxQHz8suNTwrb0tR+0D1lDJ5pymlbQ=;
	h=date:mime-version:subject:message-id:from;

spl2sw_probe() publishes the port before it fills the per-port data:
spl2sw_init_netdev() registers the net device -- register_netdev(ndev)
at drivers/net/ethernet/sunplus/spl2sw_driver.c:286, reached from
spl2sw_probe() at :451 -- and the mac fields, including mac->comm =3D =
comm
(:460), are only stored after that call returns (:455-464, master
292ac9b693fa).  The net device comes from devm_alloc_etherdev() (:272),
whose priv is zeroed, so mac->comm is NULL in between.

Once register_netdev() (net/core/dev.c:11870, which holds RTNL only
around register_netdevice() (:11878) and releases it before returning
(:11880)) has returned, the port can be brought up and
spl2sw_ethernet_open() runs with mac->comm still NULL.  It is the
.ndo_open of this driver
(drivers/net/ethernet/sunplus/spl2sw_driver.c:197); it reads mac->comm
(:28) right away, and its first use, comm->enable |=3D mac->lan_port
(:33), is a read and write through the NULL pointer.

Trace from a test kernel -- a v7.3 KASAN build with
CONFIG_RESET_CONTROLLER=3Dy (see the test notes) -- with an unmodified
sp7021_emac module.  The open() came from a second CPU while the probe
thread was held for 1 s right after register_netdev() by a kretprobe
test module:

 BUG: KASAN: null-ptr-deref in spl2sw_ethernet_open+0x2f/0xc0 =
[sp7021_emac]
 Read of size 1 at addr 00000000000006b0 by task insmod/79
 CPU: 1 UID: 0 PID: 79 Comm: insmod Tainted: G           O        =
7.3.0-dirty #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  spl2sw_ethernet_open+0x2f/0xc0 [sp7021_emac]
  __dev_open+0x231/0x460
  netif_open+0xba/0x110
  trig_init+0x3b0/0xff0 [net_open_trig]
  do_one_initcall+0xbb/0x3c0
  do_init_module+0x18f/0x490
  load_module+0x32dc/0x34e0
  init_module_from_file+0x15d/0x180
  idempotent_init_module+0x26a/0x3b0
  __x64_sys_finit_module+0x84/0xd0
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000006b0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x6b0 is the offset of the enable field, the last member of struct
spl2sw_common; with mac->comm still NULL the read faults at NULL + 0x6b0
and the task that opened the interface dies with the Oops.

Found by a static analysis of probe() ordering in network drivers.

Move the register_netdev() call out of spl2sw_init_netdev() into
spl2sw_probe(), after mac->comm and the other mac fields are stored, so
that an open() after registration always finds the per-port data in
place.  The port enters comm->ndev[] only after it is registered, so a
register_netdev() failure unwinds through out_unregister_dev with
comm->ndev[i] unset for this port: the loop skips it, and the old code's
unregister_netdev() on a device that was never registered goes away with
it.

Fixes: fd3040b9394c ("net: ethernet: Add driver for Sunplus SP7021")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/sunplus/spl2sw_driver.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

Tested in a QEMU guest with the sp7021_emac module built from an
unmodified v7.3 driver source.  The kernel is a v7.3 KASAN build from a
private worktree with CONFIG_RESET_CONTROLLER=3Dy (the shared forensic
kernel has that option off, which makes the probe fail before the net
device is registered); it reports 7.3.0-dirty and the exact provenance
of that build was not archived.  The test has no SP7021 hardware: a test
stub provides the platform device with a synthetic OF subtree, a fake
reset controller and register memory on a reserved RAM page.  The probe
thread was held for 1 s right after register_netdev() by a kretprobe
test module and a second CPU opened the interface (netif_open()) inside
the window: the report above came out in 3/3 runs.  The negative
control, 1/1 clean, was run with an earlier version of this patch that
made the same ordering change and additionally kept a now unused
variable declaration in spl2sw_init_netdev() and an explanatory comment;
in the patched order after mac->comm is set, so the trigger -- it only
opens the interface while mac->comm is still NULL -- skipped the open
and the probe completed normally.  The module builds without new
warnings with this patch and checkpatch --strict is clean.  The order in
spl2sw_probe() is the same on master 292ac9b693fa, where the patch
applies.

A reproducer is available privately on request.

diff --git a/drivers/net/ethernet/sunplus/spl2sw_driver.c =
b/drivers/net/ethernet/sunplus/spl2sw_driver.c
index 9ccaf92..b820cc9 100644
--- a/drivers/net/ethernet/sunplus/spl2sw_driver.c
+++ b/drivers/net/ethernet/sunplus/spl2sw_driver.c
@@ -264,7 +264,6 @@ static u32 spl2sw_init_netdev(struct platform_device
 {
 	struct net_device *ndev;
 	struct spl2sw_mac *mac;
-	int ret;
=20
 	/* Allocate the devices, and also allocate spl2sw_mac,
 	 * we can get it by netdev_priv().
@@ -283,15 +282,6 @@ static u32 spl2sw_init_netdev(struct =
platform_device
 	eth_hw_addr_set(ndev, mac_addr);
 	dev_info(&pdev->dev, "Ethernet (MAC) address =3D %pM\n", =
mac_addr);
=20
-	ret =3D register_netdev(ndev);
-	if (ret) {
-		dev_err(&pdev->dev, "Failed to register net device =
\"%s\"!\n",
-			ndev->name);
-		*r_ndev =3D NULL;
-		return ret;
-	}
-	netdev_dbg(ndev, "Registered net device \"%s\" successfully.\n", =
ndev->name);
-
 	*r_ndev =3D ndev;
 	return 0;
 }
@@ -453,7 +443,6 @@ static int spl2sw_probe(struct platform_device =
*pdev)
 			goto out_unregister_dev;
=20
 		ndev->irq =3D irq;
-		comm->ndev[i] =3D ndev;
 		mac =3D netdev_priv(ndev);
 		mac->phy_node =3D phy_np;
 		mac->phy_mode =3D phy_mode;
@@ -463,6 +452,14 @@ static int spl2sw_probe(struct platform_device =
*pdev)
 		mac->to_vlan =3D 0x1 << i;	/* vlan group: i     */
 		mac->vlan_id =3D i;		/* vlan group: i     */
=20
+		ret =3D register_netdev(ndev);
+		if (ret) {
+			dev_err(&pdev->dev, "Failed to register net =
device \"%s\"!\n",
+				ndev->name);
+			goto out_unregister_dev;
+		}
+		comm->ndev[i] =3D ndev;
+
 		/* Set MAC address */
 		ret =3D spl2sw_mac_addr_add(mac);
 		if (ret)

