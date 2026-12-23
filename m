Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036562;
	b=R0CQkz68Wgrws6TP7Lm2dpT1BV7BzRtDYp9o57sLUwZU4O672VSIA8zIVBStNkUFp3dx
	 p9uWC3YAJYQ3lIo2yxaK93NDwmoCK3MjZdF1pA//A1p7Lsx4VuVtT/X3avgQp8ZOqOswE
	 PyixNiba8AOZEkSEbOmfvZb8fxIBPPAJ9f9P8Kxu46dWxlIS6hjiUbuz7lo3h9rcRNiNl
	 FJ4gokkc6gZ1oAD3FDk702oAHEGs4HfVJ4hj4HmVhSdaiqgtvOT66TuKKLEedeT52Qg05
	 nFpJ5Qgbvtl1V8KIVLlkdFgdN4qrIWRFffPziC9tLJz/+L7+vYi8FgzGMg4Y8wu9oaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pnrG7KQfETkl0Gh8z5K75Zdn3gR+nahupAl/pIWHoD0=;
	b=Y47nakJR9zCcRReTl6u4Ukx4/veXUe54A8ZeIj3dTaXA3/2zsRNDwIKdBcoUG69J3AsT
	 O6c+gauUH7j/B0bMDUbeWOLwqtLtLkNzTWUwIPWCJWt4fu1k++PxrRWyPMe3MVyTU9zuJ
	 naosHPMwT3Hbfy/JqritdwiU1x7b3S/fA3vkqSzTXB3Y6DguT4f4+ZMQsBDkUXfrZLXDQ
	 Qo6YpoFxRieSA0b9+5sf0WcpsHHpvHzj+mHNkl6uPLgsJKOB/iVvCYjiDZdW74xIKyrFY
	 3/yVrnmEsliNcSyUZgNGjDAPS6yn3QiTD2mijOzLTYhTfFf6cvTQijXrNOTBXrly+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Swi5uBt+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB43606A31A;
	Wed, 23 Dec 2026 14:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Swi5uBt+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D973D1F000D9;
	Wed, 23 Dec 2026 14:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036562;
	bh=pnrG7KQfETkl0Gh8z5K75Zdn3gR+nahupAl/pIWHoD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Swi5uBt+7rZmilamKHosTnBAzfZlRtLAU9RViIU4fcEuYSmGPeXNXZeYQB4ZceIRB
	 lNgUbpf1ALzbTSYq/m1IfufvbdKaVABeTYJ8CeVvuOTZBIkoVm2LUaNn1vR0G64qp9
	 axHlKkjyotwIy231KYDs8IYcZuiy9UBhDQN3KpjQ4jTWUE5in9gKavgiM6hl9rNJDs
	 L7dXUeEbhslq9afJTLyp7G7u7Qh+IKjrYfOqbdFiJYzeREsw2zWGZ0ushCwfNZWjwq
	 cs9ZFfFJS7CDApqF9SQNXOVtGqP1vcCGa5SBQM8yHQYQaBJ66CO461cg9ZCO0mfKoA
	 6dZxLWu01/Uag==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 06/10] can: f81604: Unregister URBs before close_candev() and cancelling work
Date: Wed, 23 Dec 2026 14:33:51 +0000
Message-ID: <20261223143500.2034586-7-lee@kernel.org>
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

f81604_close() resets the controller, stops the TX queue, cancels
priv->clear_reg_work, and calls close_candev() before calling
f81604_unregister_urbs().  Pending TX and RX URB callbacks can still
run during teardown, call netif_wake_queue(), or reschedule
priv->clear_reg_work after cancel_work_sync() has already returned,
allowing a delayed worker to dereference freed device state after close
or module unload.

Serialise f81604_set_mode() against f81604_open() and f81604_close()
with a state_lock mutex and closing flag (initialised to true in probe,
held across f81604_start() in f81604_open(), and released before
close_candev() so cancel_delayed_work_sync() on restart_work cannot
deadlock), returning -ENETDOWN when closing or !netif_running() so a
racing bus-off restart worker cannot interleave open, re-enable
hardware, or leave carrier up on a closing interface.  Stop the TX
queue and unregister all anchored URBs before calling close_candev(),
then cancel priv->clear_reg_work, clear priv->clear_flags, disable TX
again, and place the controller back into reset mode.  Guard
f81604_start_xmit() with netif_running() so TX URBs cannot be submitted
after close begins.

Fixes: 88da17436973 ("can: usb: f81604: add Fintek F81604 support")
Closes: https://sashiko.dev/#/bug/linux-43317392-772f-4843-b4cf-d8287de05750
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Drop the redundant initial f81604_set_reset_mode() call in
   f81604_close() so reset mode is entered once after URBs, restart
   work, and clear_reg_work have stopped
 - Clear priv->clear_flags after cancel_work_sync(&priv->clear_reg_work)
 - Serialise f81604_set_mode() against f81604_open()/f81604_close() with
   a state_lock mutex and closing flag (initialised to true in probe,
   held across f81604_start() in f81604_open(), and released before
   close_candev()), returning -ENETDOWN when closing or !netif_running()
   so a racing bus-off restart worker cannot interleave open or leave
   carrier up on a closing interface
 - Rebase onto latest linux-next

