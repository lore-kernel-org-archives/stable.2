Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578782;
	b=aLnEttFFU0Oxf+GK5E+klYaQxamGRWsgt5zfw5vExJwf7Yti+p/8g1UJO55ny4KaP5Vx
	 8aB9dmtSyM0aCYGstm6ka4lfG+ag3Un7bH6SVZwe6NxL0XpPC5SG84H5D4TljED5yBaBM
	 C7T1L6oYcStvmx/IwRrSPW/XbTob2RGSU+W6aFmBVPY0A7ed6p66+UsWKA5QMdcISuuzN
	 ZLH7WmHMfTB0PyhCj17p5TTDXtO92gFyqpHFLlFlvEwosLvVgibvGpVJr1Sxx3EAO09pj
	 9WsXHxQWcoNWNAXnXxPXNGIJnBmAHfGcbUNkChkbe7rDJKreS+A6hnnmGXBGbPwPc+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kWLba4XcyS47niWOhMzi2z7cSpOvacPHJnWDKVUH5us=;
	b=OMTLZ64mYmGLiVLXgvN7IeXxIazzAs2bBSZ/SvvySfSg9eavdLnbaFS354WhKSdJZA/b
	 mEk0iAYfD9SndeuLKEweCQ4Gx/wGq274ay8lyp1NHNUvZDh04gwjPulwrz+gpPwfEREYe
	 c3ST+Um1OTxtRaTbVGZ0jfPiLDY8fI0yCDntJ8akzEGs32YFh/si2jsOJbOrs7wno9v9n
	 kuOQns2HNvqk9mx+DOIrk7E77ucGhaXZhAmP/uEf8ySRUfKVoqqlC5vrxzAJiw+nsSA2V
	 4wnOo0ksxNCj5RO7MT8onRrzkNxGgA/dwNOS/eGjz0URl5GE3hiWUZ8WAl90lCTs74g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=hD8B7Sgl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F75606A68E;
	Sun,  6 Dec 2026 17:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F75606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=hD8B7Sgl
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CD80D205C1D;
	Sun, 06 Dec 2026 18:39:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kWLba4XcyS47niWOhMzi2z7cSpOvacPHJnWDKVUH5us=;
	b=hD8B7SglmaG5KJp9MgnLoRt3w8Z/Tzpjeppyxos32r/jYbMq3Wv97yDRz4Ujjkrt5Ztmo1
	SjquKFaZPUqyTkzpR1qSId1oNPkwOCFX1bftvtZrVmH9yAYRaNOjJqF6F70LDPkye75l/D
	V5cr1m9FIcecjmnspockt9BJ682TuyIodfmBnsxOuJjGGdvuMjTlj9GgDJDNma0Y+sIlAr
	FMc/X7gpmZOrM4nqsRk/VfFBNoPOjjBcWBdJ34qIeBpU8JVtcRzOJb6+62+kggXoYNZmga
	NYTdUiuD3vFPkTUgelg5a3p6gsAj4z3tPjjJFfWqHN2bKqf2oM9WmLYIBYWqFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kWLba4XcyS47niWOhMzi2z7cSpOvacPHJnWDKVUH5us=;
	b=Qh5E6UcI7Gp+xccA02R6g65bFx4lWaQV5+tlT0J/WKw7q+qzBcW6hzs115bEp43wziicMM
	kQQNXD0jvntgW1QTNL2uOZphb4dz8gEfMwhFfjKwW+oub0JUqib0ywJ5dxPXuXie2rEct4
	pfhJ4ICXyz0ZiyZngeyLdImUOQUM0CO4KCemYPeFm/HrjbSHkExUlulh6C2SjgDpH+35MF
	GBsbNCQlk9yHby1woxKzbtqyQyLvM+FXNUWntw4PQegWvb74UJWaS81c5kUzEuKrb9RdC8
	FxfpH44rR9EO8ek0WUfWuo1oqKdty61TpQWVvZT/xh2eMr21x+kMxjEKKLucVw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578776; a=rsa-sha256;
	cv=none;
	b=Uo37V1qVBOUdba16kTPU7HJIWMf3RhVwxkFaw6hfmM7L17H5JJktO/kzkHxmXuI+BIG/FL
	XI2cdwpV0SkStKH4KBmIxCTGrGNlSQ5pUdp7NuEbnxaj6D/n49KaB/daLQr3JqfoXecrEg
	GCfNh1qEpLq42two5SUI5L/cRn+COcG8v3BruygkE8gbk7gszmm4Beyz13e8H92Vk6RfNx
	gBer8Ad6w79uLTxYIOgFlSiAGy9OegX3/Qc7AAvPKj8E7cSPL6HbOWPFj58PurFD/qzTxQ
	MSIdtyf4m5FYaIGYdkRBUA3dbvfkGk6XeymezaBdL/qYMvmG27F5jgQh3GT24w==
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
Subject: [PATCH net-next 15/24] can: peak_usb: fix RX cursor desync for self-received RTR frames with SRR
Date: Sun,  6 Dec 2026 18:37:20 +0100
Message-ID: <20261206173931.2992820-16-mkl@pengutronix.de>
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

