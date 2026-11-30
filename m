Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037208;
	b=T8IjZKwX4z8zAAxUcsFOlPrYFDHNNAOXBGZg1X7kx8eE+C8hYbdpbNxPIJGZ7pSXn/ey
	 zmW92h2iM7vT6K1r1SiBITZgLCHta5exBZTyp6/WCg+uBmIRra2B3oi/q9tpePFKGh+7p
	 fnCt9IF3HxrogNT1m5yfkuXbJZj9xoqd5dbW8Ktdpd+GopQxV0cNVPKR1nlI3HtHgHara
	 aJHcpIhKKlpnb9F9LIgUdhvZG9vMlLx2DLVS5ri/txYdq0VllLY5qUD+027tVmKfifORw
	 X84BcaokEeJcSX0aXMIoulqIOpej6dZqIFsiKfzBtcRy5fLIVbJtQVcAU9NtMfaPtjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037208;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=b7Zz7V0DJUGpH4FAoj2KsKZLih+R7cL8OTM+gw3fVI8=;
	b=e4RBgWqylCQ63BSMHq6S5cDAxBDTFga+1zJIIy9yaysd081mabgk64GWdEc7vDUDsbrs
	 uYxvToQ3B21DqHffYIkMVsnAIzXwzTwY8kN8W8gtHRCopUEPLt9mryu84l4mk68TpNAdk
	 TECAG8l3UEZpF3Lm/p2H0fsXjLOHukUwHJmhfiYZ4BMgsKQ/r8ydiicNC7p+2lNOUKkrH
	 QmLkKI9ZkAfNF8IeucbnCmBJ+Lr0tflIP8BcGEU4xjiAjXhmAv2MljqXTJTQhvFa+QdX0
	 7IrimtNUTiFinZ0iT7Ogha3h+jmge/DYpz8j1gw+hLlsvg/mg8qAoDLYzUiIr43Ozaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="Bq/NUIrq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78DF606A32A;
	Mon, 30 Nov 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78DF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Bq/NUIrq
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 32AC5205B1D;
	Mon, 30 Nov 2026 12:13:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b7Zz7V0DJUGpH4FAoj2KsKZLih+R7cL8OTM+gw3fVI8=;
	b=Bq/NUIrqIrsOKU7oQqEcMJ2nUT9KYF+ydjjaClTjd5I7gwuiVDk2lZmi3tPw1Ixtlevvkq
	u7Hr8teSDeG0+i14JQY1Jrmjzl1dXzxGHjspLXKDkMtcibdt4/exsdtMw3a3wbXckPPpYF
	9YO7cbYIBtODU/ZJBRKJIVqrCd4brExoZErc15eQgwQO0YLBusETjovlrhNQ3w4Xt3ScZ3
	+C3Z3621aocZs8Bwl7rBCcpNSUg1EguHKIU6XbNZVKJQbuPy5uheOSklYf9KakTMDK6r56
	ic7Zjk1sO4SzRLu9/MX5cByud/eyCWsW2n6wgz5FVzqwJkj7xM8K0VVJyATdDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b7Zz7V0DJUGpH4FAoj2KsKZLih+R7cL8OTM+gw3fVI8=;
	b=OaXBPhv73d3abr0gGZnEIOYjdOkQpqjU6LYXgxEsBY/Wt6K12kSmP5JnMVASFgodpPxot5
	JhSuIfXuLbu66Mx0ZpVwj3X9I2k7Kjq73DA8YQHuXO8A++Yx7ux8vg2gHmJ5vUOnKMCxWh
	uk3+NYHwBYMDJZdldzG/AfKz+Y8IZ2NFxzwBM4XqB9gECWHZnfANRVcXyPHLsI8HIIMQZR
	uLE8x4Z4TT5VN+0bGhVh7iwGkGPgYgFSXV3h4dpEhT4BsZuPhwUksapcV6Y57rypn/u8Iw
	ADYvKAHyBUtRVDEugNqBu21Wkw/N7A1JNAoMCpSWsqjvDVRZ+Lk9ZC/Q71Mrew==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796037206; a=rsa-sha256;
	cv=none;
	b=Rj9Yrc8uzaDUApR3O4CTlW+tm4MP71MtOGQYEWdz5znkUXaV0vbPGt9L6UfMPo491RMumP
	thnGn+ZpY6nicYiJWnZoalWZCIIAqNAT9Z9UdhHY3E7j1kD1wRodf80rkKcSEMbC1taOdP
	XM6EUVmvgsS4og90JejZJLxypYM79Dq7jLkoeigoNVCxXfGKdXTQgA8RWa53woyerJAegK
	smg5adFav+2oiJSmRDZpEl5/q/tqmd+2gR56uYoDU8ACqdPyR3p2XwWX+8phbSgcF0a36v
	0ycB7d/MdXMfcIXZ5PA7HZ9j3B4D0R0vzKunFccKmI6YiQcrctsPesOKOpzzYQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 12:13:17 +0100
