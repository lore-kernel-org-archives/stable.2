Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130341;
	b=bBCONoU7lP1pDrrUkps0Oof8HMa4zXZWm6XuEWWsy9gbS0xXqSkWob/5dPI7MBwwd338
	 n3ZMoTOeQLQyRMe3BvuCNVdlflh/muWn1M1M6b9oEaOdlL4RVKbDOPY1gmSA6qdozgrBv
	 od+bhv/gYOF/WW/MmDU01zW5LpXXPX2RDNUC7cns6Vn4gKd9xHAP5noe3XeznRXR7WUG2
	 X1kicwqv25xC2m2O71HZQUgdCxXTtqGZPj6zSb5ZPxs4mX6KBpCP8hMlvu+7hIzLr2kCU
	 jkC0cSdFRMpwy/S58YE+u8AhAWAGzxaANuSvai3EXpAOEBdUbr/dT+AyizH+m/5laGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130341;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LY7HtZtnrCkSG5tk5tkZCKD1ZIVVDAWuqNN+WBv2Ols=;
	b=cuLY2CDw/rwFvf7S+L0+egP63avQtc+lrF935Ew07W0V3MCoT5T+59G3KT3aqy8Zxoly
	 TCtWoBpvfGC6bDizcGkWyXkzZnafVe/z8Iid+vdGx9bFP/DFkCzluGSOCxm8+l4dRHBXf
	 zaccuQ96dLdrz98zna2+1f3aIifJWQpvT4w/IaKY8COVE69l0TG3p2xXh+esD+yoPO1gL
	 CH5X5Y7iAMt18EPWT8pLskDttf3HmbUl1/bbwIyd5Mx2Iw5GZ4ZMBaJShAbGZ3yY72BEY
	 v2OYFpc2UVGUyUwtn0Xa0Zcjr4pM5s2+jEX8+ZMYBkgiqAfSuVZAg+pTjDXhUtmOkjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=VqXcte+s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B157606A325;
	Tue,  1 Dec 2026 13:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B157606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=VqXcte+s
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2277B20284F;
	Tue, 01 Dec 2026 14:05:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LY7HtZtnrCkSG5tk5tkZCKD1ZIVVDAWuqNN+WBv2Ols=;
	b=VqXcte+s1I5t30TKsmTZZLgDySQfX0uOSLO18gnEvYe4qpWrZprAMn061WUqm+HPWsqdI7
	gwHdBoCD++0X3FBjGVOLBFh2fxBlflYcRr089dH5FyNV89UwAex51Q5Eg3/XVg0Gl+w46Z
	5kivzgitfc1L+za/QM6A4rgikoeOrYKVk7oDcv5Ro7Z2KsMrBvke9jPbVx2CMzt7YsLeGW
	SPWUqya9DSnXfKCJnEcmNTsDU6pac5m4CRdeeAnSpCW5Bk75f9eMP53Mvea+KMVheeiOqU
	FDd/p0NHVAu5QKYAvF1Ewwo/7cxcNPSFCPaXlCGcMPRnLKZ8fdGLXKn6dURK9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LY7HtZtnrCkSG5tk5tkZCKD1ZIVVDAWuqNN+WBv2Ols=;
	b=S0D4PmnSEzjdgSs2WubqYnObPWPIWIcUXA8oEBhY8BL0Mwfs1lvn0O44FXw1E/yg3/j1p5
	6gDXnTueEI+O4PvDPZCtRwJV8ISi1xES1JDbM/qQUw9EDrTZ501xZ1WRL/x9lEczhggtXk
	FA2vtOQZq/ztNCY9F+ry0oQzgwrZwlkUapONjBmRoethTXNs8CvJf3Sri8di52WqvlPzL1
	2IiEeZ/8r38CIshnjBbBiTg6GciLLGvo08e7613n1KC7GSt3O+J2820wK0KmltnEZeWb4f
	RCih/hTVGw9mZAfO1iCkEpzdVKP5IUXsWeYNgTbZt6nisv++3n2ZxPrUlS8x2Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796130335; a=rsa-sha256;
	cv=none;
	b=QwB3jWDcPoRyqBueudfAfyNHEY7ZnoU32xaBLtrveWrrb93+J4Uyp0dCsDpKssunYD6dfJ
	26FTEZzoDIVPTPRtsLz2I1dVGfRt8yCSRiuJ4ArtqB26sceRiyYa7DWgZfiN9AssxXSoSW
	ZaNEORoMix34N2mKcGtHm+4BsQGxkp0woia1kSx4AlRd8vwvu+J6wrjIn5M8lpdLNE6UUU
	/BN2MU9zYK4+xCK7BwCW2UKcvjGF3qAEeYvzLM+/x+Ebuq+ucNsC0q5h0PAeum2h8+5RKJ
	eqywQpGEuTga2y4gliz6QsekfUk4vMJTO+ZKk5NH0smWYLuf/mtQWD9EdqW0Jg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH net-next 8/9] can: gs_usb: gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print re-submit info messages
Date: Tue,  1 Dec 2026 14:03:02 +0100
Message-ID: <20261201130450.2195418-9-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201130450.2195418-1-mkl@pengutronix.de>
References: <20261201130450.2195418-1-mkl@pengutronix.de>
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

If an URB is retransmitted (due to an error) before the network device can
be identified, and if this retransmission fails, netdev_info() operates
with a NULL pointer for the network device. Although this does not cause a
system crash, it does not provide any information about which device is
affected.

Replace net_ratelimit and netdev_info() with dev_info_ratelimited() to
output the affected USB device.

While there, remove the NULL pointer initialization for netdev, as it's not
longer needed.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260729102802.505168-1-mkl@pengutronix.de
Fixes: 79a6d1bfe114 ("can: gs_usb: gs_usb_receive_bulk_callback(): unanchor URL on usb_submit_urb() error")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261201-gs_usb-fixes-v13-8-f28c5cf468da@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index c48a8e97c3ab..40d867b830cf 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -633,11 +633,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
 	struct gs_can *dev;
-	struct net_device *netdev = NULL;
 	int rc;
 	struct net_device_stats *stats;
 	struct gs_host_frame *hf = urb->transfer_buffer;
 	unsigned int minimum_length, data_length;
+	struct net_device *netdev;
 	struct gs_tx_context *txc;
 	struct can_frame *cf;
 	struct canfd_frame *cfd;
@@ -797,9 +797,10 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 			if (parent->canch[rc])
 				netif_device_detach(parent->canch[rc]->netdev);
 		}
-	} else if (rc != -ESHUTDOWN && net_ratelimit()) {
-		netdev_info(netdev, "failed to re-submit IN URB: %pe\n",
-			    ERR_PTR(rc));
+	} else if (rc != -ESHUTDOWN) {
+		dev_info_ratelimited(&parent->udev->dev,
+				     "failed to re-submit IN URB: %pe\n",
+				     ERR_PTR(rc));
 	}
 }
 
-- 
2.53.0

