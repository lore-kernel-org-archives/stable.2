Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578780;
	b=ORpK5wypgdk2ht36PyNi+t+Qj88QrlOm8yfoVR0uJMYvfU3zXiZHR0W93nxEkcU8/Uvb
	 VDLbhWmi3T6jW3DrAd5dMZ20L/UcntXXOfim9YbF6V2pwhKcKB/3CVkXI2Mgl3iIbuVY3
	 NO4O2qeeYY47Qscxfd/9tfrHUDjOyCmDEesQZGzj1Nq3hc45yOC5gX+GffHz5x+q9519x
	 rd/BDsVEIt081U2CTVtTId9kdhTk6vzbJ5wHK4XYMvxucMGUjM+UXRvRdwgVHbl0uOYcO
	 a2IhVXBV8Wi3YimceZX++Zq0q16LYJ+Jnjwg6qHQQVedB7JXLBU9evWmGEnR5ESuDHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578780;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SItnNItuLscI/QlmULpLb3sUqmUDYCFYzwGlJ3F8pbo=;
	b=op02pnCyxFNjdcI/Q+vNFDISI+AGdlf85qZbNODVTJnv/tpHRN4scbaScqc63oZaX5bK
	 OWvzo3wsP9Ryo44AHeJj9mKoRdtFOl5LPeTeQ3BOHiPwaTN4yL7OSW+XP4zEfkBKTIdfF
	 C9iR9m4hoILuibd1c89h/fPOMtbiv8v4dAtq9c4P/hy1hE1z+ar0bpkkkGj/dGcMkM8Fv
	 VltBCjuqh/9aUT4qhL/25BR6Kt5A+2Yr6qGUTS2PujEHNjPE/3X++yW1F1kGQ62EcPyco
	 pEDRKxDGwfb31+9qDTU0XpWIJzL/exWgK/iFJcuii9fHKKyGvaj7LvSFFO+Cw2MsL/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="gp/N2g9Y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C14A606A687;
	Sun,  6 Dec 2026 17:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C14A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=gp/N2g9Y
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3FFFC205C17;
	Sun, 06 Dec 2026 18:39:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SItnNItuLscI/QlmULpLb3sUqmUDYCFYzwGlJ3F8pbo=;
	b=gp/N2g9YjV+AgGe6AXI/NbuR0hKK9ExiY1iVVcfQmcq7pcL9/gLsk0pm03hHlThlzHNZpg
	1V52hry0GruVv9NZO3xB8ZeIA5J/7VXzSvOhNRwTa52RM4pNXtiFP9agu1ss39YMDDeEjD
	y9hnFzhj3UYVd9t9Ckr/SVpKe96kU5NvWeR6GFBfwwLRbcWmZMD2szDQ5wIui94vF+/6rR
	9d3/TU7MxJQYYiG5eHIzVoESNkitZN0plNLlEYHhBTttIyYRmd3OZapZphNaPb9nH5AUTR
	nJ4+P+vvFiT3TiBFD+b3EzXdGKe/KzpaD+1BpGJYEgPLs1mJg2+XTW0CvcTXCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SItnNItuLscI/QlmULpLb3sUqmUDYCFYzwGlJ3F8pbo=;
	b=EDZSHBLdqjSKxJxcgPgY3D0RzJoogmE+LcpYHs3mB5Wh/tIcnsUKCthpnuNf/pIGOf9DP+
	GhHapWpFSz0dgcYZoiQiI1mTYmzQYNMk/1c/9Ruhr3lxBlwKIN2J53Q4mwXbACPAhwdwGd
	QfWbt7ZE8AK+hXigrQcg+xmHa0wC8AAqTRU8/Al3ScA1y1OGtB9jVLs2wJ5JOSmh8r9jvh
	khT5xk3yUut3vzMG1y/gDtJplY78AACVz+2nIdruzmoHfTruKfFLeeJ0NWwP5NEw6WTgQq
	xp3dDIlNE92g1WrZxUKbqpjziW7fIZ/y/hMklBAZBUcGRmz1JRsUWp49gaQ2hA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578776; a=rsa-sha256;
	cv=none;
	b=LIf8sBNJWMAE5Ko5Zcx3wHzBj9gZdzDakDjGM3AJvhe85TLX7j8OGstGbGg2MMLLmJDhnP
	7gomJhlA17r6/3HrgVTu8jYKLoV9LS4+5HosoRP8VDWw9NqM3c1/4Dnl7XSkds+uKyb/n6
	iLi+8L04bCSB1nCtQ3f/Qg3Hb/WtdDmICZa7oluhGMY2fAK4WJ9XZ2dkK1WKKEwyj71qIC
	6YStAgXhnpd0E2zZxYzUkGIIsjuwetA+/w6bF7Ns1erCetsQV+aHHh0On1O1GgjL4wjTU4
	nKpGJ2AsDfUw88u6KLxRuVZ6uKuvARBa/HJLdbSez4uvyCnVTg/HbUxxHdwQrg==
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
Subject: [PATCH net-next 12/24] can: peak_usb: harden PCAN-USB message validation
Date: Sun,  6 Dec 2026 18:37:17 +0100
Message-ID: <20261206173931.2992820-13-mkl@pengutronix.de>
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

