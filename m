Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604327;
	b=yyyRp6JfrS2jsqTFr+McYG0xygnRtARDfWiDwYSPS/xT7WCkacHvwkMVvPxzHx2MajIh
	 KkQ1PZItfhpYoJ76+U+fhq5E46qkVzdgrtB6ckpz87twf8osFhAyYgNwyI2yv6FM4h2mU
	 rZ198jTK8WqGzFi9mwFqNtuXlKuUu9X8I6Mc91/LXvvcCwQS8jn1cdPPQN2g1XsHZ46sq
	 g16J3tMhIBbilVCmnkdkFogj0EZJ+qhcn9lSXHSZwuNzZHQQWnsOXqsGfPd/jEc0XycQl
	 WMg1wYG/yU6rYaMR2xNduCu3T+sncqiUXnHKrnNerPVTrWz50Va3+5lHoastWnpFhsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604327;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ai5VgWuPGDb+5YkxBEAPx5Jcvqudiq/8D+OthCQogu8=;
	b=WPnGphU2c6VdMOOMe/g04TR+hCII1z2pMRmKvTQd/u5wrbEUvtoV+VIBYIdq7+uK0xLI
	 lVVbmirNy2rEeBQsmet2Kop4D+9Ao9cSv6wCz1372aS6LuHa29RkG7lylSTj6DQUuHSQc
	 GKqhe7/Ziz9aytMmMLwE8RHP6OnSO+Owx5vT+DJrvbX6R7tMuDgFOb6q3+iCfaVRb2eOX
	 2gpGFFZ9/W6nTq5BgBPMMFyPe2DQFWDbvmN0ePpJqGWYenVoojeOml0mbVyORaet7Fy92
	 cWxLh9abcWyz7BhE3uuLThS9X5iSl944hnDXTmy6qrsZyGuMXqc7Agqj0X1EB1epIOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RYiKLBIm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDFD606A33A;
	Fri, 18 Dec 2026 14:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CDFD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RYiKLBIm
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 548182029FF;
	Fri, 18 Dec 2026 15:32:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604321;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ai5VgWuPGDb+5YkxBEAPx5Jcvqudiq/8D+OthCQogu8=;
	b=RYiKLBIm21rhL4dOFMjbVfV6wnDxNaF8FYUGCTh7jPx/Uq0F9rnVm79MOIHDqs5ai9n7es
	6avrqDBGoT3UOtBPcUp1a/vVTutOxlBCyTAhktl7HYJhKPnRQXpavpikBZ+zGaujAYxRUF
	ZsbyLDhWGVfM/PjcgiulRyfmM9MM8W7ziJI7Ku9hpRxAKZPJigrnSNN99TCjtffqLFXeoG
	NmdZ4fGiexu5+wssAou1k4KjZNsz/Ys8Mr1aARDnc35F5VXk5DVekb0JBNsO5Qeh7FUYQR
	oUHVcMdyErzEwb43mu5mfyGB+DZ0yTYJutD6eueDf0BvKaLGHYiGjafFEnUBZQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604321; a=rsa-sha256;
	cv=none;
	b=W/t/LQnDM1w5nIhe8ApTm91yRWYu45F7fVW9BvlZve2Hevz3Yqy1FLZNtjoC4sn6kCnanB
	kT16YkKN79BimE2/4E2JW24OgTk+m3VOejNJC4rWTsgJpTVj+DAvF8bYp6DD6hdxSIyt7S
	BM4OxuwNbToIRnLAhf60CdS6L6TicENuuaQ2T4wlP+9ejz7zz51cbbDfgsSYhtTwOwzVPX
	SoZz+lkApL8CaPqz2ixWjkxWVAEvcF2l/c67ctUucd02hwDwC8qbhIERLJu2HvmlObCvgU
	DYvy10hZbsizM8XcF720XpCwTNtyd6tclQ6Jaa5KVxFPIATvJtbjVYTeS91TNA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604321;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ai5VgWuPGDb+5YkxBEAPx5Jcvqudiq/8D+OthCQogu8=;
	b=FAWmnqkblMoVLWEy1nGZxgnq1ucjwso1U75gf6HvYxb3XnKkZnSF5NTm8jefpB4BOUoRW1
	4MFfk1GSLk44cNxT2vL3eHN1/kacCL1xHLICetgbXWWPf9RbSKjcEhp8B4Fl+4hMn8NOfQ
	YZp8R3DMw5jNDJi2a58xXkk4XLw9V0h/bLVU/ra8Upz1ZthRFh37LQfGy33D0MkuJvflK5
	WfY435BWv3FPIZWMdv2mKKMVL6n2xWhds2rzXcTNuaNyN2XSPGLOPW5P0og0CRhNVv6+wv
	pPJpP2GNHExa7vJhtWZ6VUCmoQyrUSgRaEbrnxMzVIydKyCFMkBUVcrpmcLK7Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Sureshkumar S <ssureshmsd7@gmail.com>,
	stable@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 2/8] can: bittiming: can_calc_bittiming(): fix potential divide-by-zero
Date: Fri, 18 Dec 2026 15:19:07 +0100
Message-ID: <20261218143146.824403-3-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218143146.824403-1-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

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
Link: https://patch.msgid.link/20261206-bittiming-fix-conversion-v5-2-ad91d197836f@pengutronix.de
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