Subject: [PATCH can-next v2 4/4] can: dev: reject unusable bit-timing
 constants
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
Message-Id: <20261130-bittiming-fix-conversion-v2-4-36e8a0275923@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de>
In-Reply-To: <20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, stable@vger.kernel.org, 
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=5644; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=yojR5nFq5ZrTmFpH2XYyaMeBJsXGZY6/xqH4J6oO6W0=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmjQqeIDKj0HlSWMRbrmUn7WXei93j1HiaymQb4G3zZ
 36AyYQHHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZiI13dGhnUxQRyfJm3sZhC4
 lm+lon62PmlrgchC6azOD2ff3NJ8Op2RYXee49fpcQd9ztYkhJ8tmvLBNO1ynjSH+BH5zephB3c
 rsgMA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

can_bittiming_const_valid() is the hook register_candev() uses to verify
the constants a driver registers, but it only looks at sjw_max. The values
can_calc_bittiming() and can_calc_pwm() depend on are not checked.

gs_usb builds its struct can_bittiming_const and its clock frequency from
the response of the GS_USB_BREQ_BT_CONST control request, so both come from
the USB device. A device that reports brp_inc = 0 crashes the kernel with a
division by zero as soon as a user with CAP_NET_ADMIN configures a bitrate:

  Oops: divide error: 0000 [#1] SMP KASAN
  RIP: 0010:can_calc_bittiming+0x3dd/0xcd0
  Call Trace:
   can_get_bittiming (drivers/net/can/dev/bittiming.c:146)
   can_changelink (drivers/net/can/dev/netlink.c:594)
   rtnetlink_rcv_msg (net/core/rtnetlink.c:7137)

Controllers may read the bit timing constants via USB, check the
minimum/maximum values and avoid divide by zero in the calculation.

Also limit the bit time to CAN_MAX_BIT_TIME_TQ. The loop in
can_calc_bittiming() walks all time segment candidates from the maxima down
to the minima; with a bit time near U32_MAX its bounds wrap around and the
loop does not terminate while RTNL is held. The bit times of the currently
supported controllers stay well below the limit.

can_calc_bittiming() also divides by the clock frequency, gs_usb and ucan
take it from the device as well, so reject a zero frequency while the
device is registered. The data bit timing builds on the nominal bit timing:
CAN-FD requires CAN-CC, CAN XL requires CAN-FD, and the XL PWM constants
require CAN XL, validate the constants along the chain.

Reject unusable values during registration, so that a device or driver
handing out such values fails to probe instead of taking the kernel down
later.

Fixes: d58ac89d0d38 ("can: dev: register_candev(): ensure that bittiming const are valid")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/dev.c | 75 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 71 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/dev/dev.c b/drivers/net/can/dev/dev.c
index 3207c0e08712..67cd0d29c5f2 100644
--- a/drivers/net/can/dev/dev.c
+++ b/drivers/net/can/dev/dev.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/netdevice.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
 
@@ -595,15 +596,55 @@ static int can_get_termination(struct net_device *ndev)
 	return 0;
 }
 
