Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347905;
	b=UAo2yYBRaXMGWUJ+Zqhn0QRpwjqWWZM+sFvAbJlcBbOPM1fiOQ1Kkpnc6ApofOjh9Bhe
	 KLC2F6rSmO1sGW1rZiiw3GCBt44GHfxpUtjSQaHzdb9Wdd0A/kEn5J3X6BQuJ8A5tajqk
	 dPP7klhtRSw5keMr9QHNexQaWbR38PlTJb5EhlRG9SpgEu1Dc/SGpanNWADP2ceTe6nfz
	 9YhkCyJq80kz7lzYbIKxMUuzvE3ZsHqt05keZmo8repbOIwANkxbMvAE3lIIrkRZ+P8eE
	 0Nxvvb2YFideSmJtw+0ZrwsAm/i5mErgjd+QzqLi9nK2nfWNdbCYDoT8etdLMbPCQbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347905;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IKqN54qYesGFeBKo4hu/etuH/nnbaDLN/NZaB8yba78=;
	b=LC2dNJXhXJntm9e2NBD1tp9C50xkxwfTCR0heaTI7y1Ye7xW0hUvXlLGcePEVjpLHojh
	 qDHW1rQ034cs/uIBLWfaLSXh7n4ZOOKRfJHdUwnZzdQrdNLk6A48lFiRwGPUm5YO8cCte
	 zoFP2NplSnvFfZPpCc7mSNGiDLk49uypEMyDG3VZpHiuPJO+EUxMdw3hKmBxuoqZk0uEK
	 93TQ0MnghAlp/7N56YWti/tTGNU1t8oUNUFpk3M4vi5cfTmLGGSnmFfVFRiMLQU+4E1ar
	 Dbp+TjDWo+vE6hzNSfYfiMnlt9CsWTB7IxQVfM5x/6C95jlZyDU0rM7uNoyOoVqjzTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjvetYGJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3231D606A31F;
	Tue, 15 Dec 2026 15:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjvetYGJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347904;
	b=vCWcmEgucNccqc7A3XqXta5ZkfxZPhnxXLkifX9I4H6nGApkZYOjOYUssT8aBb6KQGwD
	 tBzV4RgB2WPgjzypMRK40cqAs9f6wPtnmJMOxiCxQcvFW3ils9CiTaj/27Ktk/tMFP9BS
	 OI7tEI8DOO13ZJweN2QMKi8zuDgu8ZvFVI0B3imLJ6bq4YJ12Hr/mPCbkZH4YOT1OSpb9
	 H7tlcz4mcXtpXdM+KbbwwaIFwRBWYezXQVYEUtRjTl2ilqDYklDqZief9LuVBsRj7K4q5
	 fQ1C62CwTJ3H15AXYIPTrVQJSAxzRU5rKjtnXPYr0yNdHzfSOaBYbYqlQe/gSaRLhAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347904;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IKqN54qYesGFeBKo4hu/etuH/nnbaDLN/NZaB8yba78=;
	b=vjcSKRF+vrswiGICDY0qPQDDbhDZicWzzuMQJyv8wcFfo4SFaIHuoMGR1lX3u28KdBbO
	 5lIjyrbyAxtq5z2nPQIi7d07tHg0tzC46QSkIxc575wotfz7S7FzEtj88VT9GjOAOSMKj
	 YR8oA+RmoiX9pLOR1sh/IxKPv2EDF+Isu5Tde8LU4TAksuI1elrSAagYxXlMP9lqZkGc8
	 KmHhnGSrQ6uD1dk0LxKNyz/Honq+qx37n3kyHUFOmB3V5Saq5E56lor2tJUDZyUbzSHcr
	 gtlnepYhZWYaOt5FOAlDwL9qA7hK/1Pzk3vt4veBfzklfsqSwfe/f/f08OiXywrRWkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CD3C1F01566;
	Tue, 15 Dec 2026 15:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347904;
	bh=IKqN54qYesGFeBKo4hu/etuH/nnbaDLN/NZaB8yba78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QjvetYGJYy0pZk7Sk9Koww/SZL9e1WZTLuaFX/VZPGSpaffXiRR0eUYVlQHhYtGb+
	 QhRYLnnP5mZR6BeVcZs0gkwKJFseK9MKTDXfCTVg1NJLm56lVwluK2uV4pRS23iX7a
	 m/JIKm9a6chfE34drXRcFCuVDL7wRRuO32Kgy0gtevee+xPlTalAep5bAM22qO1gPD
	 R/HLGTI2MEDT/JIIXHnkeh4RytMsubLhqTi9Xto8uGn5r3U4ijn4K5QV/1h2T+aPgv
	 LIpZrVx0BhCZ0aW0SRCv3F/LNx0pL/TsQkXWvU91xV+79DSbrHFg1nAbO52g8y/iLp
	 YJAsGj/z+dN2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ADB0D54201;
	Tue, 15 Dec 2026 15:18:23 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:04 +0100
