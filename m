Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644221;
	b=BUkzhcPd1A2frt+mME0giDyFgSnnpRuGjmdV1gIjRWPPU2HaUnjRfOXWxomvUgCyifPW
	 II8WCJeuHUvHLhysd9OLt+/HiZc/dBkJRnHA/dVKvLG9EPZOcEHnnQNHBlRehBgUV/uFQ
	 kWhK4S5lj1fMr587I/IFyLNtiYyYh3ic98U941QOXSo8Ij65eGcH++PksxTH+KsWzfM7z
	 7g0StU66wAfof+GKVDxlaSq1vrTQ8EIK/xRrew9kD/rCEQzqJUedaRF4JyXN3MwUFp9Dx
	 ysIT44sfoFoNgP80307Yfxkt8N/lE5d05e5MrFFyixxwZgATilfcwuoq8omR41BqBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6sEA2cND5GQgGGemY2ttIqAeMDEJh+gGj2A5b/yLD6s=;
	b=Kc2oQtfc0f5yDRED0RoDZ14Q7cKNm+XOEzUL0Okag58wB/uxAWYQXITv0uNi3blxN8dU
	 ktCypj4E7tL3XtC0jLeBq+84odvWRZqKRjENhEW18vBctq0a0ROLqhgkGE32TpvZseHdO
	 0zI1T0EhOI+jLmc2wOVyTSgUyQZT/D4ActePeR3xoenowaWIKvavStPEU6cMegD39IDAI
	 1T/9jD1XF5N1FgyZcUTWHH9/NmCfn+/RlhNfGYIBZFTUyD1OIFD7JKDawc4RXR+J1a3p9
	 58jbjSJudSJN3CjHpCPMCwFzmKpdikELva0NHi9iXz9DYCCYNMjJILFAuJKomq/4UgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkmdJSuM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE15606A31D;
	Mon,  7 Dec 2026 11:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkmdJSuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BAFF1F0093B;
	Mon,  7 Dec 2026 11:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644221;
	bh=6sEA2cND5GQgGGemY2ttIqAeMDEJh+gGj2A5b/yLD6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RkmdJSuM5Cy+KQ6w4lIxios4Ch9J5CFKLY3VBhFfMbeB5fRD6Vpem6kGKzpDAdh6t
	 or9Yo3IIMBpOBDS+w/XxCqwW1sH7Lh7OgPbTLRWPWS2oo02FMxcOyd1RUG6mWvaO4W
	 WH9biSHFeyWyMxbM1xUv34YCiJUtFDTw/qeDmYVcgVl7Sm4YIUHInlm4m2LL+gWCod
	 EpRwPni8J41mlWvKfZpFX2h+ZvVVejXBBrAdqSM/gConrl0e7OGDiqi7ZxCiLKhWPx
	 DgKrIUCffK+pvFux2e9h50oZkXc/4/ELbJkxkZsqxW11A0PKm5Ys1ALPOGQyoCib55
	 0OUZpIw5YsFbg==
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
Subject: [PATCH net-next v3 03/13] net: sgi: ioc3-eth: request the IRQ in open, not probe
Date: Mon,  7 Dec 2026 12:49:55 +0100
Message-ID: <20261207115005.32526-4-kaloz@kernel.org>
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

The shared IRQ is requested in probe before the rings, lock and timer
its handler uses exist, and under devm it outlives free_netdev() on the
error paths and in remove.

Request it in ndo_open once the RX buffers exist and free it in
ndo_stop before stopping the chip, because free_irq() waits for a
running handler and ioc3_error() restarts the chip.

Found by review; with DEBUG_SHIRQ, unbinding the driver without this
change faults on freed memory. Tested on an SGI Fuel with DEBUG_SHIRQ
and SLUB_DEBUG_ON: link down/up and driver unbind/rebind.

Fixes: 0ce5ebd24d25 ("mfd: ioc3: Add driver for SGI IOC3 chip")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/179473760071.2199510.16065103101920438822@kernel.org/
Closes: https://lore.kernel.org/all/179504054981.3136.8539477779059154181@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index b5a137371ff2..15bd2abb6e97 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -789,6 +789,7 @@ static inline void ioc3_stop(struct ioc3_private *ip)
 static int ioc3_open(struct net_device *dev)
 {
 	struct ioc3_private *ip = netdev_priv(dev);
+	int err;
 
 	ip->ehar_h = 0;
 	ip->ehar_l = 0;
@@ -798,6 +799,13 @@ static int ioc3_open(struct net_device *dev)
 		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
 		return -ENOMEM;
 	}
+	err = request_irq(dev->irq, ioc3_interrupt, IRQF_SHARED, "ioc3-eth",
+			  dev);
+	if (err) {
+		netdev_err(dev, "Can't get irq %d\n", dev->irq);
+		ioc3_free_rx_bufs(ip);
+		return err;
+	}
 	ioc3_start(ip);
 	ioc3_mii_start(ip);
 
@@ -811,6 +819,9 @@ static int ioc3_close(struct net_device *dev)
 
 	timer_delete_sync(&ip->ioc3_timer);
 
+	/* ioc3_error() restarts the chip, so free the IRQ before stopping it */
+	free_irq(dev->irq, dev);
+
 	netif_stop_queue(dev);
 
 	ioc3_stop(ip);
@@ -878,13 +889,6 @@ static int ioc3eth_probe(struct platform_device *pdev)
 		goto out_free;
 	}
 
-	if (devm_request_irq(&pdev->dev, dev->irq, ioc3_interrupt,
-			     IRQF_SHARED, "ioc3-eth", dev)) {
-		dev_err(&pdev->dev, "Can't get irq %d\n", dev->irq);
-		err = -ENODEV;
-		goto out_free;
-	}
-
 	spin_lock_init(&ip->ioc3_lock);
 	timer_setup(&ip->ioc3_timer, ioc3_timer, 0);
 
-- 
2.47.3

