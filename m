Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516068;
	b=1jUhD7WbBtKOZXwoz8OP/jRN/3VvwicrKXv+i0aQ0edSmP1O/UFjoE0FuN7aRmul+frg
	 Qi/CoqeoFz+i9RGJAZoPSZ2KCjyxLDz/YLPJXHblKgdQEzc6QFkPDYtud5NWrIJSxth+T
	 EHoJhcIvfOBASJT3X1w/eXOieIW7ABAWSlqp5vuunVbDW7cuHlCdfdW4j3VPfhybX+USU
	 zcOD7nUUM/d2GsUyNijj8Eo+SEiWLepvEnBDscvdkpkF5l38+dbA3mbep2qrAeQJdRFPW
	 MxIDhd1NlONfo9NrK4kr9WgEGeybZUJxBgzuoGdmzQSRaZ+Bjbd6lyV2IyA5UX09hoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516068;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/cRDhPZymwep1E2e/nWHl/lCwsIKTsKfpSw56EUBd4=;
	b=v7eqacc2pX5flQnJAMfzXLld0/kiUWY87kRLxnDKxh5yEErIbsHIDwyrPBF0ETvYYdwS
	 t+llaFR6vBFjqa7CAsHWoxD2kdG7dG4jTdSg9D2cAGa9qFVMifWwwPiOGivFK+rCZsGvS
	 RtozzPRfPAVzTNZiwiAH0qct1x9CvcMTQanQ1HH1U4tv0dKPWEhbGhzrfI1fCcEA8QDQ3
	 cbhXf7b3QYHRPJbfCj0ptWA/v8Vm1d+YLIYGRMRoRxQ6mhybpGA/jbIhdT2EDmigTgxT9
	 LQMRHxC1Y9fWjpEgg2jOWgWvSeEKb8pgj5R57L9ru0y9viUp8kpqcl2BxzCGrmfwUiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEvZjnQ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88847606A6A8;
	Thu, 17 Dec 2026 14:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEvZjnQ6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516068;
	b=2IdbcjFhFX0oAujIR0WJtQqIFVCU+/dE9T1meQy5CyBSgHAOlWtmJubuEF+8loWYIokv
	 aqawlDOMVbTx8G+b+lNyUkLXL6zhFEEF71tLiEf+FxawRcOObA80t9UaFCU/ou0sO5cTI
	 ayZXvsMDx32AHLOTw8oiPDhh2VFgG38Ppt8RlhxyBDgwKCcYi4QbU9bjmxs+0mX4MvUJa
	 T5QHXcISl8wI5AauI62paL4S153elZglVeIqQZquZY3DXnOchSpaBil9UpJS3+xMhxNWj
	 EUlYneH1dMFaWDcKwohEz+OFpMPaERWE0Q6+p/2TcVqwSOkyXJ/TCjUKjlpuunaqIYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516068;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/cRDhPZymwep1E2e/nWHl/lCwsIKTsKfpSw56EUBd4=;
	b=lLhnQRMtNFXAOBnMqm0/lLYq/Xmc4BAcU6Ws0Qpk5akcSapYmhSNb+kjAV0hxNQVEBUJ
	 Sy8By0RQ0TyAi455MkophqGrPajI6dua89D1IIcr8IlTGDwp3GaIdp6luzFoqzefh8ZEU
	 z7vwUuidDFYjNR7kNe/QWNLwLan9s2PMTEKCMecz0BbU8yIURE5Vfh4bWPUsdE21uPjOJ
	 Q56XqQ3qzWBQK2Bx3noXi7XdTpUiNaGggHhxnBrh/7V+d+dNAq//h+UgZiN0hn5rrH7wJ
	 YwfToHSoGDf4sONPhsAqL4PLHAeKWL7GkG1ooDApTNh4nk8otXj1VSB6naw2NYr/FSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FC8B1F01570;
	Thu, 17 Dec 2026 14:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516068;
	bh=F/cRDhPZymwep1E2e/nWHl/lCwsIKTsKfpSw56EUBd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NEvZjnQ6asZm7liTmM7/gqvBSmh9rWRMhBBppfifEIOUR1K+2jBqqyLgQCqaZYPu9
	 DUrZ0Zvycte9cy3sr5a0hSQmaCd+mjI6X4eoo/830zuhqeDx+mQpJqgFiYbZA+ViGG
	 uYJ7jJEb9WygEZG0v19+QjC5y/ysK1AiEQUxGp7KT/LWX4gzNQ6IEp/MpoPtz3v/A+
	 039v0Mj1Iu/7CFfpXtbVT/9glUW9WtfA4eSIQawEENv8SgsQiuc1Aanix+lH7jM/lX
	 lsLR1+KgpdOijkGc4OA79W97H0aGnSruSyyikND4ncEOUd8b5yHYtdC4C2wQzac7Iu
	 3IyEtVIM4zeLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D658D54D36;
	Thu, 17 Dec 2026 14:01:05 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:00:59 +0100
Subject: [PATCH v12 13/15] can: peak_usb: pass the dev_num argument of
 PCAN-USB Pro GETDEVID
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
Message-Id: <20261217-canfd_check_channel_idx-v12-13-adc1da3ca7b8@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=2050;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=ikokprHeXPBbLWwb4pxghMYjv6hSDMCgOnT7EvN5W3w=;
 b=8glQGyitnXgW12mmrBNgta9FjTF55uIPiabTEBRffLSLhgdfUwmKlO4fm3RFVwFAEXCz9zQHZ
 onabF71UkpyDS0YLwq2S+do4zJJ7jyyX7gEQxtVYgR9QT0iHt53jP5b
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

pcan_usb_pro_get_can_channel_id() builds its GETDEVID record with
pcan_msg_add_rec(), passing only the channel index. However,
pcan_msg_add_rec() handles GETDEVID together with SETBTR and SETDEVID,
and also reads a second argument with va_arg(), to fill the dev_num
field of the record. Reading this missing argument is undefined
behavior: in practice, whatever value is left in the corresponding
register or stack slot is written to the request in dev->cmd_buf.

This value is sent to the device with each GETDEVID request. Moreover,
peak_usb_disconnect() clears PCAN_USB_STATE_CONNECTED before it
unregisters the netdevs, and once it is cleared,
pcan_usb_pro_send_cmd() and pcan_usb_pro_wait_rsp() return success
without any USB transfer. pcan_usb_pro_get_can_channel_id() then
returns the dev_num field of the request as the CAN channel ID, so an
ETHTOOL_GEEPROM request handled in this window makes
peak_usb_get_eeprom() copy that value to userspace, and cache it in
dev->can_channel_id.

Pass 0 as dev_num, so that the request is fully defined, and a null ID
is returned in that case.

Found by Sashiko AI review.

Fixes: d8a199355f8f ("can: usb: PEAK-System Technik PCAN-USB Pro specific part")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index 35ea2330f11c..4db251c0b0f0 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
@@ -435,7 +435,7 @@ static int pcan_usb_pro_get_can_channel_id(struct peak_usb_device *dev,
 	u8 *pc;
 
 	pc = pcan_msg_init_empty(&um, dev->cmd_buf, PCAN_USB_MAX_CMD_LEN);
-	pcan_msg_add_rec(&um, PCAN_USBPRO_GETDEVID, dev->ctrl_idx);
+	pcan_msg_add_rec(&um, PCAN_USBPRO_GETDEVID, dev->ctrl_idx, 0);
 
 	err =  pcan_usb_pro_send_cmd(dev, &um);
 	if (err)

-- 
2.53.0


