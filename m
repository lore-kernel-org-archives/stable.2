Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003076;
	b=wWR50QynyFp/Q8CofFxQXNvrtSxDczeAVNjvoVPsFUmci0JvGJ9CXQmRsPEj5nFdzccG
	 /q0KeGIJ+6Mwcfghw+WeOpWdrM3FyMJlyE2n021vufFTh9TLPaX6VTjRRzJBg0RIs3WsE
	 ier2SgsnrUxPv7VgL0ez/fi8RO+ZRYPoiyG+Pq7ZiKXLq0TjFnKbpR48AjSAM22mWaLDc
	 pLLd0IWqu1+qmaYZKWTtTRESL/f+V0+iHC96QIjCXH0tsQ0HDnljK4JQE7gx4cfgy4yIP
	 ff2RHHeeWEPbU9Glu6HpszQbpNsdRyCGGprt0VgVwBqFPmt5OI6irV08UpW2yXkuUjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003076;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IKqN54qYesGFeBKo4hu/etuH/nnbaDLN/NZaB8yba78=;
	b=4eNBRKi2CBjp9c0/xQTMGO0MPIOkjEz58cuO5R0Ov+tjjR3Eghe3C8Sdy0OTbKXvOhsJ
	 /7GGZbRBVw4/1U8cy+3K58domb4sGxhvkaAPvcXrcm2xgMlndSJ56h7hFKnDJnA53Mq8c
	 WxqPh5xjyJVEWH5rLs/JNZCPSP0AOXAmgdVC7PzjZKXtHNvB8SFRFjK2jYLO80KEzM6rK
	 k/08EXkmSRZyTnEdW0TRbx/7RMHr1G/ddEqomOXWm9i7M9NUy6vRwUdWu5fnHw1P1uV8z
	 GrQQq5MeDbFKVMKs9w9vLeP+u2TLPMvbiloa6e1Xotv9Y7zM6mnjm3VIsvSAcWTYiHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNAF+mdZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7675D606A31A;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNAF+mdZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003076;
	b=WFCGkg8W00A91nv1zRYed0TZJlljMKfWD0YmvtH0OGlkiG03ecze5NJiTQzf/QW6NrHm
	 3IndWLgEfQlvAd3G41M7SV8qtz/+p0+oyQJ77zmMRtl0TjAWWvPYptFxgLbOSM9ahxyMg
	 /obkTPfMDu1Cye2X5m65qoU+AzTODyqTR6Atau+7mULHleNjBjoRuQkEZJ7XIikVkI94S
	 BELeOvb8CdOfXoZOcdLal0p22+yfP08i7R2UFbLx/I/9+I7e6AZ1mgRTNVpdmxu4bPMtw
	 qahPp4kCNb2HvgEwmDVfq1o1sNLDicqtBIHAGkH06NKUyJSlSXCYg7IlQ99M7XapLsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003076;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IKqN54qYesGFeBKo4hu/etuH/nnbaDLN/NZaB8yba78=;
	b=LF/AA53l7kqpeDU07I6Sdpwg88bLW4kO8v6LO/E56TwnlFDtrB+Ip5Y8i05TmWmpDRr5
	 LJPFNuIpiW3aHDkcLISwNhixBON/nb3JtKrOyYMRxpvkSPqlHYGotySO74W6FwvhKzmOL
	 EibVe9j+csQ67heDj6acmZ2ia1doj7dZ//f5w/sk/ioQMLKxaFL9Qm0KOzW8l9Q1X+ORP
	 6mXJ9JpIfdfRpRJy6q1+/qY4hnwjkSqLbfzXRtE4zoGmP+bI/ysb6ME8VFVx9mJNZ7MdI
	 gsFY5yTcneV1oeu5+3XumFsXtZReP/J2uj961TWuy+VE99sLm6rB9XU8bYIhiXpyvnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 435E11F01564;
	Fri, 11 Dec 2026 15:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003076;
	bh=IKqN54qYesGFeBKo4hu/etuH/nnbaDLN/NZaB8yba78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TNAF+mdZ2wGxjnIA54qavxSNerRg9FsXPNcd4SvB9TsD+fRWOy0sXziJCSp9sWFOi
	 toxBtsT/YKIzK1tDvTrb9EXXyMnpIXZkK+9OabjlEOStoXCqH1G+g9oSQIqCBhBYdC
	 YdRz/+71FNyp+qL65t2qZTyQWpvEFE1ZGWOSZnteRzEFBWisCtwPOVlvopvZu/dWRg
	 ZwdCPFFJVxIIbnY6+7PIyfzbz9755kuKoeC3BWkdIsl5C4isBFZJIhyjHtdPaG2bW6
	 G00b8vtUBo3m3vLy2EU7x8YvpEGw28/Wy50YdcXyuTEZptbi6Gs5S8wsmOoynF3pGQ
	 CTKaUAQPPOPCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C19D44D879;
	Fri, 11 Dec 2026 15:31:14 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:44 +0100
Subject: [PATCH v10 03/15] can: peak_usb: harden PCAN-USB message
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
Message-Id: <20261211-canfd_check_channel_idx-v10-3-dae38e6429e4@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=2405;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=goa6xVfAf8dR8rwOQF4dtBRAacfoV8tM8i6cSI5RoYc=;
 b=B3GGZx9uhLTHQd2zSb3HMt3uyKdQPB3JliobhKfhGg7fK0TyQoBi5mquqnFFjDO18AjBNStnN
 K16/kerbfpLBMAH/+h7+47Qu6qpj90sOcIgE/lvsUHqPET+dX6EI4jd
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


