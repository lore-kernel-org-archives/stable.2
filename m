Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219873;
	b=oAB5OdcNbJKpcjLh3ptGI7ZtXjufpNyLSZdWFqs0q0sJKErV8sXOICLU+4j4Qln8i6qX
	 iN//aNvGms6zMBOICaoJy8T8wDwjhgMg2KlPyJmNgLGNZz9o0Opkj7drs/CiEf95tWJ2c
	 Y7tjyMcfbf8L+GEsRMZiJWM6LmQhk6cNvqcR8HcUODSFSYMEakg3XNxYp59TfjSxhPqsx
	 jeQlUhPd9mi83rEUBGODX6JKKI1hWeWKHLRsIJla8WG1z/SX2rW1xDb36Qhd9AEyLm08G
	 CNR5rsFZxTLODP0Oo3Qy5vV8JktRzUBf2Ud5lUH0XH1Pkfk1na3PqL0hhd6yCeubI2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219873;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IwldBdSUVdwZjwiguIT94BJ1mJ6GKEeVWwpiAc/1bEY=;
	b=tDZpwiGYZg68309c39yJHIdy9P0JNU2VsjRfD8wkAGcIDKC0/gU0Zt6eygCnxsIU+TqC
	 otU9aQSDHhMMDhUIHfDs8EWKdvUFYPsD7DlK9RX2vkuD3wuoWBI1NbzphfKSl0ubLPppE
	 aW3YGArVvaUVy/5uhybAalrl8f/sNenqksZJaTfZIOZZSrj61Qr8lmHdyaHLWf35fL6Kw
	 Xpaer8VHk88Nm41nZZwKktK/81zB5RKbBxv3LiT132w97Bb1PNstnTyFJ3fTWBe2MNGne
	 jvaFB3+KktUIaCZdBgf4qznstYVxHVdLBeuDJ57YFEIBwjmp8azQcmlMNdERoxpF75Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RvQhp8E6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC830606A322;
	Wed,  2 Dec 2026 13:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC830606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RvQhp8E6
Received: from pengutronix.de (p20030102af17cb00796611a948ef4207.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:7966:11a9:48ef:4207])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0BE25205BC0;
	Wed, 02 Dec 2026 14:57:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219867;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IwldBdSUVdwZjwiguIT94BJ1mJ6GKEeVWwpiAc/1bEY=;
	b=RvQhp8E6JUA2s0UPT1ZF0Ww1QXdEUM5TA+WsRJlhdFSM4Zjilx84PObvEm3DMm3vZEH5mw
	17LLXfBXYtT/uFnQl4pHibiKMqGg4LU4UKtTz1QcYX/1+Ys5CPTZJaIn/SkvnV0a9nmctj
	PV7pf0qvpu8E+sYNe5s6jvAlqKD73osidWSAsSi/8gkhsKzWWhewcdFISIYpI/IW2o4wfm
	ysyLHaaM5LnOUNHVfXky/ocvWpfy22OiqzVeVA/kvrriczxSz6XNm3mkZRVyxINI/7yGLW
	1TGbocs+v73UWXERdu1A8DcLA2GJNRYnN5KsdGfNU0bLsNUzdGGpwFODrH535g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219867;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IwldBdSUVdwZjwiguIT94BJ1mJ6GKEeVWwpiAc/1bEY=;
	b=LqjFC3eBgbg0VINdE5gzAhmC/YxMu+fSFk4F4swuwDM1jEQJzgMIEZtQ2oR7l3GTimYZk0
	D5cwzfXtW1uHnz5N6qYzrKB7U109Sawth/lgsgghE7LZsxnodtk2spMpaErqFS9QEt4ZGD
	soioMyjOHlVq1Vlab+odehypE+5cHYR5tI9/pJ0WgIBEXq6tzED56GWiVNBak/KP7gnnMr
	IwGOo5GtyL/pqC3yUPBLpUtuM7QrYZaUj+QPYHYyOOTccKjRDI1eiJBPFkoiIypIeXY+Fe
	+k7pKxd8h1udvAo8jcNrNhKbB13SmfAQT6NYa85FdSNy5Ya9fbW/paLy+fLPqw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796219867; a=rsa-sha256;
	cv=none;
	b=gBXVmwxFsQRP2yYlBRH0DPL14cXExZDSLjSLpV11Y6ZV16YlwA2A8e4U3v/czFKSWLvzdK
	Vxr+XBYgteHPHq1jlEp0Fw1eXgeR+h1sdB8QMXKr1BXK6AnhcmJN1cOw95UsB5iNx9SLWd
	jAyytH92hrZ80VsLKZhkiFiQwDLqPgfRrH8ff6Z4yzyWZm31KVvAWsEqL3f4kkLKYglyKF
	R1Fl/K1BP74Fq+sxoLDldyTiPkMqK17DkC/dWKakA+0pOFQmVLHUAbz2/qEZSJDl7xGzjo
	DPjociSWaOE4g9gGC36qfR5LGAz/MqiqFbPajVZoZn/nbyq1D98yzQrKVR/qGA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Wed, 02 Dec 2026 14:57:27 +0100
Subject: [PATCH can-next v4 1/6] can: bittiming: can_calc_bittiming(): fix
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
Message-Id: <20261202-bittiming-fix-conversion-v4-1-fae7aaaf3191@pengutronix.de>
References: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
In-Reply-To: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Sureshkumar S <ssureshmsd7@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3156; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=HHUFb08TzSNcvJ80eSttrIsWv66cHIC+1FryJeuwGXc=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWUD733Gl38z2Ts58k/0ZOjHzcrfVDusljN/+HuwuUk
 q62C+Xv7yhlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE+KoZ/ntd3fn82JxefZPN
 J0t7dxqyHr/aIB3aGDF/skZxuXdmnTwjw46SLKuDR//u66wsEP7JpcO1+Yj4q9ZjmfffhjxtSZ1
 jzQUA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Sureshkumar S <ssureshmsd7@gmail.com>

can_calc_bittiming() scans the possible time segment combinations and
computes the prescaler for each of them as:

	brp = priv->clock.freq / (tsegall * bt->bitrate)

bt->bitrate is supplied by userspace via IFLA_CAN_BITTIMING and
`tsegall * bt->bitrate` is a 32 bit multiplication, so the product wraps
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

This does not require an absurd bit rate. With the segment limits of a
typical controller tsegall reaches 256, so a bit rate of 16777216 is
already enough to wrap the product, and that value is below the 20 Mbit/s
CAN XL data bit rate ceiling. Any CAN driver providing a bittiming_const is
affected; reproduced on dummy_can. Triggering it needs CAP_NET_ADMIN in the
netns owning the device.

priv->bitrate_max cannot guard against this: can_changelink() only consults
it after can_get_bittiming() has already returned.

Since the dividend priv->clock.freq is 32 bits wide, a divisor that exceeds
32 bits would result in a quotient of 0, which is not a valid value for
brp.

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

