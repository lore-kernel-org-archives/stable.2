Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123346;
	b=zOfQe6WoSBuXs0owu2Uast3rsrmGHYtp2GtloP36q9KizxxV+tX9k7/vEJHl+I36oHlE
	 wZC2uO6uE5cfRtcD6nu+4tEAv50MOPHeTHdH+eJTHuLMlq88mQKu1Q3P9gkMtZ/VJ/vPC
	 TLiyn3nSF7J8m73WQqibuE4jzq2GkJLpaGSbGbGus8xrQjX7FFzNAKV/xHej2kcX/sRGq
	 2sP7bhqO2PgfPFNIblpixxE1H2BWmK+pmHNIu84RE8UjnuAO6ST5Obkce4T0h6RhcIHE9
	 EfTTAYBfvXM28nx37vQQIkI74myyQW73Ji3tWfnHTxXe6lLXPiD3ibtBxvplmXh7SEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123346;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mrj+jI6FI5FUwh3zdllY+lcO0t5ab640gUxIV1JgRyY=;
	b=LS8/kcpLxY3fLRmI+gQHo2GoMIxfZ27KG/H/FvnI4XKCuly4ot3xflU5RXOonktdVkDa
	 ImdW+JMI/nNB40FiRHTFklQcGmWzhAk/j6NpJ3QRXCqvIueqvvLYTchRgn4NaYTFPwv+B
	 sp60pCMnaA66BkhPJhjMEfoSwMMlodKbQezkArbCNWr9taJig3Z5F00jXJfatYHtBox/3
	 GdHRLpmdEjIH2b3S1OUWibyeUPSYVTQH6Er7JVXTyu7gYfovSFSjLpoRbMOSBnkKeOCfy
	 4oqadZeI9icIjSJuxL+MaaRsJpnGizFtzn5FtJWVPwqpp3R0ffI12bBSPK8yq8m2X4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HBbjuhlR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BDA606A325;
	Tue,  1 Dec 2026 11:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BDA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HBbjuhlR
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 721FD20284F;
	Tue, 01 Dec 2026 12:09:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mrj+jI6FI5FUwh3zdllY+lcO0t5ab640gUxIV1JgRyY=;
	b=HBbjuhlR2/GA/v6fcMDvNJgx4bg+EYKhTnMBxqPzWEL4GuHZQosm2OWj+KiY2jA5oB9g79
	oFNfq6jro9QFM8prLvw+VrFpfGcOsvisdPIE29+1DCOWKGfwZWoyqramnCd2Q7DcrJmFzL
	bKBLsXGBT2B3MhFd4K1AWOfJEun423qeRvPelu05Zs1Zj1OWEApIVkZSpNF3vEAK+OYWmJ
	kEEIqrGBJhgsATbLeS9GIGM44p/2SqTHLCkOgwSaqrd7dOk39J6FUFIlEpXswOcLVWltZY
	+N0xja2Bts0hcG1xo4Amkd9RYJnHkZbmDGDUdPqEZgbZbPpI1IfcwkH26ujKUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mrj+jI6FI5FUwh3zdllY+lcO0t5ab640gUxIV1JgRyY=;
	b=fMZGFd+luKs1QJcabqbfLL6iKHdzevCqiM/iCwDnbhANQIOpYkFIE0R9Ie59Er2nR7JGcG
	Wdb5sPscG2jzywciY1JMkvZaPL7IcNUI2bd+uyq9UlvCeGTjrDlX5xDdUQzOfK63EW758G
	Knh0fjlW8zO/ZeKXQmZiDYW5DelC4mE0eub8Nge9nWvBrr8uRbdPW0cDM016lPQj8du5n8
	Y0HNv5NwzKwTV15MoN/5hPswXSE5OIJH1id93nu71wuMJkmaCJqaAqbB/DZL20/hbvwahh
	n9XU39TxmUUaOocRnfm+9oW280C5mJw9dq7/hwWAC/b5GDzvSa+STNmt+PAQww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123344; a=rsa-sha256;
	cv=none;
	b=KPeA0zKcx/m9xwkmeZT5Uw8YyKFJiHpAtWiMSsA5V2QawwRjF8VP86pCsi7jGkMe5M6Bpl
	HdA++aBbIkY4bM5NwWxTGXofyKtMWd0aSMRzzh5gwwnmjlL1IcBeNJo3XyrARvBLLDDnOl
	oVsdWkDFXbwvuCraHwb/ml6JvTOThxm8plZhjZ72W/0CX4GBkvXB/R25NQL5ZUzQzJyKyd
	oJzxdC2BJXfDUwpcv4orL7wma6ABE1Fpgkh/W4Nc/JVNdHxILaI8YFoLcWIeK+Ng7hRUXJ
	2hjRNLG3cSr7hlxsCCFXa5EXvVzzkAS1yVPAA2iB+yOv3191aRaAuqIdL9Gozw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 01 Dec 2026 12:08:47 +0100
Subject: [PATCH can-next v13 2/9] can: gs_usb:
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
Message-Id: <20261201-gs_usb-fixes-v13-2-f28c5cf468da@pengutronix.de>
References: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
In-Reply-To: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=3128; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=+hEoP5Ch7Bj/sMAMB5qYqIDYa5ZLuOSGhKDsYiILyfM=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmW3U0yuIJz2MJda9FCx86ynhuf+VxP8woqGv9i2VH7
 h7gXOj9r6OUhUGMi0FWTJFl6Y8TigKBDqW9LxMmwcxhZQIZwsDFKQATOazB8M9+mcdlh08ZE1ZK
 qhg6OoW7zWr5l/z46LPUz4kKHPu/F51lZDg6PUPw69TphTxfO5LvSm3e3X1+GaN2ocTxIGef2y3
 +pxgA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

If the device sends a CAN error frame and the SKB allocation fails, the CAN
state is not updated.

To avoid losing CAN state updates, analyze CAN error frames before
allocating the skb. Update gs_update_state() to work on a struct
gs_host_frame instead of a struct can_frame. Check length of received
struct gs_host_frame::data before accessing it.

Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index dae4e07e8519..e2e425e5512b 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -495,23 +495,24 @@ static void gs_usb_timestamp_stop(struct gs_usb *parent)
 	cancel_delayed_work_sync(&parent->timestamp);
 }
 
-static void gs_update_state(struct gs_can *dev, struct can_frame *cf)
+static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
+			    unsigned int data_length)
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
+	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL) && data_length > 1) {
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
@@ -685,6 +686,10 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 			memcpy(cfd->data, hf->canfd->data, data_length);
 		} else {
+			/* ERROR frames tell us information about the controller */
+			if (hf->can_id & cpu_to_le32(CAN_ERR_FLAG))
+				gs_update_state(dev, hf, data_length);
+
 			skb = alloc_can_skb(netdev, &cf);
 			if (!skb)
 				goto resubmit_urb;
@@ -693,10 +698,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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