v2 => v3:
 - Call f81604_set_reset_mode() in f81604_close() whenever the device is
   still present (ret != -ENODEV) and align commit message with the
   teardown order
 - Rebase onto latest linux-next

v1 => v2:
 - Guard f81604_start_xmit() and f81604_set_mode() with netif_running()
   so late queue wakes cannot submit URBs or touch echo_skb during close
 - Disable TX, unregister URBs before close_candev(), cancel
   clear_reg_work, disable TX again, and enter reset mode last

 drivers/net/can/usb/f81604.c | 50 ++++++++++++++++++++++++++++++------
 1 file changed, 42 insertions(+), 8 deletions(-)

diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
index e59750c76b01..6eb06a6028f7 100644
--- a/drivers/net/can/usb/f81604.c
+++ b/drivers/net/can/usb/f81604.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2023 Ji-Ze Hong (Peter Hong) <peter_hong@fintek.com.tw>
  */
 #include <linux/bitfield.h>
+#include <linux/mutex.h>
 #include <linux/netdevice.h>
 #include <linux/units.h>
 #include <linux/usb.h>
@@ -146,6 +147,10 @@ struct f81604_port_priv {
 	struct usb_interface *intf;
 
 	struct usb_anchor urbs_anchor;
+
+	/* Serialises f81604_set_mode() against open/close */
+	struct mutex state_lock;
+	bool closing;
 };
 
 /* Interrupt endpoint data format:
@@ -874,13 +879,24 @@ static int f81604_set_bittiming(struct net_device *dev)
 
 static int f81604_set_mode(struct net_device *netdev, enum can_mode mode)
 {
+	struct f81604_port_priv *priv = netdev_priv(netdev);
 	int ret;
 
 	switch (mode) {
 	case CAN_MODE_START:
-		ret = f81604_start(netdev, false);
-		if (!ret && netif_queue_stopped(netdev))
-			netif_wake_queue(netdev);
+		mutex_lock(&priv->state_lock);
+		if (priv->closing || !netif_running(netdev)) {
+			ret = -ENETDOWN;
+		} else {
+			ret = f81604_start(netdev, false);
+			if (!ret) {
+				if (!netif_running(netdev))
+					ret = -ENETDOWN;
+				else if (netif_queue_stopped(netdev))
+					netif_wake_queue(netdev);
+			}
+		}
+		mutex_unlock(&priv->state_lock);
 		break;
 
 	default:
@@ -951,6 +967,12 @@ static netdev_tx_t f81604_start_xmit(struct sk_buff *skb,
 	struct urb *write_urb;
 	int ret;
 
+	if (!netif_running(netdev)) {
+		kfree_skb(skb);
+		stats->tx_dropped++;
+		return NETDEV_TX_OK;
+	}
+
 	if (can_dev_dropped_skb(netdev, skb))
 		return NETDEV_TX_OK;
 
@@ -1056,14 +1078,17 @@ static int f81604_get_berr_counter(const struct net_device *netdev,
 /* Open USB device */
 static int f81604_open(struct net_device *netdev)
 {
+	struct f81604_port_priv *priv = netdev_priv(netdev);
 	int ret;
 
 	ret = open_candev(netdev);
 	if (ret)
 		return ret;
 
+	mutex_lock(&priv->state_lock);
 	ret = f81604_start(netdev, true);
 	if (ret) {
+		mutex_unlock(&priv->state_lock);
 		if (ret == -ENODEV)
 			netif_device_detach(netdev);
 
@@ -1071,6 +1096,9 @@ static int f81604_open(struct net_device *netdev)
 		return ret;
 	}
 
+	priv->closing = false;
+	mutex_unlock(&priv->state_lock);
+
 	netif_start_queue(netdev);
 	return 0;
 }
@@ -1080,13 +1108,17 @@ static int f81604_close(struct net_device *netdev)
 {
 	struct f81604_port_priv *priv = netdev_priv(netdev);
 
-	f81604_set_reset_mode(priv);
+	mutex_lock(&priv->state_lock);
+	priv->closing = true;
+	mutex_unlock(&priv->state_lock);
 
-	netif_stop_queue(netdev);
-	cancel_work_sync(&priv->clear_reg_work);
+	netif_tx_disable(netdev);
+	f81604_unregister_urbs(priv);
 	close_candev(netdev);
-
-	f81604_unregister_urbs(priv);
+	cancel_work_sync(&priv->clear_reg_work);
+	priv->clear_flags = 0;
+	netif_tx_disable(netdev);
+	f81604_set_reset_mode(priv);
 
 	return 0;
 }
@@ -1188,6 +1220,8 @@ static int f81604_probe(struct usb_interface *intf,
 
 		INIT_WORK(&port_priv->clear_reg_work, f81604_clear_reg_work);
 		init_usb_anchor(&port_priv->urbs_anchor);
+		mutex_init(&port_priv->state_lock);
+		port_priv->closing = true;
 
 		port_priv->intf = intf;
 		port_priv->dev = dev;
-- 
2.98.0.rc2.307.g244b56dba8-goog

