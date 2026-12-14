Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286021;
	b=wfWdjkEeNkoAeyADSyN+wS0Hu0o8UmnKvV1410afea9LdkC5wCYqlPO1OXXML9cSox1z
	 GfqmrN2q/yoEYJoddEdM8PybDajtnpdSWyaV/PsAvnJ/EPwFv6t1hmNs0SyMSfIzfUvaX
	 VDr8X0WDaB9bWocpQEVJRmYmoKNvfC9AIAJjR34++lbzKzs3GPg4hz5ilHTAJRvkxODbI
	 MUbSKmhgoeXrlXvu2JID9xk8tfeGbtwSqQzFe9B7ZBPRaYu9ihE0o/hoV4zOQ8fEnI37G
	 3ylJ2ZtFaQVUsP3g4cFibDGqV6nrzv5sJJHO5u8clRaZVdgqYICGEPOZt9zarIA49Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286021;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7Fj2hTCYt3PguVjH94mfVf4QcTVXBumvpT8EH+CZaHI=;
	b=f2rCDkyYUN0eUTBkTsCwNmCFCeeHvJ37pQvQY5KPxNtR8veDFBwBycXHk7EvL+3Doi/k
	 deZfQzYG9h3r95QdwaT/DYBfDS1s80KZeRvduxo+XZUeWq/EjyUz+bf/4iOrKtNT6hgzd
	 zaamnGzP4jNQbKVlAQTluMPX2tanW4Zxh5Q30xgGA2k1eiyVtLSsQmijXyxnO3SgOC2LH
	 Vg4awx28S6EmQM3NM5XUktsnQfZmNZeo8hj+UTTizR9jzd15Yz/3IfBsQWssZwAWDJty9
	 hAVdBEIzwC+p1+jnhzD+46BCytZLrOUHkWpVsA2H0sHjFGPLcZ0qzClgJmsvSaXi+pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=W27hMV1O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8221606A31F;
	Mon, 14 Dec 2026 22:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8221606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=W27hMV1O
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1F57B205A77;
	Mon, 14 Dec 2026 23:06:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286015;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Fj2hTCYt3PguVjH94mfVf4QcTVXBumvpT8EH+CZaHI=;
	b=W27hMV1OuqtXKD0mb8yWxPKBqiIETo7Ow5Ingb0MA298O4uigHKKeOVsiexit+Cxewls3n
	Ja26vi6/UV5J9/guC9OdQIjUysvCPZvgY+HDb4BY4S1hel0jemSsZVO2464WZVppY9wK+S
	l5VIDWL8hXWbTtaCbs4qJntl5lFQUN5I1EGowLt8Sn2x9FdCZUbaERht3RrcuWpJm++a/R
	MXX3gob3JQHK3QhOafhDegr7ZUa6SXxzgr1Ftk6f+VeahMolobaM6d/yzybxNItBUYnRmo
	aKLmPAEuQ0seFmLVm1X8wPIbmbp4aHpxwqU//E1Com0WnPmp90CtA7RezBX4jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286015;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Fj2hTCYt3PguVjH94mfVf4QcTVXBumvpT8EH+CZaHI=;
	b=FWmc7rtgPPm3jW6dk0M/YF6jhvQ1VpLpS553ywOTl7WJjkX2y2zwRC4yZTSMDYKJshF0Ic
	ezCWAmlG/yr22AFE8LkgN/ZRFB1Ud5k+r5H+74uaviBs8gw/bnlAD85hhkFhwZyDxxgtXb
	cTb1Sg1N16uGFRf1+Hh9GOtUMTXYNXRsDHG5DlYPFU4xdTY83vyG3BZhYML1ZRHUfE5Z9R
	eEBQhGcJlF2Pm5fDvIXThlNisQ3pMQXLYGvMSXxddNTdzavYOjF4RwdDwQv+wgnXhLiDbs
	gjjajkJx7S1PO+geHoECLTD1ypX95ANI6KSQGyN9nBvyyU2ZFRdgQlvIyvctww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797286015; a=rsa-sha256;
	cv=none;
	b=MgYZ8Ex6BAP5w/Ysd7mN5wEcvs4LvyemIVrQFedV/kz43OuyV7fbTo6iRdCu/jfWkDy/AM
	NI+MPA0nKjLwMRUJ3ZgA3FCHetrwX+HiIIYEmL3P5EZVpJ1kvspiwI+VU28kwpmwTUrbZS
	+D6xxtyAhwKSMUjknZpzxYzQQ0iz4CaVVZby9ncNETyge3qzl2At9ZsO97DsPr9tcZ+qVV
	2C3BJyLbhMQK+Zzi4YlKm4DLiCOXTVAJvcBE+nEha1x2AwkDfqF2g2NtjI+B1ad3exy10Q
	pnWE4T2i5eqWCLeJTYn4l89SYa0Mzkpm0Ft0ScDBUCrIYSfA+2ifYeGsepYStw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 23:06:25 +0100
Subject: [PATCH can-next v4 4/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v4-4-df155ed6db9b@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2744; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=3xjOemM6gUWKxjZ+5qq3UBjDDSb0y7yfTXiH99561S4=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWyEj/9Lrv0Tr98p5bLa9Pcz3OZU5ukNnavWOB5CwRh
 rw5vUemdpSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAioTwM/+uebv7zyWzO2gdG
 k5S9vz49v8DyTL9S9QaTLKvwnYziRmqMDD/eezlE73v4QV8tvPdrjp3u/q+LCvxnCiq5ivek5Qr
 s4gEA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

According to the respective CAN standards, the maximum DLC length for
CAN-CC and CAN-FD frames is 0xf. The later used can_frame_set_cc_len()
assumes that this limit has been verified.

Add a new function gs_usb_host_frame_header_valid() to validate the header
of the struct gs_host_frame of the received URB.

Drop CAN frames with DLC > 0xf, print an error message and re-submit the
URB.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 37 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 7a2aaf0d0662..d25b4d1990ca 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -267,7 +267,7 @@ struct canfd_quirk {
 #define GS_HOST_FRAME_ECHO_ID_RX 0xffffffff
 
 struct gs_host_frame {
-	struct_group(header,
+	struct_group_tagged(gs_host_frame_header, header,
 		u32 echo_id;
 		__le32 can_id;
 
@@ -637,6 +637,38 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
 	return minimum_length;
 }
 
+static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
+					   const struct gs_host_frame_header *header)
+{
+	struct net_device *netdev = dev->netdev;
+	struct net_device_stats *stats = &netdev->stats;
+	bool valid = true;
+
+	if (!(header->echo_id == GS_HOST_FRAME_ECHO_ID_RX))
+		return true;
+
+	/* check for RX'ed (non-echo) CAN frames */
+
+	if (header->can_dlc > CAN_MAX_RAW_DLC) {
+		/* check for max CAN-CC and CAN-FD DLC at the same time, they are both 0xf */
+		BUILD_BUG_ON(CAN_MAX_RAW_DLC != CANFD_MAX_DLC);
+
+		stats->rx_length_errors++;
+
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "out of range DLC (can_dlc=%u, max_can_dlc=%u)\n",
+				   header->can_dlc, CAN_MAX_RAW_DLC);
+
+		valid = false;
+	}
+
+	if (!valid)
+		stats->rx_errors++;
+
+	return valid;
+}
+
 static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
@@ -693,6 +725,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (!netif_running(netdev))
 		goto resubmit_urb;
 
+	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
+		goto resubmit_urb;
+
 	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
 	if (urb->actual_length < minimum_length) {
 		stats->rx_errors++;

-- 
2.53.0

