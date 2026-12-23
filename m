Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036541;
	b=uSSEtcumzXMyGF3RPVPEdfAh25PUyQU7JFNsOm8da7k3kpUmFv9vrJQiRObUuerkKMG3
	 48w1KWRmqtVbMdkkUE+Hpj+WCJOS7ZCoMcYNXca4BO90dT5q6mvRAEs/GQNrK6V1muw3M
	 /HIrE0OXnyrZo/KoL5Oan1wUL5hlHQyu+OKlKCquQKZx5ECpi51EWaAw0mZcW6e2zYHO3
	 Q3azl5EyCTiZWeVksJqCMTGdWOaArmRYG1/B0c5nO5woO6LJ+ti6KX7DZPNZRAH3bZMXM
	 gsBXq9tpCi2gZTm5oVRMAJU0ZA2Gbb+wj8kFloyOHvWutFF45AH5QvkAc+mx2W0mAGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J4qwNNmGHGUdk5KPzs7BJPn6eNkkCcklrf7pdrqO2w0=;
	b=kjvcQwklxZI8Fm1JevzxKqQn86oFSO5zKY7zKhSAStYOT9eGAetqdDlYAh9aJ8tVPb3w
	 D6UfTvcjG+xNp0AyxpdXbx+eYS8LAbEHnqHYg7kuMoI7L0yz/lDDAh9nZgoLPpqg3rgLE
	 AF1czG53hYOZdeuaK73S4Q1NO05rSquAhNlI+0j7jkSSfOfuAhPcsXQ1Ni4lWNljrZ8AB
	 t18uQ4irNnD33D7u0vEylSkN79s/h6E/g6FpG5RJyJDYNk6ghRbRLIxwiivhejAmcvD7z
	 jGrmqB7ja/yugCkdUrYu38O4FmWAa+ecMzTaQjzRI+fgNMthtCIveiYBkcHaCua1eEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZO+2pm0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315C1606A334;
	Wed, 23 Dec 2026 14:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZO+2pm0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7221F000D9;
	Wed, 23 Dec 2026 14:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036540;
	bh=J4qwNNmGHGUdk5KPzs7BJPn6eNkkCcklrf7pdrqO2w0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jZO+2pm00oBIDLhqG61TaNkpGbqJXuw+aJwv/yA221NQpoUSpszA+SDtA6lRDBq1Y
	 JzpfbPpPzg33Xo+lNrnTYvQXRcHNxVaEIf49iHYTxFatV8HErU/5W3YLrjbKCnYkz2
	 zk7h+6KwngMDdLMDKeXFm6vC+v2l0n4HQVmyOz0et9aHJvKg5qELFVSo33MZ8GiUaQ
	 mLd4iKhonFmm6zoN2kQI/GvZmi/n0jvyd4j/+ou+6OB9afZ5mIzz5BvkseMCo2z4Au
	 joPq6hqKiO8Ubl43OWzFbVfrpiMecJ0WIfZgiDdwtUX9v9I6l62oqQ/y7PWhYW02TN
	 6qaEo0xGetWdw==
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
Subject: [PATCH v4 03/10] can: hi311x: Hold hi3110_lock across CAN_MODE_START in hi3110_do_set_mode()
Date: Wed, 23 Dec 2026 14:33:48 +0000
Message-ID: <20261223143500.2034586-4-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223143500.2034586-1-lee@kernel.org>
References: <20261223143500.2034586-1-lee@kernel.org>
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

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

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
2.98.0.rc2.307.g244b56dba8-goog

