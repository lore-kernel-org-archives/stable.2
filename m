Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182613;
	b=iXPyscU4LcpT9N5pahmRLna7AZHLdXW2Z7RS/Bg1m5s8PdO3so8+fMExEJos0BCxflMb
	 WYLfkDqE1HKbhxle86o4dg9sVPbxJwlkPy4c7VplZGw2qANoS75TthA7c4FShdx1lNuV/
	 nI6b+H+KU757OFhIN+2hlAeOH6luPXqaju48S4vcwuOfFr4B2aRmElymA7aSWPXMd2zA+
	 fHev1tFsULW7+wsx3cePzhiDliRL4hslzo78crXqa38KkeWADwtxEOR8zgIjp3BiuYMyK
	 0yTrPNhLBBVWyDm5RnAh/lAfaSGr26LAJJqjPWrmmpBGS4PMTaW75Sv3J9N9rOzYpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e31EON87bDanmsnvpa9ZYZj1arHDRzxNXsY5InHPlhk=;
	b=XO59DU6TnnvLcyD0x91b/vSXLJOxnxPE1GpkuvtJPWlVugW70UBz3LafUAYD04CUriF3
	 yJgZtW0lKKpXxJvLcUL658SG/QGEUSOi2wP0Ca5/fsrOFu1AtTysXToHd/A9M3O0jTljh
	 SZGeoQwP45Fg2yfCMAwgldzm/vOpbs9wKqg03x8oGbaxunQBAZPEgXh3t4Zqe4f8NhLuj
	 NtSJFB4prDPOzFIiA5AVUNYF9AwXSQ/Ku/75g3m1nS0UrdNfx+9rrq7xSqE0oeiA6D65V
	 lh4VvIaU0iqa+ssLgLoMQJuZYUX5u4PrharVjZGXp5UzfWTjMve1uZYrvL7YgaASIkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkLSWfD+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76E4606A32F;
	Sun, 13 Dec 2026 17:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkLSWfD+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4031F01562;
	Sun, 13 Dec 2026 17:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182613;
	bh=e31EON87bDanmsnvpa9ZYZj1arHDRzxNXsY5InHPlhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HkLSWfD+SoKTNxSG1iAF6zgH3HiZX/q438TCWasfmHK00+P1vwtTUKWxiHouRBux3
	 64ZuyScSxcxjfclI/t46ZaB0iZYnCjJnDVNFofv6tLYy8LaqD5TwAYLVlo+QawUO28
	 zJqG03zQrPgHpU01ZQOXLeSoQ+4jR5jt6jzYa5EsNOMGSFK3qD3CxDjeCUhHlCUE3u
	 iJNaCfjWe5WKhwHsHnnK2q+yz6dYjaJUjyo+JpCKTeBRE2jw47CSXgaoBliGixwibu
	 x5bAYnEOIzI0TbM4b4sRi2j1+VcVvI/CvcVHzBZBuRtfLtD9cBDXD+YQ7+/JAUW2pH
	 opt/Mzr2S1pog==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 06/10] can: f81604: Unregister URBs before close_candev() and cancelling work
Date: Sun, 13 Dec 2026 17:21:23 +0000
Message-ID: <20261213172231.3533738-7-lee@kernel.org>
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

f81604_close() enters reset mode (setting priv->can.state to
CAN_STATE_STOPPED), cancels priv->clear_reg_work, and calls
close_candev() before calling f81604_unregister_urbs().  An interrupt
URB completing before f81604_unregister_urbs() can re-schedule
priv->clear_reg_work, re-arm priv->can.restart_work via can_bus_off(),
or access echo skbs concurrently with can_flush_echo_skb() (even when
the port was in CAN_STATE_BUS_OFF).  In addition, a late
netif_wake_queue() from a completing URB or racing can_restart_work()
could allow a bypassed direct transmit (__dev_direct_xmit()) to re-enter
f81604_start_xmit() while the interface is closing.

Order f81604_close() to disable TX first, unregister URBs, call
close_candev(), cancel priv->clear_reg_work, disable TX again once all
queue-waking callbacks and workers have stopped, and finally place the
controller in reset mode.  Guard f81604_start_xmit() and
f81604_set_mode() with netif_running(netdev) so no late transmit or
bus-off restart can submit URBs, re-enable the controller, or wake the
TX queue after __LINK_STATE_START is cleared and the initial
netif_tx_disable() completes.

Fixes: 88da17436973 ("can: usb: f81604: add Fintek F81604 support")
Closes: https://sashiko.dev/#/bug/linux-43317392-772f-4843-b4cf-d8287de05750
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Guard f81604_start_xmit() and f81604_set_mode() with netif_running()
   so late queue wakes cannot submit URBs or touch echo_skb during close
 - Disable TX, unregister URBs before close_candev(), cancel
   clear_reg_work, disable TX again, and enter reset mode last

 drivers/net/can/usb/f81604.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
index 14f39c582ca8..4e8f6517fc27 100644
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
 
@@ -1079,13 +1087,12 @@ static int f81604_close(struct net_device *netdev)
 {
 	struct f81604_port_priv *priv = netdev_priv(netdev);
 
-	f81604_set_reset_mode(priv);
-
-	netif_stop_queue(netdev);
-	cancel_work_sync(&priv->clear_reg_work);
+	netif_tx_disable(netdev);
+	f81604_unregister_urbs(priv);
 	close_candev(netdev);
-
-	f81604_unregister_urbs(priv);
+	cancel_work_sync(&priv->clear_reg_work);
+	netif_tx_disable(netdev);
+	f81604_set_reset_mode(priv);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

