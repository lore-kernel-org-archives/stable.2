Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516342;
	b=DFVX/QxbjQNgUKwFGkwrQYuZDpNtbIWDiHLSSctVx6mMzW9Ub15MRDyGq+MJLLjx/yj3
	 eERhLv8tp5XzHnEufqzNQb5x5J3KCDWstVdcxK7lLpAp4fR7DODrCxWeaCHaqfmH7PtIQ
	 EfO21LGt5k71gBmF1phjZyQwh1nZRHihH7lchG0zgehTKJvI0v2IVB7N45pINsXdJBymY
	 uGQfS26SWS+eWuCvSMxrSZkfqEF1SyKeNVj74g2kyXRfdd08HJ5SvVZMe8wNpgL8g/TZB
	 Fq0BxsNk4WoqXpr//wegva+AYU00kGpdUvqV28LVyXPwxWdDDeJjaNqqZmb/BG4tfNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wuCQVLkB0Hra0crnCg7gmWtnDglWwt59n70AotWwLYw=;
	b=UY+mlmkzvX+c3VGkvFMIYJpQ9cgk8JcjnyZLBObT0EM9b4tVPw835LX5Pdf7jznewiMF
	 4vKs+U0wvV9UhsP26QT6gAQk2HNl/QbwOnR2xwKOzJlNTgG2YXqDrx3i7WYc4W5ue9027
	 jGBGjyJDQ3rTf83EGHni6C2kAURLArpv86RS6KDzsw1PhWAJrKq2+mRflaHDh/1uWn0Ft
	 /0CyQlK/z7ZCEHaCDs9NCUnRtiSjv1k7mQmVJ5zEWwrjuf2qMmEHMa7XoBUBUwWARKbAY
	 ymqM3Fq2HLIxlk9xKXklFkphXT5YOw2G1uybAeDSLBVLtf74Lgv9AMxJBoQ3yQ93DAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQX1lm2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21028606A31D;
	Thu, 17 Dec 2026 14:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQX1lm2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A21C1F00936;
	Thu, 17 Dec 2026 14:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516341;
	bh=wuCQVLkB0Hra0crnCg7gmWtnDglWwt59n70AotWwLYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dQX1lm2mbJ/AN+BRhYrube+iRAonoRTfdvjmkR5C2VEEGN/qgIU+fa1mwrLkqlVwE
	 05/uo01NUjqUlPJWHnp9XETw+Q1GhFO0lhXjAdQLnqHXO7YkWVZcO1vzRkV8CoWO1x
	 7HRuUWy/O6CTQJ0VNxDkVgKmSnZl//LvHOPRlzPnOy+mcxpqaLBSwU+7aWs534DuR2
	 +9fn/kLtNLi/HTt2EgF+86Nxmc44KZ5aEYK0qMkFlm6U5UP8LZSsZKQkEvIiOpFzSo
	 IcHxSUUaMuhamvA/pHmBjDfQBspcnupzrO/h11nyra9PHquy9C3ywxKeQR3vDeBLrr
	 Xg8/WqVPw2vRw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 06/10] can: f81604: Unregister URBs before close_candev() and cancelling work
Date: Thu, 17 Dec 2026 14:03:30 +0000
Message-ID: <20261217140440.2825660-7-lee@kernel.org>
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

f81604_close() calls cancel_work_sync(&priv->clear_reg_work) and
close_candev() before f81604_unregister_urbs().  An in-flight interrupt
URB can re-schedule priv->clear_reg_work or trigger a bus-off restart
after close_candev() has run, leaving pending work and TX activity
racing against interface teardown or device removal.

Keep f81604_set_reset_mode() before f81604_unregister_urbs() so the
SJA1000 is quiesced while IN endpoint URBs are still draining, then
kill all URBs before close_candev() and cancel_work_sync() on
priv->clear_reg_work.  Guard f81604_start_xmit() and
f81604_set_mode(CAN_MODE_START) with netif_running(netdev) to reject
late transmits or bus-off restarts once the interface is closing, and
unconditionally re-enter reset mode after cancel_work_sync() (unless the
device is already disconnected) so a racing restart worker cannot leave
the controller out of reset mode.

Fixes: 88da17436973 ("can: usb: f81604: add Fintek F81604 support")
Closes: https://sashiko.dev/#/bug/linux-43317392-772f-4843-b4cf-d8287de05750
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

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

 drivers/net/can/usb/f81604.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
index 14f39c582ca8..6fc79517d436 100644
--- a/drivers/net/can/usb/f81604.c
+++ b/drivers/net/can/usb/f81604.c
@@ -877,8 +877,10 @@ static int f81604_set_mode(struct net_device *netdev, enum can_mode mode)
 
 	switch (mode) {
 	case CAN_MODE_START:
+		if (!netif_running(netdev))
+			return -ENETDOWN;
 		ret = f81604_start(netdev, false);
-		if (!ret && netif_queue_stopped(netdev))
+		if (!ret && netif_running(netdev) && netif_queue_stopped(netdev))
 			netif_wake_queue(netdev);
 		break;
 
@@ -950,6 +952,12 @@ static netdev_tx_t f81604_start_xmit(struct sk_buff *skb,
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
 
@@ -1078,14 +1086,16 @@ static int f81604_open(struct net_device *netdev)
 static int f81604_close(struct net_device *netdev)
 {
 	struct f81604_port_priv *priv = netdev_priv(netdev);
+	int ret;
 
-	f81604_set_reset_mode(priv);
-
-	netif_stop_queue(netdev);
-	cancel_work_sync(&priv->clear_reg_work);
+	netif_tx_disable(netdev);
+	ret = f81604_set_reset_mode(priv);
+	f81604_unregister_urbs(priv);
 	close_candev(netdev);
-
-	f81604_unregister_urbs(priv);
+	cancel_work_sync(&priv->clear_reg_work);
+	netif_tx_disable(netdev);
+	if (ret != -ENODEV)
+		f81604_set_reset_mode(priv);
 
 	return 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

