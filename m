Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044025;
	b=wpjVkRdzyqZ8OXIYHd3YI39ICCS7wm1Rl1pxYQ6KG1Fv0AjhsyYWraO9pRSREvMkp2v5
	 +LE6xeo18NQ+gyeg3Fwmz5UbzAdNp9A5LZ/a82cpynNjmKABS1L2wdjZoeJyHexQJs1Ji
	 EgNSZ6h7vhpfhpeqNyTJerjLQSF9/BFotna64/ffczta2ZI2tIfWH/7g2f4tC8qqOWVS8
	 IHW4MPx/jdyscEaB3EHNazkmM2rwtQp0YViZWxRUz9ycYHAi2b2vyjUyn6hGGj9uJCfDF
	 L7qA8VMM9TrFiOdQOwv1HRcie5D8Dq7/pwh9VXrf+idS0W6VJHbCTov7vcjqdsDPmaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044025;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=t/EGf/vMBGw6+1kyhHFZOHLHnZ2IOo5wePenzVgvfEU=;
	b=OyJ+GjF5zT/eUGng3iCk8o1kQMD2CRdBxlH57arwtj8doh25lcQSekekE3XJFaDGDXnT
	 tPB7L63wSF4yynwURr3nGRjJgU3F3h1IoBOZwGWcBJQhTkxuApW6pp71wL1GmDhH2RGYD
	 NDv3Io/QPi911QT7kAbNuUlQ5kBR5rFqE5WQ4zpbnlwoYs40rWMUv8ntyzm0YfwdR9HVL
	 7exxpM5dPyazIBQFhFhfDPd2uZP+1VV6njYAcjj3Beb/BXynVh12qR5eGqpFd0A5K1B2p
	 axCPZ5ebM7SIUpV2mSsD7k7KNB757NcDrkQPeC8Nef2QvqGEE70FHiWi14sFSgr66Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Hl0utc7W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E313606A32A;
	Mon, 30 Nov 2026 13:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E313606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Hl0utc7W
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4F374205BA3;
	Mon, 30 Nov 2026 14:07:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t/EGf/vMBGw6+1kyhHFZOHLHnZ2IOo5wePenzVgvfEU=;
	b=Hl0utc7WgiK8TA0riXazeYg2cQ/XTTV05KP3YhI7dZQmlzEMbHC2rikiSe+OzcDjyvKn2F
	LVJLonH1OnE/Xz95J2SpIt6IQr93IflMR3/iUH+CTvOI+R098XH7uQmrUJluXRnXD+Wc5D
	RT2OCyxteWs1RPw8z5yZjUMj5v9IBcMHDZKNZjCE9SS8L8B90DFeSwO4lJGQHBbI38l+eE
	voNwaXYclVcSmJFGtvY1KBG3QlRIlRGp1CN6WLywNDenVzO2I66zw/Cl/pHdt1gU0ails4
	ijyvwutmgdp/bmugW6z+X8MisyIfnG3zcfW7iQPr86nA7b60cU5/wVbvXb+Ohw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t/EGf/vMBGw6+1kyhHFZOHLHnZ2IOo5wePenzVgvfEU=;
	b=KU60gzaV79crHIDTne0ehzKmG8TX6XRI3TkuLMMlAAq3fmQLQsGyuVOl12ulx/Pf7sFoez
	LRK1Gk+ouwfmFe9wSOTX95YD2dK5+GFLi1+y25Oc9poDbkp3vHgSRWiLmeRUh9esvc61ih
	R/y24mo4qNew1faOVe4J3YWNRTAPWZu9jXy0ecAKhVbRUoQ+ZFRHShVsJaNBgCukkaRXG7
	eTycZEiXaHG4GYnHnqR/lrYx4CdafA9F01Al6sGVbuq25k3J5vGc8BTv1Q3JYEymABWJqD
	Y54m/aGkMUaLP3pXlw+iNK2UO9wqKk2ovI1UoWGKTijTcN1gmeB/6wXOpuXuEA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796044021; a=rsa-sha256;
	cv=none;
	b=J6QSz0Ku9QRwUNZ8nbyabK3bz30WxQutqSTr0jq0BtsAtUlGnBSZ+b6Tic6+lcamS6rMfe
	UBWrCyCBL+FuBeSUsNsddx/JSyo3AohwWnmDf9H6+9iURhtKVsH5qaGy1IMopl43U9NrT7
	5pBPiIF7nwSAoStl1pZT74wgMbGFQtfQOR4b2iarmuU7A6PPF2E2Smfj1qJxkl1nOkJZfT
	8ODBvE+MkvviY5xkkUgCGtE79SpBrK5GYxdqARm+NNgo3zdcjeJ+V6CWO9veX6FoNW7uL7
	2xEAAeHRyuDU0AuM0VOkBGBFmDel1gp9fcGF+Pb1GLOQTHj7dhOns4YTIHKNUg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 14:06:48 +0100
