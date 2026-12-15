Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347909;
	b=aL9zPdWOmDi2GsuPsWGwnuE4g0GlNhhIEFM01gj4LulF+0rIfnX9BxRAq/UY3F6Gc6D3
	 dCtLN1GyoJt26/cU9E/BfsrD979+R7xIfptHnsORUwO9i4NffMqMiqqWASC3oPeyPLHf8
	 XI4HhzVXjl2dWl7rZH0VEfN4ty2b/DK31vfOUq19KCIdzmrI6a0ibWB8BTDaxVLvjTl++
	 Rvkq4dqxdqsr8yqfK5H5SpoKJsFY7El9VAwnPMyysSoT2Nd4GcXd1FakPQYAQubhQ98BN
	 /RfZEAr0aGddVfMgP2fCc1F42hcvYGL6NR6QsVUqb7QOWQL46dyauT2gyQHBZec1+tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347909;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WhshtjJ5RQDj0XIBy8ujJg8LMzgCFBzIUc6T48bSSEc=;
	b=mU24LKviV7d59P7rIc0cJ6IODKOZxM+PiZ+mruHv2dYHyVquUa+ygSnfYlN4QGiXNfHm
	 lIhCRVfm64KgRbnJ0HVZZQEKClPDO9vDCzlOBAPNHBUb/QLUmPaezkbvmIw2C84boqr7V
	 piRM6WtWHThOYJrujDoVAO7de9kY0pPINoyij5I7kWp9fbZS2NNFrF39qW1E0wU0A818J
	 r4fhPEXQbKk6XPd7Fc6jorzjr+/GJ+JYsu0sLH1QrTAtgOrWqV2ztHpa7fyVhQRpzdaAm
	 6jZxldZdt6/OV2+g5TkY2sLyBhkVm6lj7rVlrh1btjwrhRaiUB9cvjFpywvanY+BawQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cjdyz948;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AE460A262E;
	Tue, 15 Dec 2026 15:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cjdyz948
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347909;
	b=re5jeIP9vQFateNZdDVsr4ml5ia1BSTUxSSFmTX399MlwdkHlrthRh82NMWZPGFBAheb
	 CDhxlV61HTy3NqAhLIfLHxSQwadpm77YcW/X7rx2X46pqjz7w69KJ1UehMeQagSR2ks6i
	 6saq1Choeko0UhgZdP8J/qZjbny7VArcYGAOyfo3clB4rVZomWSC2bD5oP1xGgu5yHbmj
	 sEhg3RF/FEf7qXQJLEn+Z08tG39N21Ao7LxvtkiXNsmf5xM+tyIlkEFDEENMaBzxvvbu5
	 HZG1HZZOdYeRiZLuIsNWw/1Z5t6uASjmY6pi6QfAyKOf47Jojbu4b5vo4m4yRzSsOCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347909;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WhshtjJ5RQDj0XIBy8ujJg8LMzgCFBzIUc6T48bSSEc=;
	b=ToS0DkXqmyEG2Qy8aVx1V8HC1efxtdFjnJMEYM4nqS9w/W1t/eFGAVmE/wdFd8vdzu8C
	 ZJC5tSFMwp8RqttMqy87+UUHgCTPfDsTIL5ysOKp0BnBIFnoTo74eWKRhc7ksxduMu07c
	 /wXv9PUWzJeNOdzciGyckx5uILX+xAT+4OFV/LJbPy9C/EMj64BEdIzCYagoU3yONEbRn
	 HeSPRJV1x5UDRM/RLQ3A8zncRuJfyA7GJ6qbVAFjXA0KyIfh8uK4t7oBk4xAKe/yEuVe7
	 /gqjbEw/sRefhNWnOZpF3ymnFzauDpJrWjg1SBJf1cv3Vx58Qv522zSXzrLKxSA0Qdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41CB51F00936;
	Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347909;
	bh=WhshtjJ5RQDj0XIBy8ujJg8LMzgCFBzIUc6T48bSSEc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cjdyz948OLR0PDNKyOu2svys03mZx7VeQ8HXp7u293ryY6Oz+ZsjNxAYs/Cnwc33z
	 jtfErr7b3UkyHgAfs8ww4zr50Y9zsqAm0sDJbiVxTQyz5m5//QtuioVn7qui6vg2ZR
	 U7fOWA/JDgwA0IwOwVyYYfaGbEtx38fHuKuxzYNw4R4ZtryD8Bwi5RfDXR/7Urvoqg
	 ZMtiHEreSnwbyaATdbsCH0Si2AjVWsrF5+vuBGP0AIlU1e0q69RYHBt+pyX0MB7EXs
	 V/mskT4EjjT33Vmr2K3sZbi7gcBafW2CpHqyoXqPvUQJjNuz2cYpoSxgDGMfYswm16
	 F+KOp//gLw79g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE80F54222;
	Tue, 15 Dec 2026 15:18:25 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:13 +0100
Subject: [PATCH v11 12/15] can: peak_usb: don't return an uninitialized
 PCAN-USB CAN channel ID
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
Message-Id: <20261215-canfd_check_channel_idx-v11-12-f90986b7ff65@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=1561;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=yQSg3gjCKMRCXDhcsG65Z2LMWM8aqJTXfupAbrTOGig=;
 b=4RmmiF436dSPblHAHotNKlSkme16+WO4C7/9t1m7ELBbj83ObNx960j6TaxkZgPu/nmTbUoZW
 55+YOE36u5pASb+dK88uUIjCbXW2MjRLJgVna6xZeNywCXZrERssGxZ
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

pcan_usb_get_can_channel_id() takes the CAN channel ID of a PCAN-USB
from the args[] array, which pcan_usb_wait_rsp() fills with the response
of the device. However, args[] is not initialized, and
pcan_usb_wait_rsp() returns success without touching it once the device
is no longer connected.

peak_usb_disconnect() clears PCAN_USB_STATE_CONNECTED before it
unregisters the netdevs. An ETHTOOL_GEEPROM request handled in this
window makes peak_usb_get_eeprom() copy an uninitialized stack byte to
userspace, and cache it in dev->can_channel_id.

Initialize args[], so that a null ID is returned in that case.

Found by Sashiko AI review.

Fixes: 36d007c6fc79 ("can: peak_usb: add ethtool interface to user-configurable CAN channel identifier")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 0b494b89ba72..00e608194361 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -386,7 +386,7 @@ static int pcan_usb_get_serial(struct peak_usb_device *dev, u32 *serial_number)
  */
 static int pcan_usb_get_can_channel_id(struct peak_usb_device *dev, u32 *can_ch_id)
 {
-	u8 args[PCAN_USB_CMD_ARGS_LEN];
+	u8 args[PCAN_USB_CMD_ARGS_LEN] = {};
 	int err;
 
 	err = pcan_usb_wait_rsp(dev, PCAN_USB_CMD_DEVID, PCAN_USB_GET, args);

-- 
2.53.0


