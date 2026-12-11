Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003079;
	b=eJ/3iTjuZEyotRch/pDqm0AlLth9CaVXlMtxkwAcoBEcaaZyub2giaz/LA37F4oE+hy+
	 Uv4YZCAN/UeCByfUP55zrHa/gA1EPateLjfu/R9lDN9bxkT/BsUjYKW+oW0LwbjzhDxB/
	 GSOlG16oXczzP/D7nVKAvEWlDIlS7x9EuSHdV9nZcftP2qSlNyO5wo9gxtcbAmhTjeJ/k
	 x6kWjKP29pe7KYn/Uk43GWu9dm38+0gQFSrN6KM5IgPfs+H2mxuhFtZr72t3rWU8mfFE9
	 eS5u5NNN9ADPTl0DjR3Rslwzeka7LhypNMROyRdt3O8V/hKe6Mk2zniPK05bncQ4vag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003079;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7rn+bA+kUBbKlDCObNX9KUYdAHsIWKEk8m4e9CY+Q7s=;
	b=WUVI3I74nRhsnXuBcUcTcocbLTg/M4sU+TAyz2bEMcUiQWi31WydPMr09rE4OP3am58Y
	 rKzRCILy6TZcXRUiidpK8o7eBAHKA+1RTGZ1KbbY42BldFPVU+WNSxuA45NRPWTIb0/vV
	 WIRt3W5zt8zCN/kKcOtvDXw5O1iL57N3vGXBtOARJo9MriVLYOEDRmRUtRo1vByM9IvR0
	 pK9WlRY6nWD5qoNNr4oDfyCtiLAeK5bbxGqcu/9su709QFf0gV4ijtc7IrWyPD7bzKopP
	 dtqS9liFYfYmi3v4oZlyhK2TczqK2iiErsbuot2PR619LeY5AI8gkod9qz/zs/wWM9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpO8t0Ly;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E724606A6B6;
	Fri, 11 Dec 2026 15:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpO8t0Ly
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003078;
	b=2PhDLUGCPk5O4O8wK1tnVjkY2qi0tMA2UROVVe9yzvwQoAS1xiH6O1CJdo+ZsFdx73/Z
	 Tkqarv/seis5XGYTTBATN4ldbALfT158LbtDTBYeO8Hqh2zRwAXr/2+FC3VTVoOEczJdW
	 SyTtqOcRH5HJ5S0WIva0VvMQpd7wW32l/+7g1eYyrA0xlcDPVNncKc836JqHOwcDAqlU6
	 4i4oSe7ay7geyc0pvTOtmvAtNVDxZ+8zSGtu7rszOs882X5NbKb95jj/N29U9/tOQMB/y
	 DoujEbAN05888EeNPbYys/94DVXHKDBHb2bjLN63GV9ogG7zEB2PfBXVLyXme3EH4Pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003078;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7rn+bA+kUBbKlDCObNX9KUYdAHsIWKEk8m4e9CY+Q7s=;
	b=B84DnmqRLLl2maL+Exfv+Cj7IA0kWwD2R219rSkL2DpGKCfPdt064Xdvlri9tSFwndBy
	 FRbAP8lzceA7woMGnZpQYxsPNdZ2U/VuZnEyKrYL2niVLiFwXNMjY4S3ywSSRQlvDA8iB
	 v1QfqUcrpYFXQptxG4k1yA/nXApeviTo8FPtY/eQuTERG1bIcMRYrf5L3hIMaJtdaczzh
	 mVYWGM5zQDiWY2CwhlU97JfDz4pWo1UZY3VwydjOm/HSocSqzSMGYu87m0cajMSMDK+7s
	 S0h+SQHAPcvh0PoRBz9oQuVEgvp7SPSewe+9iJJoOLFUZASTAIorO46fBLlFcHPrVIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 410B11F0156A;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003078;
	bh=7rn+bA+kUBbKlDCObNX9KUYdAHsIWKEk8m4e9CY+Q7s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VpO8t0LyDDOj0PAdmTp6E9G32QjVdeLFDPoXHWvdPp+dUhQ/y17eCRfs3G4P0txtq
	 iPJMXOp9p+IYvx/rc0ZPsEcRqDoN/XjRqkIRAb8/V0KL9jPf+KXLAeFXggI0VKIafi
	 GthhwUxy2DUS6AIyzJnx/PPRzqhQJmQfuKIa8Yoo45Wm+B4QFxfd560N/mn2wloNqb
	 2muAzOSFgfy0RuvagUVugCHO0qvUv9C6l9tlX6MUm30IB+J7VZKtiqjUARVHCnR7h+
	 ER3N16e3+ZeOfClNMiF4ViQJ38xxwYDA/qQiAA6ldCuXqYM/sALat6OvtE/vFDUIYu
	 luNJjh+9wmMOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6337A4D885;
	Fri, 11 Dec 2026 15:31:15 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:47 +0100
Subject: [PATCH v10 06/15] can: peak_usb: fix RX cursor desync for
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
Message-Id: <20261211-canfd_check_channel_idx-v10-6-dae38e6429e4@peak-system.fr>
References: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
In-Reply-To: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=2672;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=KBNXQAe8zl5BvRleT2qUJ5whDdErw5wAq7j68gjRIUE=;
 b=b++pTgvMbYfOiJROqC1/dAEv9q/lN1OIr3yreQQc9kNoNdICsvwsgw1sN0LAAYWMZbg4Czf6x
 Swm++18cFx5A8TVFCM5CQm0ymtKjNkqLY4hcqER6I/sXwlZacbtUL2t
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


