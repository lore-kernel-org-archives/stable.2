Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644234;
	b=Hbz8D2ZP985Wtq6ylc8vmVTIhUFFOL416dNeWzbfS0YIWEBLIvubSosPIQyUXpISV6ce
	 ZY/EpMBV7z38elHMJZPYhXsLQtT2T4RD6v/OHP9hVgmXzbYZrHUHPjXNZg1QJfQAm7QeX
	 35ewUGBplzAt+0h3DeocX2v8e0W0qddRmgTggz+bCivq5+inrx9Ol/st9epaXMXIQDr1u
	 oB4s7+OeqXv1RJ5nMu13Fy5nhkb/BE+u/8IHLxfgiejg4xEBWli+HzV2z55M5zAMB3HOU
	 v+lhD0xkOvxpvCYs4T9HMg0XbUP/q/0uAFGlj9zxnKNPnc4/Ps4akS/rvNGuufxTpaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1cwF6DOL8w8OpvXeHxl60UhGwAxmzTFpAapGHSt88Is=;
	b=SSEB/PzC1Q3GSO82rtZgZvIyEnfqfc6nGp4CK/pUZ7rsVu/hmFQe3C2x2J/9QXJTFsJp
	 /BVgeXfEx2iuj+D748JY1hzxIqOytXbCs1PmYGQ3RvCwAFxLwRJGlo79UhKtVceVUmHpE
	 wsJGDIjvUGhWifVbNGssmpv50mlrWkKI6AhKG86a67PDrLbxor5oiAg56M9izg6ACyKlQ
	 wD2sOP23WGBRNezz8038pFUMQ/vt6Coyn30GesuAPJKuFPF0IVbIt87ou5ZbUN93fmy5c
	 aqUTMVRclFpC6dIdK7puTFNm5oN4RVzdjcn14s3VR7B+2Cj1QXRqWSrFjlBwBjE4qTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2y6cLpi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF13606A322;
	Mon,  7 Dec 2026 11:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2y6cLpi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C2B1F0093B;
	Mon,  7 Dec 2026 11:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644234;
	bh=1cwF6DOL8w8OpvXeHxl60UhGwAxmzTFpAapGHSt88Is=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e2y6cLpibFo7fbvVrFwrB4kPcr+s7NR6hM+rw6gNKQ0d7SOf+C6S9ET3QTJ76UVkI
	 QSP2zPMr+mv8BMXaE7TZWp+ICA+WBwSta3KVWFxb9iUFnoWq1nx2PuXZkz+15YcQjU
	 atteLEBIwC6G/+O5ZODp0IlBASMZ3lDuScJ1XUtmP9zHoWUsM8LAwqKrSWLhCjceQO
	 JqrV81npvL+dlD/0d5U/qj7PwxV8cb0F98WqkxObSXTO24fN4KjA5/gOCZ8k1eH5Fd
	 5zkuGXF9NvA/9oSLZENcXL2mQVMpDno7uYtceF3CsB55rnhhMlEYIjS8oQX/e1Uyff
	 lZH0O82Uhko/Q==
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
Subject: [PATCH net-next v3 07/13] net: sgi: ioc3-eth: stop the chip under ioc3_lock in ioc3_close
Date: Mon,  7 Dec 2026 12:49:59 +0100
Message-ID: <20261207115005.32526-8-kaloz@kernel.org>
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

ioc3_close() calls ioc3_stop() unlocked, while ndo_set_rx_mode can run
on another CPU (IFF_UP is cleared after ndo_stop, and dev_mc_add() needs
no RTNL) and write ip->emcr's RX and TX enables back.

Take ioc3_lock around ioc3_stop().

Discovered by an AI code review agent; the race needs a second CPU and
was not triggered. Regression-tested on an SGI Fuel.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 1373a2f0357f..35917de1a4d4 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -826,7 +826,9 @@ static int ioc3_close(struct net_device *dev)
 
 	netif_stop_queue(dev);
 
+	spin_lock_irq(&ip->ioc3_lock);
 	ioc3_stop(ip);
+	spin_unlock_irq(&ip->ioc3_lock);
 
 	ioc3_free_rx_bufs(ip);
 	ioc3_clean_tx_ring(ip);
-- 
2.47.3

