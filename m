Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347905;
	b=gFIXl1JSkIa8eDyYfGjKOsnyIciU3M1pqWYUSuNc0C9BUw2qHHMf3wh6BULaFMXrwveU
	 EGC9vhcpx3We7cL16SkQNQW54sXCgmk4HIRaE396v0qY0f6Vb2kUkMTSzhOlkf67c6Au4
	 pu9ILlLiTLvFptQxD73B2+lDKUcUEr/vqjhI81z9pzAQU57besKFgaArWasr3TfkBkYfa
	 XsUmiN3umi13SS9X4W+BfZnXuKD8Uzf6O9xr/bpUqWp4GG/dqRkI4YJGhRwTQtviZbARa
	 zKLMakuLwQ2jVmYw6C1EZz/h2sbPgeeHPo+dJVLR9b3jzTDiRyzDWpbsFjfQihwJ31g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347905;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7rn+bA+kUBbKlDCObNX9KUYdAHsIWKEk8m4e9CY+Q7s=;
	b=Y9+6e3ClPxH4fmaPPGjXeDY/CCL+8Zh2Y6JCAthWZhF9h35TbeQLT8mHf2UXWcqaA0fz
	 p0c4qzS9Sbsd3b/tIzkKkidmBes+VJy70AlTqz+UmT0uJeNZlz5lg9OTjevxdM8Nir6rm
	 LZ/NNql7/9lqSRUQnKIcH3Eg2YA1/2MklAU5CvW46Rkh5rNi/itBWcAh8IZC5XbiF/dg0
	 oMbfrPtMDE36xooIAun5qFyPSo664KX+PEqZMH48pHOAlLvPDh4qIQuVLWC0vzxth+PQt
	 feVZakRuQij7wYKWe7D6OD9r9oSSIY0ymbTQCboE92/AHWJKd2V7zUGIyZCsM2/cucQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awYeYcay;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13AB606A684;
	Tue, 15 Dec 2026 15:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awYeYcay
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347905;
	b=OgWABVfZSjrd4fVDxCFaY8YtUkJCVacTtd7XwASnqNS8hJ9ePv922PHQzz75KJTE4rZB
	 9yRpSZlDnPsmfqVqsCMUQsxLGr5SogV/JMhdn/6X9JV/qNwVO9VplQVIlMV/kJkx+TrSI
	 PleW4TQ4a2KKUkkC8zQJ1oiPiPeu2CgwZn4e/L8RQ1kGdYTAgr8yXyWVTJhM7wgdMB9nP
	 QyBNudWBfhLhvM67UUBQSh0ksR62L6luQLwI8FMkeqBh9Ifa7MlM3vEYHL5YdlIe7H60a
	 fyudbgsRIR2Lp3fH9FNLKOHhb27wcVdMMJPNjdHegEdK+pm/dfgSDyARDFIg8h8gz+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347905;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7rn+bA+kUBbKlDCObNX9KUYdAHsIWKEk8m4e9CY+Q7s=;
	b=so/YUcUiYS1va0hs7HYBfU1f/yvIpmEBrDRYc/LgkgAmGBh9QU5N7jVLdWGFqKu3+1tp
	 WkYK01o8fhguxJ5ehurruFq/fAUkgKGWBeZVP5aPL31IMqLGhaY5kDl/MvQPKoFDZP9aF
	 f6K3p2kFLofT4trH/wPtwD4OZdStH4LDaEINXjv0LpCVn/AsnNOKAEqOKrwVbgHHTbVCd
	 XfunvUsdx5qnyYsPyDtSQdsw9pX8AA2zQIDTHL+3v4RimeqYuQJe1CzE2A+445HkAugBC
	 lTBxJQ5gwWrjsFzHD1xfl0EF9mKpoPDvt4xeS2OL0kxR8yyE1hiIOzW57TbGn0eLB8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D307C1F01567;
	Tue, 15 Dec 2026 15:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347905;
	bh=7rn+bA+kUBbKlDCObNX9KUYdAHsIWKEk8m4e9CY+Q7s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=awYeYcayxCMWaTUnR6XUBhdMGd/mlf0+QuM6nOcdhqHGYLULXjoBbWASPFqq6YTxr
	 UTgCMZgAcSgnY+B3nNc5xmaPg9S0RMCdlJ0tiL+LhATEIsIMKpo7mR7dEf1EWTjb0g
	 E3RMTci4pCs/B1OWyraLv3I3DOMhomMoxuUyyRxDzAu29V9I8fwvebp+FXQorFWui1
	 imtM65zBeGX/RsFUpowhAA9MXWPUpvayxIAJa7QBODkvH5xwLWNIDsfF/Ol5POFanc
	 mXlpDPKgOm+ke/ozdRDQELrV0Vf9Az2o1enNiQxW9Q/uOFu/ENPQjvsy1MJeT1/GED
	 lnjjNkGIz3+bA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 560115420D;
	Tue, 15 Dec 2026 15:18:24 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:07 +0100
Subject: [PATCH v11 06/15] can: peak_usb: fix RX cursor desync for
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
Message-Id: <20261215-canfd_check_channel_idx-v11-6-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=2672;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=KBNXQAe8zl5BvRleT2qUJ5whDdErw5wAq7j68gjRIUE=;
 b=hmVDZWlN7soae1/+cTTvunnH171FYwyfxkyg4qbctKT5UEHAB/EDmSW/D8oLU+u+auRI5qaGo
 gu7V4Qm1pMcB2lPB+sqkGemvg+v3pxKfX9upzzIdx2Q2QDIzlKg4cNE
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


