Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644228;
	b=EiLQcLIZ5avvna/ceGf+VKnsuGrPrR5C74JQcY5RCUPQX1dgeVEm6mJMv53vD9xf5Mbr
	 ZuUpfE/RfvWi8UchBNYO39VaTRRwZ/FmgDOupJE45Qmg3sj38Q1ZQbVufhOtKk+Ma2Vwv
	 iMIhqI2hZp31QraDw+Pe7Sf7baDeNfDxIdWNAuzpgPj/RjZCESAJ4eJ+Q0Y1Imf11zYh3
	 qSHCBITbEtF6eC3PkyOHTdRXYm1rUxI+meHBg6qztv0QLBK0+fom51o4x5dT7lbj3sWTS
	 EiJ8MDjwvUm3Ij6zR/oYKOOQ5B9RQ9QHG48/CpUFAshjnXOIgOIsTfpQTF/UHm0KJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p5fQ45IF2y7mQA+Vny7K/c+cCkmuFz6rcTCcR72B62Y=;
	b=UZrr6MDNrGPcdWMzvd02KWe+K5wqdJFXtizK09xoraox4h7FJCzachaZl2lmhjJ2dm0X
	 7pCqe15XzUe9qzg6m/6Fq/4tnG50clUf3O+hluYcIhrEzqpf9LeHRRAPyD3+9b0v0XLWA
	 M2ScUoPN7MGPz2IrTk77nZmIPd/VWlc6UQPP8iHvLrmfPzfPo5NzQdZoN034KlzQHb1si
	 6oajtxijGnKAo38Vvfbvu20zsdH+PMwgF1+Hp1hdKHAbMfhPWXCJtEC5BFnDgGaNBO9Kg
	 5YcRSyagIFZpSQ3wGs9+WH7JW/g3XEZQi4wh03QdTOIe99294/wOjuu8J/HfrHJOudQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeGVJKDh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445F1606A31D;
	Mon,  7 Dec 2026 11:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeGVJKDh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07DF61F0093B;
	Mon,  7 Dec 2026 11:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644227;
	bh=p5fQ45IF2y7mQA+Vny7K/c+cCkmuFz6rcTCcR72B62Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oeGVJKDhzHDXnjKIbQ3cmoIYH3Tvi8Uzh4q+j7OwoqBJ78kdnseIoWhLU9B+m8Q4Q
	 20Wj5p4YlvCjPbrG0HSsTtnwBoHCw1rjnH0YhUn/+LeT/iMbnvMobrUCxOwl1Z2LjK
	 LqV87toil3UoXF5R/iz27saxQJlq5GYov6wwks+UYl838YPdsuiPCOFduuV1PBrsCq
	 XcFJHnRB0O6Kwsix2iBjkktHgOIfIJz1O3wue9qbx/wr4EwLvtzWgdvZ8PaSpv/1kn
	 ZkOZYqeWk4r5Mh1ySnWxn771xObhkMk6ZIAFqSTcXTwXGhKQnHa9h4d6F7dyYSCBaA
	 IVCzFMit/99Cw==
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
Subject: [PATCH net-next v3 05/13] net: sgi: ioc3-eth: finish PHY setup before registering the netdev
Date: Mon,  7 Dec 2026 12:49:57 +0100
Message-ID: <20261207115005.32526-6-kaloz@kernel.org>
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

ioc3eth_probe() arms the link timer before its last MDIO reads, and its
link setup after register_netdev() races the timer and ioc3_open().

Arm the timer only in ioc3_open(), with the carrier off until its first
run sets up the link.

Discovered by an AI code review agent; the races were not triggered.
Regression-tested on an SGI Fuel.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 71d9cf7f7a40..d2cff1c91211 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -848,7 +848,7 @@ static const struct net_device_ops ioc3_netdev_ops = {
 
 static int ioc3eth_probe(struct platform_device *pdev)
 {
-	u32 sw_physid1, sw_physid2, vendor, model, rev;
+	u32 sw_physid1, sw_physid2, vendor, model, rev, ssram;
 	struct ioc3_private *ip;
 	struct net_device *dev;
 	struct resource *regs;
@@ -933,7 +933,6 @@ static int ioc3eth_probe(struct platform_device *pdev)
 		goto out_stop;
 	}
 
-	ioc3_mii_start(ip);
 	ioc3_ssram_disc(ip);
 	eth_hw_addr_set(dev, mac_addr);
 
@@ -946,26 +945,25 @@ static int ioc3eth_probe(struct platform_device *pdev)
 
 	sw_physid1 = ioc3_mdio_read(dev, ip->mii.phy_id, MII_PHYSID1);
 	sw_physid2 = ioc3_mdio_read(dev, ip->mii.phy_id, MII_PHYSID2);
+	ssram = ip->emcr & EMCR_BUFSIZ ? 128 : 64;
+
+	/* Off until the link timer's first run sets up the duplex */
+	netif_carrier_off(dev);
 
 	err = register_netdev(dev);
 	if (err)
 		goto out_stop;
 
-	mii_check_media(&ip->mii, 1, 1);
-	ioc3_setup_duplex(ip);
-
 	vendor = (sw_physid1 << 12) | (sw_physid2 >> 4);
 	model  = (sw_physid2 >> 4) & 0x3f;
 	rev    = sw_physid2 & 0xf;
 	netdev_info(dev, "Using PHY %d, vendor 0x%x, model %d, rev %d.\n",
 		    ip->mii.phy_id, vendor, model, rev);
-	netdev_info(dev, "IOC3 SSRAM has %d kbyte.\n",
-		    ip->emcr & EMCR_BUFSIZ ? 128 : 64);
+	netdev_info(dev, "IOC3 SSRAM has %d kbyte.\n", ssram);
 
 	return 0;
 
 out_stop:
-	timer_delete_sync(&ip->ioc3_timer);
 	if (ip->rxr)
 		dma_free_coherent(ip->dma_dev, RX_RING_SIZE, ip->rxr,
 				  ip->rxr_dma);
@@ -983,7 +981,6 @@ static void ioc3eth_remove(struct platform_device *pdev)
 	struct ioc3_private *ip = netdev_priv(dev);
 
 	unregister_netdev(dev);
-	timer_delete_sync(&ip->ioc3_timer);
 
 	dma_free_coherent(ip->dma_dev, RX_RING_SIZE, ip->rxr, ip->rxr_dma);
 	dma_free_coherent(ip->dma_dev, TX_RING_SIZE + SZ_16K - 1, ip->tx_ring, ip->txr_dma);
-- 
2.47.3

