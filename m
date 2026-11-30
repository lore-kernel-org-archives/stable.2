Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796030408;
	b=h0RtvqbSaQjv6ihsYStQpk9HOLYm6m4H+crLsKE+38MkUK5v5//Yl5HI62jjHRPQVBN9
	 LEmPOj0Zf1wcVJ05g9msgLVLZQZEVK2x9y3peFRE/nl8v8JSLaEjRxuGtU0lDU6Kjv2g1
	 WRpaCLuO1bXUgeB+iIJLaJRxIFxjVexeob51S5kBV7aJvD+IG4nTR2nXhEQXkoRI/sCZk
	 DX/H7pOe8to3U0keTcPcN1F9mYpnSK5J/8KXCDdNGdKhNEEWPUXqU/5hHZQzHG5gLmNhx
	 10TDPd2svpDYZAN35Q2SSMQdSehEeRoejA2Q8r8mF/shEm3VgL7TyDXNxJ50qChX3OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030408;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5G1Nr+lKqXgxrkfecEy4HK7f1y1olIwkWhsz9Uqi8o4=;
	b=4IqT0PMdhAZvqFPJ01Mq/O52ZJcmqf7tTgwPNSzfm1RcwKso+03BOLCMlz38FhTQnuCO
	 TrRhvXU76InIqaiN/DT/AiLXhKJ9UkIaoVZC5HHIoTgkHKVEKTWtviKG/44pSq2a7Nq9y
	 fw/r9GGq5IJcgmC+U0TtWM3RoJ7KqQcVXGPu01wRpjq+zLgByMvcMLITS7w45hSvnLzwi
	 6WSvpyZYZNeHEsNUw/Da6dP2V0CHYR4AQyygGv3acs2DD4V8X1QM/hOK1oETMEsAHoF7/
	 7h0CRdAHEMqN9d9hQv8CMc0ZHJEJzfI3UUKeKBa8jFsqXPGEQh8et2XK6L5Unot373g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="Cj6NAAj/";
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A909606A330;
	Mon, 30 Nov 2026 09:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A909606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Cj6NAAj/
Received: from pengutronix.de (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 86C3D205AE6;
	Mon, 30 Nov 2026 10:20:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5G1Nr+lKqXgxrkfecEy4HK7f1y1olIwkWhsz9Uqi8o4=;
	b=Cj6NAAj/ieSPTBSM4DRcwI3fG23Q8nW05hcfI6dZTfgPv8i4ryx1axSKbUz9sqrqIZ08EC
	8miQ+TZlDB78H5i3lpA0tjqzqiFdBKTfJanmnPsYKUC7S7D7JfmsGIOKAoeJXc+pUJOKie
	eKqa4OvJjqw+mO4M9gkPAUyQWC3RLePVZEVzp3nHmkx6j4kyFTvB1tVJleDADdJJWwdHm7
	Ma/KBuR5J1qZju90rPQgm10IJycCozLj3XtCEOK9jabHoGm3QjUf2TNXg9WAt/1TYOLQzy
	2k7TipNFWgRtY2wuLj8JYlyKvxTPcgtxcu9B4mp28CUg6GN3F6PjbIkHrJrc2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5G1Nr+lKqXgxrkfecEy4HK7f1y1olIwkWhsz9Uqi8o4=;
	b=PYTAu7IazgjraMsuwWmNYTs1ujUojDRjWBvgyiq4I7ozcqVSXUigxI1U7PUzPGHyIR/qgY
	LmDVKvRQcS9j9ZrJKwf0b+L4Rb5wLM0zBA1jx59CEMXAzVvUkDnsKg6msg0sYUseoTC0L/
	N4WEFE8l70P5SWd9Pbo0omCNogDsraABz+Q5Mj6Tc52CXmFwKHHTWtY3kp4YibhwERzcf0
	oHexWcOVWoK9JTKqNALziFGnhL8CoMqVHmpKC1sTQ5PSoGuUmcvZxlhS7QQjTLtt8EMYa3
	ccDg1YMlslsVuinuoHUpGOCFCxwsAZDwa9epS6ZwJWhu/paBoYGz+sGjBM96EQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796030405; a=rsa-sha256;
	cv=none;
	b=gNVcmXDz37ZRywWVpY2BNEOKR1GNFEUK4V5tQ/ZPYXP5aZKWQ+TGKHSedA2L+Apa7xeYDI
	qofopTlk+1ZyJCBBr0ZQypbVD78JvwxFLSQEnIcrQ6b22Yb4OMzr3pfHwKgyMzeGTiUUSD
	fCrVyTACwZTrI0wKhjEHCQ/X74f0yCUbZZthVwHqC5Mlc9zdqiwyTIOE30EvkhhpSwifNp
	l4Bsiq4VLJu4hxYUG+wHGPJbboiazmC+g4K7LwjiF1YZxlG0kLFyWiZE/FM0dt8qmmrPGW
	MNVZwIEaeFXwpChDNl8P1Imak9xzfi257vD9RVCwSNQm8U/6KKn3KlNfCqPGMg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	stable@vger.kernel.org
Subject: [PATCH net-next 2/9] can: gs_usb: gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
Date: Mon, 30 Nov 2026 10:15:28 +0100
Message-ID: <20261130092003.1946901-3-mkl@pengutronix.de>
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

If the device sends a CAN error frame and the SKB allocation fails, the CAN
state is not updated.

To avoid losing CAN state updates, analyze CAN error frames before
allocating the skb. Update gs_update_state() to work on a struct
gs_host_frame instead of a struct can_frame. Check length of received
struct gs_host_frame::data before accessing it.

Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130-gs_usb-fixes-v12-2-9ba1f84c179a@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 965151ab50a1..996029853235 100644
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

