Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003079;
	b=2d5tiq/IZ1nrT9IPSTHs2W9bMf1M+MuBRmzmi/OxiXZuctjBObo8NdCJSnGd/aTks4cc
	 hY/58g/DzDdMzfKBx/Yqo9bKqoTNH0oIA8wsDjl6YEKG4OSPzwOePsPoc8MdjLOa46KwA
	 6lNnW6UWJ2Yoc2J0rrarioOrLWSrkC5akdtfTvL+Kab5t1zKJ6m9uWXzq3Mt+hiWYND9j
	 WOWeElJQpgSm3/utpMQzK6Lk/gCftg23UR5WN8KKSNnnk0Hq+h9o7W9kBKoQgIR/6jMCl
	 8mJosu8R5jyRVSEXcoVJ63+/qh74QgMsgJwWf47mI3YGZvnfjX+Y3jJmagECftu2FHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003079;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wZjk0wjDOlDNoN4ZsrMwqlumXuaw397PZSjGy6Wu2Yw=;
	b=ziduZIUOmZVFXTK42I0HeJYTZtGPlXY035YvJ0UuHUFCbS7oxd53gUrxItub3GCoM6+o
	 0ktjTfMzpOad/myD9vs7a+7+/KTWdSGrAU4yLhZnP4j8YLDZ5A9BivX7YRC+WMaEClyc0
	 XONTUFKVc2BuCdBzHcQ6jFZF+Q7V14ZiqvFIeg3wIYYCg1HbbFJs4uwU0DjH1ZBVaBWTv
	 FZjuOoMNA6cDYK3Su0TFqy53Z515aIT+QbQw7e90pF9J899NvK9HqOPTcKLs22l1mhN4t
	 XFu4in0Egc66Wa3JfzlurE068maCmtXT+F+RED0a/DoDnqaShm4F6GQW4kgGXitq8gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc68a75g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D589F606A336;
	Fri, 11 Dec 2026 15:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yc68a75g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003079;
	b=N1Een6Rv4W85VoeDG1meVtGqKdxL6d7eqImKpRUWSYCQ3ho9nqwShvbkLw2QImYfMqrL
	 MY3nBBT3N3qEoQI9we+W3+PDgCeMSqWLBTUR3PNCPIFBK72Awe9whS1U3zGgARf7T1Nk8
	 mUx+7BN+FcaoB1vf6tysOet4DLGt71hdYQ3Ki+CxOOhopf7OoZVfSKTOogkz9XWyJB7Rx
	 uOmQ/b6P97fX6n7ZeQ/oogesPujZNhP9NBED+2pFi+1EqR+JAWBveHUoD9hsis4lPa/iG
	 7SYNsdeqUaF1XmpHY2Bo8t8QAvA00iEALznK29RV/phaVmWq48ei5byw4DJs8kiSMnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003079;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wZjk0wjDOlDNoN4ZsrMwqlumXuaw397PZSjGy6Wu2Yw=;
	b=XJUGWJ2P1ealS5XbfnUYSG4ovBVUFM1BHXfHpXSIjoLcpD9otdM3NkSD+tdRm1112t9k
	 qH0XmnKf0L+N/pqurHJ2schN8A4IvqjMlCPYEmBngyloa2nKBlJ20DruTgJ5LSQmmzXwf
	 dDXj+7VEFOv/ais7BWUr5rmT97U1d/8gp82Twd+Ij3VIz+fT93jZZhOuj3MYnsvny/hPc
	 Cb5gWJMk6vufaPLxPtHG19r0U36BIjdndNTD3o6LQw4flTlIMFU/p0Z16P2uco0o3RrCc
	 4UQ2R1QMc9boRENc2B1RjTTVfjCslyo0uhrliz25c4LeRtToGVTN8A6ybmC9BnpPg2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4102F1F01565;
	Fri, 11 Dec 2026 15:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003079;
	bh=wZjk0wjDOlDNoN4ZsrMwqlumXuaw397PZSjGy6Wu2Yw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Yc68a75gC4dULtI8FxmTtiQkc+4ysRRpwuE92QB8ox+YPinWlQasmgYfe+24Wr3L6
	 21KomOQRrl5hWDyd8SX2WsctnytgerLLWqz2N4gqPBSXAMIHkjTn1wYhLjOadKCdRN
	 irnKZ11lO781IFHi7CrBC8EahAjsUhD530pDzu6lgD2dBzujcGfUc49PrazIYnYS+g
	 EIPceJ3ug1gZyRti7uEec59gbTefaoqYt5MqfAqpQK+Ch8j9EcZdUBGqXXVlF+Llz1
	 qWR1DBo9YxJcjXu2akVhGCszsVgbXXaLlsl4KAWnVSizr5OK2e/zQS1Qq2AhD5BE/B
	 RRnmfnn4R2v2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F5E44D89A;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:53 +0100
Subject: [PATCH v10 12/15] can: peak_usb: don't return an uninitialized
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
Message-Id: <20261211-canfd_check_channel_idx-v10-12-dae38e6429e4@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=1561;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=l1gcydzW7mFw7zW3ShxhwMpgBOjbWw/33w6XkHzAleo=;
 b=MjpC9FMkkCif6DjHFrUu+xPjEcVaT1fniCDweM1U5o57sqYKDAvGsrkAkilK+zZ5fiZkfKrZK
 26il86JhvtuBa/GjS9UAgm8RaUu9INJVOGyD+0Rx60h/8owu0pGEgna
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


