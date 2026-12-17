Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516320;
	b=P9PHB5JUSGiM9BT4fRANBD8Sq52q9eGJL89C8j4zR93I7fZvxZ+Dxmwh4uIfQyVCFfoi
	 w2ukkfBkJjjXYQtYVugt34aSqgcmSPiOYDJFUKA/RXg8NHd4hG/jFtVxYMwVYscdGpSPT
	 zYrPtkkPms1FzsqxECIxtbUVSgmi7Xok/cTThHJ+IjIidupi6ZvuuhPO+eLB8rYxx9346
	 ur/NEGBM75YIalaBZmfgJmAwo8fPZQz+2/d3DMYKyvhrq51XCm1TGK4U/VZE48DIK9mUu
	 jhCA4urBeRVmINmeKiBFOtcED6xvZdGCxxxSmSOGeWxK+284cfjQ8mRul+7pidC+dfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xmgCdxu9jx8KhEd1/OBMeS96a48rg4teyhzeotmAbzg=;
	b=1mhmI5d+HlhYN870pp+p9THVcdoSnWJx9noGvGiuUYidXXr4cVuNEanxl8zkTMhsgn5S
	 V1ewRmrLOFM9d07Yfx9qCJuQIxMM7RI5yIxZUQcfQOW7UBFKJ0UhcApAO5XmnveQJ7TBR
	 ucnWYJfow+znBYElvFAy1k/c3bduBVAAcfZGE/N2Fc1FDa8bNPXH0CHdHj6Isn54AzbRN
	 VyMf1TCfj83H+x5vH8QGgKibZvc9zRDQJRyGhpN7j4yUTm9RRQISrJV9GRT2M75xGb5Db
	 7fPKqfvXdSCfovksysOXnFbrJnO7dbOH/hNsbBZmpbMiSSPnBHt7l9dusUcPWD8C79w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5qxRC63;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A190D606A31D;
	Thu, 17 Dec 2026 14:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5qxRC63
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9C691F00936;
	Thu, 17 Dec 2026 14:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516320;
	bh=xmgCdxu9jx8KhEd1/OBMeS96a48rg4teyhzeotmAbzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e5qxRC63b6dDQ4dOLbLionKnTn8I95CZVazO9rKnle4mghfaT8GlugNwZqjuJIzEC
	 xsqL8XQ2+0IVT6jyqWaQJBKzcxB2DQCvXQeO2rKlKi4d2lwnpqV3Xpwc8Sxqin20Wn
	 DiffQve2hrBc2wIJpGw+J98FJzcPX166D0RlyqERoXOyhOLPmVWon+7JzlyldtfVqO
	 5B5x4SKgsoX/vxz2JNSpwfq0cltNwrSp0wjgtGIJDf34Q2vaNoJ9Q/jwKFb7k3U1iR
	 GKnNDTQlnJ6uLLZueW8U6b6M9UO+pU0nlqdjrsRIicCWFroXM2Y+8Py9prUaajR1tc
	 apOh0kh72QuTg==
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
Subject: [PATCH v3 03/10] can: hi311x: Hold hi3110_lock across CAN_MODE_START in hi3110_do_set_mode()
Date: Thu, 17 Dec 2026 14:03:27 +0000
Message-ID: <20261217140440.2825660-4-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217140440.2825660-1-lee@kernel.org>
References: <20261217140440.2825660-1-lee@kernel.org>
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

Because close_candev() synchronously cancels restart_work (which can
invoke hi3110_do_set_mode() and acquire priv->hi3110_lock), move
close_candev() after mutex_unlock(&priv->hi3110_lock) in hi3110_open()'s
error path to avoid an AB-BA lock inversion, and move close_candev()
after free_irq() in hi3110_stop() so the threaded IRQ handler cannot
re-arm restart_work or race with echo skb flushing.

Fixes: 57e83fb9b746 ("can: hi311x: Add Holt HI-311x CAN driver")
Closes: https://sashiko.dev/#/bug/linux-5c2b4914-3107-4f02-ac3f-e3a852de8e89
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Document both close_candev() reorderings in hi3110_open() and
   hi3110_stop() in the commit message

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
2.98.0.rc1.278.g4ba0cf19fe-goog

