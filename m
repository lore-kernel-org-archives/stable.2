Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347909;
	b=ET4x1lfXz4/Yad7o/U3ry/MVgGuxuCkxMfEMhPyA6DeDqwHtblbCoOSAc2CvnhqcNRNl
	 XTv3FG4EAeCXGwQ90F2KZOVOyLpJ4nlPqEWUvtoSNTWdeuZeZJcNMY6vfRyZJTouN9e6c
	 Act3gU1kS5n6BmN7ZWFjKp8yxOb+TPcVBh3VPoATF7U7GvUByP5GnoSU3/2075ROq8PPq
	 u9Qhq8Y3Dsc6HsvpzOipHB6H+7cnNYmcnlWK2RwR0tNfs2838xA2BsYHoi+HSgyUXRuYW
	 LgNBzNuvmQCp/+EC8HFg0lAD+swG19B8/J1NVWr86XnvCwUumBgJ37RD+J5WL7gsxhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347909;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/cRDhPZymwep1E2e/nWHl/lCwsIKTsKfpSw56EUBd4=;
	b=0iA2FSVYk95+0tue9bHtTvpcSojJW6RaWiRIhgDGe19sULipiVBC4D4Z2dZEfpPBhg4I
	 G1R6+FpZ20vTZs81lXySUrdQGjn8QxOTq2aaGSV+NZaXJORmJTztXOxx9jxTV8xdzTLx9
	 1QFpdcAQClNSO8M2AJrC/EYc62hz2HD9ozh4QRi78KP8DsgQiL8FNb5y7Ligz5rDMtw7v
	 VuVKrHSHSpjtvFw4ux1AZT4t8mSPlrU7wrn2yT9SGXFv7kVYUDJEekFrjCu021A2+EB1Z
	 6hs+nwEYfTjUICTSpF8k0CzrWp2qdg0u/+zAhBirBctTeCa/6oY5MwZVqYwO40g1jxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AThZN8K7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F0760A261B;
	Tue, 15 Dec 2026 15:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AThZN8K7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347909;
	b=ComOgoP0sN/y2RDacARjH0ZQGQrCu9fmfHTJWmxWRMnl6u5++q5jo44rvrMZv5TOS52V
	 DMQyXUMyaTY6e7KrV0l8wjlganc8NVpxNuphZbC+ZLfHBhSzkpXfjrEqLV8NVeL3IY4bi
	 pY4VaUb/kzlTbFgrxTXo1ydK0nsDG0mwrPWCa7mh7LTyv0TW0fa5EblXmpeBvf6cEzVP0
	 MvTSDc9IJMu990+tbY73y5xVJNonycqpjtlcu2VTbUgto/nXiwXsCUzjilgh4WEYsX4LW
	 WGDuy3kWnvEm737YJhJUwr7E1hVY/8a+frdxaP5ER7FG1JtzCGLbZu5b+xqsyNXm+Xg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347909;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/cRDhPZymwep1E2e/nWHl/lCwsIKTsKfpSw56EUBd4=;
	b=VkfqRfmBBE3wOJq8PcMqDl8w+de4R5mHRs+wOXetqCKkuEURIWPjBq1s55qoSRqs32+t
	 S/MuJSbr6RDG5VvnTCIwE/KFt29zAzIgfaMrXyhnXrltvv/uotlDbQnQUlnbYnSEnUUj7
	 lhG0HRLl263FuI5y6eOMvE3994kQrptQIBs5WPxSbFOe+NaJC8o3Jo1vCLQFvaolaCtHg
	 RcNiF62VzBIUivnn8DiMQa3gpakNVpMencBI2hP78apUI9cnsCesIoP6PGPZpOKy1AQFa
	 aIrHUe+BtsejNUjsLtkiqU35pAvZ6q229WwQv25aMTtu0agJlSKDuZEONP23S6ZGFHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D5601F01568;
	Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347909;
	bh=F/cRDhPZymwep1E2e/nWHl/lCwsIKTsKfpSw56EUBd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AThZN8K7BTtq0k3hEWGgZMHBz9kNDzp/0AUAc+O/OOsMiT3fh2PzBjAIt+OVMhktF
	 pgi1P0Zmk79xk0Jy1zjjUmf60O5F2Tfzd3qkjqOk/3+jaAjHzAfwM8V/OjpH6kprXx
	 I50u+1kgHgvkDw8N5HDI8eqV+qzjlAXNrK0gWTB9DJXSqogGAmaRpG3qfTgROn2Ilb
	 qK4h5qyhF2grIfNw+TGkrvXY/Jr9lFw72Wpez/pGEoiMpNq3kqjPpRgrLDMKE5SsAF
	 TA+2MeAICFfVMlKJhZjUQNE3YwWhKpLNhrsvl1NmGGDyKEfrdQKiQIW7XZzd+lahTu
	 QwRlnwFu45kdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B36754224;
	Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:14 +0100
Subject: [PATCH v11 13/15] can: peak_usb: pass the dev_num argument of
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
Message-Id: <20261215-canfd_check_channel_idx-v11-13-f90986b7ff65@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=2050;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=ikokprHeXPBbLWwb4pxghMYjv6hSDMCgOnT7EvN5W3w=;
 b=Z6QFNdQaRvjZhPU67tOAdsgL5tPbMHfFPvER9t4CBgQ1E1G53RbkQ32+2okUgou1fZ0Th0EYj
 M4zeVRwbfZaCoRw3DwW0xsFzvrkmBvpgV+dRpu49R1LTuOZWCOscqLQ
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


