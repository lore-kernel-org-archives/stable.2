Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516065;
	b=tdjIbVHu3Z2skjPCxF12OCXNA807kwXdP80UBVnReFChCre9b8lCVBUwWzIad7ua+Sae
	 OWxSU7Zqxu1bkBoV+UGCqOw5CLdRWMSIbdIFSWLZBcBkKas/c68wom+yrIYBbYXjAc/yu
	 4nwpWPKyXyLZO+aDmiJinBWnzkNKy4PPFT8jD9ET9UCODCkiq2+wYdyHHEPOvDw6jS9Gi
	 w2HGMGRYuwVNeeIzfietsSDlqFyn9FZc/EI9khwXCgJPrR3HQkaycDzKnIWqCu6Df1Rot
	 qGjJqWCHtimgdhub3AZan/gOiNUhrNnUDQJ1LaRE+BnRoXT2PQVP6EDKi7WeU2hTdCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516065;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7rn+bA+kUBbKlDCObNX9KUYdAHsIWKEk8m4e9CY+Q7s=;
	b=e0wLafz4fRQx5UoQcwImBwnPPdRjUNjiaWxmVn7elPHUQbHzDorsU8ifQIUDdlnM8S/w
	 l8reFqY35vrZeLrLUojb2fJk8Pi2xRlAKD1DG3ps+tjVUhHh7OcXMYTGRqgoTW21cEfGJ
	 zp1468yss4ToTNdNOnwPA7z2fRBOxHqZ9zM5a2GCD3RqM1JzsK7AOJX0tuQtacqii1lEB
	 bzISHaMo2hSwqXZX2DmvZl/he7GIp2BJSHVTGNqqklzOyaBs9BHCQQ1ctjoY6XjyctjKH
	 EzkFofHw3enL6r5AaSrmNEAqBCcqCINl/2mdtVvjUoTS8X9mGa8+qVpoIhFVOBJw+ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJCBczim;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF82606A33E;
	Thu, 17 Dec 2026 14:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJCBczim
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516065;
	b=K1hHbsd/x3f3lilBP32TqZQaE4U0Z9hTF0/jFs7hxDpnMbYPUChOLDixWE1ogV11+6HB
	 nJuA2VUYRZFs/Yva7J/IDCGeav2v0JKMgPY2wSl+wP18cngNQgZlsbyPC/lsKn1MKpJyN
	 0cWEfdBP5ZSM3K6+EfyOIRTej5jT3HxJ6zfRrziKmoA4+68kFDkD/778aLsVPTpgWAVdN
	 ciN1M+z2P/9Mo9KUDuMqfiPPcPUSZvvp+K34lGwMF5fqH3KklvAGDMrhW6xcWzwjr8w3v
	 PJtajnYtMsrGKhAbzRuIBbAi/ny0h81n3x63QI/BsXdMFCY7FfNPCEL6vu6I9rcRbWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516065;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7rn+bA+kUBbKlDCObNX9KUYdAHsIWKEk8m4e9CY+Q7s=;
	b=Vj/X/C5E/PKNz3j/NjhDWINapxi8i6xJh1RH+vT+G26NLAv066LC/E8287BmfEf8alSk
	 o5A/Whqw2OYiGplIYSkYoY/65m4jQWSQ6YlH6q53TMnU3EyO66R8m78eekVYWpw5hOR6K
	 6J5DjG1ZdAXgu7A+eojDkAM2Kpk4ipIdJT1bAV7L+3i2BBE+3gaH5CXImyUQT/e5VgsEW
	 onu/ilfkF/WR2tFWmbB3U4iUj5xHQ2vXcw5NYtNgLyu7FCad1b/RjA+5F0PDGl8buZIyW
	 svAma1KpNgPBHN5cXoEwt9grQbyOo+ZF6rxJ3tuU7qp3mtuPf0ktjRx28XTmt9oe+3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BEB071F0156B;
	Thu, 17 Dec 2026 14:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516065;
	bh=7rn+bA+kUBbKlDCObNX9KUYdAHsIWKEk8m4e9CY+Q7s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PJCBczimBzLYCfBcxKfUut498AJnNXaV7l2464bbz76oiJ/V+KoWJY7w73Hq0+xOn
	 A0efOeRbLypEjU7/NMz/ybxuDD0ZjbbIVz/+faACbosbnHXQSGaxlfXqNxiVK4C9hi
	 bJo7xVFFJjdsBW1No63T1dUFjIOMnkvrrilGuOtbJBVLwuA+rYh7qSl8S3OF0IRsUX
	 5fbCmUPJ/fLkoXBZOX0g8zEV7FuX94s6QD82QJcyDjgnJz3uuHpy5RQI8Y54mWOtMk
	 q65MBCGj80RFNCt3i0s5NyvpynpiIKG4HpHqNpmfUkU/XrWah2BxUUv97DBucbOy9w
	 72xlxYdhiCQkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4737054D1E;
	Thu, 17 Dec 2026 14:01:04 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:00:52 +0100
