Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516065;
	b=18cvFR0psU2KckNoKZvvi4fH0Cr/z9L12+w6+z9bmkzuEUfR04lA/6ncnTYnoOd+EIsK
	 htp0SV0vtG2rfswBfkTlQfGvqjC8Q9dZvrW+H2HFMmsttTDvqxMtO1MaVbUUvJg5RYR3i
	 WFNIABbmvoSk5bVElObi+VfHcr4RmU1GcM658QZ8Zj74LB9I60pdXFtneyOV5EiIjgzht
	 t+H+6R29baWDarJOEWTy14DB1p+gYabyGM2HmHDCy7MS2phdY1AI8uiVfYQ9rCVAevySa
	 jJpzYi0mebo5/3QZAkbNSWEdjoMpOXzVVllHG1dUUEcDmk3W95DAUljTy3bWwR2FFmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516065;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IKqN54qYesGFeBKo4hu/etuH/nnbaDLN/NZaB8yba78=;
	b=FUZRTzLlLJ+KBdCLzeixIXvZXjbTf9aOEnD9NoYILn27JiiF1g3a5xmQHeavYhCTZV7m
	 eKXIQagHmOhvd8xsLE8eyhw0S7endNW733DbhPm39oYiVs8HLlFIyXHg+a45W4gS6KjjA
	 dXiut0X6CCHkCjYMqIN+ojAsB0N/lYsJDIsyOYsBiPB6HNr6eRWErFzBtJgCqSjdp8xmn
	 ILnO5WM7fkPhiQJBdx5qKv9cu3+MKCTWXTfSENP4oJl6/Ab0Pr/jniwKrEfD+ka2XwyGQ
	 AUjJAMTncyI7qi2g/p3Zp52EqqWZAvAZHoi8OQgqJHTeSGZc+siKFB9XBI4BTAkKpMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkkacxuA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600BC606A336;
	Thu, 17 Dec 2026 14:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkkacxuA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516064;
	b=YtladgJQ2CvYb3mL8HtQpz9I5/C/u1iOJQSluOrNHDXBqNfprhBhNvyQmpRgD+wV8itK
	 QzQn+r9CDz9APqwKay21mioAZ0hfzIcAv3UPGjyU3W6wtb0eN400aOC+eFGSfbEGq8sXY
	 llf42kVqI05MKIZk0IwEQf5BS8xgaQxeDNI+1ab1dkbUCcZl7q25JmeXAoCv7hwX68z9z
	 bCtyecEAJGGQkxj7SfBfRXnBBOK9ECa9tFJqS0VnZ+5v/WqKSjf4cSDq8ylcIEXgSDThg
	 mgVIs/JpljcyXIuuox5TXQ4LkMbK0WzGQj52enedhyk/+larleG2YMnZYKGP+dwWaRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516064;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IKqN54qYesGFeBKo4hu/etuH/nnbaDLN/NZaB8yba78=;
	b=Lg7JtH2rDecxmlUoSWYD8YLp0h5CKnozgD9LQB5WEhFcRtWFdOK6wPyaNkM3uW8y02LC
	 7sYliOlxvQsai0nqdJpo2G8n9zzQbpsNWlACs+rvf2rKHVoPaAVEkx7nVbMbz9yvHvZTU
	 xzhWZS7gMimMN6dPeqw+k4Elr2DpeHLqYasbkSzHoQ6iJ2GY4OpXArGjmHe+SZdfMlCW8
	 9vsmqm3dqgujRtb96YhWD3JJtpVZHvO5UWoQzOo5NBK0BrZGnlS+EnV4lYn7FPorJEfBv
	 YubPogWzFKuvVuMDdL6h5uWIiCqp7eHITprZfGgL7f+oUrE5dX0svzV12tnTGT8ipPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E29D1F01568;
	Thu, 17 Dec 2026 14:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516064;
	bh=IKqN54qYesGFeBKo4hu/etuH/nnbaDLN/NZaB8yba78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LkkacxuA+mtqESnqxHLCmqr0TraG3GS98WNdTL3vNu/Enj3zHCSDdC9OqJSIY2XmY
	 Ue0i6WvSxWIUeNkRb1qkTWr/9TnypMIVCSxH+rqm6mnuMpk7oYHNW1TWwSQ6a0gPQy
	 fm2KTBTBM8xkHL1QnNLCeAuHx2L9WOIxs1cvpSQkQ9tWtreGAdFJq1UgTq34onr4o7
	 QxiEy28WFEybdnymRNqYXflHIJ/xxHvKdQKgdoztSsnbUhFATaDjNp6xRLFiSGOH2J
	 lj8hGXzvk9uXNckwA/8UnoHMmoigvmJjo1xP5LdSc8ofJZNpXZu2VW41WYWX1qT/rq
	 BvxYtnspq6l9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 92FB954D13;
	Thu, 17 Dec 2026 14:01:03 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:00:49 +0100
