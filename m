Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644237;
	b=SuSrDVezHJCLh5Wjlo0zW1PqQSDmQafhCDnQzZZPiGgbpD8H35bPUgFkXovE0FjNqnaw
	 ezFmPET2FF7OWHyFe6GrdscoVohl4jhAhw9Vi0+FHZsWLURRgR2MMXTt/okn5I1bTlCnJ
	 Uai0IP6iGyoDuvCyq1NQt7K/uGsbbxOHHvA56Tr/ACtvbVKkusll4+uNcdAB+5jvBJwtZ
	 0rFbQZld8yiISJaE2VM1d6UiaX+CCgNvgSIXyWb0UCp+JzZDTwR3a1hYCOaVWui2NgbAk
	 PZ7gLtNR/iOrsKTiX79TzTqwNWa1A14aPCVMw473Z/dpr0Ocv7FCiAtnOqd2h3sJ1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ke47XFKMnMnBFasq5zXRxOlQebpOwvS9LVBXFuf72M0=;
	b=jpii90Y30uvvw1UQ/fUAwNWWdOisCYCo1vHxgNkszxAyjPDjCOiqpmgFk9c0oU7+PRYl
	 S3GfmS05ag7uRXeK4rxNijkxEKUeJyAb6v0mMxhZ7gBXPcDIHaabldD2o3VlOLCgB20jM
	 u3r7sPRpkfnVy7xcesBZIf9p7UJ7HoZIP0uyxBp8BWv92fAsaMHlkGShJiD2SxIAdxFsC
	 I3ic0PdiDMd1DuaFWHpHVLsqwzLvzjQon1/s6JkmMZuRRTbUtU9FRQXuACvBtNlTsuQrc
	 8ScdxEP7WoqUOFVzh/M9h7cpOwc+4jKTixmyNn1/+BCJ+tn1SC7Q3b4LYO5uTYYKAeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvgxlI54;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD3F606A321;
	Mon,  7 Dec 2026 11:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvgxlI54
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7811F00936;
	Mon,  7 Dec 2026 11:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644237;
	bh=ke47XFKMnMnBFasq5zXRxOlQebpOwvS9LVBXFuf72M0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FvgxlI54/EfLvKOkzDXC+j7RHOfGrR9MwV2lThqqzbHV5issR2zqGu82nBypU2nGS
	 YfptXZTZIlwPpNwb6p6HAo6Hhl2CTcT2KckuutDHtLSw+bMHNVychY8iusU9/KI9yq
	 jVrP3vALm6rCX//a1K3F7O+TaEVnh1Wpju9l4N3acQOzm/g0E5bDEMgm3qDyrQ+fT/
	 Sr0n1YY+sP/oCv4MSbrN8D/FIxErXvjNKeGFj1/zEb/NRyjovQj42bdRahJ1afA1fD
	 vhcBKF6Cz4OGaZ09F0OgOLmn5jJ2UGU9CTZNnTuAKClewamTiiG6IWFAt+iEcN7XB6
	 tAvLBMLb/bgCg==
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
Subject: [PATCH net-next v3 08/13] net: sgi: ioc3-eth: allocate the RX refill before consuming the skb
Date: Mon,  7 Dec 2026 12:50:00 +0100
Message-ID: <20261207115005.32526-9-kaloz@kernel.org>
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

ioc3_rx() calls skb_put() and eth_type_trans() before allocating the
refill, so on failure the skb is recycled with skb->data moved and its
descriptor read from frame data.

Allocate first; check the byte count before skb_put().

Discovered by an AI code review agent; without this change, injected
refill failures stall an SGI Fuel's RX until an overflow reset.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 850d2fed5bce ("net: sgi: ioc3-eth: refactor rx buffer allocation")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 35917de1a4d4..b6708c219677 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -382,11 +382,9 @@ static inline void ioc3_rx(struct net_device *dev)
 
 	while (w0 & ERXBUF_V) {
 		err = be32_to_cpu(rxb->err);		/* It's valid ...  */
-		if (err & ERXBUF_GOODPKT) {
-			len = ((w0 >> ERXBUF_BYTECNT_SHIFT) & 0x7ff) - 4;
-			skb_put(skb, len);
-			skb->protocol = eth_type_trans(skb, dev);
-
+		len = ((w0 >> ERXBUF_BYTECNT_SHIFT) & 0x7ff) - 4;
+		if ((err & ERXBUF_GOODPKT) && len >= ETH_HLEN &&
+		    len <= RX_BUF_SIZE - RX_OFFSET - 4) {
 			if (ioc3_alloc_skb(ip, &new_skb, &rxb, &d)) {
 				/* Ouch, drop packet and just recycle packet
 				 * to keep the ring filled.
@@ -397,6 +395,9 @@ static inline void ioc3_rx(struct net_device *dev)
 				goto next;
 			}
 
+			skb_put(skb, len);
+			skb->protocol = eth_type_trans(skb, dev);
+
 			if (likely(dev->features & NETIF_F_RXCSUM))
 				ioc3_tcpudp_checksum(skb,
 						     w0 & ERXBUF_IPCKSUM_MASK,
-- 
2.47.3