pcan_usb_encode_msg() appends a one-byte "writer id" whenever
PCAN_USB_TX_SRR is set in can_id_flags, for both RTR and non-RTR
frames: the data block and the SRR writer id byte are two independent,
unconditional steps.

pcan_usb_decode_data() only consumed that extra byte in the non-RTR
branch, inside the same conditional block that reads the CAN data
payload. A self-received RTR frame with the SRR bit set (e.g. a
loopback echo with CAN_CTRLMODE_LOOPBACK) therefore left the RX cursor
one byte short, causing the private id byte to be misparsed as the
next record's status/len byte and the rest of the URB to be misparsed
or rejected.

Move the private id byte skip out of the RTR/non-RTR branch so it is
applied whenever SRR is set, matching the encoder's layout.

Since a frame can now be dropped when this byte is missing, update
rx_bytes together with rx_packets, once the frame has been fully
decoded.

Fixes: 3a7939495ce8 ("can: peak_usb: PCAN-USB: add support of loopback and one-shot mode")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-5-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 15ae06754913..5dfc2292362d 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -655,6 +655,7 @@ static int pcan_usb_decode_data(struct pcan_usb_msg_context *mc, u8 status_len)
 	struct sk_buff *skb;
 	struct can_frame *cf;
 	struct skb_shared_hwtstamps *hwts;
+	u8 rx_bytes = 0;
 	u32 can_id_flags;
 
 	skb = alloc_can_skb(mc->netdev, &cf);
@@ -696,18 +697,21 @@ static int pcan_usb_decode_data(struct pcan_usb_msg_context *mc, u8 status_len)
 
 		memcpy(cf->data, mc->ptr, cf->len);
 		mc->ptr += rec_len;
-
-		/* Ignore next byte (client private id) if SRR bit is set */
-		if (can_id_flags & PCAN_USB_TX_SRR) {
-			if ((mc->ptr + 1) > mc->end)
-				goto decode_failed;
-			mc->ptr++;
-		}
-
-		/* update statistics */
-		mc->netdev->stats.rx_bytes += cf->len;
+		rx_bytes = cf->len;
 	}
+
+	/* Ignore next byte (client private id) if SRR bit is set.
+	 * Note: this test must be done even when the frame is an RTR frame.
+	 */
+	if (can_id_flags & PCAN_USB_TX_SRR) {
+		if ((mc->ptr + 1) > mc->end)
+			goto decode_failed;
+		mc->ptr++;
+	}
+
+	/* update statistics */
 	mc->netdev->stats.rx_packets++;
+	mc->netdev->stats.rx_bytes += rx_bytes;
 
 	/* convert timestamp into kernel time */
 	hwts = skb_hwtstamps(skb);
-- 
2.53.0

