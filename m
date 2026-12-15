Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347908;
	b=Uap8dDtSRFP2d9R5g5+IJTtvp6FZlfjbW6BxAOhz29cRBfLTin+rd5rfK/yHJSk5j8it
	 ikIcsjV0bGnBlUz/isNMjscc7zN5V5MHNfxUHyRn/udK7x40+dPkfH4bMEZTRi2ZVu0U7
	 h+2NBW6kfdNzgc5hcH2GJfAub1a1kWRl7AvAv7AmL1prEt0snVGiQFC7F0YFKta8NV6cm
	 Wnhz+7J3wt+vVEyeO6mP9bpRQjMRN9yE5Qfm09DysHB1h+LV7F5bDE/Gt9RQJ8TIznzDD
	 k0LXAvWgI7eunyGaxHLUu0Lb+viX6CkY3d6naLzjZvtFQPfSIEOybFR4zoDpudbgyyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347908;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sfCcgnpLrcPpJBlcprPjmLJK6xochvp5yg7zjhB19fc=;
	b=EKmFJ5as9P8mhU2okRs9DgUyqfwpViGG0wKTZ/qnjQQapkud5wFipH1S0ZTkuANWuKH/
	 6WE88Vk5RAcWK8rNYkMcoPpn1kcwL3/Gfdx/ffQ2BX0UJU/61QpF6PazCT5krv3jyqOIw
	 ub5qNKL926uWMn0MPNHi8pEmMsJgtzAPzsZh5LB+np8ZEwuKrvdrd12znyvFE+AQmNfTj
	 f2O+P2aYYDk7VfyNRdCPA+Ea2KfsZT0dNzvxnwaU7kH/TWsVfqmyTG0dglPUBcF3rCTF3
	 /7Z8dd0mpF+PI0ysncXaez5TQNX0RskgP3t1GG42XKHirZ8SlmP+JFfcprpd4n/AEgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTaBuCUq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F39F606A68E;
	Tue, 15 Dec 2026 15:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTaBuCUq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347908;
	b=VKpNubG5Be0D9IJjBKvoyUiHNrKRym5SP16b4N0w8kQ96PhZxJy+fLHEZ+JOf2FwHC3x
	 YaJW4Uc12MStx07lU1NJshUrLkdTY5HrCBxFscmEVkWk7/5ogpgH5K3ickMG5qMrbNB68
	 6TJD/X2rhGts1cGV1k5Zos68355iroJjMR6Wb8oBkK9bIfTKQXcps3aPTRniQDnNkIq80
	 x5DJ+KGEt2Z0CC6EGf7TY+i1Rymbv0uDm68zLw//YhMV3teTxlH/Fra8cak8MskgP+guG
	 /rRf93cX+3/ZMsAhVsk43ISAO+UwAazy7JwfvK7rplL+jHxBDb3TK5ypPpkBlFqkhgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347908;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sfCcgnpLrcPpJBlcprPjmLJK6xochvp5yg7zjhB19fc=;
	b=hdpx00rwXA8sG/rf5k1tpawp4tYywORGR5en9+beZFdq0jJ6NDQg6ueTZ/XveP5/rGmP
	 mtEZneGF607wkNp0n2wRAdJ3xXJaQUqlEdCu/mVW/mlEW34bckmRepsUQuBCR8PsgS/fl
	 jSiASpMMfDPiPvs225TLbXyjNWj5BQLPz6rq3IfrvUkmGKOOFUQTurU436J33Lvy0S4L4
	 yrhFYzCJi2yjRkcjgXHUf3obyiEm4+uC2b+ydpA99OqQrG5dyZJ7ct68oBkUjEHBWdIqN
	 qjw5gZLdkQkZbwL0KaQYb7R71XWXKO40eMH4SCWksh0BfbuvmPk3ktADtSCyZyuFgaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAF6B1F01566;
	Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347907;
	bh=sfCcgnpLrcPpJBlcprPjmLJK6xochvp5yg7zjhB19fc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iTaBuCUqvraYTrX75+X5ubU8AIZmrXHEdAlcS/DbF+1JygIUXq1O53HeUchTPsbzc
	 Y6uHbuWpyb4JaSNtKAYr70iGyBYv4+7jmaM/7m+i6opuMNu2BJh+J3K0d9QyitAruP
	 Dec+HP39JadfCHQKMQ7rQG8Y8jGI9xCk7ttmc3o6e1ac4aFYA+6exTxH/Bsog330Z7
	 /j5pFIZJCgyQd5bHD26YtUs4cR/HS+DS7cXU9oUHZ4R+D3IXp74wbdi6HzFe2wswdM
	 uwL7jbBbCYPHVE5zqCQohZtGaqLFmNtJMR3UYqmQG6vcC053wqdQ1uIY8/IfXls4Im
	 FdrYrWw5SOe5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5347554227;
	Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:15 +0100
Subject: [PATCH v11 14/15] can: peak_usb: don't send uninitialized stack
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
Message-Id: <20261215-canfd_check_channel_idx-v11-14-f90986b7ff65@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=1921;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=prGPQghCiYsSfZmgCW6x7b/AdkRWcUZdJGJ/DFQzg28=;
 b=y2Fqfb6MdCDAk3031zhPq0ci7ItUGa4JaCf/A8YhDST2AsduVzl8vymsxUPIghGWnmgv6WNNW
 moMPsK8JqTWB6+3sCiGwnEW8tQOr3auC5iWC1jiNeP31AR26r608Gxz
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