Subject: [PATCH can-next v3 1/6] can: bittiming: can_calc_bittiming(): fix
 potential divide-by-zero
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-bittiming-fix-conversion-v3-1-e61f92dc76d0@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
In-Reply-To: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Sureshkumar S <ssureshmsd7@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=3368; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=ko25bzIQjWz8wzJlStr4i+/S6D6FnudNhnn8bZzfOA4=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmLXlb8YSpt+yz9GqGo1+LJlQIGqScln3G2i1sqLGTZ
 XGD8JesjlIWBjEuBlkxRZalP04oCgQ6lPa+TJgEM4eVCWQIAxenAExkqyUjw2emqhP8PbE+gnMu
 9lQ9mFahl8Bbf3l3mL6e7LkJy9J/nWZkmCM94WyQZ7Bn4surt/sDjdi6dDacNlmcmPTD0eTFJbd
 zbAA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Sureshkumar S <ssureshmsd7@gmail.com>

can_calc_bittiming() scans the possible time segment combinations and
computes the prescaler for each of them as:

	brp = priv->clock.freq / (tsegall * bt->bitrate)

bt->bitrate is supplied by userspace via IFLA_CAN_BITTIMING and
tsegall * bt->bitrate is a 32 bit multiplication, so the product wraps
to zero as soon as bt->bitrate carries enough factors of two for the
tsegall values walked by the loop. The division then faults:

  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:can_calc_bittiming+0x32e/0xcc0
  Call Trace:
   can_changelink+0x8ba/0x2060
   __rtnl_newlink+0x1013/0x18a0
   rtnl_newlink+0x6b/0xa0
   rtnetlink_rcv_msg+0x6f9/0xb70
   netlink_rcv_skb+0x11f/0x350
   netlink_unicast+0x5f5/0x860
   netlink_sendmsg+0x70a/0xba0

This does not require an absurd bitrate. With the segment limits of a
typical controller tsegall reaches 256, so a bitrate of 16777216 is
already enough to wrap the product, and that value is below the
20 Mbit/s CAN XL data bitrate ceiling. Any CAN driver providing a
bittiming_const is affected; reproduced on dummy_can. Triggering it
needs CAP_NET_ADMIN in the netns owning the device.

priv->bitrate_max cannot guard against this: it is populated from the
optional "max-bitrate" device tree property, so it is zero for most
drivers, and can_changelink() only consults it after can_get_bittiming()
has already returned.

One way to fix this problem would be to use a 64-bit multiplication for
`tsegall * bt->bitrate`. However, since the dividend `priv->clock.freq` is
32 bits wide, a divisor that exceeds 32 bits would result in a quotient of
0, which is not a valid value for brp.

Check whether `tsegall * bt->bitrate` exceeds the value of an unsigned int,
and abort the calculation for this value if this is the case.

Fixes: 39549eef3587 ("can: CAN Network device driver and Netlink interface")
Signed-off-by: Sureshkumar S <ssureshmsd7@gmail.com>
Cc: stable@vger.kernel.org
Closes: https://sashiko.dev/#/bug/linux-880c95de-8fd9-4e53-8531-985d9b140f44
Co-developed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/calc_bittiming.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/calc_bittiming.c b/drivers/net/can/dev/calc_bittiming.c
index 42498e9d3f38..8889d55fea65 100644
--- a/drivers/net/can/dev/calc_bittiming.c
+++ b/drivers/net/can/dev/calc_bittiming.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/units.h>
+#include <linux/overflow.h>
 #include <linux/can/dev.h>
 
 #define CAN_CALC_MAX_ERROR 500 /* max error 5% */
@@ -117,10 +118,15 @@ int can_calc_bittiming(const struct net_device *dev, struct can_bittiming *bt,
 	/* tseg even = round down, odd = round up */
 	for (tseg = (btc->tseg1_max + btc->tseg2_max) * 2 + 1;
 	     tseg >= (btc->tseg1_min + btc->tseg2_min) * 2; tseg--) {
+		unsigned int div;
+
 		tsegall = CAN_SYNC_SEG + tseg / 2;
 
+		if (check_mul_overflow(tsegall, bt->bitrate, &div))
+			continue;
+
 		/* Compute all possible tseg choices (tseg=tseg1+tseg2) */
-		brp = priv->clock.freq / (tsegall * bt->bitrate) + tseg % 2;
+		brp = priv->clock.freq / div + tseg % 2;
 
 		/* choose brp step which is possible in system */
 		brp = (brp / btc->brp_inc) * btc->brp_inc;

-- 
2.53.0

