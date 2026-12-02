Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796252993;
	b=1Nbw+pVyOeGyWRGNuplVcOi0DJxrdCeTO+zlNmbLSvNBTU8kdA5SbLKC9Hu6Q6szkzPm
	 JoSUYqEw1uuz1nBxntWgeT8jA437N3nHId6AIFfi27FCutu5RFGA2C6PpLxIIVrLNiiuS
	 CFGir31Q/UFbXXoNlOsGZeVk3aXpgx9UHgvOoxlWavM/NBpWl9VhD8kPc+D0QvEbZ/+dU
	 EOTXILRoujlePOoVT0tF9MbKT6NXVi9sj+0TKG9X6tRqgsL2lVu75ETcs5vJhJe+1guwh
	 8v4bCYpu1jAp3kd0NdbbauHv36P91kA/dZ4zxTw5RCsIXQBU7f3OMRvaXLJ79SqEJKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252993;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+jTKCmQqS2fNQpNJ0mwFKZBr2AxFxYJYMKftJl0pJhE=;
	b=FOVe7g+izM73qERfhQ2+FUA/FXjZpw9mdGwl5IAUgMeawbKw97RJuRPcrrJcOp783EMr
	 E+3M8/LH15R3+j2THsSxSSYRzo2IStn/kgkma5DSQBlba61GT1+RkLFOEns7BDIMLv53v
	 HinodvzmJBjje1LQLcJvFxIytUdoSp+NXJVwr2cnkgRGtQvk7zOp3EgmR4sf+EsXGQ2O1
	 UGGYMIxvus+Sn93N/ZCEEOpAH/sPvXT6tZZpxF5CgkxHIHIidX8FAzjIFSIsEh1bInNCb
	 JCB/X0f8qHbiDUs23OeVWABSnws6ZLvtSemFIy/ITIbESVST+WGKZFIU2ItzIeiLtbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=da3P6KXa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9F8606A32C;
	Wed,  2 Dec 2026 23:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=da3P6KXa
Received: from pengutronix.de (unknown [IPv6:2a0e:1580:1000::2dff:fe0e:e982])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E299A205BCA;
	Thu, 03 Dec 2026 00:09:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796252987;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+jTKCmQqS2fNQpNJ0mwFKZBr2AxFxYJYMKftJl0pJhE=;
	b=da3P6KXaSvYvRPzasbDjH47ufeszsKcsbdqh+CvnVliFEj7CcKjs7C1JMvw2bkgxhtEEOD
	gw8JIS2jRhSISKjXFlHqadxkTVSUU7mykXE1rKXrIarpOyek65kO273qI5UdoyofizbPSl
	RrGuxoIe65xftePg4tXgvvb61n4TDlx6x1OeuUYzDLjCRWiZdajyuGndTcu1KdFldzKeCn
	4meFlrGuTYQfdhi/rMSbqyPJrTR++pUAgKjm/A7v6BhcpWq8bEtAkw1/a8dy6wvgERmzet
	9BoMfA4adanxhglEWaYxAZwWVdLqytDuMCu/KInrbit0xYRNQhToPLpp9Ug31A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796252987;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+jTKCmQqS2fNQpNJ0mwFKZBr2AxFxYJYMKftJl0pJhE=;
	b=IcXX+imXqby3ODc8RuJSm3SLeddC2dPDpie+nYNehtoZK+or0WOzimXDj4iV1ScpIbsX2a
	FtCHdyC9BCOdyr3+Pn3PDhpu6QQq0qnOWsHo4H1xTS1Kz1hWIHy5sC78bKMZ8aOxqsgwhe
	zOZqq8knj+MWPVAWPUO52y2HwRudzq69X1lYela1mBrSaZcjUbjZkTYMCf7TwoxXBTrQHG
	VpOCv2SMWPV5ZxnfrXk+E2OiX9DPBXLqKypBaUlWaGDwTr8e6L32l/yyJQe5aYsSPrKFJ+
	G2neCVZ/T2/3xrDMCYlh8+IOyt6gq2f6ABpyGW1QmT29mGtJWNxZUGY2ZmhfKg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796252987; a=rsa-sha256;
	cv=none;
	b=DdtEXodQv7BGDcyPz0vc3/4guj0Y/8s/RKIO4/KUyessCalkWJUTHJUlKHOktSjUOWuF4I
	7yrYWkeWd1+Q5gSAjoWozGsgW3JxPqNVjNmoP11OMAwEPInZczmi5vRX+DDOX05T3i+7gT
	+pl23AO48HseCneV0kLg+cS9ZjbPhvYmzklIbygEDGfCqR1NfJ28emODZYRxAWiZkg9asP
	rSWLE92TwcZbch2ICk0X4TdmOYQhzzvCN2kY+FtTLXYFO0QWv7Uqf8QAjH9C2jY2q9NweJ
	KrqmToEpFy/WqfabREx4qjcA67oipvgV2Vf560/pQZ3XD1qIuqgLBoopwAupgg==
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
Subject: [PATCH net-next 11/23] can: peak_usb: harden PCAN-USB message validation
Date: Thu,  3 Dec 2026 00:04:36 +0100
Message-ID: <20261202230853.2665144-12-mkl@pengutronix.de>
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

Add boundary checks when parsing PCAN-USB messages and reject
malformed buffers whose contents would otherwise lead to accesses
outside the received USB data area.

This prevents potential out-of-bounds memory accesses caused by
corrupted or malicious device messages.

Fixes: 46be265d3388 ("can: usb: PEAK-System Technik PCAN-USB specific part")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-2-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 26 +++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 785224e00c4e..f79b651ab4a7 100644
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

