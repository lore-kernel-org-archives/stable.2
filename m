Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123349;
	b=w+biUxamKq1HD8uD/7yQy9dBi5BihfNwAKmx94BtnVhhMpjut0ugNXSf7mJ3tgQxZ6KW
	 kzyIwm9liHIYLgzJ7IQHRHqHvVDUH+Vb2OqP3D9cbfir8lwtt/WyJU1zKyMJjpp1+WMg3
	 hcLvo4qoSkukRnGT3CeDKApZP4PjQulOIdGBU9uU8KH3ajtatjPxPIaPCXi7fpN26dVbX
	 0iTnpMAWv2xQesVGJk03jWG7pAyavAdt7qtvNpfGS0WA6R+STvwdoguFTB/c/ArBf/5lR
	 qd+m4RTMm+EhQ/df0vLm7gU1EVeqUePSPwpENxlqS06uNT3D4obLmcQKiLa6AmWy+MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123349;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ppf7J3y/LNN8AOvP5ogjzewUBydLaMdVEc4FbhAI0Wc=;
	b=14DzYhTThPms5T8H0rMLe/U1hRFjlWzU3FIWIwUO4uXDGMWKxshJAuaArrKhSBmmNeaI
	 VZtFmJ4qSThCxPHzA/LOoGbZEBf0n0phrvAlAwdQcySR7btJxt1lUMU/3nt2AWT3YvZy3
	 nK2PPh3LwIaCYamJh/PweQnp0P8U6AejLYB2ztgmEizEbNs7rw3w4zRRK8sWFbwaRRZxl
	 iq7yeTefSfdd76mout1h0MFYpuZfAD5pcvKBxT/KKUOhlIt08blVyC00l8fvn0fBaueBH
	 rsPqHYhdy8hvh3O3OvduLwtgPv7peHwxlpiFcAqUZmaByZrtfqx1953k56Np5dD8b2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=diQS5J3y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98440606A336;
	Tue,  1 Dec 2026 11:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98440606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=diQS5J3y
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A6E3B202860;
	Tue, 01 Dec 2026 12:09:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ppf7J3y/LNN8AOvP5ogjzewUBydLaMdVEc4FbhAI0Wc=;
	b=diQS5J3y4lztEuTOI75onJw5zaS/nrg5EEYwwBBO/xjLP+KPZGyhnJlJXuVzX/VocvvkZ6
	hEGuy5tJSFucxgQ41EvzdZDdXBxJjwYGbEVGeHt0I2Jc53lR5pXnsww6GcWMGXSl12aORN
	C/L+6SLp4a9quPAj2YXEju1iKSJu4xMgFecY4CP1VTfHsTiVTs/+tWH3uoGfA3eLYlHOgC
	SOrZhC31fYGfbwluYc+0DpCIEojzbTjHLmdLvzeXjsmueXXy90QWs/6CozK0p5cXUtltdI
	KlEzVOj0vK6wqFSSL2iYNXLX0cPrBueNNUk7D/9zypXhaCofibwmgZBVMczdcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ppf7J3y/LNN8AOvP5ogjzewUBydLaMdVEc4FbhAI0Wc=;
	b=MF57gtgRwnDKlG/Ez/akJmPSPjckpacwAWhoQ2OuMXn7GnnSegOHLKv6BwubTxPHPzaFab
	cOY9ExGLekoxTSSQgUlFZYaCl5waLvKgRWrMs79ZeWAeWjWDKQe8nrJ7jhmHtg3Cck6UZk
	0wAUZzXDJi1zSayTYdqcPisgdZAmQagkxBk3gQdDWeMPw3oouuMAe+sgfFLc3C3UWSGFUG
	ixeJEM+NjxiNb+P8sXoJaPFiVBgFkb0odXaWopB+x7g2CkxA/2z1PL7Sq4PdGRHw2wI7BU
	GQWktIXVAx1P+WhHmLiTlk7Gx7vrIkkXlhEA9O01hMYNRC8QhxeELEBHZ97HgQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123345; a=rsa-sha256;
	cv=none;
	b=QMacOX/SzWO5HKCjLVStg0ah0g4i6MhzHuGKBYWBWV5K+w2vbeCQ2/T5nUlYT/RD97a6HT
	AprBmP9X2DtUEM4AQZSEhdKfoctntKZmzffQKClRyZj4UkkVchFcxHGIHEpMLWtJOgFt6Y
	OYN8Sa086Q5l+dHmfqZs/qm+yXGt94TeydEB0Ya37NBzf/q4fSFJ/tyHUP5I1UshZdqYky
	/37VtGDhlOPGtscBjERx3X4OrGRR45AryShwVOzOhkSn/oXzoLKkeFrnvVnKDbTo+B+PW3
	nKo6b2PIhn1hXIrP/vT7r3ib2O1RtnNstj3051BV84TAnvBgtrqoGNMmdbCT6w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 01 Dec 2026 12:08:53 +0100
Subject: [PATCH can-next v13 8/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print
 re-submit info messages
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
Message-Id: <20261201-gs_usb-fixes-v13-8-f28c5cf468da@pengutronix.de>
References: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
In-Reply-To: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2071; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=IsA8wEt2uVjL4atb4UGCN4vJQUJuUlSF4W8mvF1rR1w=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmW3Xm6qlu5bYPt5ZsUbfZIronsk1I3X/JGcbwL+fC5
 yxsbv2d1lHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJaLcyMkw8UfD0kuY8415d
 EWXBboNVZ1S9ZGqadoh+nfw1SnzT3QyG/x7vjhnWPJ84OciGs3zN8hU31Zm1bPT8E99OebE+Zl+
 VHC8A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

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

