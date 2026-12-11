Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003081;
	b=3+B5Qv+7gnqcgbgQeHCAu5X5Q7dXjWtulDjKm27lf9BluCIxTijsywOdG8hqjiTRP3w/
	 9l0raa4vYnOyYX0sj2NyCcFenIxadwx5JoVlNlVhew38oYZHnha08+e6e2ehD48FnR65k
	 0ynCBA5l9JtJ1zWjAYVbDB7LXzmN+Xc0AKFQ//vftR68VKd5pqbNydgDx7wjk+vGBUabo
	 bIXzmr42PTYLFtFlubQtP5atwsQXv0ZakmVb3m+MKyaivpxLCjoVYVjKKFV1v/MIUsFLx
	 4l113/k+4uqHan0PTth9DfvVrwmooZ2xGw5L/5bGab2pRUGFRWVi8VymDZeMWd9y7GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003081;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ISNc6z6I9uobGw7eexoxnf3quxa6SVGJlm89BaPNx+Y=;
	b=Bl2EAJZxVBJf7aKde5KH39a23Lb09O3rtdxUX1WexWosgUfdV4R20P/fGnHw8fu1zOY9
	 IXCHnsg5qp7jsoBb1pZ4kMjy8SP2KQO6Nh90GUcHBxWlX2b7NCof+7Y1vQOyMasvYomk7
	 J0YM37Lc37gNxntBjQJRvwXKY8iBROlx6aR4DF4d83H+BwYNw17W7XcQdkgyezub1Jqip
	 jT4T9KSEE+vabZBBMobxwkIKeF2B4+dqV2sANAolqRIBeC4yJI+6fB9hNCCujRPamtt2H
	 ua/Qdc+OHJaM/G7EiK51RNo9RShu51EIXDLOM7o/dTiWMoDs/6zFumjRZW5vHoGzZIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPPXhq5M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CF760A380D;
	Fri, 11 Dec 2026 15:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPPXhq5M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003080;
	b=Xw34fD9vDNjOIS7lT+mCq+kwkrJSVeFL5rj1OUV+Irl60htwZdN7bpwUfFehV8zJB3qg
	 vreTAT6XQPfWuI56xQGOvnIw7rOsxWrKXwvFRniUeZ8NB0iXipPJ121lJPckT5kN+FiFD
	 RlUbIbk51TOUw2N8oZEoc53uFB5kxEVYGFd/rueRLYjLdSXcBW226H5nXpUTRPMYGlSjT
	 /rHoSFAfCGgcLDn5R8kAm/bD0AfUlc82GTAWSs9FYV+ieiz/J/HHjoLic5V/2GobQpdpf
	 qE+Esp4HStU+AKVenWtCN+UdLcLXt3/wsQFHAlv6z1xhlL7GTEUspQE+3WVto5crzoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003080;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ISNc6z6I9uobGw7eexoxnf3quxa6SVGJlm89BaPNx+Y=;
	b=GzzuCU2DRtz5jPaJcX1uxUA+VNUboK1TUCIGb3L9yWwAx80Rqu1vQWMqClz/d2/VAXbS
	 /JIe1mNhrP5q54eBpznKYyDsKBNdQVbpYJLy21fl2lrkBlNXKj4WG0QU8yVgkZDVgvGgd
	 5PCUaAtDG/KhxPiMwTUpuEGYdV+aEe5+V1slMnZE90JI9xUiOEj2B1K6vrIlsSi8XOyv3
	 VET5cSBFmwcDz1siiWY0pAVi4jIwfJ/ThIMaTnBqJlWOXR5lQfaxRRZQiIr7ACKtfJJrA
	 nOlPi/iSQjOkASyr2AYzTInMnyJF0F3K4kYMhgusXu1Z4n2RBLolsT6CGj+NzSls7EA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1195F1F01568;
	Fri, 11 Dec 2026 15:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003080;
	bh=ISNc6z6I9uobGw7eexoxnf3quxa6SVGJlm89BaPNx+Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dPPXhq5MnfpngxpP9YgF0vSlL/hUjlA8tnwiNghmeQAZWBa6CsI4OCc1UZaMhsteU
	 W1ohR85Dp1nldzrnx/Gi6wKncVOSfu0AwYH36M3C/T9ena5OP8SN+QliYOcHZWK51a
	 AaSwG+wzVRHh1Evhb5meGtdMc2jNmQ20LBio8piYupa4Mv5LiDda+0hlt9ZVeye+me
	 ju8v56kVmteR16xL8oT7RhzOfzeNHzc3ZTJTDHYZaUYNUFgUP86IGJG549p7JXKPKE
	 YgksniPFgZdiWjGWsKid/u1Q5tPlVZKSi6zrYar7h8QlcbWutFX9ZxTdoYCvBL5WPp
	 qCty7CWO21uyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F117D52889;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:55 +0100
Subject: [PATCH v10 14/15] can: peak_usb: don't send uninitialized stack
 bytes to PCAN-USB devices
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
Message-Id: <20261211-canfd_check_channel_idx-v10-14-dae38e6429e4@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=1921;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=mtS7YQPYIRedNBmOD0X8I9dpYfe2SRhXrLYNl2+rWHs=;
 b=EvZ6U+EcIpe8wOUnkytv07PqYKL9tpa1ryMeR7XA91K2d06AwFgOMc7aPtCt0qQskvgDCah8B
 ZgfB+/0PVWfA7B4lD2uB6y70bhaFrd+uZuDG793GHOS3BINGvAREDeu
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

pcan_usb_send_cmd() copies the PCAN_USB_CMD_ARGS_LEN (14) bytes of the
args[] array of its caller into the command buffer, and sends the whole
command to the device.

pcan_usb_set_bittiming() only sets the first two bytes of its args[]
array, and pcan_usb_set_can_channel_id() only the first one. The other
12 or 13 bytes of these uninitialized stack arrays are thus sent to the
device each time the bitrate or the CAN channel ID is set.

Zero-initialize both arrays, as the other setters of the driver do.

Found by Sashiko AI review.

Fixes: 46be265d3388 ("can: usb: PEAK-System Technik PCAN-USB specific part")
Fixes: e7a7b3d22503 ("can: peak_usb: allow flashing of the CAN channel ID")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index fccec53b8440..53fd449c7986 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -274,7 +274,7 @@ static int pcan_usb_set_led(struct peak_usb_device *dev, u8 onoff)
 static int pcan_usb_set_bittiming(struct peak_usb_device *dev,
 				  struct can_bittiming *bt)
 {
-	u8 args[PCAN_USB_CMD_ARGS_LEN];
+	u8 args[PCAN_USB_CMD_ARGS_LEN] = {};
 	u8 btr0, btr1;
 
 	btr0 = ((bt->brp - 1) & 0x3f) | (((bt->sjw - 1) & 0x3) << 6);
@@ -405,7 +405,7 @@ static int pcan_usb_get_can_channel_id(struct peak_usb_device *dev, u32 *can_ch_
 /* set a new CAN channel id in the flash memory of the device */
 static int pcan_usb_set_can_channel_id(struct peak_usb_device *dev, u32 can_ch_id)
 {
-	u8 args[PCAN_USB_CMD_ARGS_LEN];
+	u8 args[PCAN_USB_CMD_ARGS_LEN] = {};
 
 	/* this kind of device supports 8-bit values only */
 	if (can_ch_id > U8_MAX)

-- 
2.53.0