+/* Upper bound for the bit time in time quanta. The bit times of the
+ * currently supported CAN controllers are well below it, the limit keeps the
+ * time segment scan in can_calc_bittiming() bounded.
+ */
+#define CAN_MAX_BIT_TIME_TQ 1024
+
 static bool
 can_bittiming_const_valid(const struct can_bittiming_const *btc)
 {
-	if (!btc)
-		return true;
+	u32 bit_time;
+
+	/* Controllers may read the bit timing constants via USB, check the
+	 * minimum/maximum values and avoid divide by zero in the calculation.
+	 */
+	if (!btc->tseg1_min || btc->tseg1_min > btc->tseg1_max)
+		return false;
+
+	if (!btc->tseg2_min || btc->tseg2_min > btc->tseg2_max)
+		return false;
 
 	if (!btc->sjw_max)
 		return false;
 
+	if (!btc->brp_min || btc->brp_min > btc->brp_max || !btc->brp_inc)
+		return false;
+
+	if (check_add_overflow(btc->tseg1_max, btc->tseg2_max, &bit_time) ||
+	    check_add_overflow(bit_time, CAN_SYNC_SEG, &bit_time) ||
+	    bit_time > CAN_MAX_BIT_TIME_TQ)
+		return false;
+
+	return true;
+}
+
+static bool
+can_pwm_const_valid(const struct can_pwm_const *pwm_const)
+{
+	u32 shortest_symbol;
+
+	if (pwm_const->pwms_min > pwm_const->pwms_max ||
+	    pwm_const->pwml_min > pwm_const->pwml_max ||
+	    pwm_const->pwmo_min > pwm_const->pwmo_max)
+		return false;
+
+	/* can_calc_pwm() divides by the shortest PWM symbol. */
+	if (check_add_overflow(pwm_const->pwms_min, pwm_const->pwml_min,
+			       &shortest_symbol) || !shortest_symbol)
+		return false;
+
 	return true;
 }
 
@@ -632,8 +673,34 @@ int register_candev(struct net_device *dev)
 	    (priv->bittiming_const || priv->fd.data_bittiming_const))
 		return -EINVAL;
 
-	if (!can_bittiming_const_valid(priv->bittiming_const) ||
-	    !can_bittiming_const_valid(priv->fd.data_bittiming_const))
+	/* Validate CAN clock and CAN-CC bittiming */
+	if (priv->bittiming_const &&
+	    (!priv->clock.freq ||
+	     !can_bittiming_const_valid(priv->bittiming_const)))
+		return -EINVAL;
+
+	/* For CAN-FD:
+	 * Ensure CAN-CC bittiming and validate CAN-FD bittiming
+	 */
+	if (priv->fd.data_bittiming_const &&
+	    (!priv->bittiming_const ||
+	     !can_bittiming_const_valid(priv->fd.data_bittiming_const)))
+		return -EINVAL;
+
+	/* For CAN XL:
+	 * Ensure CAN-FD bittiming and validate CAN XL bittiming
+	 */
+	if (priv->xl.data_bittiming_const &&
+	    (!priv->fd.data_bittiming_const ||
+	     !can_bittiming_const_valid(priv->xl.data_bittiming_const)))
+		return -EINVAL;
+
+	/* For CAN XL PWM:
+	 * Ensure CAN XL bittiming and validate CAN XL PWM constants
+	 */
+	if (priv->xl.pwm_const &&
+	    (!priv->xl.data_bittiming_const ||
+	     !can_pwm_const_valid(priv->xl.pwm_const)))
 		return -EINVAL;
 
 	if (!priv->termination_const) {

-- 
2.53.0

