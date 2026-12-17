Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516069;
	b=wPHic8/OyMzDBPqkRnN51WSTK9BjmU307i1kbTKdzfu2lLy6E1fGZNpRjEoZkqayy8I9
	 CCNZqWpsuNSr4tvChRQ9OWZtbpku91T8GhN7HMAMV0tXHpVStf4NBzAtfd2XXidwfYWuQ
	 7qubaGAneeNPpIpVBs9SR4CbyusLrELMwTz7qyHPRN12z9D1QZqHHoHOkzDnZjxgXMSMt
	 aKGdhZTvdSrRDaQCBBKvU/5/YfTouEDqxsuqRNUkmUwQJamEMx+UoFrvTFJQoNlFXwgSh
	 V47+Q5NeAWFv7D0c/goxLMCbTMHEa3MqPKTGx0HzvnIdgE5cDk4ZK2SbFQ3bMkg8H+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516069;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sfCcgnpLrcPpJBlcprPjmLJK6xochvp5yg7zjhB19fc=;
	b=kwepabkeA8Mq870so3GcgI9qzDhZ8+x8BHB2mZVgeWcItOr7YXVVuYD5TjCTWhZv3eF2
	 5NjgLOTgfKJpaFA2ufsVlzklhrj5MizAsrTSeL6CdFPF8ipvCXHos4mwHLROZ8CwVX5UO
	 1CZhA6WAPQDDeMjcsfGW1kIy7EZckWF0RnGQwcuUm/jXQwm9P2qXfh064Goi3y6Lij04W
	 sH01Dz5v9s8G4+w2jtAIBG0ephBt+NuYwz58NRk1458SrQOwg8D16TSqJcZnqZ+G5xmus
	 EHxzmhtpKDZgVg2Slq3pA96JAOXowFQBurTZStkSFPlDja1jENpOMIREGlC7V+w4/7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYJLwDl7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB6E606A696;
	Thu, 17 Dec 2026 14:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYJLwDl7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516069;
	b=o/eGv7aHugUEiYz6xm+/5ITACjBEp/0xLj+EdRtMM1J/OrJRaFXv9RUrBgR2xXGtq070
	 GN7GVZ6Mj5/ZOs+wOFoLEUq1dgpVNVdqR1dhPIYpEbrMSZbNLNJFQmfQfNIhvdz2Qv9H+
	 UZUxUSkQFFRIPP+KKTlqjAemF6z1AIVaekOX6SCW8CHpchlkfRi7CYGJGwrw75X/7uHF7
	 YoQei8900+GLjgF7jjRVfXfJkmb3dpuJtyKkGnPTErviDFG7UzUJpyTwSkGdMiXeAvLa8
	 iLZ8LxKMPEgNGh2acVW6yLQZR6e4Lj+9PGzt7vqTzgOxrp2wQxgVR9h0aAAcjP0yKmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516069;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sfCcgnpLrcPpJBlcprPjmLJK6xochvp5yg7zjhB19fc=;
	b=1g3t5uiuIRUEB9jMTDm0jxIqZAVReQLOjasmqCnql94HHQhOg0Vucyk5ptL4n9Q1ZV7v
	 KeGVOXzE2524U3WU0Ul8aBNJ76d4dbd95CiuS3BisbwNWT2GXq8yKDDvPKJNaunmllxrs
	 ddK5JwabVcRkF/CAdfnmDbG8yStjSn5ZCcY0+EFAqTTI9XvGmN3A7klr7cfhMK0rZ5I4J
	 ww8EVDBsdJL0tTwBDfc7PBopVByfj0kmsF/VhVzvgvrpn2Jcm50kMS1nwgaWJDN21Vk8z
	 qQc2JbA47sBQhckIFD0vWmN42dmHDF99PVoSDMr3uzH/qmuUqzdJ+HWNFspIDxuXwDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 89DEE1F0156B;
	Thu, 17 Dec 2026 14:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516069;
	bh=sfCcgnpLrcPpJBlcprPjmLJK6xochvp5yg7zjhB19fc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nYJLwDl7U4sb98YuPYQ0GJzrMDZkfQ2WXpomE6ZAjL2YJ/LWBxcM1SZgHv1GMajr1
	 xR5etGT/P5n4fQpdNxHiqGRwSBxOITrirUn2Yo/oKUMgmJFU5sxLAarbGASUkxhDSz
	 vTzwdAg3dXaZWpBV0K3VgIb3+Z+bCVhYzGYeWdwzi92Rj2gE8TAtq99zQelBhVf07c
	 NVu99f3JePiPO/dSD1n6MZkOWiQTKN8aG+tTJxSPKcxOlG07KUEGRHjk8UQTTME8Fw
	 L+EHUyUuS81ca4N6M+xuhdPyRepwJ7IAQIAIpDrtgfTBFz0t5LLJez3NSgbVKMsFov
	 YxH/Jx0COc5BA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1992F54D39;
	Thu, 17 Dec 2026 14:01:06 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:01:00 +0100
Subject: [PATCH v12 14/15] can: peak_usb: don't send uninitialized stack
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
Message-Id: <20261217-canfd_check_channel_idx-v12-14-adc1da3ca7b8@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=1921;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=prGPQghCiYsSfZmgCW6x7b/AdkRWcUZdJGJ/DFQzg28=;
 b=JLV/ANKGM/q1/eiZNlBL6m/EK5AswodWKnGz/9JaO1ZiqffnGweh+DKNqmoC/1wi9ZI51Wl+8
 2XfstIKRvO+CD/1f5I1/w/jhXJuN6ucExI+yynTS4l0tC1oE6Y0IM+o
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
index 00e608194361..740b01e86dcb 100644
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
@@ -406,7 +406,7 @@ static int pcan_usb_get_can_channel_id(struct peak_usb_device *dev, u32 *can_ch_
 /* set a new CAN channel id in the flash memory of the device */
 static int pcan_usb_set_can_channel_id(struct peak_usb_device *dev, u32 can_ch_id)
 {
-	u8 args[PCAN_USB_CMD_ARGS_LEN];
+	u8 args[PCAN_USB_CMD_ARGS_LEN] = {};
 
 	/* this kind of device supports 8-bit values only */
 	if (can_ch_id > U8_MAX)

-- 
2.53.0


