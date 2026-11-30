Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024257;
	b=iYJMBgLq4aFQy5wy4bhCADicqPd9/Vn1OorC/8omxavyKht298QMoWS23lGQvFo7D1QP
	 XfUGf/E5rTyQtKsR3lmd+HQ6cBxoHyE5chP7BI7jyzSLoQT7KBv+BvV7HfLg91dhwXy87
	 3M7ufItDq/DZyQ3htQHIkCeIM7TKB8GHVz0eJPJuDpm1IjVJEnKtj2HIetiknb24D+Gw2
	 LsyDWg9EtR2zc6wUkrgLl/017T70S0dSSEbm7/+NpIWMJp+W+10xe1At94z4pnReptJeS
	 0WuJVnTHwhegSfIqMKo/Li+7mZj1FfW2/XoBdnfn0RtMG7aEi+U2Jv4x0Cci1XwerXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024257;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZUSYdQtU/kqdcRvdgT7UVnx4CrNipRrcslVDjqNyEyU=;
	b=d7dApvUl09rjSZfAndvgncPBCzwGn2OfqP7nCcRkvUnRIwjrggT/fGZrcYMpaccWqQzQ
	 rtqYW9UK2+7DZIfTAvhoRcSz/T9k0ROwIeEJXMFYtvTrdsIkBhu4J9stEAnxFwEYkDomu
	 +Y1cq6L/LdNljo8wOYCiwvbKFcqrlZ4pID5diA775XSKRnQiazt8KONj2hwXQ0H0wTwjB
	 Lx3nZgCIzjCXjbpkh7PBmVKrYVuwv+kVx1TGD/e84PRkWu99A1QVDtRdZH/y8I9mqPQtA
	 zsUe/Lj1JKYBFO1379OmcuRa6Z1GD9TCgqeJg+IheWhlK4jBV3zQxAwaneEiePmrBig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Dw3ckFxK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B001A606A329;
	Mon, 30 Nov 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B001A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Dw3ckFxK
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8BCBE201783;
	Mon, 30 Nov 2026 08:37:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZUSYdQtU/kqdcRvdgT7UVnx4CrNipRrcslVDjqNyEyU=;
	b=Dw3ckFxK6DNIhSIPyNhjBp541v7U3G4CaNG7lly7jPtkV8rnvXEre0pGdyL/ziow154e8T
	9hjrc+78vGujNXT9AUVUpuUd/eXz07lioSOTjVnfajmIuTnTowWpawDb5RBnGzrWc8N2qv
	p6txsJhT3q2ItcGB7WzqwTRr/+70Sb7+6d3TfGIOoUwUafM3SLagiLonZKHzhEXPtDU2+p
	d/iIq9Qg6oLZifccHhXKpMPxdwhuqZrL5bUIizyEBOV06+zKyJNwlFV/fc2W+pbYwhDVX0
	zqavCVzRmzdqP1laMgdFsYDfPFJcLkPHlG/8W9vhwkZlUMS9KLaeyhbw/7AZMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZUSYdQtU/kqdcRvdgT7UVnx4CrNipRrcslVDjqNyEyU=;
	b=BaRDl6BvUFouoEKVGsL83WGqV761UwwiQeDDhEBfGxf03hptiI20T0Q81k30XEJsj8UnUl
	i3FmSwiqdzvE4jJ51jNxsJRCBPfQlYsRy0e4+l+wgE6B/8JH9Dp1d8JF1r7vKoCvj+bZxG
	0Bg0tCeVSLCT6BAcRxDqYypk1H7u992Vu/snZlOLNDz+l4Ctk7pLKp2Xwvr3aQKUCtbWKA
	O3TqrXndBr0nX/KNsr7bc2x4dMBDRRAzEsOdWBEZNS9aPPyuU7gM6ltjx8UuQRHrAxvysC
	j1Esq7ViJA77pHgKq2XM/XbMyOqCTiRGLNk0gzDelBU/yc+D1RZTozM6CtQsag==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024253; a=rsa-sha256;
	cv=none;
	b=eJSqaRxsG1Ew6efzb34viY5rsEYDXR0m3ydzaTZBDjkpiteZCBObcrConaGgQuEsNzcRt/
	jTXp7z4uCImrqV84Zjje6lYysY+L93pKkwktD5M5Zg8dK5QlRpiaXOXSqEPPC8kiderUGt
	fJg80hwiPEfV26Vkf/ARozHcqh9XrWgwocV4PnUTrIYM6lbUSjXcpTOMbz925EhZQ81zQd
	9qPQruFKLdTvpfnP36tFWhAxGmUVepQYxI3Bk021uR3r5W9ynwMxLqdev9RATs2DEHNVNt
	z0WNkWjbnCOC5m/+BJ3TuC3jhn0t0CR85KmGfn/wmodTOQYw1FCEv64ZFIWOqw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 08:37:13 +0100