Subject: [PATCH v12 06/15] can: peak_usb: fix RX cursor desync for
 self-received RTR frames with SRR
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
Message-Id: <20261217-canfd_check_channel_idx-v12-6-adc1da3ca7b8@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=2672;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=KBNXQAe8zl5BvRleT2qUJ5whDdErw5wAq7j68gjRIUE=;
 b=rYqmX4lN2zxw8+qrWF3RMs1LMWGk4P6KORMjMR8M1fwsMzI7CKz+6kkZXf80cXqlikLf5DMY8
 W6+/Lw6j2l3C09osL13v7GbuRYw3bMnftQ+l1edqOz1ZNDkJcRHMpM2
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

pcan_usb_encode_msg() appends a one-byte "writer id" whenever
PCAN_USB_TX_SRR is set in can_id_flags, for both RTR and non-RTR
frames: the data block and the SRR writer id byte are two independent,
unconditional steps.

pcan_usb_decode_data() only consumed that extra byte in the non-RTR
branch, inside the same conditional block that reads the CAN data
payload. A self-received RTR frame with the SRR bit set (e.g. a
loopback echo with CAN_CTRLMODE_LOOPBACK) therefore left the RX cursor
one byte short, causing the private id byte to be misparsed as the
next record's status/len byte and the rest of the URB to be misparsed
or rejected.

Move the private id byte skip out of the RTR/non-RTR branch so it is
applied whenever SRR is set, matching the encoder's layout.

Since a frame can now be dropped when this byte is missing, update
rx_bytes together with rx_packets, once the frame has been fully
decoded.

Fixes: 3a7939495ce8 ("can: peak_usb: PCAN-USB: add support of loopback and one-shot mode")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 15ae06754913..5dfc2292362d 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -655,6 +655,7 @@ static int pcan_usb_decode_data(struct pcan_usb_msg_context *mc, u8 status_len)
 	struct sk_buff *skb;
 	struct can_frame *cf;
 	struct skb_shared_hwtstamps *hwts;
+	u8 rx_bytes = 0;
 	u32 can_id_flags;
 
 	skb = alloc_can_skb(mc->netdev, &cf);
@@ -696,18 +697,21 @@ static int pcan_usb_decode_data(struct pcan_usb_msg_context *mc, u8 status_len)
 
 		memcpy(cf->data, mc->ptr, cf->len);
 		mc->ptr += rec_len;
+		rx_bytes = cf->len;
+	}
 
-		/* Ignore next byte (client private id) if SRR bit is set */
-		if (can_id_flags & PCAN_USB_TX_SRR) {
-			if ((mc->ptr + 1) > mc->end)
-				goto decode_failed;
-			mc->ptr++;
-		}
-
-		/* update statistics */
-		mc->netdev->stats.rx_bytes += cf->len;
+	/* Ignore next byte (client private id) if SRR bit is set.
+	 * Note: this test must be done even when the frame is an RTR frame.
+	 */
+	if (can_id_flags & PCAN_USB_TX_SRR) {
+		if ((mc->ptr + 1) > mc->end)
+			goto decode_failed;
+		mc->ptr++;
 	}
+
+	/* update statistics */
 	mc->netdev->stats.rx_packets++;
+	mc->netdev->stats.rx_bytes += rx_bytes;
 
 	/* convert timestamp into kernel time */
 	hwts = skb_hwtstamps(skb);

-- 
2.53.0


