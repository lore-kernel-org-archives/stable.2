Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592406;
	b=S0AjY1hDhqfj7pIuHGsZ7voQD56eetWIVDMRacIGqvDqxVGrygWL61HDSwle5YfocmEj
	 +gV+PdCp2Ctfe/+LIGMuGOSD/nvQOyhCPLvOBzwHEwPg55nt8L3Vn4mtAGRvTxmGpoS0z
	 0cmdWiA4XeWL9WPO38v2e+ZW2H9U1455yFN2baf7l7JKtdMMO1lrGjBeqg+3PbTlCeV8n
	 Q8NYsOtuNjB1QmXIWkq1Go3M1noJJu6OkQ7wWt2rBV8B7PPo4wtjB/iNQ3gic+E2Ie46C
	 FTT1LLAEBYqtrfGPIEPBWshitaf8V68Ye8HQyNZoV+K8hbUEK1G3VzPK6tYEj1CzBqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592406;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ai5VgWuPGDb+5YkxBEAPx5Jcvqudiq/8D+OthCQogu8=;
	b=OUr+CMvCpkdFpMdlKqjtstnP7SM6W+M0ed55B8U9mHRCocgJDKhugwws0NlD1o/sP+sD
	 rOGi63bl1OdSK/ZGSWueAVjCrErCTvDtRQaimGKeD6j9QG7IETdTuufx6KLUHpbCFVStg
	 DxzB1Nwn9fb6jOdy73bFNTlkBtDXDpu+kIT57duBBnNebkKEPa4i0YM5QMdVkAFc+Wsl6
	 HDGaTi8Y5bqyHABxGWptJ35WC5u3d46kYPsvYBdMkIDldMGpNHFu1MPMMNkPdq3JfYhly
	 lgLZ5k3SsaC76Ff75rghKOb7wCn0/A3+PlLfa413Pkjp3EF7058HeOy+Zcz0Pnn8zug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OvKyonyY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D13606A32F;
	Fri, 18 Dec 2026 11:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D13606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OvKyonyY
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E4F36205AB7;
	Fri, 18 Dec 2026 12:13:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ai5VgWuPGDb+5YkxBEAPx5Jcvqudiq/8D+OthCQogu8=;
	b=OvKyonyYMSwm0tgE70VnDdhGKcysA9+YOcivuPcdq9HrKJHr9bMVWTdZM/4en++4zt+MtO
	yj9qMREaxMgzu3a+IMU7V3R5gnKroiTxLqPBIMY+3P0UAqlllqzGtxq1egSPjqvP/ORN3t
	BdCyYcj4mt7nsyRFTsTQI3Ah+8aBlmE2RfZTLI0mo+YzgZ88n882u7yC9g3VQ6qJqATil0
	RPLOvgAh9rtF1wMRVkwa20EHxde9S4OAyWL6sD+Yqsl5bjaSCQeznaz+5H/7gPzfVFzqDn
	CB+vJwwR2y6o89dCNw01JOEcNbpU99BWimeINDnhEv80syACB8Xx31qmnu02nQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797592403; a=rsa-sha256;
	cv=none;
	b=Dsdo4yr2/7uCgSbO9z70T7Nmt6GsxHNRO5JAFo+y0z77ZOEw4CZ2hR55WFUQ4j3Nm81kKi
	t6jBCSbDamtwB4R3xTPmgm6RostQlIEXAcC2JxbXOIyhi8Ct9FJlCjWw8CB5ka7uQDBbJ7
	NdmNNdfWe1UePjEeL4QdBTb0T51qqBiMqesl9C2R5rhXIBUCl3KZ7dwYyLqe/E9Mz0YAwU
	HwKSTAwqSN1g+wyTXIDKKy3L0mF2eRO7jUHdb1gHiQ3k3j5LFd9FVAK1kUiUU6BBlmH1Ei
	62P42tnhD0tXng0Tw8G5/uHvmSc8U+Aal25rSkjkroYw+wsF+kVwPGqAY4nIbQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ai5VgWuPGDb+5YkxBEAPx5Jcvqudiq/8D+OthCQogu8=;
	b=fHJcKe4+cVkj4EMMT3aj+V+4EuKDAgBrHtV0NdXDlhnjzijMRMgpGj9YxpN2qFglDLagVB
	vKnNi2LagYs4GJyXoYXST51LQq9Axybk+dUlOw9y0pH6sbVwxRB9fsqrV0++x2hgZpunA4
	F6U8QeWt9FmjPSBrpsL6ZjYhYYrelEp7RPNx7jdqb5TMbY0YuK5byTXuBVQoe1NLlvSzUb
	AEkue/6dmchpI0PIbOY3sjQz/oYojtbgl5tqzISWVak13fB6680GzJjhR/nA2mVwRR898n
	vnW1wkqyKtUcVNZ0rJwcOmAnHmqca1TG+UG5+NW+NGSZsAMUT1z5pK8QBgcuBw==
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
Date: Fri, 18 Dec 2026 11:45:56 +0100
Message-ID: <20261218111320.787409-3-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111320.787409-1-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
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

