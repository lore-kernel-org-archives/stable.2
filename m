Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578782;
	b=a7InD6TpLjE2yLd5GcBLv9cJ8VbuL6CbYdEY1oLXGjrzuqPRwsTcHPJTviKgMDG9IfAm
	 C8J9k1YQzkEsaqbqhlfbritvulJC61An0puut/3LyWZ5zbpCMZYP/DLeQ+lFpg/AJbZl0
	 Lg2rYC1Qv820+olE+0q61wrj+2FfCs17B9J3I9dPJ4JgLxUw1KxeC7wR1gxOlYiPs8GHO
	 G2ezsJFsPj7OMoIYtHvfKN098afRMxBdi9TU6+fTL5nH1b/44qwunSuS7FuEb8T0bJJLo
	 ibJ7nG9XWbOj1wgrOocSwrud/Fh9JIUn6YmU+sTYHwBZlRaiJ0LRqfA26gnt6Dt9kSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QkIHyaXIgb3Mw/mQsUUn9y9ISQsLrl13iLF+mUIFLCA=;
	b=h+/+MlPyHFKDIsKloXec8tXgu94+KT17bZhbahQJDHRlAt/450ugmEgbdCvzOC/a2bgg
	 vQL5mPJaH4mLzADAT2rbLltYW7xBi5HLJmqRWAkRww/mwv5QLFurrJTspGxEmxaSZhyep
	 DaeXhJp89a7ShujD0CwFaf7WnZXWAW2RQv9qSG7KJ32pCNwlYuRGu8AP3F/0JPFUQDxHI
	 HBnCrrBk0vS9ukxASoSxWYmlIYD+UGtEgEgmwMkEWnPiqlP5JB2z4adxZJebGZktlG8Nq
	 Z+CTVWJhX/R/WkB4Y5MBWEoX0eJNEa3EUF7F7ZIImm0Syj4KOgywMAPEIWyf9k9+TXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=blUM7bwX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4736606A69D;
	Sun,  6 Dec 2026 17:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4736606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=blUM7bwX
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F4184205C29;
	Sun, 06 Dec 2026 18:39:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QkIHyaXIgb3Mw/mQsUUn9y9ISQsLrl13iLF+mUIFLCA=;
	b=blUM7bwXFOYjnAQGZVYNIDFHr2Amw4Vzc1EEQKACjNsIcTuZnaMzS2t8tzcs59dZWVZTaW
	8I/fTLYAoyD9HIUXgxSzP2v7WFdD86bYklJCwjH0Gq12xS0ZaYb8Jn7UtTEEMXymbOQVBa
	Maf4DmbWb9TgHtGlRDoYU0m3YygZz7sqfkDbFKUtWAncitCFkV2VzofVx2+4prsWs5cMdu
	z7VVFd6Rk6KqwUTXJekBVDo7e/Zv+sKFeqc79PAsYWYtYywJVXtrG7wk2GKlADSNuW2d5Y
	+1OgpDTLMK1kY6viS812HmIUGmc8LJF4modzmAh1d1plPRHZJJ7+7WRMAB6Y+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QkIHyaXIgb3Mw/mQsUUn9y9ISQsLrl13iLF+mUIFLCA=;
	b=T9tzC4uXmHI5Hj/jNKq8758cSTh5hg9zPs1O8zWUYJMrsOE3dQcPmCWH9SOXAkRt6+XqOe
	7d6LuA9dBSskfMnx0gOkYtMJFuVJ6NQePuW3RWSQO10Icp1bEBEh6JfFhYnI17kBTkjq1J
	oC/OyhjNymCSIibLrC8Dd7kElQ95rOFMAWaO2nEf9NfDUheBkRt49CMzWul3QKKA8qCLBC
	SNY1VPVw+Rw2nNYj8Sb4wImrUqM4bunGOk1dgGsrPAKcInFKEC/Cws2F2sDUZi8MOZOg7b
	9gtpsajTu0cQgxhLo1tUyErJbzBnFXZ3MH3LoxnsAG/SGFEid0NixMnZZnfDsQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578778; a=rsa-sha256;
	cv=none;
	b=JyO/+vLotTqX0ZUzwz6W03cFNmlkJTk+v38w3qLKStIzAWvF4vA2Q84rO7F3BovcE2ALTy
	n0E4bUwdSLtuMYQSQ8MZMKyXe+3B1hNw/HdytbbiEFV5ZyP9a7e9rwW5lGeyHIiP4jEsVK
	KQp+/Ume7FDKnc5z97cq9JsWoRfs27KXHDIe+9eZv2WYNVtRvFE8LBPajsNSOlCpjV/iEB
	Z6Xcy+ZAO2QwkwyUOgsgO0iUcfXJWAYFnzvY0Y4GYDIrdghS7SilU57ua6C5UJU/xDIUox
	d+7qH9Ia8xgBEByc+sNoo5sHdXaH2ghtJBrxulNDKQ5nnTYVXlCBlcuyvV+eFw==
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
Subject: [PATCH net-next 21/24] can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
Date: Sun,  6 Dec 2026 18:37:26 +0100
Message-ID: <20261206173931.2992820-22-mkl@pengutronix.de>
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
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-11-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 6d423b38e9c1..fccec53b8440 100644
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