Subject: [PATCH v11 03/15] can: peak_usb: harden PCAN-USB message
 validation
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
Message-Id: <20261215-canfd_check_channel_idx-v11-3-f90986b7ff65@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=2405;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=goa6xVfAf8dR8rwOQF4dtBRAacfoV8tM8i6cSI5RoYc=;
 b=xOfqFBWjgPFSBFRJkXgGGog6e0NC10jRt6gScHC3bzl+oH7a/gBBPGKmGWbPJ4t0ZVXTJX83h
 BerAyPwiugVDV6gqZdTswMR9nUnJIyDT0lDpoQBdhciKFwsRSpfBsXM
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

Add boundary checks when parsing PCAN-USB messages and reject
malformed buffers whose contents would otherwise lead to accesses
outside the received USB data area.

This prevents potential out-of-bounds memory accesses caused by
corrupted or malicious device messages.

Fixes: 46be265d3388 ("can: usb: PEAK-System Technik PCAN-USB specific part")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 64ade4756ef2..fea052f5ec5b 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -558,6 +558,8 @@ static int pcan_usb_handle_bus_evt(struct pcan_usb_msg_context *mc, u8 ir)
 	switch (ir) {
 	case PCAN_USB_ERR_CNT_DEC:
 	case PCAN_USB_ERR_CNT_INC:
+		if ((mc->ptr + 3) > mc->end)
+			return -EINVAL;
 
 		/* save rx/tx error counters from in the device context */
 		pdev->bec.rxerr = mc->ptr[1];
@@ -696,8 +698,11 @@ static int pcan_usb_decode_data(struct pcan_usb_msg_context *mc, u8 status_len)
 		mc->ptr += rec_len;
 
 		/* Ignore next byte (client private id) if SRR bit is set */
-		if (can_id_flags & PCAN_USB_TX_SRR)
+		if (can_id_flags & PCAN_USB_TX_SRR) {
+			if ((mc->ptr + 1) > mc->end)
+				goto decode_failed;
 			mc->ptr++;
+		}
 
 		/* update statistics */
 		mc->netdev->stats.rx_bytes += cf->len;
@@ -733,14 +738,19 @@ static int pcan_usb_decode_msg(struct peak_usb_device *dev, u8 *ibuf, u32 lbuf)
 	int err;
 
 	for (err = 0; mc.rec_idx < mc.rec_cnt && !err; mc.rec_idx++) {
-		u8 sl = *mc.ptr++;
-
-		/* handle status and error frames here */
-		if (sl & PCAN_USB_STATUSLEN_INTERNAL) {
-			err = pcan_usb_decode_status(&mc, sl);
-		/* handle normal can frames here */
+		/* check if status_len byte can be read next */
+		if (mc.ptr >= mc.end) {
+			err = -EINVAL;
 		} else {
-			err = pcan_usb_decode_data(&mc, sl);
+			u8 sl = *mc.ptr++;
+
+			/* handle status and error frames here */
+			if (sl & PCAN_USB_STATUSLEN_INTERNAL) {
+				err = pcan_usb_decode_status(&mc, sl);
+			/* handle normal can frames here */
+			} else {
+				err = pcan_usb_decode_data(&mc, sl);
+			}
 		}
 	}
 

-- 
2.53.0


