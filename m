Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796123346;
	b=U4NytwYVeg7/4JYK1WwLxbR/D2BVLAUJ+KL/0fxQ2cSi+WbPWbJ1iRVZOiVbtaVKB0qi
	 b+1wtQL7/Cp8W/3SH+cdwuHIyqCHpdVJD43nDngt7Q2TO6oBT54ikg2vwSqdf1/nYXSw9
	 uincXfMQz53ALwVENMg4RFtPsuPB9AttNPrzEROP/SLkJu1BQHVbqzCr4E44kKE+P+NaH
	 EHP1Oa+HaNfYF8mcVVKMHaD6UIWGDWFSfSCJddWi70SBNn+k6shKmdLHInMvB9D+i8oVN
	 tLJKZc5Rq2hSOQ4RT5F4w34eRD+ctJZthpQo/HB1mZ87fzAeidFiRqhIxW08Lzew1fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123346;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=r0vovlcDmF6cfx3+Q3IeGQym1IfgkVHEJXjUPtYf76A=;
	b=v/6M2YN+aXCye6LXsMGNByDjRcnTdlUIoJLBkFPqvnZl/1lpXLJShqAIhCL/R5G1eBD7
	 8scvPbl2H4zeBPCkY3D2DMsZogoMEDBrlUDsfQkJNGfYmKHqc1COz6NeVMK5Dr6nXG2h9
	 Tncog1r1JTpQpBYlp1pfQt5X/BT9CFN2OFbOlDs3ARriPkU4kvyT7tchwn+q5TLpC2loH
	 zTuPnckTVXz4f3LWW6ZFjKGRwBLhLn77qocf6kaEl8w7W7POpviSshK52Dfgn8yF6Mt0y
	 youbZbzZOjxJhRTzKzwqeXg2+YFgaGTN2XO0tjnhqcuFZON0TWy5/Y6IV/EeV9dBuig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HYjETgoM;
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12759606A31A;
	Tue,  1 Dec 2026 11:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12759606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HYjETgoM
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4078420284E;
	Tue, 01 Dec 2026 12:09:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r0vovlcDmF6cfx3+Q3IeGQym1IfgkVHEJXjUPtYf76A=;
	b=HYjETgoMX2un6oUjoRxyAlSZZYjhiqhYkQ8J6GH5YK65lEnIgUMcEX8Gs4c5336ylSkn+M
	YN0KWwj0zqVRnGMvqZSi8wtAaKwhnUX3z+5b1ArN6pH2g5lHCKIEVVNb5PxENpCL0TFV63
	KtdaVcU/M7qWcEYmnmOYu02ZNuZSYnJFgVMDm0QQCuNxvcyyIWXz95TQCNLD1xIgXKfXdN
	gRI6sSs2hVjA40Sf/5XBTLXQX91WR+P22ndQdJGp1BTiYVJkneCLr/Dpee2ZvZgOmBBSQZ
	IqXjpGbbZuTlNW0xiyoQS0SeuZcIYNhc1PiAQ6YauZaJCiJTWxhsEUlmZbr2Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r0vovlcDmF6cfx3+Q3IeGQym1IfgkVHEJXjUPtYf76A=;
	b=a4CyGTdY5LqyH/JZ4ZgWQkzByR6E7auuma3H/dO265Z3ybaqt33wSv3amDvSfSn8hQm+TU
	uIf5wb7VvSygpBW/ExGh5SpEZUg+2gWN4Pm+1XuadsUdyh6xDIixVDKC9DV00ZLeKCg/VC
	9VtSDlVS5nSAFhGzvNJQ6BWIBiWgdAEAYiMVRI3FeXyssKsK+prJ082qzxliks6YvUuJXt
	k/WJQusxKmRaxb4HXhmekF14jUb9hjT3Ndmm5UgtLuYWCKP0fcp0emVZSmANXHet7oRUNW
	NBMx2nAjksY9FYia5Dd8aNmyHDRjNcnOS6ks1C6GUIbTzCzi6CFwuOgQW4oXJg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123344; a=rsa-sha256;
	cv=none;
	b=Y7pnni+l0X2sJr4NBY0QssTsaNDTn4PHQs6WB+VrMAllCfC2o1mdyUvtQmL8qotm2Tq4uY
	vbse9NngHPB9bVDNGP0MEDv2HER7FrkXRqqj7EQp5lM9/CYy5LFwx+zV2lftSBY9qiMbpO
	9+VaR5rmh031JibbxSWqhfT0XC7/IPNQmOr9OO7oXEh/fJeAZmvspaZFDu3TZoDqhov8Cm
	UpJDIe3Cd+27c28gdK7nM/qeW+bcV+0zPMSbNyVYYGX5v2wGR7Yhkkvi4E1ajz+63zKPJX
	u3642c6oR1LdEqvytah8PL6/3mzNytBv+i4IlZ1Jz5ETf37/4DsHno4EFHqcxQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 01 Dec 2026 12:08:46 +0100
Subject: [PATCH can-next v13 1/9] can: gs_usb: gs_usb_probe(): init netdev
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
Message-Id: <20261201-gs_usb-fixes-v13-1-f28c5cf468da@pengutronix.de>
References: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
In-Reply-To: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=5140; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=ERntbj9xmP9nDml3ccLD21gIReuS9Me9ZysKacj1Nkw=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmW3XkV2sH3+XMbyExJRk3V+TfEWP72HptLUPT2VDJj
 oqFEy2rOkpZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjARmwiGv3JFDcvuHOtoW8gy
 pdHjvffWRJZtLWzKoadEvPKtxGtazjIy7HLOqrm9fA7fxDYfif6AHbGda5ovl169//jCL74Dhx5
 ksAMA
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

However, there is still a small time window. Between the registration of
the first and the second channel, the first channel is already visible to
the user space and can be activated. If the device sends a CAN frame for an
unregistered channel, the check by `!netif_device_present()` triggers,
and the URB is not re-submitted and is therefore lost.

Instead of returning early, re-submit the URB. This should be no problem
during shutdown, since during usb_kill_anchored_urbs() an usb_submit_urb()
will fail.

Closes: https://sashiko.dev/#/bug/linux-be54de7d-0b75-408c-b3ee-dd90c9756857
Closes: https://sashiko.dev/#/bug/linux-71076d59-0843-4749-a5ab-fdd98a08582f
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 66 +++++++++++++++++++++++++++-----------------
 1 file changed, 41 insertions(+), 25 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 15f28833f2de..dae4e07e8519 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -652,7 +652,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	stats = &netdev->stats;
 
 	if (!netif_device_present(netdev))
-		return;
+		goto resubmit_urb;
 
 	if (!netif_running(netdev))
 		goto resubmit_urb;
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

