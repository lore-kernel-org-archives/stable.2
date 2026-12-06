Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578780;
	b=EuFctN6s2Rmd7/4LEdep4pYkI0EhdZqCXPX4BUaxXoCHixS3YxRsVu1qobahNVEbz1w6
	 lsZUNyetN2W4u5xVkeiQ/KQbHtBu6qusYOBcdcfbgoag71/9ACluzdDoSwEeLd5aanFpQ
	 6nTycow7KUn6HfJufBtdeGMYDvoZPRdUZOYF27ZptuVT61izsnXeezbiNzM0SIkqJqKjg
	 llJi1xXvsBv9uUHIIatbzYHAGvvb+Z0E+8Gjz4ze4SmKO811cEhgbUMFKvBbpt6bTYe9L
	 IzJ2UVCaxmdLxkIi5hxdYTsFuBDNkT1BNb7DJQ2Fmusv9pTGBhU1vF4dsBnLAwV+T5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578780;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mVcDZKaBRft3WU0mSBOIC54PcbSmm7paG4p5SjnhDJY=;
	b=I+YoeDvVTp4Vm+t7i+yxIcGWCOSZeHUq0Sxdh1Mh89U9eUaGN/fIvSsY/NjsMFbRCZTL
	 SL7P1DJeUnpr1kGrLVB5N9zCEmsIHjkTLKQT7s1qyrvKCCorx4PS956ZNzEXwjtEjzx1a
	 TclfUBpW2Y54d34obAOgL3qzXww/MtrtJtJT1aHgA1xp9gNH4uiEu/xj2M/q/4dwW0Z3i
	 jgyiQlwwe8B+rNbUpPcjuHybLESk2VsFIiIxSAWCxVdd050IX6CPBKw6ZwiJxyY8nFJVF
	 BUDxu7B05eCDppBxdND2R7GfELcGP5O20ZRdOiA73h5e2nF2FhRErCoUZcyd9WMmZSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bfo7qiuY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D69E606A68A;
	Sun,  6 Dec 2026 17:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D69E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bfo7qiuY
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0B9A9205C0B;
	Sun, 06 Dec 2026 18:39:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mVcDZKaBRft3WU0mSBOIC54PcbSmm7paG4p5SjnhDJY=;
	b=bfo7qiuYMsiwmoyqUOps7zT1uyKmWFO9UaQ5jUpl0L1rlgH10HeEHy+hUVF5+FLJl7V1uX
	jqns5R0Fhb/LNxrGaKeLi+TA2l/wK935+vXISLWK60fdfNMXim60+IifP/YFHV6FxU2Mfi
	5TY2bD9jwmg2bGMVdj+WJVVRSJO7eoj4iPWU+W1IKK/rUBfVDq7ikj3Z8MkDv+nN6hmXFC
	KcPff/Y2OQ5Rre31qSwtXrzxsGiReXy8/8N8vRPpXgaoLsm2YHWp3UaGGyrefBD7cpswYJ
	S/CKrjlZTDtVaOAUnptRB2tKtZ0pqEUNAaAkMCDL8ZLUBI9WJMbnJlLsZyyf8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mVcDZKaBRft3WU0mSBOIC54PcbSmm7paG4p5SjnhDJY=;
	b=BzejoUBxjL2rL0oPOGi4VT+BtJ8FW9baNAHZzgfcxuGZ4Z2PLNk7wA2vW2UBOJSR7lQl9k
	CCWI06A9d6m0dI1SMFXoXG8kXJ9KA0kEZL3ifSad1qvUOBvmYWheeboZSIb6ZJfK77NDnh
	yt5wJ3NyjjZNqdtBUAcdaPZBAQNlVpPt5a/pY8IdQOxoHOhj+Om61c5bTdtkz2c02WsZqi
	lSddPAbpZs+9qnL/9oIsHmBugQBBoeeBj8yvVDMEkK/8ahaP/I8p489kpz47z59RmIAJV+
	l718emPbD5DBe+SVbtXZ9vGtM1uTSS3dOi4yhDLcE1drNczrI0Nzg97ZrYmLGw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578776; a=rsa-sha256;
	cv=none;
	b=BZj3FLOucqE0hJKPlsw0lvCpVS7OD08EvtCAevhWFMxL95wHyJd4k0zVG7W5j7qfvjg0Q3
	ZebitVubjZCbIz01Jz8STZMwFuMgUuN05+yjf5Uc/M90hyjb1kPS+VPiSGGUKH002pw3l3
	mQ4Zt5HTC062QpPrrJpFD+CcyXCLntP240mzPx1WM+JWULEll68pTpuxOl7pP0Nl7dv7b+
	xCDiSn/lMBCc8LXJ6h7Pyw6dO3XK9XFi6adj1r0I6nbne/QIbp+CTTiw0UEc4nbBLgveLq
	m6KFKGQh6ssS6RLM/02I32iw670z0hkHf+2mY7ahey1WQ2A7uXyCCoaiKsbUPA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	=?UTF-8?q?Stefan=20G=C3=BCnther?= <stefangun@pm.me>,
	stable@vger.kernel.org,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 11/24] can: peak_usb: fix missing CAN_ERR_FLAG when reporting error counters
Date: Sun,  6 Dec 2026 18:37:16 +0100
Message-ID: <20261206173931.2992820-12-mkl@pengutronix.de>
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

From: Stefan Günther <stefangun@pm.me>

When the device reports error counters, the driver incorrectly uses an
assignment (=) instead of a bitwise OR (|=) for CAN_ERR_CNT. This wipes
out the CAN_ERR_FLAG and CAN_ERR_CRTL flags, causing the error frame to
be sent to userspace as a regular CAN frame with ID 0x200.

Fix this by using a bitwise OR to preserve the flags.

Signed-off-by: Stefan Günther <stefangun@pm.me>
Cc: stable@vger.kernel.org
Fixes: 3e5c291c7942 ("can: add CAN_ERR_CNT flag to notify availability of error counter")
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-1-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 0926e9affa95..64ade4756ef2 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -526,7 +526,7 @@ static int pcan_usb_decode_error(struct pcan_usb_msg_context *mc, u8 n,
 			/* Supply TX/RX error counters in case of
 			 * controller error.
 			 */
-			cf->can_id = CAN_ERR_CNT;
+			cf->can_id |= CAN_ERR_CNT;
 			cf->data[6] = mc->pdev->bec.txerr;
 			cf->data[7] = mc->pdev->bec.rxerr;
 		}
-- 
2.53.0