Subject: [PATCH v12 03/15] can: peak_usb: harden PCAN-USB message
 validation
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
Message-Id: <20261217-canfd_check_channel_idx-v12-3-adc1da3ca7b8@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=2405;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=goa6xVfAf8dR8rwOQF4dtBRAacfoV8tM8i6cSI5RoYc=;
 b=X5Q+OTJYxQuSXLawSLcYkq5+1bVZIfoWcNLyAxUmhtVqHAsxQSSSkWy6qwseMl0E3XJeZbjUT
 H6I6n7yUQdaAFVw2XTUMnZXtymWuu3DZYVWP51VmasIND1+ECn9jdVg
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

Add boundary checks when parsing PCAN-USB messages and reject
malformed buffers whose contents would otherwise lead to accesses
outside the received USB data area.

This prevents potential out-of-bounds memory accesses caused by
corrupted or malicious device messages.

Fixes: 46be265d3388 ("can: usb: PEAK-System Technik PCAN-USB specific part")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 64ade4756ef2..fea052f5ec5b 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -558,6 +558,8 @@ static int pcan_usb_handle_bus_evt(struct pcan_usb_msg_context *mc, u8 ir)
 	switch (ir) {
 	case PCAN_USB_ERR_CNT_DEC:
 	case PCAN_USB_ERR_CNT_INC:
+		if ((mc->ptr + 3) > mc->end)
+			return -EINVAL;
 
 		/* save rx/tx error counters from in the device context */
 		pdev->bec.rxerr = mc->ptr[1];
@@ -696,8 +698,11 @@ static int pcan_usb_decode_data(struct pcan_usb_msg_context *mc, u8 status_len)
 		mc->ptr += rec_len;
 
 		/* Ignore next byte (client private id) if SRR bit is set */
-		if (can_id_flags & PCAN_USB_TX_SRR)
+		if (can_id_flags & PCAN_USB_TX_SRR) {
+			if ((mc->ptr + 1) > mc->end)
+				goto decode_failed;
 			mc->ptr++;
+		}
 
 		/* update statistics */
 		mc->netdev->stats.rx_bytes += cf->len;
@@ -733,14 +738,19 @@ static int pcan_usb_decode_msg(struct peak_usb_device *dev, u8 *ibuf, u32 lbuf)
 	int err;
 
 	for (err = 0; mc.rec_idx < mc.rec_cnt && !err; mc.rec_idx++) {
-		u8 sl = *mc.ptr++;
-
-		/* handle status and error frames here */
-		if (sl & PCAN_USB_STATUSLEN_INTERNAL) {
-			err = pcan_usb_decode_status(&mc, sl);
-		/* handle normal can frames here */
+		/* check if status_len byte can be read next */
+		if (mc.ptr >= mc.end) {
+			err = -EINVAL;
 		} else {
-			err = pcan_usb_decode_data(&mc, sl);
+			u8 sl = *mc.ptr++;
+
+			/* handle status and error frames here */
+			if (sl & PCAN_USB_STATUSLEN_INTERNAL) {
+				err = pcan_usb_decode_status(&mc, sl);
+			/* handle normal can frames here */
+			} else {
+				err = pcan_usb_decode_data(&mc, sl);
+			}
 		}
 	}
 

-- 
2.53.0


