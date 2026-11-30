Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025827;
	b=PsnCj4S/Dme+oXloH5zVf2tp94WygATRSVXXBNnOZ0OipU2aUcRnT2EYJPavUAPnuVsR
	 S9xc7Zu+TUdxDloUpo+78pnKOjI3R2ozu0LqQGwr+wt4tIVFcKX/H1rNv4jvxrbA2bEO8
	 e5YNXgGNGlrz1uzP0XQUcABknV9G3CYe5wYLb2AEzDtMnSkkG60EvDCk2mBPCnMFd2naK
	 MYhBUHFN8OFcRwZ8Sg9/QwoQENel5BDfKTKL7UdbaJjVprIYvwYMavL2buoWsjfcLyoMJ
	 7a6fxgR1eNEPWRh0wgal+XCUqStlRqM7wejZAp3nnwNtSuKmHCIABW9FRXHOY7K3xwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025827;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UOuy+4wNrRxOTZkM5Kk6zlCKQmZS8vK/I+KVPz8c/hw=;
	b=jcqM4EqGNg4anjrJb9jFDMsJaTGdKDo3z1ctwolAtKjZXmMCBB7tFoQ1KkLPi0o2oZav
	 G8ys1oHmn3WJ4o+HmWNS5IZEPHLn7UTWz3+w3HoLgx82ZhZDOldptzQ9EhPCWHObbv0Eo
	 2m/ZzbcIL5XvHOCPIl9VrsNK86pemAlY414qzsBlnxhMmp4MpxRM51qJGczhtLbWBbpsL
	 ubjs3uwZ0kTIuGe66jZ43xHb7CS9ipI2mtvO25WCuPPpRT9kyULouwx203kbWjIN9ZGF+
	 AcJywIvy1iduVjUHGzY+G1LX2qnIZ1+7iW3LYeUR2Ken68ZXM7DZfb30RrwGsy7HQxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FOjRkUxM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1799606A33E;
	Mon, 30 Nov 2026 08:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1799606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FOjRkUxM
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 457D5202B95;
	Mon, 30 Nov 2026 09:03:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UOuy+4wNrRxOTZkM5Kk6zlCKQmZS8vK/I+KVPz8c/hw=;
	b=FOjRkUxMMCjreG26UJcHNTYpk1RYsFNWyd7S5ttOYPBrExT74Z5e6xkChxrTq8Z0I+mSnF
	TnBL/Q2VT5rSIpfx4qEuUtQDBHptCLweTkJlGovFgCjPT0pKrgrbXDSkKs2fF+umMxXYqZ
	8VCJ3kQKjz6LMh0oNiem5brRuJ3eU6Vu+zkq86DbO/7clXOKYx4tVtc3oD7/RuIiVIO7BA
	Qbe61LDT/Z8Ft4huUTSdlaUSRC/rxpO3NF0D4899Aj3eeWioKDkHvcyCU2EmeSgklGbAtm
	0tqIhzQGBtwM1Z/Mtsi1Yzs7ECfzN091conKzS+zjftxhM5MetbjTRvRFX9EGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UOuy+4wNrRxOTZkM5Kk6zlCKQmZS8vK/I+KVPz8c/hw=;
	b=NqFx4nMkr4rkpvrFWJjyRmuUsCeWU6cpAcUyf0lAr3bQHa52/lJ1rme9jsmjbQERlXhfrf
	Pl+eLRieptbLj4DlB7Pt/t5J3EzGHz4kAy1DR1AZ8pQcody1mx66ByXkJemYyyfMxekeCS
	cgZlaO8hqtkd9jHgi6hOhCXc/xmwVWVS1kF0GbQX/JVWaYhq+lq8h2W2Tpds9P/xE8F9uj
	gwxnb43DlArb5ewtYq46Oy2fIqaDXqiAippLeDVsHmgP7xRChBPDNOaLZXh/l0vqGqyuou
	ER2JvhCFhJ84Zoe0DHyRgwPVRTfPPU7Iep4vbgpkcJ+LL4XHvSQWTh6D1cX1Gg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025825; a=rsa-sha256;
	cv=none;
	b=JcaYedNhj9okmpxA7oKw2UK3m/N+x55MU2QR5QGS0fJrk0glZMW0OT3vvYpuK8S19l0Fli
	/NqZCUKQoBex2AfUf8AKyW4GtCPmp5o39cbBp/vKKku+CfIiBwre3EuJ/ljbkivrWuA45t
	xf87/FmiRSHfB8yrYTVLLHokV1O8dBA78oc+7vah5AN8p9uGyLV4w+oM9/4rB6V36ZpHRK
	Kx4vE55VVY17itYx9SpQDr8o64t9KPM05ch5LXW+Y9atw4Ex/qEGU3zWCtbX3zIlRHY2eV
	X73HHXYc6H/9LQrResVaxLF73n7oFcIQzb8cZwIJ4Xsi8FKfadXDirsQ+GDNqA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 09:03:32 +0100
Subject: [PATCH can-next v12 3/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation
 fails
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
Message-Id: <20261130-gs_usb-fixes-v12-3-9ba1f84c179a@pengutronix.de>
References: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1964; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=Ib1ilVHxdzxDpU0I/WMoCPw+5EKzYWKuZCL1R7RvRpY=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjm1b0xc9rEHbllIgWNr/y6VxU4xV5MXxrcwV7Qo9y46
 sSk4ox1HaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZgIzypGhtd3Lk8+1rbcwsO+
 Zr+bldQ3VumYv627vz1/qGw4XzxyTT0jQ9/vKwVfvVyrj8Y/MJF2+fHpmWTnOq4wj1JLg2r1xs4
 7HAA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

If the allocation of an SKB fails in gs_usb_receive_bulk_callback(), the
function neither updates the statistics nor checks whether an overflow flag
is set in the host frame.

Instead of directly resubmitting the URB, first update the dropped RX
statistics then check if an overflow flag is set.

Closes: https://sashiko.dev/#/bug/linux-7b3fe6a0-4628-4d0e-aec0-69f4bf8ad5d4
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Fixes: 26949ac935e3 ("can: gs_usb: add CAN-FD support")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 996029853235..6571ee0dd90f 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -674,8 +674,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
 		if (hf->flags & GS_CAN_FLAG_FD) {
 			skb = alloc_canfd_skb(netdev, &cfd);
-			if (!skb)
-				goto resubmit_urb;
+			if (!skb) {
+				stats->rx_dropped++;
+
+				goto check_overflow;
+			}
 
 			cfd->can_id = le32_to_cpu(hf->can_id);
 			cfd->len = data_length;
@@ -691,8 +694,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 				gs_update_state(dev, hf, data_length);
 
 			skb = alloc_can_skb(netdev, &cf);
-			if (!skb)
-				goto resubmit_urb;
+			if (!skb) {
+				stats->rx_dropped++;
+
+				goto check_overflow;
+			}
 
 			cf->can_id = le32_to_cpu(hf->can_id);
 			can_frame_set_cc_len(cf, hf->can_dlc, dev->can.ctrlmode);
@@ -729,6 +735,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		netif_wake_queue(netdev);
 	}
 
+check_overflow:
 	if (hf->flags & GS_CAN_FLAG_OVERFLOW) {
 		stats->rx_over_errors++;
 		stats->rx_errors++;

-- 
2.53.0

