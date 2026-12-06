Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578783;
	b=5gFHwN/Mg/OF7ESmLK+fox02yQrZ0sKecB4bIW2wjs9AuuHWoK3NfLCUIjjvE411Z9GW
	 3E27nWyuY6L2zZwagt8yRLQ4dtcnNj8Rk+kZnLqcNXpMLrDE7XsZUkL7Oaa9vsDcuqTs7
	 lGSfaItjBzSag1FkzIfenzao5NmcUwXOtaKjk5BinYZRaZOT8u3q3H/SuYP9tVwTA1dUS
	 BYqMlr3aTFC6GETmMoZ4+XXfOlTt+qssEaqD2jkLRaL5vJpBdOXkLWiewbgdmApVuWHHP
	 N5Ee0v9uXPV3DjrX4Xku1SdloZmNS24fJZykcxLo6KB3wiN3JQv+qIQgugj+Vcq4cIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578783;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DUDJn/NRt9kOpjJf5Sw9fDyuVVfgsTAbMDtSn8XvIHk=;
	b=ITBlAUmDsoLE9U5W4NXZiGHEWIjv9mp2FuDONIx8/kWrHnHi5Mt0Y70zjUe0+kl7HtBh
	 aq1c/zLfXEtm425MBfyoH6OcQRTboYuLdtHKrMHRqQdQJFuisfGdQnB2azHb611+FZm7N
	 zLL0c9jogp4OsPMELcpFqh1VBpOlq9Yc3umunABPQB5N1eW1pQE8HJZNKf6ZiVuSZyx+q
	 7LeId0RmScJO9lkR9iBMT0rKCQR9rbDlczu/s+NOQopyav/tlQnuAp+CeRiDX8+/E2F2Y
	 lcXf0ARc3HEq9yLwo3xQxIQuhMgnZ+AGXzSdiTj6+lGe60X0KsBBTG99+V2P61q62Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QH6UDxS4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE448606A6A0;
	Sun,  6 Dec 2026 17:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE448606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QH6UDxS4
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 63B1A2008E8;
	Sun, 06 Dec 2026 18:39:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DUDJn/NRt9kOpjJf5Sw9fDyuVVfgsTAbMDtSn8XvIHk=;
	b=QH6UDxS4zEwemg0bDSq4lD//80+pQw5h8nUGXNncZ6wH9Pi9zhxFeOEjw6ArRDerdCobdl
	2akuEpCJ+wEs2kXu/sxvljA2gFsueJypGAmsrB+EuubwPJFBpmREhSTBDTNeNZXkvlaN9H
	sHiOiEXqMc4TjdpU2zLMU2qbI9aNceTkMeuRxHOs8908q6Iu02ji2GSqY+ECluK1zqkuFJ
	vNq6zIDDr8XcJDZpZ0n2jvYuFt3x/c0dxmoENggjq1CxUzJrTs8VmQ1Rjc6Q47fFw90n0V
	N1KAn9vOX9gJ83fpl4XkAATH/EYze7ppwCAo91eTDtlOBoZaHc/CqgFves0p7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DUDJn/NRt9kOpjJf5Sw9fDyuVVfgsTAbMDtSn8XvIHk=;
	b=GKJWXkBeDDyS7AYp60RoJohcsPcMh6/jkbtMXTF+Fpl6MIZJQ1zr/Fm+D2PGYNUzf+F+Gr
	ELjZWhJQDr/BXQwOBvMfIRSFJadCIgrRVfFjwU3pfB4K+t2eqRA2mUamzbrylri4lelDgQ
	nXAXkysCVjEV7KqbgBYUGeehChIKhqU8NUqFeB9Pha2zPxBll03pFCh16zVvWJfRsXmVd2
	LfiLfsEr+EGbkWlenULiy1SOQXeWRR6MgOsV2w1S1pJgnuNFVxuT65GMLCXhOWuVRe5HB3
	48mJhQgjbKdvnATfvTSbDRefZ0Ojo0vAv4Uh1FgsPEEvzkQzJeOqbUM4PbzvZw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578778; a=rsa-sha256;
	cv=none;
	b=AQcftbThjlcAphqm/xXacRy1tPQHBBqNM/NRaE3lHocdPnGmPHWyqKE3GK63YfK+3/VhvO
	hZCdSxLisulXfUUv5p5fXZZAMo9bbuSs8pm5T2iPyNc30G7r6ikcTQj2ufQ2DVpCOw6jxS
	jwBlPeVVzq2nCl7qS18fO5sc/q+T26LExOzdBhjO0kfxnPBlwzc1f4gN69q7k6vTBeGgFT
	moXsSTzQTe798ZFu/VTL4piXgBCrsilftAhx1Fcpwz9G4pc8kY7wmDdlJYtiqZTT3K6lex
	9X35D5/xdDbEEZx3cgLxWUMuc2QzsiJSy9FEN7sBeuOPB4LulsN5dD0/by9zCA==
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
Subject: [PATCH net-next 23/24] can: peak_usb: don't send uninitialized stack bytes to PCAN-USB devices
Date: Sun,  6 Dec 2026 18:37:28 +0100
Message-ID: <20261206173931.2992820-24-mkl@pengutronix.de>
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
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-13-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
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

