Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996978;
	b=q5m0+LJVOm4eNBCONbPJ9SoccOJtOK1d2lkcD1ETlXrkh0GTobub6z6c8xKUOQu5Kp0j
	 dBXeokAFwNWzwiadU/WswqZQymqKN8nwWRdiF09TKxiGJCjkz57p571tU3IvQPRkxmcYl
	 8236k6stTZlKjiwFh6hF33VgCFBtFTvY+xeCe58Nl9B1JZEO6VprgoLT4SiFsGTr5rIfv
	 teK/eO1seh9cZeI72timqU5xQAIYbicnBytJ0V1sM5molNpNBaJk4dbxmjrWFAwJb04FD
	 OgPCy0VCbp+1w9rcm7sWta/ZreGLxqFl5+4YwB79KnDbQTbwEE0ZT/7/EeXkGuxNYeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=50e1XTo/VS/7aW6ESwP8iK8Horm1BX4Lm5Ty9DpjhLI=;
	b=0recGSQ8PknAWZ2409WiLvKeaT8rWifODWh03Klldtrs4vwlIro4UiNvzk6mWKgcDwCt
	 i7sMqQunmaH0DxlgdGrSKys7H13EU5pRFxym27TkRsRq1EiBeTeuLgyr1dmtVHnNjVgXm
	 zpDiYWdB13SwHJ7mXmmrmkN+2mEHi9Mb7kcm3GXbHC2yTznmY5N6MjfYOQvjlNsEcr9K6
	 LsIoyVW2RznQAc3Dt/Pg8sGD4Hq9ErzACTLYHfbEshYu/2M8YAIf/SvPru1C9L0PkSzA4
	 8U/1NKkP57nD5pL6Z056MXQtO1/rY61w5iTN+WkL1v3p+V7yHL1Dwtnd+yh2lkuWFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyJbsN67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079C8606A31A;
	Fri, 11 Dec 2026 13:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyJbsN67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 158481F00A04;
	Fri, 11 Dec 2026 13:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996977;
	bh=50e1XTo/VS/7aW6ESwP8iK8Horm1BX4Lm5Ty9DpjhLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VyJbsN67pCDJhap0ABq+4Fbhpmf5ZYm9b8eobPeMwxWToNlHPQKQZfTUPcwRrZy45
	 X1qiAcITNCXoKxXBBAMPSGcgWnleBWuFWwtJjtbRXjmThUsly5NKhABnqFut53wcOf
	 eNVbkdCzWtmmG3Tg40qKYobHt3Q9PeZVwcDauyhSZi0IkMLarTgwMEqlGW70UEcqB1
	 g8Bj90Zc5o4PwhaeKl2hUhElxgkiASF5Mx88slMI4blETCYdOLvXiq2ml3Jq+w4a+7
	 9Od7MFJ/kFOMwyraVAn/q6i3ff2OjhTcAbEKSe/9P1fuTfKwHF4g5M2EegJkm17vgw
	 zi2m39K3t3QBQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Akshay Bhat <akshay.bhat@timesys.com>,
	Casey Fitzpatrick <casey.fitzpatrick@timesys.com>,
	Wolfgang Grandegger <wg@grandegger.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] can: hi311x: Hold hi3110_lock across CAN_MODE_START in hi3110_do_set_mode()
Date: Fri, 11 Dec 2026 13:47:46 +0000
Message-ID: <20261211134857.3855305-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211134857.3855305-1-lee@kernel.org>
References: <20261211134857.3855305-1-lee@kernel.org>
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

hi3110_do_set_mode() calls hi3110_clean() and updates driver state
without holding priv->hi3110_lock.  This races with
hi3110_tx_work_handler(), which holds priv->hi3110_lock and can
concurrently touch or free priv->tx_skb, leading to a double-free.

Hold priv->hi3110_lock around hi3110_clean() and the restart state
updates in hi3110_do_set_mode().

Fixes: 57e83fb9b746 ("can: hi311x: Add Holt HI-311x CAN driver")
Closes: https://sashiko.dev/#/bug/linux-5c2b4914-3107-4f02-ac3f-e3a852de8e89
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/net/can/spi/hi311x.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/spi/hi311x.c b/drivers/net/can/spi/hi311x.c
index 076a3efa1bff..9a0e5caabaad 100644
--- a/drivers/net/can/spi/hi311x.c
+++ b/drivers/net/can/spi/hi311x.c
@@ -388,12 +388,14 @@ static int hi3110_do_set_mode(struct net_device *net, enum can_mode mode)
 
 	switch (mode) {
 	case CAN_MODE_START:
+		mutex_lock(&priv->hi3110_lock);
 		hi3110_clean(net);
 		/* We have to delay work since SPI I/O may sleep */
 		priv->can.state = CAN_STATE_ERROR_ACTIVE;
 		priv->restart_tx = 1;
 		if (priv->can.restart_ms == 0)
 			priv->after_suspend = HI3110_AFTER_SUSPEND_RESTART;
+		mutex_unlock(&priv->hi3110_lock);
 		queue_work(priv->wq, &priv->restart_work);
 		break;
 	default:
@@ -540,10 +542,9 @@ static int hi3110_stop(struct net_device *net)
 	struct hi3110_priv *priv = netdev_priv(net);
 	struct spi_device *spi = priv->spi;
 
-	close_candev(net);
-
 	priv->force_quit = 1;
 	free_irq(spi->irq, priv);
+	close_candev(net);
 
 	mutex_lock(&priv->hi3110_lock);
 
@@ -792,8 +793,8 @@ static int hi3110_open(struct net_device *net)
  out_close:
 	hi3110_power_enable(priv->transceiver, 0);
  out_close_candev:
-	close_candev(net);
 	mutex_unlock(&priv->hi3110_lock);
+	close_candev(net);
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

