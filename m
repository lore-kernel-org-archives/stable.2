Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025828;
	b=XL34UJwhIBFDCuuDmYuiBFm+TAcqPRrqOjLVpWPqylcm5i+FYGRAAp4CejiR03TA/N+V
	 dwOw4J2Rc1jsuMQ+Dq5SDeruWGZMFBB48GaUagvwCvlGsWPnfINb9/Q0awNlTF1Jijsfc
	 30mJ+g1TTNjoUbovhjokh4UhqFwcoCDTIhLylNf8RahCtEGWNu31bOmjaO63L4qBQje7L
	 e/howc/t+kRDYyZQ9qAXhZCBGqvIJI4f/cQxWOuhB2HWa46+CllaIs2FzbSXg1Lq4GTfk
	 1dciyWy7X7pyeo+oto+2UqiRlxbOH7rgfLUgVMnsnDjmEa7Hw1PBNgpNizC8pPfpDYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025828;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KE3yXIMhCt9wKWtYfxEd2KrwLp/M9lJ5g9bcmtSQ9dA=;
	b=e3jXiN5MCpLj52s3xiHp2UciNkeMuuo7+qTlLNxrsupKjtHqbaDo5fQLTjkKDdrjZDr1
	 b+7tkkY7e79cr9qLL3QeF29GCS59RuVqwXZYPwv4yuBevL1e3/lZTdEFsPsc4A3U7IY99
	 U4hDyo2FVw1f0iBe+/WsCZxyVFHS0xySl2BcDheBHD7/8TqJOVfAHVG7HJvFlabrsWc3W
	 yJiONpIepqnmZkD0kQcudoPlwMzCb7Nfrf1/XQs/Ufi3VrgOYs4F7iAod/sBfOLr3u3+M
	 5BPvPzfnio034njnw3zmoJ8t+7C2XxVkaDCtTv1yMGIsUScyyMd6BJD3y05yjmQp7Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MTD0j6jC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF97606A325;
	Mon, 30 Nov 2026 08:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF97606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MTD0j6jC
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 16AAA202AF0;
	Mon, 30 Nov 2026 09:03:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KE3yXIMhCt9wKWtYfxEd2KrwLp/M9lJ5g9bcmtSQ9dA=;
	b=MTD0j6jCljUz919P3hz5RbO1wrODlkcZ4ioOWtTfO+aYa6oUPpJwWIHLna5v7tbeRoqpda
	ONgT3VkOiPjO42kyKBrimeH6IajppCV3CCTHnIpT14BJkAzJQUDv3hq5LQm6lRba9m6nTn
	9TpwPS0pr4BlKSgFI4mONWZSuLdhkYmAedVlzz8fsSENXlee4RCDdYPKP9s8pINI1yu/Ui
	cDg9xp+NM0NcW+nv9H23nXw8Ge5ax0pvuISPqv8A/bwPCHGWCkr8SEiHgmC/ZwelNJjeKO
	Vr/ljde6tOsxURfjHPRpCiYJCynXXJsw6dcqOm2Y3oT/+ZE6bjOs3wYhAe05eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KE3yXIMhCt9wKWtYfxEd2KrwLp/M9lJ5g9bcmtSQ9dA=;
	b=KZvOS91cFPoK+v9k9Rb5G+z+1AoMH/2pYYhh4WgxzYJN2RYy9P070f7WUFlqHvDp9pqSN5
	ip0ODzQgRG96SImvpdWy69cqfWCPyV+kByWCh++MW3dQHCSgmxIwsb23GR1gu2MeqMGys9
	1enBk7y1oVGPx8XnhybOsSUuY+n2MezolLbR5p7XjegK5VLew534HKvpucH3eZnntHfw6E
	NSTwV2ALeDShhUVX7ABS590erwVKuqiRrj8rbb4jtfpr5ZPYmcZ7lt+BtBhhOy32CdeXVm
	qzWlAv83Rj0tPBXTNs+G/BtwcKkt5qR/sO+ZdBmVriLgbGWye7vm8vPkpRz0aA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025825; a=rsa-sha256;
	cv=none;
	b=T0u+Qa0WvpBUJzfog9WgV9S4JSdPzt4RMtm3DncrDFEnlwz0vEuPYsuIfOXb1ah1YfgqIP
	hkaYI9es8QWgkgQF9YXmqO5YkPQ2SKtqBVoEv/PFDCTh5jUdQ6vIwxN5AwKdoKQZ4RQv0H
	8gfE8JjNF5ysSzoOCiu845dexfflggZ/LeAWmv8dO7OfiuKh7ynka0dmvcFjC+K94QM0kL
	3K3gte2WQYyPcVlQ4c+4UdDxIPagIYIfKA7Z9H2Dj/ArSC8roJKxISss3ySR/6MWEoh569
	zb/Ab3UNnh93aSHpTvPxy4C3UxKNuXYa6SSMgvN8DysqsWqp2fsnRUF0vapAAw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 09:03:31 +0100
Subject: [PATCH can-next v12 2/9] can: gs_usb:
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
Message-Id: <20261130-gs_usb-fixes-v12-2-9ba1f84c179a@pengutronix.de>
References: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=3128; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=pXIB8EzGfFMMMXNmVOkkC1uPLVHCf+kICqMuxSKEUlc=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjm1b2+w//NtFLhBK/5uetiniznfXpc6cnLjmviPr9np
 nKfYHJc1lHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJvFzIyPBCe4O94fXljYd2
 tWVxvNde9knryu/Lu5rSpnDtcDtwuvYrwx/eF24MrvvbzC1ZOtj21ZZGqyS+V54o/HZVTKFIPv/
 id8wA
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

