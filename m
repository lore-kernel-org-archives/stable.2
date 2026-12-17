Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516067;
	b=B3MChrLj+RY0sQxyEilTGK7z9TWH52H3WgMZCl6iDa4D4mnETfoJuuwcCzS0psO3wFqv
	 k3GE6RISgBoG6RctbLj8KFLRDku2O/nJJgz9tWdTsnTN5Tl/bCBaBfM0l8rP5AOfseBbg
	 GskJei6RGIjPAfWJzxkc6NN6sibCNzlOgtbIzCmqNsH6RNBHUW8BGgkOUlgHbMXhk+LkQ
	 O1rMThaVgUwRk+dUx8ewK6ZL6P8vq8idPUScoQa/oOeOcUuC+8K/Pni+qSDDa88AwMIPM
	 HAQ3r5S4ApYTOaEyw4tjZb4/yXxVAkIY7KBtsv2e1cs/FWl7Nwfnb5UIgtOsZPEP0Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516067;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wlD6cyEg3GvRJKqDxAU6LlQiWd00WDFvygOwhot46lI=;
	b=Xh/V8EJeB82h4Aq6c/iH7ycOVfWg13oXsUg8ImezN4HlbzJGqcRsnqUvAi0O4joei+oR
	 KigLWWzmXXaLah4e/jTsKYohXnYdKQCaLnIL91RjSdieOl4RL9CB7tcW6S/7p45ykM3oa
	 v/GQoBaNE6zKfJxTPCGUP5RFbpw51aYZFd9TXSzQDQoveQzlWqUBHirAADXQDwvIEHwgy
	 TmPlewvvVKcZOTSDJ5zKeyiqyFHN/81wU6OmFGzpiY3jPwEczn+SscXTiLSFlJX2s3o1+
	 K4tjt+OcEYKJ/ug4m3ofYh7TQOlcL6im/GBzNgJTXTs78/TRW+6ucvj5truLNebZCBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpxcLeny;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18A7606A69A;
	Thu, 17 Dec 2026 14:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpxcLeny
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516067;
	b=1T97l1bQTHqy5S8EBepmHA5t8GeqHUIe/4Y1ZJo2MS8wMKIBS5cHN9Nf6Cvn+3kASRVy
	 FJzPhYktWwd5wqcrQS4vyeezmxbLy3w3EgSq9b8xzj0KmUpBkil14+PAIOINBOzbtqJOr
	 +5XLqLbLJHcF8XRmeYPr1/f1i9KGXJSA1qcHSzkb51W3NcUSAYDgJ1L9kAa9k5K3ly4ef
	 aITv8oBwky3YZXGXNqHu4paEkfJig3P2NdqQRGxBlAHZsFnX5zEWFKgLzE8+j/1B+EaOi
	 8isVjul0gpI0PvbsgyOx1jEMCkCFbz4WKSCp/4pnqqtx/CJ4yikLsbsc6q+kUYzsTvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516067;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wlD6cyEg3GvRJKqDxAU6LlQiWd00WDFvygOwhot46lI=;
	b=B2esd1TFegAlrNtTynLikImW41K63+T1vY0bULbqK/4JoFBrtxSllTcehgfech68xBpu
	 3IV0dfOKS5TXKz1K6ih8PHC/k9aWWK214M5b3/qiVjTfSDO4rkbK6nRhv8qJ0ikTt2ZFU
	 HDhgAtxHGMqHMSFi8CN2Q0s+Py2C3b94xSttBRPB8L7uO0sZ0cXAYWOVhycnQvA6oBpxg
	 W2dPKLhLKYgicCP86S0pS070JmB+MgYlWRTDwu7CnmCJlz5M7NOmVRMNiSa8Uw7VEMO3J
	 N8Sda0SQZuGniyg4usaeMFc2EPGg4XjldbXUchu/1xmZpSgEQgCDIG0R9SuMbfr2UJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F4251F01566;
	Thu, 17 Dec 2026 14:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516067;
	bh=wlD6cyEg3GvRJKqDxAU6LlQiWd00WDFvygOwhot46lI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mpxcLenyJFdLwr3EdRWU+wg72w/HxQbYaEZocGavVSG0TM0qsN6lDHuZc1TUOGG8J
	 jFfsPq0ezFIXUqbHio9N85Kl93524cIrqapIox4Hy5MJpqhBd6YP9UWKQbvjGg79DT
	 Gtye/kKpvFKB13LmOCWhxXpvx5cFIdr/2X2rR8B2qo7SBASpCBGMzELQc4f3/aUCz/
	 PXZvZqlqdrhwK3dv5HN9bnV52OSgYV0gE3OZbXT4PQ7mGe1fKuCi/XHvPrIZfIQlOL
	 zLWs0MWPFQQZ+ZZVQGcdt66+wMqIDT7UQdugPzgfTWUS4vBD7lV3iFTfqF3gaJ4j0y
	 ov3Dc4tCR+tNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F055454D29;
	Thu, 17 Dec 2026 14:01:04 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:00:55 +0100
