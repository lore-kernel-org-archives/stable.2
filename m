Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516068;
	b=IgpD3ca8d7E20A5u/1v0Yuh/QHGqkDrOAv6NUDzjOWqdP4syMnc7uVuUTUC5lL5Lkx+K
	 nB17UOrzBjaCrvUtx25+yMcp0Sb/g3y2JaxYY5LD3U+a0ZMp1CAn4bkC/xB84/uv0iFls
	 GJ9id3JF13BvkQO5SSUcRUlk8HISJQ63OSmCVvF4PLLt3LoqHuE0eWQWI0+r5Qj9IF2sE
	 SNfubDeZDf+KyTL+55daM2lqFen4msHsrGz+CWQVNour2WxnalREZPjrfrjbYrPCeuH2h
	 psgx8JJwAMpFG3fHoZiVrII2VVUY8qC4J4f0cyE7Bjd2tuVWdWIHTc6CrXdp11WgbPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516068;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WhshtjJ5RQDj0XIBy8ujJg8LMzgCFBzIUc6T48bSSEc=;
	b=RLXnNePp5u6zoAYlnc93LwzqdmTOqLgKdZrBSJ15bX241ClwCjhq+bBsHqhU/Bl1gk4f
	 KIwJYo6QxNFp1GzO371IRJ0amTt/90D457LdTCnr5yq+r+8kDeql+bMexKeBRwbm0ZuZy
	 svzXZSygmJzDVhs5WL5wqPjDNZejNSgaHIvK7nd1h6IqSzcFozxRYSh57fvnckKy6xQuf
	 GUWk1q6NK/T8sf7KIM37FkOSXbXm4OdNkPBPQLZhS5BRUzKlXUUIgLXtAhOUHHN/TcN2v
	 XKixebUkQljlfPP8tLvCDElTDbqoWuxaitaLJhnp7vcOwQG+xcOU9RFNYqx4sxbtv7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2WiLjTv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6628B606A6A4;
	Thu, 17 Dec 2026 14:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2WiLjTv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516068;
	b=qHG/235z6DOpRGHAVa1ihNoONHwnCF83d/hcWQ5vhgj4damBMQX9b7mHHvK08ja14kmA
	 PV71m0qKLAM2Z62J7G+BRFOk+h0Vi0QrTOZwc25U6yFnZfT4ZpQzRGBqUCf739E5QO7F2
	 7n4ObydiVDjW5dD2TFVo8v8oTfefkYNcVAwbazJP8OQrOGNeQGcQ4/BAWwV9sQnc5CrwA
	 Tf6CcxY8unJymfEkFfiXP2449yz97xkrhO3OlmaxsZ7DRTz/3Mz3XxlHRTCgr61SXkjdZ
	 8A9ZREEHcQiJCRAEKurOWHUB6eGyirS3CIZYUaf1rqNTfs27uhUHXKOQQyYUv7moFeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516068;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WhshtjJ5RQDj0XIBy8ujJg8LMzgCFBzIUc6T48bSSEc=;
	b=X7lGOfBDV+g2gEM55mPKLetNm4+6IXsndVGYPFMajzucdo4+X+mm/53q9XJOVmFK9LvK
	 7BByPwPA7AF4MPsLtHSJicXcG/w1RpQ5Sw3C0AiUh7cYFL4GM7U0UhmHFj1Qo5O5lnAy8
	 K0TF3fBy2QZWvCMyEutXBgx3c617aPx1TdUrUEY3mBfTKC/JXHs7Kjvo0tCwIO/3wEjdu
	 Sg7IbPTA+MYEEtcECvL3JeptXo66SdO/F8MB6Tlw6mPuuMojBRlsPcNPOpwYurjVxgAj7
	 RlOXhtSSF7j9GZX1/Ic1DCzGRpmpAI7AJyGgIZO6scXJJ8YwKK1DcO4MDEIEnJ3SV7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C4D51F0156E;
	Thu, 17 Dec 2026 14:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516068;
	bh=WhshtjJ5RQDj0XIBy8ujJg8LMzgCFBzIUc6T48bSSEc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y2WiLjTvchGVe0x3XuYs3qwFMzcJ9vITi55SBfLVgBMfuxEKEOXUS8u+zonPIRDO/
	 0fpztxt4VFjcDuXF6ihpFFsDoz9pENCaygoq/4MsxPNRQwuiOHL+ElRkbSKNq0yJ6o
	 /32DPyAjsztT7Ikw/sDhQxaPb626YOl8MZKPfHIbDwU3FK3ApdgTcaL7kVWJCYCFwz
	 7JSooQpPTXbel2YV5xwVXsX6IuaclcvOHhGQlRdmtxm4lSp4Lo9KXfeyCK7D/hQsGh
	 UN9XxAIqIriSTpynUh4LYbKxSXE8tXPYfP7t8UUw2YPeL+XyLGWSKTQmKnlTDest1C
	 3svWmK9klQVLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A04F554D33;
	Thu, 17 Dec 2026 14:01:05 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:00:58 +0100
Subject: [PATCH v12 12/15] can: peak_usb: don't return an uninitialized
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
Message-Id: <20261217-canfd_check_channel_idx-v12-12-adc1da3ca7b8@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=1561;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=yQSg3gjCKMRCXDhcsG65Z2LMWM8aqJTXfupAbrTOGig=;
 b=+SR4RE2cv7H8dd+UbdzQ+zWuNLx4BkLXaczZDlpXW0D3Bibel1732Zc7253GnJhInvlO0+45r
 JrhzZNz0DEzB1J+NkTFv8P59qJ2RicAxLow1hoeU+l7t1QcqzuTOEIe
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


