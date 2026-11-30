Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024256;
	b=U0ABiNxPjx5F7FuodOetsIZ3ZDKgU9JKy/x8z1WBZcYIdyJWVcdhK8Wd9iGqGnSA/LEr
	 Gd8Z9+fuTFwgnyDdAQetF6UT4q/uLnjjB3bHtILYBAD5A+kNu61IY3Q5acBX8NsILHlZr
	 cJuillsPYqr7z9CgrRTD2ngB/COw4Iwr/76F/7EI3mPptyzhGn1CwdnkHen7oVLqDuLxY
	 89cUdNuUXrowKB4exUJBDyrQR7qM9P1/pTBtl1J6vbEbu0NPo2shetaXpRR+lXQ4J/78w
	 7L/NpdL1e4Kd2Pw/u9C46CXJ5jsFxdzOR3678CrcSNkOHeeu8Zp3dMyqrgAA0GCD7zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024256;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=I6Lk0oct8oSJlyzoTLidwYl7IySEslYVv+DyQGNXnFA=;
	b=HH5jaku//yBpHLLXkcB2Ouh9+yd1pslLWL6SW7mx0YjriBO5NNRfEzUf1DBejZyxuuQv
	 rJC2QC2LbzWg2qcu8qwEeTQBDGBebvu8osWmgxezpczAzv8WP+vDRRVtphGBC6s6K1HCo
	 K54pcBq6t0/+CDjHtajwEVdekSTo6DGoMQFJ8RkqBf1wFmJT1F83yDelEqxrdG4lGp4Ut
	 zrUERhIfn864auL/LDzuYxbC0O5gCy1wNmf6i6JRDYeVIZS2L10u8P60GVXNhQZxcQX1e
	 uOKHAIbIqRjm/x41k8blWFUOdkLFluR7BDi+LEgZXPD6F9JNt8jt5lsAdjR43OB1qHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ewMdjX5f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B003A606A32A;
	Mon, 30 Nov 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B003A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ewMdjX5f
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5BB672016CA;
	Mon, 30 Nov 2026 08:37:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I6Lk0oct8oSJlyzoTLidwYl7IySEslYVv+DyQGNXnFA=;
	b=ewMdjX5fgaTVfgvf/gmEy29pGGYAub4sgPRt00ocuG4SOFP0QsebXSErFgrSkdAKBRky5J
	kzL837fdT8s+nABPAtf8BD5An2mIBHNOpPEQbukyo3pxK/FuaMOqEMMGVdlAPWufALNsjH
	N0jrDYANprXDzlorszDk2vrbPqWvfd1eTcVWSUK1N+nszLepTVf5iCV7r96Ma1KnvQGb2I
	1KpiZAcWrLMltf+PDFkiAvlJS6IHWLxieow47Nnk/98oo1HBBIYYx/cmuWXgDo/HyrStxC
	E33B9wL9GqgnFUfMj63XqmWhGa8J8w4EJdDUHb0/OpRtkSzrWgjcJ29F8RfZFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I6Lk0oct8oSJlyzoTLidwYl7IySEslYVv+DyQGNXnFA=;
	b=E3znYShr8tgOxyXNaKXtTNolHaRhaxEYqdt7Gpmf+0nfWpgI/MNOsTB1esEJv6RHMUIL0M
	fAErnjfTjkIT00qjip05e2g7S9m4l5RDleryLdgu5MenM9IJDXxYCGHRqPWtumdOBAEzAH
	QQl+dwlaf0Igb9ckHK/TXIv7NeAl3vgULD9eDL1+a6SEPmOjbYt52dKVZ9Lg/QbJL4zu3p
	KLU6Uy09Lm6WC6aaOl9W/uHlqxJOFyc6+iwT2PcWmXdbsGiXXGgDv985I4p6rf9yNd4uCk
	9xL2X1jSF/+ejJnVXcCxuOb8ZSf9SddUsg4YN/J/hgOL1RV9SCejb9iCmviXtg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024253; a=rsa-sha256;
	cv=none;
	b=X2wnbiRFU/YPzEovJdJK+9Du3OkBQw6UkatZsczrO6GyHn7qG0B2slidZnrlDEFlVVAf+a
	4/7vXoJ5K92gt7+3g9NZdhlzJKbt4AsLtAHK5pDPGOQKv/KOmGYMgtCpVzZ8OJOfB7CTMX
	FVFXE4OWwzBXWeDKpKM5z1TZQxKx57yP4KHl2vA+O2efRzrVqWkQVkzt/j+HfY2OgH3JUL
	bHZQmUwyv2fRcYz5sPqkrT8NzKrMBYAHYKDZYDePpSbCFhYnbjCZJtMGXk4/A4LXUNUPBs
	ZErQr9XRKzOp5JkY95s5wLLmAdKLAf8Cy2eEs7+ywpws3EQllo4tvHeIkYRWFw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 08:37:12 +0100
Subject: [PATCH can-next v11 1/9] can: gs_usb: gs_usb_probe(): init netdev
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
Message-Id: <20261130-gs_usb-fixes-v11-1-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=4381; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=s4Tu43nKfaLc98AWZ7lx4zoUr9QrLJH6RghLAke/MyU=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmVd9Yf6hNLXNdbczzicwyCmfcDn7T3rPcRY7d8vlso
 3cfix5f7ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBETj9mZLheKrv0h4ux+RGj
 /S8uRDavarzAnsQ2ISt71d7TUcpC6TUM/9M8Hte+OFFu03MxUdvDtnv/EvmVm6f8qbwtOLNCfMK
 6N/wA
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

