Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578782;
	b=FjQkg1/b6uKDbVC7kqrKNsQEpibp8nnRidAjb0eLMHy6465hY/sWzzBCZwtm25ysvejn
	 /BmukEa2AQwxp54ccFgJJvJhx1pnko3NcQmHnSKBbimziixdMRR8SYzm4yObX/32fXZa+
	 jEu9czxhukJ3RgNbBXqURuAteXTaziJB2OMESPQAAZxH9NRF2XwMlgxtTdcgAqgOARmAC
	 yE/H4zFM6o6x8T2/XCJIC3GPknq7h5aQqHWuMVK4DvIIbLWo1gr+yzOfzWSIabjy5CWIC
	 GCDnKj+vFaXjQJZuNlm7MMHNmpUpsqZdBwbP4FDT0l3bj3rKjYZoqpo+3Zhd6mSz4+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0kKzJ52bouFlTWNxN7p/vcAIQ8zGEFrnn6ugbjvkeG8=;
	b=FS0mimCVNZ4wWfm2/qUBYzertyjE0d7sFgpHzjrlcvL5Q7RlM8Tr5kqariphvwqQ8SEq
	 cdzd9BnD2GFUL9c3sSB4GeysGVNBkl9ejcca2c66OkOrtTgM2vLeZgKigaYcCafsR+tlv
	 btktCaQRG7cmaYtWCvjPny7ex8dccnXObgRu3lrfYxUweEhRQi6ynHfqyWUfsr7wOQgOJ
	 gKR192WTgXrngomI9cKF3FNhgIdZbyJFeON7Zrn7AFGrb3C8+5P26XxaE6dSUxmY72m7u
	 BL7WUrCFYCJPL5h3eISsdk7LyCjJRugHPT3LmGJ0bI2KUdBvF9YAdAz80lUgkPhzbkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PCpSlvRX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B369606A336;
	Sun,  6 Dec 2026 17:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B369606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PCpSlvRX
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 67AD8205C22;
	Sun, 06 Dec 2026 18:39:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578777;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0kKzJ52bouFlTWNxN7p/vcAIQ8zGEFrnn6ugbjvkeG8=;
	b=PCpSlvRX1m683Q0DrZGFS5A6G9+ujGksDECNnSaQZw5RFT56I9D8SI7impFtdXcxCjUZZX
	nTPfejllsUDiF3Aw29JP4qjwqBX9QZu7pEob+Iz9XZHk+Ax0fYVQNOOh4Rdfa/7Kqtxk6S
	ybw5j6KpNxknFbGCXfm7QTYENEjL0qfbW2wRkCFEq+9kEmDKI8wWBwa5KaCe6NdddpmyFb
	BLJto1qG6ZfkNG+vIOwUSN+OAJyhVOQW0k+Ny+DgP3IvnmbWRsMEENZx9zBZAD6CQv1m6u
	0kKmi94qBxhbnGjydf5ApY10UzVg+2ylHic3MtFFqw6AUvfH+X1IkICBRSB+SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578777;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0kKzJ52bouFlTWNxN7p/vcAIQ8zGEFrnn6ugbjvkeG8=;
	b=BSx02cckvXiKplVg29BW3KWTN8C4JE/GntEeUKbJ8Qu8zWyXBvODrgKGsZsAAPw/azhteF
	iGvQSJXQ2UkSlBiILhPvBpxVE4w47LWjSmNM3cktDf+MueELqn+w2QtxBmVZTARGy22ngY
	iV7FGJw+wWoM1KOYl8KjHYaKcr95xguQw6jcmxOm8g8Sg2enpG219n2XI1DAh2IqkJJSk4
	OUbG+5/uj/ySDTYHOzXmnvCyefzgULdgyTagKGODGC97fwRHk/dG8UsSbOdSZxGIwVWBb0
	rfcEM+ksRzV0R4/uarUABVS6MbwoYH7prIAUMsauKAO9JiHAg7SC3GGvDN6c2w==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578777; a=rsa-sha256;
	cv=none;
	b=ZibVezZ3ohmlLRuAC9vNkq/L8JWku8PlVq+aXAzF3ZTyw1BPEZU0xTwiDawCcYlwKIAtOu
	JO8Ry8T/hQxmMIyyT4ubbUQYPdNtsBTPegNHepmYlsxz6XamrvH2BjGS6Cfj91E+5Rilge
	k9lHKCNhDe/eyCfAwMDJOS1tH7+Pbv4/m/v7gqpV+IOvH4LICE8a2MnS00EzAvvBMojmH4
	scXEXRgsmGIDmw84L2qe+E1/jHwcX7q8jjN/mR+Ci5f0TNWRV1u/xgVOgZuBN0NbULTjkL
	aq1H1GYlWxgWV8jcI/cDDGL2uZT6m3ywui7fTITxfSewWnCoT4f2Jkdiru6Zdw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	stable@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 18/24] can: peak_usb: validate the data length of PCAN-USB Pro CAN records
Date: Sun,  6 Dec 2026 18:37:23 +0100
Message-ID: <20261206173931.2992820-19-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173931.2992820-1-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-8-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index 9e2f48683a9d..38307d452a5a 100644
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
@@ -556,7 +563,7 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
 		return -ENOMEM;
 
 	can_frame->can_id = le32_to_cpu(rx->id);
-	can_frame->len = rx->len & 0x0f;
+	can_frame->len = len;
 
 	if (rx->flags & PCAN_USBPRO_EXT)
 		can_frame->can_id |= CAN_EFF_FLAG;
-- 
2.53.0

