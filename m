Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796253033;
	b=A4dqFU7y/TtDurexLsgWObRED+fCgqrKlpsUauVLypShq/RnUEusgQYP7nShOfV69wTt
	 ee8Fot4m+8NFpOlKLuKrPrUTf7n/cZKX3Ne/IFn68o7h4YUfssqtMGThhnpdgx4ozGrHF
	 Fe7bnb9eR/gEKtHLeILuYFRTDAXzJLJsmB4CniXzoqaVE07cb7lw044Do0CZ3j46LCJEY
	 0Kv3owlSpqzw8OWTaLmy4saCqNkRmX1ULu/AnlQmGS4A5SotRHHs97WmPrsPin1XJPn3r
	 3RJFYKpdEEkWGybHIJffCFHQuZII+Zcx1LQWQl4pOMobbue5Msl5w/eGZ1g9JfuUL9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253033;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ki311PXtXhF6fOPBl9fD7LIpsJeOzplcQ9NbIU6JSfk=;
	b=hKrJVPeOCZsAx3yzFOlEGOkDKb4OPvi07OzA+bIe5TF9nOq9SINbLKjdKWg9dx9fwCUf
	 03cWXvsilDBNK39It8C8myeT/Cqvq3mm5c2F6V/IQLOVogp8wn2HLK+VTWl02sAweebNA
	 AVhmiBTh7vxBADJtRXA0IqHnqACdFgPtglbnVUInHFkL00znDI4v0Ui00Zc2z/wt2zPJF
	 hHQkTj2vVx2tLNyw3uLSFhd9QWaZVtGMQYXEg0rxf0Y4VuAreAo46dZeqw0kNsW3sulvs
	 EQIhRG5nhAzOX7qMX7rAv6XHoINlvHK+Vfbgo/vQ0TaYIXmMLAhbR2FvFG3UJhv5zCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HxDQwIUG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83BA606A330;
	Wed,  2 Dec 2026 23:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83BA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HxDQwIUG
Received: from pengutronix.de (unknown [IPv6:2a0e:1580:1000::2dff:fe0e:e982])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EB9FD2020B9;
	Thu, 03 Dec 2026 00:10:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796253027;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ki311PXtXhF6fOPBl9fD7LIpsJeOzplcQ9NbIU6JSfk=;
	b=HxDQwIUG3AL7RcEzAxnUWYzVlccimKteJe1V9XbuecaLyEs0flLBoxLkUL+8JIsr+Jq7Xc
	m9nNfvRcf9rPFtli3NqzDN3dHAP2l9+mokgqQfljN27tsx3Z5CpzuZ7qTvkCbfH5zK4jcA
	hZqmJ/gaxLcvzn0oqMvFeiCRPbq4MyeWt2NcqYyMEW3nnK9ClS2VlfbJaUjqkLSsx8KwrZ
	zfxFFU4Gfj39fcNZeFkTP1tD74PKQcxvAQeze3W43WUG7c9qa+eJROfz30dWO1uVbdJszZ
	Eap/RQBiz92mb1f53l660f19byXey58P0h2Fa58INMQ6qC3yRtEYU9pohr5JOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796253027;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ki311PXtXhF6fOPBl9fD7LIpsJeOzplcQ9NbIU6JSfk=;
	b=W9fTZuMs75wSzWMeQHL5fLpAFc8K1AV7N5akfN6ZGXGbPZSmr66D6d6Cv5xi0OHk13gbcK
	FpYrwKWX/6jykSUG/TvrlD4W1pZBcnOmbKE5b3CatKIXnqqLUHS+lZRibBS1iTrKDXsHzz
	GWLOz1Aw1yC5X/bnStfEU8XArFBc4Br8HOf4gZdikyS/zCOK65jICdHRE/GrvY06+d1PEw
	/BrrmZ6gc9QmeBaGa2zDnk2gYcJgLec2WOotviJ/Da3KbWChJGY2qW3qfD0jwaZhmTc1Lb
	ozmuBC6dXjv7a+4g1wCRR/rfSeuJUHJNB7xAcckKeChxfGSCNU2ofARqidlYmg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796253027; a=rsa-sha256;
	cv=none;
	b=KhwTGuUQhPyn7cNu5WapMWcAfUud4/lJcky28jpDBivJc7i0zmXs7dehiy/Ew22v0r9rkg
	DClaYzz3H7TdJa70DalD6AZadyJ4vKkQFeoJABqcBF+Mrke5Evp5VejQB5AnW3/d93hWqT
	UB2UVfoCOigPe0SjbZn7fCpnIBzJEAvJTEzAWCqlVRYvqWpehuC7r0zuAJlqLwB3OM3Z6a
	p66D8e4z2f0PDmCo2K3uQS/B0qbaYkXTq2eov7gsIGtLd0Xmot/cZeZ9Q3hUZ2+ylMHSXv
	vqHdhzJpiMz0Yc5SmPrAO6Rmt+kNIT10OXvcz1gC19MrHgmv/qukIRqJhbE9Ww==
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
Subject: [PATCH net-next 20/23] can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
Date: Thu,  3 Dec 2026 00:04:45 +0100
Message-ID: <20261202230853.2665144-21-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202230853.2665144-1-mkl@pengutronix.de>
References: <20261202230853.2665144-1-mkl@pengutronix.de>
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
index ff1921779065..83cf6fe7d258 100644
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