Subject: [PATCH can-next v11 2/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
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
Message-Id: <20261130-gs_usb-fixes-v11-2-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2986; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=fTiRRLIBowAOWgou6KDE8lZat9d9KxjAu4a0F1XE+BE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmVd9U+8Tqger654s1RDPstxq4pR5d9X2HWcw3gzktl
 W3b505P7ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEgqIZGWZK/65ZkX5/9tOa
 3tyTj5fvyOtw3yuZLshdv1jjUNZ/VQWGP5yfiy0Lz7H+OlRwfu5MAemOKctn6CwUumH4LPL95LN
 7f3ACAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

If the device sends a CAN error frame and the SKB allocation fails, the CAN
state is not updated.

To avoid losing CAN state updates, analyze CAN error frames before
allocating the skb. Update gs_update_state() to work on a struct
gs_host_frame instead of a struct can_frame.

Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 965151ab50a1..0c65db9bbd30 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -495,23 +495,23 @@ static void gs_usb_timestamp_stop(struct gs_usb *parent)
 	cancel_delayed_work_sync(&parent->timestamp);
 }
 
-static void gs_update_state(struct gs_can *dev, struct can_frame *cf)
+static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf)
 {
 	struct can_device_stats *can_stats = &dev->can.can_stats;
 
-	if (cf->can_id & CAN_ERR_RESTARTED) {
+	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED)) {
 		dev->can.state = CAN_STATE_ERROR_ACTIVE;
 		can_stats->restarts++;
-	} else if (cf->can_id & CAN_ERR_BUSOFF) {
+	} else if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
 		dev->can.state = CAN_STATE_BUS_OFF;
 		can_stats->bus_off++;
-	} else if (cf->can_id & CAN_ERR_CRTL) {
-		if ((cf->data[1] & CAN_ERR_CRTL_TX_WARNING) ||
-		    (cf->data[1] & CAN_ERR_CRTL_RX_WARNING)) {
+	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL)) {
+		if ((hf->classic_can->data[1] & CAN_ERR_CRTL_TX_WARNING) ||
+		    (hf->classic_can->data[1] & CAN_ERR_CRTL_RX_WARNING)) {
 			dev->can.state = CAN_STATE_ERROR_WARNING;
 			can_stats->error_warning++;
-		} else if ((cf->data[1] & CAN_ERR_CRTL_TX_PASSIVE) ||
-			   (cf->data[1] & CAN_ERR_CRTL_RX_PASSIVE)) {
+		} else if ((hf->classic_can->data[1] & CAN_ERR_CRTL_TX_PASSIVE) ||
+			   (hf->classic_can->data[1] & CAN_ERR_CRTL_RX_PASSIVE)) {
 			dev->can.state = CAN_STATE_ERROR_PASSIVE;
 			can_stats->error_passive++;
 		} else {
@@ -685,6 +685,10 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 			memcpy(cfd->data, hf->canfd->data, data_length);
 		} else {
+			/* ERROR frames tell us information about the controller */
+			if (hf->can_id & cpu_to_le32(CAN_ERR_FLAG))
+				gs_update_state(dev, hf);
+
 			skb = alloc_can_skb(netdev, &cf);
 			if (!skb)
 				goto resubmit_urb;
@@ -693,10 +697,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 			can_frame_set_cc_len(cf, hf->can_dlc, dev->can.ctrlmode);
 
 			memcpy(cf->data, hf->classic_can->data, data_length);
-
-			/* ERROR frames tell us information about the controller */
-			if (le32_to_cpu(hf->can_id) & CAN_ERR_FLAG)
-				gs_update_state(dev, cf);
 		}
 
 		gs_usb_rx_offload(dev, skb, hf);

-- 
2.53.0

