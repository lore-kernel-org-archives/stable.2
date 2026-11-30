Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030408;
	b=nSyYYWiE4oiXPI5wlZj3jpnd2cGypo4r0CdjF3Wq4mQDd/LcTkL4nUQO1T4CtBEHIDST
	 WFfnvDfISaDHGYVCmSJ5q5fVxdy+Fyo2mZvDLPF+/naRjCl7vtnU1DkRDBDPSfxh8t2SH
	 cO1t9fAPxAE10tKEzNHRNPYXr9iVQw/ipUHBI9O8VAwVtjIvglD3ciGSVDe8K2UyNPz1V
	 22ZExT76EWsfm95vvdyZRrGHKEPtE8QPafx3IlBJI534mjJIn61CF0wOBAeEG2iy6Lk97
	 Hg9WOO7wy77Pn7UYWf0nYrek5AZieFGG4YIF5NIowJezw7uKMU3h30MjGiaANKhtsAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030408;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=daPxiUTOt0YhYFYVOXT3s+4Bf0zVlOU1/RnHTnnLTUY=;
	b=flzEdtAcEoZSx5QMz421OTkYU0TeVDjyL0nBZoTD8t1BvrCzvS9h4YLLUWAb4VGPBqLo
	 aEGvi+zlDX2ImgrHZ3sMTN7cvNAMCJujZOG5VsFZobAK079gfYou8Dkgzp0VLXT4yPv8M
	 04KaFDxM5jFwTgUlXEtqBm17DzmC6hDynX1xxPKFZEoPkzh/VPtAVUrnnrycwsbKmq2Z1
	 MsjrfUi5MsirP7iprurfMr6HtBSJEfsq3/Q94YaNPbExSF889o9f4VYeRSxPeBbQcLAYp
	 nps9SvY0qK+CkXfuDQU2nYoqzA8f8yd4xCtiR+5u5+WaOwDPQ7tnoVkV8ZlaIXfTqhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Oyf6TW2s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A79C606A32E;
	Mon, 30 Nov 2026 09:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A79C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Oyf6TW2s
