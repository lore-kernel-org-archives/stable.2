Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182592;
	b=wVIVkDeN8eWP8r4CmqTvNQoCFhmed4D5sqv0hMXaDmFUZGq9Ck/W8U+UCz2/vYH/z9qu
	 YdqepShQAVbE7aC5wfoQUd7rUZGDDFMS76yIcZQn+UAZxC65CmtC3hkqM0u7glsroy7NU
	 t/ZKX7f9Y37uGM3cWfX2uqWjj/h88GUfTf4yVeLSBVAc+qb2NDbR3dVbbQ9Fv5f+7YJxL
	 UPh9/cPKCvrH4avZKXE586aSuABaWa26Lb5TROR+mAu8YizZJnQXM9hSXFWPy481JZFyN
	 cWSg/IZaSzKPK8i2evwJqukkuQRm/Yu7UvWS+/9pbg8zwwTJ6HBlkkLT9H7vZ/ZohJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7KIJutAyAlWfUcecjCTJkB9MCiIhoCdVL7hCdAzVEtI=;
	b=aPLn2n7CKwfCFrdUHdY+ZrBn84gnvl/W/A+SVuUM8gmoxrsI3fade0wIslla4WxI9tD5
	 iPP+0NdACiiE+JT1o9X5YTDgWw8evh5vdVY6okADMXio4iolKo2PENl1TSeNANK7BLWtH
	 f2aCfWinXP8kxN2S4mcZNZdcvP8eu1J+ImV1stogsnZZd4nbt7T2zr0syL8sHwau/ACpM
	 6GDbtxSDWqA2TtZ4MEVy6h+xRqR+StsVVvBgStbE8Oh3iRiHEQaduV7aEKgmpOzfMLa4d
	 27Ek8+hJe6Ynx8f5RXA4bEil3Q8lgziZvusukiLzPXGgACkHCH8EktxHiSFeGZLfoAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oz5M/beE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1791E606A31D;
	Sun, 13 Dec 2026 17:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oz5M/beE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304D01F00936;
	Sun, 13 Dec 2026 17:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182591;
	bh=7KIJutAyAlWfUcecjCTJkB9MCiIhoCdVL7hCdAzVEtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oz5M/beElhMXqyLAJL2V3J0ym5CwPlkDYt5v1Ch4yOmiKZrkqVLOAFa6Y9TBHJc/m
	 ZJE3MccFy4BOadMx+V70YaGWuWLkiuEaI6FAry+AvEtZtv4FITAYNVsytz9Bu9b6zP
	 zo9eRbTqGhSthQhcQgX13j2CqwoZg9FKOddQjlJLu4X6RmMKmCnM0bqViogTQ2vPof
	 SWhoVUPo5ufk68eIEqT3yVoP/ELEpMQ/YJtXsaM9y1MHafpUUhy0nih57su8KKsenn
	 Q6TKCjYOICsr3etolYJJSt45uJfVOGgB1k40dFzMP6BtVR3JR+sxSn+kNHL+DJJg7l
	 aGM4legk0aNyQ==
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
Subject: [PATCH v2 03/10] can: hi311x: Hold hi3110_lock across CAN_MODE_START in hi3110_do_set_mode()
Date: Sun, 13 Dec 2026 17:21:20 +0000
Message-ID: <20261213172231.3533738-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213172231.3533738-1-lee@kernel.org>
References: <20261213172231.3533738-1-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

