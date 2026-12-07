Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644250;
	b=iuo+RdosknB1Xy+jBVSeMCvMdS2oCYTXkTUNKI7s0N3aY2a8+0DQxMRLCuRqA4BQmWCI
	 lZGwRyyXDamltBvrnAY29ftZ6aAFyoA/5UFDNxx50JvSYh33FnI7zhYz+Ma8Wv4pzngXq
	 9BA5nABM+/BHP2lKqx4KUTFFdFjknn9wgMfBKs9ig338U4xXSqvUggcs/3dsVn8Ft9m8x
	 A4STuR/DL/pBAvCGQgJq6IqWJIbkBmuOIB1Zo7NGKHeoxZtyGnUmjlE+bhB8M9zZx1At3
	 T3aB29nOUNBkupp0Hn0DcIeOfnqd+entpi4uShKZ75Lpyw5fMB4JleYDf3joXngOzCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UGK5SJCzY9n6pk0pjELP62mqF+3zfkL8E1ux0KuU6yg=;
	b=Pi3pqQNwsaA01wveCUiRtt9YFjSsPVdhD5pfcjOey6SdQF+D+RlFu6/+1KDDaW/6hiUA
	 jCt+APAsivEB9uaupZVD+F3qoh3VaaaPj0cdnHz3TK2GR8ApYHXUseo34tGUTNCrdLxi9
	 57YJOUf9rjeOQnlZRE5bPBP0dRJUarMMZEuxuAGma7qblp02/qT4IwGWGst4UKNYNu6Qk
	 CAXlB1pyIGiBCDQkxgY48RrZVrDvVGb73nh06fsMLO8exWEK8AG2xQxyVemUdQ3hjPHST
	 KSns9ZYu/YL5vvJtZ8zQEc6grKrMJlx8bXDU5TaiUZV2DmHuX3g16O+/UzBuVMfuRdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl4nUX5i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682CB606A31D;
	Mon,  7 Dec 2026 11:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl4nUX5i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973C01F00A12;
	Mon,  7 Dec 2026 11:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644250;
	bh=UGK5SJCzY9n6pk0pjELP62mqF+3zfkL8E1ux0KuU6yg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jl4nUX5i6D6DTCAKyoOFnVir+4Q8uih84nbDU8jxLBmvVLrIbMqKCf62K0qUGAgH9
	 h2o0FVmDa5HqfF/TRsWeEvbbfltJ36rXoPeN8Jm7wmeQyn5Oy+hin7v8+zyZEQZamw
	 BBSYYGfSgTuKzXF+6VyKen0OWJL475hjqxU7zDUaCdpBTNJLe/0E3uYovYtnueKf5H
	 RpqGyBLKE+PiQwWdMBp+1fSv5vNrHgICdVF+5IRJHwUfCl8RbnN7BeOuUSq/1uTM5x
	 QAkgRc634uvIjvjPHGKmRVGjyBqgCKikTdATb1ps1VEwNsg/2FuvyJ4gUQr0NS7HPi
	 RexS4bSzuXVpA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net-next v3 12/13] net: sgi: ioc3-eth: bound MDIO waits, scan for the PHY only in probe
Date: Mon,  7 Dec 2026 12:50:04 +0100
Message-ID: <20261207115005.32526-13-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207115005.32526-1-kaloz@kernel.org>
References: <20261207115005.32526-1-kaloz@kernel.org>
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

ioc3_error() and ioc3_timeout() rescan for the PHY. On an SGI Fuel
without this change, a reset spun with IRQs off for the 2 s an MII busy
bit was forced, and with no PHY answering, phy_id -1 reached the link
timer.

Keep the probe's PHY and bound the waits.

Discovered by an AI code review agent.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 34a568a244be ("net: sgi: ioc3-eth: Remove phy workaround")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 31 ++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 5be0d0b04c6b..d1774399b62f 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -33,6 +33,7 @@
 #include <linux/mii.h>
 #include <linux/in.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/ip.h>
 #include <linux/tcp.h>
 #include <linux/udp.h>
@@ -256,6 +257,14 @@ static int ioc3_set_mac_address(struct net_device *dev, void *addr)
 	return 0;
 }
 
+static int ioc3_mdio_wait(struct ioc3_ethregs *regs)
+{
+	u32 micr;
+
+	return readl_poll_timeout_atomic(&regs->micr, micr,
+					 !(micr & MICR_BUSY), 1, 1000);
+}
+
 /* Caller must hold the ioc3_lock ever for MII readers.  This is also
  * used to protect the transmitter side but it's low contention.
  */
@@ -264,12 +273,15 @@ static int ioc3_mdio_read(struct net_device *dev, int phy, int reg)
 	struct ioc3_private *ip = netdev_priv(dev);
 	struct ioc3_ethregs *regs = ip->regs;
 
-	while (readl(&regs->micr) & MICR_BUSY)
-		;
+	/* The mii library takes any value as register content.  0 reads as
+	 * no PHY and no link, and adds no BMCR bit to a read-modify-write.
+	 */
+	if (ioc3_mdio_wait(regs))
+		return 0;
 	writel((phy << MICR_PHYADDR_SHIFT) | reg | MICR_READTRIG,
 	       &regs->micr);
-	while (readl(&regs->micr) & MICR_BUSY)
-		;
+	if (ioc3_mdio_wait(regs))
+		return 0;
 
 	return readl(&regs->midr_r) & MIDR_DATA_MASK;
 }
@@ -279,16 +291,13 @@ static void ioc3_mdio_write(struct net_device *dev, int phy, int reg, int data)
 	struct ioc3_private *ip = netdev_priv(dev);
 	struct ioc3_ethregs *regs = ip->regs;
 
-	while (readl(&regs->micr) & MICR_BUSY)
-		;
+	if (ioc3_mdio_wait(regs))
+		return;
 	writel(data, &regs->midr_w);
 	writel((phy << MICR_PHYADDR_SHIFT) | reg, &regs->micr);
-	while (readl(&regs->micr) & MICR_BUSY)
-		;
+	ioc3_mdio_wait(regs);
 }
 
-static int ioc3_mii_init(struct ioc3_private *ip);
-
 static struct net_device_stats *ioc3_get_stats(struct net_device *dev)
 {
 	struct ioc3_private *ip = netdev_priv(dev);
@@ -521,7 +530,6 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 		return;
 	}
 	ioc3_start(ip);
-	ioc3_mii_init(ip);
 
 	netif_wake_queue(dev);
 }
@@ -1146,7 +1154,6 @@ static void ioc3_timeout(struct net_device *dev, unsigned int txqueue)
 		return;
 	}
 	ioc3_start(ip);
-	ioc3_mii_init(ip);
 
 	spin_unlock_irq(&ip->ioc3_lock);
 
-- 
2.47.3

