Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130315;
	b=jdlEiH1frR29TmHF0ZEHD4ulrwmV8F4kEg4qYllOBhqU9z3IjngCawvlBEm7MNDD6uZJ
	 2ev9IDWFIoyuEuxttcuIIggwNSmRSMxpWqe+vP9aW3ZxasaO6zO66iiWGDpvIGPToDqbd
	 LinkwxZdpO0wviXJeUMwMmrFDdKVnCr6/FMuV/n+eq/Nz24t7ajYj4M2csPRnUuR3tT7j
	 AcvBs5O0qccuRX4VmTORpIowPdS8tEP2e/z4ahsx29NzlsYtIwQrzhNq8vZ+iGyBBhRRN
	 ppa7BY9pApaILQP+offvd2UTij3mPaMZaX3N5STpJSp09dXyw32TxcVhND78ATl1y6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130315;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FsISzsSNywwdP0RHBSXMkOCPDwW0gEfwLUhMzC3utMc=;
	b=ov2/O0Yelxx/AMgKr0H8GRE6NOIAfk15vBhO2OKPgyiIi8Jdbj3ng88XkZU/bBMrUB8S
	 jfXGJI7IV4CY46tbPbhNy7+615GrIgiT0kG0gEZVbD/CaIV0JFPCD+CaNtQvBpqRDx/uN
	 w6vj7NQVDvw1JkJMolUN8I0/aWKY2znJ7hwJrGPjA9r0tDVYp2Ybu86QHLWF6HUcYxXIN
	 HtAkV0Lw6XaAmKoRV137eoGhdq9rbefDF41A71fbQi9KFvkMl8DylldaoFUC1BmvnAbGQ
	 5oFJDSBP26b8UZlsMvH4hP1xwK3ATgKuuHgK9rjFBxZ5rdSUO0bO2rLGBOMvaAc1sZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EP0X6h3a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA671606A327;
	Tue,  1 Dec 2026 13:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA671606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EP0X6h3a
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1BD7F20200B;
	Tue, 01 Dec 2026 14:05:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130309;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FsISzsSNywwdP0RHBSXMkOCPDwW0gEfwLUhMzC3utMc=;
	b=EP0X6h3aafoXisNYKbZsAet/G/Npbiuft5bLs3NiIdOKOKtszQTZaqEzTPTELbsLVWCy8i
	9KKT0txTGFIjZLCAXnUyO5AKIc31xUOBxXH/nZLUToKeaOAHpjWgXwDySywd9CgPfzwhkU
	ZVw1pFeQPKKBPZ3xQjQl+4Ha7vl44TtKEIUJmlqmI/CxXXQholXQq3hG7xRvNj3VHO78pB
	+rO1BVlsWTCDyRhYYua+H2DHjUb/0661Ke6a7Acx3uPQTIUlYcFwu0QVpKocR9q4iv1Frh
	YOpYLpBrY79G8jaN1tJb/IqTPraYmrnp+VaUSCcC7LQeWAnjEo3Ohrh4buxEFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130309;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FsISzsSNywwdP0RHBSXMkOCPDwW0gEfwLUhMzC3utMc=;
	b=Vk28g73E0f06IZLw7uuTJn6c82pJFswrvX14lsb3pv7oEys17sGXNpyUZd6zJYDPczFOn0
	YcPJyO3z+OFLGoH77Tw+ooqRBvt9o1OeQdbEz6tCR95m9S9S/WHKyAKY/HevdGDy2g3aT9
	f+EPxM9trq0TI+XPWQDyTh6xMWoJn415rVRfYFwD1avXK10xKekcwpowJyOhFAjNdF2ORi
	QgSHEPwQd23J2NTmr2lYKqvLZWPJh46CaOFrg/TsuaL831vDYfPbK6EPypEPaj8e1FYj6x
	pDxDgDK0dobgb23WkCwbdOMzJs3tSDiHBQ8+3HxYKEACb/dGH3dZWwS8s9F9Rg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796130309; a=rsa-sha256;
	cv=none;
	b=cS/kKRpUWstR70+lWfQejYfpiiF9R0y12pCQ4VCC4C0Q7Ec6tkq0d0cz6quqlg0f3EE50l
	x6FZrTNScgfU+/EKBG8MyKNFoEi+k5i77F79KCMA/y0YgeU52g0oVNAqlG/01BBMG17T/Q
	vVgXXIALHAGPscYm4peERy4OFFRunggyfLK4eGG55KEtgfdySCDbLHVWNlH4NKEKUBFqPu
	dCr8Mqsw1Y868eqE3e3WT+b1f0tvM3QoheSGvDJgIcP2EAPZG9mKOSlTWDxonAHzX4obTf
	CPcg1IhKW6G1t7uf/gVhhxK3vPFcLiQ0IsTRT6f4uw8ShWxAFqRs7Lneeo+SwQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	stable@vger.kernel.org
Subject: [PATCH net-next 2/9] can: gs_usb: gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
Date: Tue,  1 Dec 2026 14:02:56 +0100
Message-ID: <20261201130450.2195418-3-mkl@pengutronix.de>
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

If the device sends a CAN error frame and the SKB allocation fails, the CAN
state is not updated.

To avoid losing CAN state updates, analyze CAN error frames before
allocating the skb. Update gs_update_state() to work on a struct
gs_host_frame instead of a struct can_frame. Check length of received
struct gs_host_frame::data before accessing it.

Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261201-gs_usb-fixes-v13-2-f28c5cf468da@pengutronix.de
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

