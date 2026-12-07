Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644247;
	b=D5J4kLoZCUNcGEUhu2bpaj82oC7TMmUAUJWDboFz2SqDTaH4W+QdkuUzS397zVcFHPCW
	 Rw93UjuIq7soZ/Iu6Bi7l8SUO1UgdBuCO8DvfvSv3SPUNKMmL5qBEDjrg9cg8y4ASxWXf
	 gNkZhgTlV7TJKf6Wf77QVO1TWo2Py8D/wL4BFMSjDi03tRFkndSCAkWR65nCSK5316De7
	 RI6HcnFplFsHsBjzFSwaSsXD8HBIOLw3M0zKtMjdEK2T0RuiSxprjgIa1GjaoA5ZqK+rF
	 EhvaZZQOSAXhvhxOthSdrcJ9abIidmHVvDDIOjQ/pi/FigG60lSf8tRbXSM4sH6aKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zu1/ghMX2+XnTMnWih+7VOCWXbDU5i4blmufX7IxBFo=;
	b=Zp0wLtCvKzVFSh6y6CTB7oa34YDVr/zpcL77lhnZqsWsDrevfxo3vh33DJr6/3oc/ifP
	 AUc0AhToZQBan3SWllzMKin9YcxBcFpL0OnKR2Idectny18vL+1ypu1TXczFDfGTG4om8
	 Gl1WCFmU69sPj9J8Q2xtyR6DTRfMG/9ft5EubuDmQ8AjrjblC67ubUF+DMGuf77pve0mJ
	 C6j9ysfnblpWexGRCgFBG1EKYvUODPc7hRqwSuLNPwNLBCq58wemLiMFCkQCeKb74+kHs
	 2JSaWyEDlVmLhn2jx7mv+ot3H3XWy87t0ClRPgJUSmcLxJxybEjtp5IB9gwtGN8zKuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JljFPMN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA75606A31F;
	Mon,  7 Dec 2026 11:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JljFPMN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58BE91F00A17;
	Mon,  7 Dec 2026 11:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644247;
	bh=zu1/ghMX2+XnTMnWih+7VOCWXbDU5i4blmufX7IxBFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JljFPMN85llT6sA84nqJYycF9Cirgu2yq8ddDwnjEeiv5rHN8g7XH7tcUIFDO1YVw
	 AaE8MhnsGMQpwo/TC3vwPxkQj6pHTmopNQ5xICf7KTQqyz1Rn/QV6u+PenHtw8MrcR
	 V0R/FrprNmMrImTPthSg32IT2eibfU+WUBhImRxTCWVj42MRcUXVwZKZ+ofpnJKaKU
	 +K4GMlm5zhpPC2Disd4CbuEcTcY2PSYu5AnTeXYO/gl+dRjEXM/Gx3oxSSDdH3sAoM
	 GtGSlHjWFncHwRieltQmq4ioX283+0rQBz/Tz3oT+Ka0OmOTnI3Omz7mBgtdUD7vmV
	 z9osLE2OHQvwg==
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
Subject: [PATCH net-next v3 11/13] net: sgi: ioc3-eth: unmap completed TX buffers
Date: Mon,  7 Dec 2026 12:50:03 +0100
Message-ID: <20261207115005.32526-12-kaloz@kernel.org>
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

ioc3_tx() frees completed TX skbs without unmapping their buffers, and
ioc3_clean_tx_ring() unmaps the descriptor addresses, as rewritten by
ioc3_map(), instead of the DMA handles.

Keep the handles and unmap them in both paths.

Discovered by an AI code review agent. With CONFIG_DMA_API_DEBUG on an
SGI Fuel, 20 1000-byte pings leak 20 TX mappings without this change.

Fixes: ed870f6a7aa2 ("net: sgi: ioc3-eth: use dma-direct for dma allocations")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 9135904b6ea0..5be0d0b04c6b 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -88,6 +88,9 @@ struct ioc3_private {
 	dma_addr_t txr_dma;
 	struct sk_buff *rx_skbs[RX_RING_ENTRIES];
 	struct sk_buff *tx_skbs[TX_RING_ENTRIES];
+	/* The descriptors hold these with ioc3_map() applied */
+	dma_addr_t tx_b1_dma[TX_RING_ENTRIES];
+	dma_addr_t tx_b2_dma[TX_RING_ENTRIES];
 	int rx_ci;			/* RX consumer index */
 	int rx_pi;			/* RX producer index */
 	int tx_ci;			/* TX consumer index */
@@ -111,6 +114,7 @@ static inline void ioc3_stop(struct ioc3_private *ip);
 static void ioc3_init(struct net_device *dev);
 static int ioc3_alloc_rx_bufs(struct net_device *dev);
 static void ioc3_free_rx_bufs(struct ioc3_private *ip);
+static inline void ioc3_tx_unmap(struct ioc3_private *ip, int entry);
 static inline void ioc3_clean_tx_ring(struct ioc3_private *ip);
 
 static const struct ethtool_ops ioc3_ethtool_ops;
@@ -463,6 +467,7 @@ static inline void ioc3_tx(struct net_device *dev)
 		packets++;
 		skb = ip->tx_skbs[o_entry];
 		bytes += skb->len;
+		ioc3_tx_unmap(ip, o_entry);
 		dev_consume_skb_irq(skb);
 		ip->tx_skbs[o_entry] = NULL;
 
@@ -621,12 +626,12 @@ static inline void ioc3_tx_unmap(struct ioc3_private *ip, int entry)
 	bufcnt = be32_to_cpu(desc->bufcnt);
 	if (cmd & ETXD_B1V) {
 		len = (bufcnt & ETXD_B1CNT_MASK) >> ETXD_B1CNT_SHIFT;
-		dma_unmap_single(ip->dma_dev, be64_to_cpu(desc->p1),
+		dma_unmap_single(ip->dma_dev, ip->tx_b1_dma[entry],
 				 len, DMA_TO_DEVICE);
 	}
 	if (cmd & ETXD_B2V) {
 		len = (bufcnt & ETXD_B2CNT_MASK) >> ETXD_B2CNT_SHIFT;
-		dma_unmap_single(ip->dma_dev, be64_to_cpu(desc->p2),
+		dma_unmap_single(ip->dma_dev, ip->tx_b2_dma[entry],
 				 len, DMA_TO_DEVICE);
 	}
 }
@@ -1082,6 +1087,8 @@ static netdev_tx_t ioc3_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		}
 		desc->p1     = cpu_to_be64(ioc3_map(d1, PCI64_ATTR_PREF));
 		desc->p2     = cpu_to_be64(ioc3_map(d2, PCI64_ATTR_PREF));
+		ip->tx_b1_dma[produce] = d1;
+		ip->tx_b2_dma[produce] = d2;
 	} else {
 		dma_addr_t d;
 
@@ -1092,6 +1099,7 @@ static netdev_tx_t ioc3_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		if (dma_mapping_error(ip->dma_dev, d))
 			goto drop_packet;
 		desc->p1     = cpu_to_be64(ioc3_map(d, PCI64_ATTR_PREF));
+		ip->tx_b1_dma[produce] = d;
 	}
 
 	mb(); /* make sure all descriptor changes are visible */
-- 
2.47.3

