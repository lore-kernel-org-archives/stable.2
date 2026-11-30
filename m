Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025828;
	b=vx+fc9sIOp93RyHFlE3A+v5+wy60aKFP8I/8WXGU8ho+74ASlXTlCda4kGyc1e5lC2ln
	 QFJILzq8AW5/cSaTCUpzhJsw263AV8rjfgVAirtbMVbO7FlrLmWSCkJcuU9JaXNe/Se5+
	 0DVOXtQo1ZdDs1mpr1ewWVCUV0szZnbmUzXEeo4wiu7EhXEXoSZy1oa0TlOlGva7g8HDB
	 ZmgGN2Z4/J9A3bP7YYZl+7ZpXyFFveUrDgxM0HuahHinesFAChHObYM6pPNpfotDi/HTz
	 a1pUyPmAIohM31s3CES9tvD2gU6E0sZ8EBZ2Anjji7vIHtBUBlpcJudzvgD9G+mbV7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025828;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=I6Lk0oct8oSJlyzoTLidwYl7IySEslYVv+DyQGNXnFA=;
	b=Dx1LxuXmy5NuyqrGW2LPpZj64g8o92TgyySU8TAykaoNKXz8eV8MhzOLZQw+x7ZYM8GA
	 VvRTb99snWVqZKLDBNel3CzlpsVQdfzjG8PT18wycTV1n+rsuhyMnOdZI/liNf8i4t8YI
	 pa4+hFcSeQZhn9jzx5LsYYPrubET7fvqs4ImOrDZW6CwaFJ2aQ0bgGH0RBwxy9k1MXAZ8
	 BPFD3xugLtaMj84/IWKPq2f9TCv4vdt8mzxblpQbNGIB9VEDRQDb21du+21I4fbfyKlM+
	 v07t4o8vWzgf44lETqi9iSfgvM1OZOHD5IbI/JS+edPDJlSdPmDE/ClYObQSbK0sbXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HzIqfGDs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFB4606A33C;
	Mon, 30 Nov 2026 08:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFB4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HzIqfGDs
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DB157202AA3;
	Mon, 30 Nov 2026 09:03:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I6Lk0oct8oSJlyzoTLidwYl7IySEslYVv+DyQGNXnFA=;
	b=HzIqfGDs9f3zWwyaDMhDZ/YBO2sBOBMX3gYKXnghJMf0e1LABydjUfvSRKeb1bcCBYGZBR
	RPVVe2udz4MWse3zsSrgwxBB0Q4tYDoLi00mz4g/WwvixByhjWMfV3cHELpnfPvI9zfkSJ
	CCRAUBc3Gp8gFpNI2Nsljszd+VTExB23RPSwovDWNMpDpN9Kw1xbsoVtzaJPo25r/f2BtZ
	vH7KKEFmm7RgJSuKv76WPPi/WEOyR+kMyN8fu8RukV+MznwgON6NuSqO6kxm9f3l0LbMJy
	lz2JP4j1WDMRdo+nwbSNbeC6xlIWV4hCiomt6Cc1WrPVmrDWj7u1/Dc46G04hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I6Lk0oct8oSJlyzoTLidwYl7IySEslYVv+DyQGNXnFA=;
	b=NeFT9hptQ8zXtkxaDiJ5sQ2V7RTBPBNUEepqwmgdfwrxTAHWAByEmkGcK0Y8QKo1OZCO7p
	cYyLgs+9wKWtuJeMcooYzwMmKwUI9pjzlz3cEGejrzocdhfVOD6jfOPKHccEfu30kNSl5J
	0129p9i/nfl4/4mcl2izB3ZS5zu30K5SUCBfrPPL9gKfXhD/9wIAwnyukyEQSg3wASo+rT
	We00mgHNksXWDhXae1MgSflTHOcaiJzjwlLwVJcd9StfgcmkuWSuBDNfbpdmTCaCvK36QM
	od0zYi72r1qI70C686Qd9udcGfUQb5roCEJQmTlGcrsrsrBoGDjBPKpMtgksag==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025825; a=rsa-sha256;
	cv=none;
	b=BkKzepwYaHdVjgVk00q9NfPQ0O8Ox7fi3uHbM6x1sMfiCS+3F4Ym2oAmraoHyR1fEbFb6m
	zmHZN7iLruAcS8P95UU+8zxezSLxrMkwsKT1GQ1Tn6cwwv/1EBUu80/LukTd/pMe9Y/L70
	76wEiDS07L+Tb3h8VY4KRFvK7MMmz7eQMeom8VaQu7I4tyjjoSNq/UYFSLztJA294DRtjb
	UbxUK4eUQUtEzvLjP0ITmO/6BCUjt6b+AxhcBbJsPDAX54330PfnhgZT22UntSYtcwdYYj
	dxubBNI3WH06itQZpd7hpVqlUu70txTPVnxl01pJU+4+zT+itptWqIqzFik30g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 09:03:30 +0100
Subject: [PATCH can-next v12 1/9] can: gs_usb: gs_usb_probe(): init netdev
 completely before register_candev()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-gs_usb-fixes-v12-1-9ba1f84c179a@pengutronix.de>
References: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=4381; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=s4Tu43nKfaLc98AWZ7lx4zoUr9QrLJH6RghLAke/MyU=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjm1b12O3V59qdnz53+ujRHx02qqr47WeLvzfh3/5LFv
 cs6L/TVdpSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiW9cx/JVomO7y3Mij/My7
 8kn6J5Q60k2Whk3Pneq6wTjyqHlmTRXD/9g2cbUbkbvniEqczbDkKLyVfqPl1KvwKCevpx8bPvh
 P4QUA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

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
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 64 +++++++++++++++++++++++++++-----------------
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

-- 
2.53.0

