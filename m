Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003079;
	b=pSPb9TFp/THWqxnywMctLweCGoAFwaU3vxfxk6mFXmZlXOjcpYS/ZdwugIGONR4tz9oH
	 MoParSKur32S6cycOgNvjvyyNDDjDpTIymDjEZkrxY53AalpLoeSS/wmUAG2eVQHUyZ+q
	 dhC3D66S8gqXxeWgkAtRoTk2bzDqh6fURrH+iJaNYsFbTGocvW4at16Wxb+VKId4N8FJ4
	 5LUZsx8Iac8QoLr3vS+VMiEVgGv1r554VISqklIQz8Qd2kjzsaD00QK2dZfg8ZCelBIDV
	 UyUJd1Bc5UXmv+s8jHay1skVkFQsSY/J41nh6OGwoG0y/ZYwFH7d/XSaBp3N06DhqXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003079;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/cRDhPZymwep1E2e/nWHl/lCwsIKTsKfpSw56EUBd4=;
	b=aENfMxmQ2DlyoVWM7/qTkn2sHKwtf+NE/uMRnlWb1QBuDZz4oqS+DmJJEcnUuGkSXq8y
	 lsIEecuyH7ymi+MtSG1KSDDoTuOF/4NbY6sRVCP5sZN7kwomlfA51OoJnYdpxPg5Rjj3H
	 1zPy1/+zt54BwohFRU5SbXp+ZmUKh3AmjWQUv2pTpjDrCFWHbBoKuew3uorb10pb5EqiD
	 hKbNguSypvNs9mSpcWC8++r/jnmSqs4xLU+70fgLUDLqfWSLcb18IIeUYAqR94kEyKCNw
	 2xytWR29TOVeMknHqI4W0/DjGBOJ7AK56OcPOySu3v451JjEUNrsT1UjSVsDp4dSQRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmRicuGP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A36606A32D;
	Fri, 11 Dec 2026 15:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmRicuGP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003079;
	b=P7wAODbrlqPgIhsku2uUwHmcWKCSyeoAngJJBntU9Ck2Fppnts2R5vpIpwGhY4vneEH7
	 2BRE+memNUpECiF2Y/fTyq6ENeCeFeAXJvuUbzUk/jKjRPdJYU36UEi2p96KG28kOtK9w
	 SSBBbQHVkvBufJyy/EM/JuRlAVk+OG/oIt1dDk9zUBxJWMjdQCa89To82t3zpN7WAvRNB
	 tIhagjHs/ygLiykogKkqO1X6L8CGtMvhuTtp450Jmec8yCMlX2txyxFofWzBzxCEuV1xs
	 519k93NOPgYHH8IHUumQ9wvgzjJ3DF5C9XP083YwDrSImeA7VTljsqgU1dPcfkV2LeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003079;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/cRDhPZymwep1E2e/nWHl/lCwsIKTsKfpSw56EUBd4=;
	b=swrr4NMoOdSwLRNi3riPu+sD3WUMaFhMSn5bsGTZIikPlhwyPs31CA41WexDiWLtM8mJ
	 GTVoV4+rCda7B6Yn4N53dc4GwMTJhZ+747kJmsmBMs0dTzKQ/iXg+Sksbwgku7bE9jRtk
	 Q7NS2PWGbSDC8aXxq3H+BjctYxVsoyRKLKISHTGnde+FhN3SLvMvXDF+u33R0zeJPUS9h
	 6v7x976SatkT1cujHWDeuELWvnHiV6ftR+nMIPqNunh4XRKihamYKjrnElIIWfk+suWgc
	 aLkg/s4Lfi7Py8YFsxKKPiPRUiX0NkUVZCtL3g4BPJI2St8qwmtOFMLQmjzBhcMnjhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1034E1F01567;
	Fri, 11 Dec 2026 15:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003079;
	bh=F/cRDhPZymwep1E2e/nWHl/lCwsIKTsKfpSw56EUBd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VmRicuGPP0E9bESm8tbJ3Ul/fgjorNTrOQEcRo1O0WtpRzuCk7sdMcrnmxlOUK8FZ
	 iMdPTuudIGcvkOFmN0KgAsS+6Qzh8wHLQ68s+f2gpYSIT0/sMfhUkrQsUwsVLDO2hq
	 w1VJNCi6gKn3sqlGVZdcBZVr+NZCUmoj2+g2Jo4/VFplZcuMmkil33qU3nMwtaN12V
	 92cN9iIwVFswIVbcY62zBA5cWwshyQ5kkoegMk6+RhwSORwETxNCaokoEHx4hUUi9Y
	 /ZHlkO8oiOEVyoH0twrWbTKMiFKxhqmAetFUubxaVCzkia512znd3VhBj+ALuiyMeE
	 3Bdi/DqAPhPHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C20464D89E;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:54 +0100
Subject: [PATCH v10 13/15] can: peak_usb: pass the dev_num argument of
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
Message-Id: <20261211-canfd_check_channel_idx-v10-13-dae38e6429e4@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=2050;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=ikokprHeXPBbLWwb4pxghMYjv6hSDMCgOnT7EvN5W3w=;
 b=/MbmrwOhcd83hnYm2wZKaOzjZTCvtmXF1eTElUrLCcv2dGoC3ge/S8NM619sY6B+SlgvHsvoN
 uX4cKERIgd7BPtPd3J2At1TmheO0G4lNTXmrOjUnDyaaTpEYgOJ1w2N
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


