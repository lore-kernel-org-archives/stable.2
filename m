Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644231;
	b=QZ/Ll56xJ+FxlG5rxrgmdXbEMPixXQorNLRH4Rr+8NmPG82g6KREWrKAQY84PqsLL+jQ
	 i8thffIpbL/91+R3CQNucuyIV0H0ZTmktnRwDLt4MKkGu4xL8tBIaaaeaAa/tMr3LNuEE
	 I1qyinG3Bdjt+clHd3wZ/hO/M01Q3nUCEYV8oqF5qWbGavAzYgGO/rGNp61Dx/YQQNnuC
	 w0hYuqZAX1Sow4grXma2xbf6Qsa+yLiaSPNnHwH9hclROmAF/VffiYg7RCHmV0Xk2QFJy
	 8CcbO4By5RLRSWFww8XQ2wX3LU2VsyHkTIskE0/okiQZl2bzFtuEHCeRKVY/VaF/HzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644231;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OTcyu/XPVoLevyfzLrYtO9ZVfKjOm9TpfAUY+Xs5E+I=;
	b=Psb0CxmozHsXYJtyusLW5Rb8PLjnWeIu5nACDjC1gPvz02Mv/cK2hGcOPVdYIPaKAc8B
	 iE/a57KwNYOIGs6eddXcM8atkD2NDgF50WJddIwFPuXczafjofTj78cfrjF+NGlR1dXAq
	 CqIyLjWEQIjzcQmVs0SyFZukqtgyncpX8Ly0K5a/dFOqMaxNW61/uOLFNGYH+DVycPYj9
	 uEa2m5t3DOqtV8KH8Ynbu4o0e0luOXuJOfl+bqiesTHtulnXQnToX2TWW7VbIHXXarWJh
	 dxzqYsmS0ZztALe3SoiO2jfr7NbQBALD9OEllu9/ZkYrM1vjFn4T9YblMysBF1qOw/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2oBtwzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE263606A31D;
	Mon,  7 Dec 2026 11:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2oBtwzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5984F1F00A10;
	Mon,  7 Dec 2026 11:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644231;
	bh=OTcyu/XPVoLevyfzLrYtO9ZVfKjOm9TpfAUY+Xs5E+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N2oBtwzjTNn0ljUxFlL4yuM47vHIB28p9eKtJEN0t8Xgi6xARSE+7APFQyu2ybf47
	 y9JggicWsmHp0RjlRzqjmjA1GV2QUB8/DGqGHdkyfFjYsH3EkA1dlfMwS+RAIJ14N9
	 OJTE49fwZajBq9MVnJ0dCepix9eGFo9ctZnbtIt+qwfa8AaIFOxcA0qhNMTEabooJm
	 Q20voNxhLgmsBb9uWcng7uqNOt65mgLawqw5IaA4FYBa/xVV070AkthbZSx49NbKpv
	 kSQlh9p6M+dDT8b5TpULC0eqEs5YAOvw0DMTfX6SR6ZRVO8OkRSOEJZHKRo5+yLBLE
	 9E0eW+l6EoZ3g==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH net-next v3 06/13] net: sgi: ioc3-eth: do not wait for the link timer in ioc3_init
Date: Mon,  7 Dec 2026 12:49:58 +0100
Message-ID: <20261207115005.32526-7-kaloz@kernel.org>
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

ioc3_init() waits for the link timer with timer_delete_sync(), but runs
from ioc3_error() in hardirq context with ioc3_lock held, and from
ioc3_timeout() under spin_lock_irq(). A callback interrupted on this CPU
never finishes, and one on another CPU spins on ioc3_lock, which the
waiter holds. ioc3_error() never re-arms the timer, so an error reset
ends link monitoring.

Leave the timer running across resets, and clear ip->emcr's RX and TX
enables in ioc3_stop(), which the timer writes back.

Without this change, an injected error interrupt makes
timer_delete_sync() warn from hardirq context. Tested on an SGI Fuel
with that injection, also with a failed RX allocation; DMA stays off.

Fixes: cfadbd298e8b ("[PATCH] Fix timer race")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/179504054981.3136.8539477779059154181@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index d2cff1c91211..1373a2f0357f 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -728,8 +728,6 @@ static void ioc3_init(struct net_device *dev)
 	struct ioc3_private *ip = netdev_priv(dev);
 	struct ioc3_ethregs *regs = ip->regs;
 
-	timer_delete_sync(&ip->ioc3_timer);	/* Kill if running	*/
-
 	writel(EMCR_RST, &regs->emcr);		/* Reset		*/
 	readl(&regs->emcr);			/* Flush WB		*/
 	udelay(4);				/* Give it time ...	*/
@@ -783,6 +781,8 @@ static inline void ioc3_stop(struct ioc3_private *ip)
 {
 	struct ioc3_ethregs *regs = ip->regs;
 
+	/* Keep later writes of ip->emcr from re-enabling DMA */
+	ip->emcr &= ~(EMCR_TXDMAEN | EMCR_TXEN | EMCR_RXDMAEN | EMCR_RXEN);
 	writel(0, &regs->emcr);			/* Shutup */
 	writel(0, &regs->eier);			/* Disable interrupts */
 	readl(&regs->eier);			/* Flush */
@@ -1138,7 +1138,6 @@ static void ioc3_timeout(struct net_device *dev, unsigned int txqueue)
 	}
 	ioc3_start(ip);
 	ioc3_mii_init(ip);
-	ioc3_mii_start(ip);
 
 	spin_unlock_irq(&ip->ioc3_lock);
 
-- 
2.47.3

