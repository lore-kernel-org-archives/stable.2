Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644244;
	b=a9L7B9bLNxieMjIeXpeT9qZjv+BBTnajwpMrARMgYE1xIvky6mm0g6uSwrXS3GDroeuO
	 DJfq7xcZPwGUmfu4Cx3GZFdZVWLcssPCQsFGuVLQbRSDUBbMwFUzIdlhgrOKpa80gv1Mj
	 yQE7dT9DWmaTYrlcdH0ZwORFDGNq6xsmpCXc2OcCRBerEw8k3vZRssaSlKJGvFxAh9uB9
	 xMjsw1jppLWtIDPZy3udbDR356Or30L/+sJ1Om2yFHIyC22BEUJYGkXJ1I0pruAZCJz64
	 DbKkjOROynTDFlDBf/z5ecV53TDxxKW1kWtkFV6KuKU/gfiVbaTsu4WMDEej0zoY1qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CCGCPxAA0H1VwGOXh7TIrEMW/QfJ1ZGQfoE1xPTNuKs=;
	b=Qc3Bgd2n0cCmbgrG9szhFTb2sNem6oS13axE27QsRK39qcjM9ad3T4zaqMY6ydblgDSj
	 vzQgWWDYWEPlanJEwV4UQJW/VyaH/GVBC0BLa729NG5I0lGuqE35JDiXJ0F3jfL/IULSF
	 4wRbDlQoDrZjQnUZFMo2zHhD2Rlqpe9l/T5dac0f3FrRoMPVH/CZUmU8ESr8CAcw0vHjm
	 lAHXA75qUVSMxGGFH7Lrffsgz5Yn6vECcCHHky5cOSEkkyc3CRAITUeWwomcHPm1K1Tf0
	 lMQszBqJJ7F7+YFwkFNvTKrpwnSdFRcn6SVeBkpBi80CXTiH/GxldkR3G3RQJILDnWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeCoXbtf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69615606A31D;
	Mon,  7 Dec 2026 11:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeCoXbtf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33A991F00936;
	Mon,  7 Dec 2026 11:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644243;
	bh=CCGCPxAA0H1VwGOXh7TIrEMW/QfJ1ZGQfoE1xPTNuKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LeCoXbtf+QKgb7vvR/pTNPf+JejLzlvu/y86Cb1+fjGpZUpv6aKa5YJvwBpg07slK
	 rQhjG+Zx/wew45vWWaxgwsGlmpYkdecHXMMOhsxxQI0CdSqL2jpQnexkX0abFct4uw
	 xDtRJnnEf5qMTP020dRImV4tkdC5DLI3j6bZaFXtzW8tYZHkAtBkuoMqDl/xytE25B
	 FJlO0U2T2qbVbYx2/1E9THzn4DLadKB75868CcE4I24GVZt3Hxsh1akWtSW1OipvIk
	 RQyDUn9IITI90tKtgO5GL3wi0KSdry66jqFfWzbQC1rk1l4pETA+pbyeDCqJhb2slG
	 wpwNB0tx/MsIA==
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
Subject: [PATCH net-next v3 10/13] net: sgi: ioc3-eth: take ioc3_lock in the interrupt handler
Date: Mon,  7 Dec 2026 12:50:02 +0100
Message-ID: <20261207115005.32526-11-kaloz@kernel.org>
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

ioc3_timeout() can free the RX ring on another CPU while the unlocked
ioc3_rx() walks it.

Take ioc3_lock once in ioc3_interrupt(), around the EISR read and all
three paths.

Discovered by an AI code review agent; the race needs a second CPU and
was not triggered. Regression-tested on an SGI Fuel.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index c4c2647656d2..9135904b6ea0 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -452,7 +452,6 @@ static inline void ioc3_tx(struct net_device *dev)
 	struct sk_buff *skb;
 	u32 etcir;
 
-	spin_lock(&ip->ioc3_lock);
 	etcir = readl(&regs->etcir);
 
 	tx_entry = (etcir >> 7) & TX_RING_MASK;
@@ -481,7 +480,6 @@ static inline void ioc3_tx(struct net_device *dev)
 		netif_wake_queue(dev);
 
 	ip->tx_ci = o_entry;
-	spin_unlock(&ip->ioc3_lock);
 }
 
 /* Deal with fatal IOC3 errors.  This condition might be caused by a hard or
@@ -494,8 +492,6 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 {
 	struct ioc3_private *ip = netdev_priv(dev);
 
-	spin_lock(&ip->ioc3_lock);
-
 	if (eisr & EISR_RXOFLO)
 		net_err_ratelimited("%s: RX overflow.\n", dev->name);
 	if (eisr & EISR_RXBUFOFLO)
@@ -517,15 +513,12 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 	if (ioc3_alloc_rx_bufs(dev)) {
 		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
 		netif_stop_queue(dev);
-		spin_unlock(&ip->ioc3_lock);
 		return;
 	}
 	ioc3_start(ip);
 	ioc3_mii_init(ip);
 
 	netif_wake_queue(dev);
-
-	spin_unlock(&ip->ioc3_lock);
 }
 
 /* The interrupt handler does all of the Rx thread work and cleans up
@@ -537,6 +530,8 @@ static irqreturn_t ioc3_interrupt(int irq, void *dev_id)
 	struct ioc3_ethregs *regs = ip->regs;
 	u32 eisr;
 
+	spin_lock(&ip->ioc3_lock);
+
 	eisr = readl(&regs->eisr);
 	writel(eisr, &regs->eisr);
 	readl(&regs->eisr);				/* Flush */
@@ -545,13 +540,15 @@ static irqreturn_t ioc3_interrupt(int irq, void *dev_id)
 		    EISR_RXPARERR | EISR_TXBUFUFLO | EISR_TXMEMERR)) {
 		/* The reset freed the buffers these RX/TX events refer to */
 		ioc3_error(dev_id, eisr);
-		return IRQ_HANDLED;
+		goto out;
 	}
 	if (eisr & EISR_RXTIMERINT)
 		ioc3_rx(dev_id);
 	if (eisr & EISR_TXEXPLICIT)
 		ioc3_tx(dev_id);
 
+out:
+	spin_unlock(&ip->ioc3_lock);
 	return IRQ_HANDLED;
 }
 
-- 
2.47.3