Received: from pengutronix.de (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 59C97205AD8;
	Mon, 30 Nov 2026 10:20:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=daPxiUTOt0YhYFYVOXT3s+4Bf0zVlOU1/RnHTnnLTUY=;
	b=Oyf6TW2s2QxICwicU8Qgj4T1MJnnn9jMh6DdwxyZfzL8ATZFS1YAXu5Ns09PiRC/8XRuEe
	eoQRsaU8k36N8HmtBlwv+baleo5+XrbAIGtgrs4qmUlXHFQgy95qbHXxgW06tkCMqLzq77
	Kijt7r/mH7U5ZjRqnRrLjnYyGSYrLSx3uZnNxqJ+cKOMQZrAlKp9Y/CwiD4gPZPrhKJdvr
	s92KAeR03yRBYPiJ9NlXrVIXU0XwNJVP5rjMtmQbbkTNZ8mI2KrUi1cSS0RfatMAXJz+ZB
	pZPugDh/VHplb19dsU7AJN4m0RHmGvOceHnTc1z1oxGr0z0QCHS8/aIXB3o/dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=daPxiUTOt0YhYFYVOXT3s+4Bf0zVlOU1/RnHTnnLTUY=;
	b=OUtHXP7UlrAdjnchHFtTi19PEIe0k/9PCZs4Az8sChcQI3HxiEaM4GP6Fs7vFxFlgJv73L
	YVS2PuI8f1NCXyiCKNXq6LNnpURiwvsOmEvmhUX2q3COiGF0Q7AGkd+lYWsZ6xpdKdYdGP
	NaZNVUC1lCUcBmH7AyfXW7mjhGQ1srbMPwT1BxwdRxLDZuFH8Gn3zPVmUoO166xtUXUiC/
	7DjfUr/fc/Y0IoqMBgqC/Tkekpibo+UVYQc9O+1Rh6fuQivEloVRn4Btzle/LQSJBMISTF
	fQFYVwHygNTOCXKs81p4mlsp6nm7bl26XGMq8ZiwHNu43q04wSzXieei3D1h7w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796030405; a=rsa-sha256;
	cv=none;
	b=QwAiPpQJVJHnzV3DGaTvKMvDFpBDfGBf3SqJCmKu45RT1Ce7DBwiTUPydHuXb2lUALFnYL
	WVmI0NzDrNpQN36c+pH6Xvg0fAhmsIwSP405Q572K4iW65B8euhh0zLamAz2Hx3kv45Vrf
	FBk+ClTDixZaOCWAL8VpK0RvrGkXIBpN8IZWdOTWgMsELjxIFYlnpk2LXiT3bayxT+7TxI
	063Q2ZN5CdPehvPqRIXqUJkmf0SScPJyFL3bHGcUbEKRkupFP80obLHqEvDAZNs3x37Vy3
	o43N6tycdsqyONOTz0hn/Sw1xyfIMDQMniTa4lhI+waiNiEhT5F1pNSsveQwcQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	stable@vger.kernel.org
Subject: [PATCH net-next 1/9] can: gs_usb: gs_usb_probe(): init netdev completely before register_candev()
Date: Mon, 30 Nov 2026 10:15:27 +0100
Message-ID: <20261130092003.1946901-2-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130092003.1946901-1-mkl@pengutronix.de>
References: <20261130092003.1946901-1-mkl@pengutronix.de>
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

In gs_usb_probe(), gs_make_candev() is called to allocate and set up the
CAN channel, as well as to call register_candev(). However, gs_usb_probe()
defers the assignment of dev->parent and parent->hf_size_rx until after
gs_make_candev() returns. This opens a race window for the user space to
bring up the CAN interface, while it's not completely setup.

To close the race window, initialize all CAN interfaces in a first loop and
then register them in a second loop: Don't call register_candev() from
gs_make_candev() but explicitly from gs_usb_probe(). Adjust
gs_destroy_candev() likewise, move unregister_candev() to
gs_usb_disconnect() and the error paths in gs_usb_probe(), to keep it
inverse to symmetric to gs_make_candev().

While moving the error message, use "%u" instead of "%d" to print the
channel number, which is an unsigned int.

Closes: https://sashiko.dev/#/bug/linux-be54de7d-0b75-408c-b3ee-dd90c9756857
Closes: https://sashiko.dev/#/bug/linux-71076d59-0843-4749-a5ab-fdd98a08582f
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130-gs_usb-fixes-v12-1-9ba1f84c179a@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 64 ++++++++++++++++++++++--------------
 1 file changed, 40 insertions(+), 24 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 15f28833f2de..965151ab50a1 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1490,18 +1490,8 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	can_rx_offload_add_manual(netdev, &dev->offload, GS_NAPI_WEIGHT);
 	SET_NETDEV_DEV(netdev, &intf->dev);
 
-	rc = register_candev(dev->netdev);
-	if (rc) {
-		dev_err(&intf->dev,
-			"Couldn't register candev for channel %d (%pe)\n",
-			channel, ERR_PTR(rc));
-		goto out_can_rx_offload_del;
-	}
-
 	return dev;
 
-out_can_rx_offload_del:
-	can_rx_offload_del(&dev->offload);
 out_free_candev:
 	free_candev(dev->netdev);
 	return ERR_PTR(rc);
@@ -1509,7 +1499,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 
 static void gs_destroy_candev(struct gs_can *dev)
 {
-	unregister_candev(dev->netdev);
 	can_rx_offload_del(&dev->offload);
 	free_candev(dev->netdev);
 }
@@ -1587,21 +1576,16 @@ static int gs_usb_probe(struct usb_interface *intf,
 
 	for (i = 0; i < icount; i++) {
 		unsigned int hf_size_rx = 0;
+		struct gs_can *dev;
 
-		parent->canch[i] = gs_make_candev(i, intf, &dconf);
-		if (IS_ERR_OR_NULL(parent->canch[i])) {
+		dev = gs_make_candev(i, intf, &dconf);
+		if (IS_ERR_OR_NULL(dev)) {
 			/* save error code to return later */
-			rc = PTR_ERR(parent->canch[i]);
+			rc = PTR_ERR(dev);
 
-			/* on failure destroy previously created candevs */
-			icount = i;
-			for (i = 0; i < icount; i++)
-				gs_destroy_candev(parent->canch[i]);
-
-			usb_kill_anchored_urbs(&parent->rx_submitted);
-			kfree(parent);
-			return rc;
+			goto out_gs_destroy_candev;
 		}
+		parent->canch[i] = dev;
 		parent->canch[i]->parent = parent;
 
 		/* set RX packet size based on FD and if hardware
@@ -1621,7 +1605,37 @@ static int gs_usb_probe(struct usb_interface *intf,
 		parent->hf_size_rx = max(parent->hf_size_rx, hf_size_rx);
 	}
 
+	for (i = 0; i < icount; i++) {
+		struct gs_can *dev = parent->canch[i];
+
+		rc = register_candev(dev->netdev);
+		if (rc) {
+			const unsigned int cur = i;
+
+			dev_err(&intf->dev,
+				"Couldn't register candev for channel %u (%pe)\n",
+				i, ERR_PTR(rc));
+
+			for (i = 0; i < cur; i++)
+				unregister_candev(parent->canch[i]->netdev);
+
+			goto out_gs_destroy_candev;
+		}
+	}
+
 	return 0;
+
+out_gs_destroy_candev:
+	for (i = 0; i < parent->channel_cnt; i++) {
+		if (!parent->canch[i])
+			continue;
+
+		gs_destroy_candev(parent->canch[i]);
+	}
+
+	kfree(parent);
+
+	return rc;
 }
 
 static void gs_usb_disconnect(struct usb_interface *intf)
@@ -1637,8 +1651,10 @@ static void gs_usb_disconnect(struct usb_interface *intf)
 	}
 
 	for (i = 0; i < parent->channel_cnt; i++)
-		if (parent->canch[i])
-			gs_destroy_candev(parent->canch[i]);
+		unregister_candev(parent->canch[i]->netdev);
+
+	for (i = 0; i < parent->channel_cnt; i++)
+		gs_destroy_candev(parent->canch[i]);
 
 	kfree(parent);
 }

base-commit: 81159a672c331993566a12ad8e07532b38355cba
-- 
2.53.0

