Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335608;
	b=y2lGyKsW4itxvDn0zc9irpXTfB5KBYtDS460meC+LJru2dpzTbuew0bZCfBkxqpM1IGL
	 NPLYHZADQ8Zlyzx/bDLsIqX7UaSIdQmyPShCfrd4IweKtkTlHKkAHvoFszwdu7CC+UQ2F
	 +YHaA/LG0f89BvM+SP7x2WVGlu523BThr5MInaVQtys8AivUVfaOlUmVVKFVdVySf4crQ
	 wF2GS52B+GaFwfPus/zkbUVbAGG0xnGcN2AX5ws1JINjvzOWriqgb4fC7PlFQMB3o9oKI
	 Fj9cgp13W8GTQ/Mm6YPI2c1tcEEwQSDeWfunMZ/peHUDcMQYuADmLMZJwDPMtSze7kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335608;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4LRTYvqdjYyMatI9t0ONY9hXqt+x8pzZhwdAxKRgVgg=;
	b=HlaxoxpurieqFkwLJSPiv/LNNBiTvwREBpXrdF29cC2nNC3/TIo8nBmIJLxqxpFIpFsr
	 bZN4OlzwCvc0+2f2Rj9EKakyWjp6m4iHQ1bQLAOJACDSnwzO7alxKnG+RXry4JJFOkZaZ
	 S/nc2Llb4AowlynSyMFMs9oXAUz17EQzQPnCaaLAfoNtH/0h/x6C8EDIh9LGe8cryJCyT
	 FkmP7P9g+ppomDf844P9eV4br6zj0B/7kCGjhXtwT+f0SpTZwfYjGgvou3lKJch9fkdhI
	 RhaxfPu+uOOs8iM6dj7UinxT8u+/pomUW4MjLjgjqA1ppmfL6FVnHq8aWJ9l33/A5xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RUntHqxu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE35606A680;
	Tue, 15 Dec 2026 11:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE35606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RUntHqxu
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9C11A205A7E;
	Tue, 15 Dec 2026 12:53:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4LRTYvqdjYyMatI9t0ONY9hXqt+x8pzZhwdAxKRgVgg=;
	b=RUntHqxuOraoFmK/EVz90419enejDFKwyHSvctES86bnXUH1v/zlqHDkFpJiiMRkWLp6R5
	YUrMmVA5m6uoUfqor1uudC3mXOpA7SpyR1wRdN/DtnaIRD/KdIiiZ/Yu31pqBuWWsThmuk
	udehJ8lgB9i8UPvnrRIl1hKl9quTLMmg+QxPz0uV2YevFHXvWQYJzD3lD8+BxuDEyJGUon
	Nx8lR94G8SEvdZVMq+NkTznhp0kyGnKjcIypXlmH+wsgl+SbusJcqC99RsNylXvRrRqunz
	FJ3FSY38GWPZv3h2+5nN1Eb5CJ5YhRB0BGknWFv4vIfrNA5JHUITI4YamLlIjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4LRTYvqdjYyMatI9t0ONY9hXqt+x8pzZhwdAxKRgVgg=;
	b=QbuB53ZxeDaNrTKOd7JhufwexkvxSYU+z4mAMvqCjjpPhlUrvbwzTWu2R+4wK6oWj6Id+W
	xDQlFXRYJkEL/Snpt5lXGV/SH44hQ2x/5cjhVsGVLlpbx6evgLxa8MIz3qweQilkH8qaNT
	g+rILLqNZ4fNm6xDGlV90ZdevZUa1mfZ6u5zpPBVboIrEkD7ZZSl/GTRvtjtnU/8KGsA0l
	kKQb84Jl42Y6XOryU0ry0G7Iq00pbtrgIVkmOC4aL8JYwvoWWg/66HyO6WdULVWKh4IRM3
	Vk4Sz6TJLvgwjxe3PIPZgTZBHJZc7+Mxjy5vE3nlGQyu+tfO7pH7AYkVNpwxWg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335604; a=rsa-sha256;
	cv=none;
	b=D1h+u9+aJKAQUfGuDXsMu3+ktc28ccVHfCCtXaNSmwfegFvuVGKT3vtfVlTPP1oraMiKYJ
	uljExuYuEL34vuPxvyGc+0nwEI4ZXiUADcQJ9hi6DGTySeJyDO++ILkqr3HHLsX435JEJ9
	S2HbBbM3AGzUZ+E2tUYXN0vmgJ5lAMyjeSNOs5SKKdDA+u1+LkyFGpPnr/9sVgWfPiCXP8
	n8HNsRUlEfou/H2DzYt7YPfdoKnIn2m/0KtkvD12qy4bE3GkIKRcqf31DdUQPiQ9Z3bqiw
	CtOpQY0aQpn659Ws4188j4Gjm8yXujS5SKcHYGjSGfaZ1De7TnXIA6omGVrw1A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH net-next 04/15] can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
Date: Tue, 15 Dec 2026 12:49:35 +0100
Message-ID: <20261215115321.429216-5-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215115321.429216-1-mkl@pengutronix.de>
References: <20261215115321.429216-1-mkl@pengutronix.de>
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
Link: https://patch.msgid.link/20261215-b4-gs_usb-fixes-part2-v5-4-17f566434baa@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 37 +++++++++++++++++++++++++++++++++++-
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