Subject: [PATCH v12 09/15] can: peak_usb: validate the data length of
 PCAN-USB Pro CAN records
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
Message-Id: <20261217-canfd_check_channel_idx-v12-9-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>, 
 Dan Carpenter <error27@gmail.com>, Lukas Magel <lukas.magel@posteo.net>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tristan Madani <tristmd@gmail.com>, 
 Tristan Madani <tristan@talencesecurity.com>, 
 =?utf-8?q?Stefan_G=C3=BCnther?= <stefangun@pm.me>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=2782;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=7pWEZFmSwi7VcRTuHHDxPTemKfeX1HHiPxayTkhUlXQ=;
 b=Ipg2beDr5TjSLNxKQSFvE97WHOqQXMUQQ50eV2kvqfygHRyFBh0tlq0+pH0pa9PvD6GnSnWi5
 AkN7+UhofgJCKNqk4ccveZNyEISfdpJVGpYsLTsOKtkcZrNTMJQCAWX
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

The PCAN-USB Pro decoder takes the data length of a received CAN frame
from the 4-bit DLC field of the record, i.e. 0 to 15, and copies that
many bytes from the record into can_frame->data. This length is checked
neither against CAN_MAX_DLEN nor against the size of the record, which
depends on its type: RXMSG8, RXMSG4 and RXMSG0/RXRTR records carry 8, 4
and 0 data bytes. pcan_usb_pro_decode_buf() only checks that the record
fits in the URB, according to its type.

A faulty or malicious device can therefore make the driver:
- copy bytes located beyond the record into the frame, i.e. stale bytes
  of the RX buffer or, when the record ends the 1024-byte buffer, bytes
  beyond it, and deliver them to the CAN sockets;
- write up to 7 bytes past can_frame->data[] with a DLC of 9 to 15;
- deliver an RTR frame whose len is greater than CAN_MAX_DLEN.

Convert the DLC with can_cc_dlc2len() and reject a data frame whose
length exceeds the number of data bytes of its record type, as the
other malformed records are.

Found by Sashiko AI review.

Fixes: d8a199355f8f ("can: usb: PEAK-System Technik PCAN-USB Pro specific part")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index a06d4b2aaa96..11b80eaf7f63 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
@@ -534,6 +534,7 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
 				      struct pcan_usb_pro_rxmsg *rx)
 {
 	const unsigned int ctrl_idx = (rx->len >> 4) & 0x0f;
+	const u8 len = can_cc_dlc2len(rx->len & 0x0f);
 	struct peak_usb_device *dev;
 	struct net_device *netdev;
 	struct can_frame *can_frame;
@@ -543,6 +544,12 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
 	if (ctrl_idx >= ARRAY_SIZE(usb_if->dev))
 		return -EINVAL;
 
+	/* the number of data bytes depends on the record type */
+	if (!(rx->flags & PCAN_USBPRO_RTR) &&
+	    len > pcan_usb_pro_sizeof_rec[rx->data_type] -
+		  offsetof(struct pcan_usb_pro_rxmsg, data))
+		return -EINVAL;
+
 	dev = READ_ONCE(usb_if->dev[ctrl_idx]);
 
 	/* reject records for a channel that is not (or no longer) set up */
@@ -562,7 +569,7 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
 		return -ENOMEM;
 
 	can_frame->can_id = le32_to_cpu(rx->id);
-	can_frame->len = rx->len & 0x0f;
+	can_frame->len = len;
 
 	if (rx->flags & PCAN_USBPRO_EXT)
 		can_frame->can_id |= CAN_EFF_FLAG;

-- 
2.53.0


