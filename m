Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219895;
	b=iYmQ/eiO+E7h8zT9rmZjuWKuwNlJ3ZgVh8AdpX3PBQG3ucXAyrt/G8lrCdF+Tf+K40Cr
	 DNvc3jB8wF1jS6VtR6yf8KFvGg1KOcBoqMot4oJ6gyTYjEF6oYlxa96DlhUVfR6io9ceM
	 bXatzv6GcP6P0CFWs79sax0HTcMqX5JUt6Cw/NFFydkrCwjUKLTDbJJ+++dMhd3et58ty
	 KGycmwJ7ynGPlJZRH+UAMHDYJFrrHN/gu7phbJQWAGKRh/Eex8nvFJBBdsNCCEs/hwl7Q
	 CWJI548hiSfdv4l1t0J1WnSF2RawVzsuUklHS3ABuXBKeZD+25dJzi1TShh+iol1tkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219895;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hzaGLyaa6+aqrzAy4OxQud0vTyhXfVNBFtb8C8OYeMU=;
	b=Z+GT3APfyc5E1v2/Rq4wYVTvIVfmUsPHmmDw+QhAY7O8CrK7OsBepc86ht82XYtX7NAT
	 0hWypyKFWoI4zzHEJREUOrup34aEUygGpIf5ecFzgi9U7OKRLZeaRk80dBxaIFJUC0QNS
	 Gk4Ycl8Edt/92Itv/JCCwRRIKSN5gfnpnJprVY/9DCNWSFTpCOufMfQPjaOxPrY0fqtb2
	 YKf+cgPV1fjfJZH91HkRt7O8Olm0TKZJKMzjnOQEp5p6sRMtqSMG49ovoCm0k/BCFfiOB
	 Z0SD87Zj/NQXTujw7XHnfiXrvvBnuk4ku3HghYuw+PnR9Lr0P1O43QXcIYIKJ2nREPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="ABDH/fTs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9712E606A323;
	Wed,  2 Dec 2026 13:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9712E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ABDH/fTs
Received: from pengutronix.de (p20030102af17cb00796611a948ef4207.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:7966:11a9:48ef:4207])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id AE2C6202853;
	Wed, 02 Dec 2026 14:58:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hzaGLyaa6+aqrzAy4OxQud0vTyhXfVNBFtb8C8OYeMU=;
	b=ABDH/fTsls5/PeNM6hXLLSZQ2JP8uLwTkv70FJ+UH66Zg19Sd0wGUtDFI2EFChLpCYBhWo
	Aqo8Wwe3xZHu92A+zB3EqQkLpNg3NSJH4qmM/wuWcQXEvE3cOXa4Ou6yyz8HRf2WS8rvIC
	4mvgEZA6R6tyLJ2J4jGElQ7Ep1OEorOgkNzdtlXhwnkPOeKevXi48PQxM5FR0B3ZSVjkK8
	NdkgprYApoTGgghGqh3hiJSdGTtZsdNGn9RHdtookGe3dIEqo4oPyiTkkFsnjEm6CJB5qB
	V6T/cUTx2oZycx0cdkSJm6BlnEwwXVZNKGr7FM3GEEjc0YrDuaJzPCWyAuYAVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hzaGLyaa6+aqrzAy4OxQud0vTyhXfVNBFtb8C8OYeMU=;
	b=FeMAKW5XEBY+RC1v3eFl5R6kpWOoFZowZeB+CfBz2gwSuQA93knjvqo8lteGLuByudx1gJ
	cxlB7amjIDd76vuPaB8gZCx6M/XQ6cXCT9eTay+e0ZLKIR4tA7CgGTNidc8ix5z/5Ujzur
	JHd2AdrjWi5K8m1LmsxNf5YssOhekaw1caiIspyZ8s1cZeGaZiwEjWvRiRzBWxc42AiIMZ
	oeq1crWqRLP9FQ/0V6W2vJRv6/D/N99xuPIZ1Qd/AdpN2oRo606DE3oq3RnztyQfJYfgyn
	iay6Ey78k6UovS0pPPMBgVpi6HtysXfbP2OXSQh0KQbm64kUMKNMkZ5CoGfZSw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796219888; a=rsa-sha256;
	cv=none;
	b=QB9XU+0o5r2FdV4otUiDplB8180csquWRnkPoRiAGehxPgi8oumeDbkM8fJtO7Junb6EUE
	xpgJYyw/qXFXi6ysnaQzlRvXwA/gPKFL6i+TCl/X44ac1srMVIwSwdSSMOy/d+3J/pATlH
	0EYDiwcY2DxvJaRwAPvlsbclDpT2BPMg4NRzoq5YSJN9W1yufBNqyEz2q87x/6oc1sXimy
	NWcxA4IwO0HD0n35z7anvPnvgc95eSMO5TBbU8uen3N+UfAhbgipNjQ12o8HqChthpZcBW
	k1Z+RQ89zd51v61r0CmHuKkbJHNFBYgqra4LF1e+UwC/xaKzX1T+y5Pq0GXVpA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Wed, 02 Dec 2026 14:57:32 +0100
Subject: [PATCH can-next v4 6/6] can: bittiming: register_candev(): reject
 unusable bit-timing constants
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
Message-Id: <20261202-bittiming-fix-conversion-v4-6-fae7aaaf3191@pengutronix.de>
References: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
In-Reply-To: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, stable@vger.kernel.org, 
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6040; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=PUZYRi+jiLUo1qA8odOrEF6S0g44QSFTPL9nWIs92Es=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWUL7icGD/Xq6gSS8teDmZ66P2/N35dMYxThFPle9KD
 02tcg/zd5SyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAitu8Y/mcZitstMw1atPPt
 U/MmNvPjgX0H7zZbnk0XUsiNntfmw8DI8P5219V+X9FMZ495IiveWFtxPfD+1cV808y7agKnvvw
 NHgA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

Reject unusable bit timing constants during registration, so that a device
or driver handing out such values fails to probe instead of taking the
kernel down later.

can_bittiming_const_valid() is the hook register_candev() uses to verify
the constants a driver registers. The values can_calc_bittiming() and
can_calc_pwm() depend on are not checked.

The gs_usb driver builds its struct can_bittiming_const and its clock
frequency from the response of the GS_USB_BREQ_BT_CONST control request, so
both come from the USB device. A device that reports brp_inc = 0 crashes
the kernel with a division by zero as soon as a user with CAP_NET_ADMIN
configures a bitrate:

  Oops: divide error: 0000 [#1] SMP KASAN
  RIP: 0010:can_calc_bittiming+0x3dd/0xcd0
  Call Trace:
   can_get_bittiming (drivers/net/can/dev/bittiming.c:146)
   can_changelink (drivers/net/can/dev/netlink.c:594)
   rtnetlink_rcv_msg (net/core/rtnetlink.c:7137)

Controllers may read the bit timing constants via USB, check the
minimum/maximum values and avoid divide by zero in the calculation.

Also limit the bit time to CAN_BIT_TIME_TQ_MAX and brp_max to
CAN_BITTIMING_CONST_BRP_MAX. This ensures that their product fits into an
int (see can_get_relative_tdco(), can_bit_time_tqmin()). The bit times of
the currently supported controllers stay well below these limits.

can_calc_bittiming() also divides by the clock frequency, gs_usb and ucan
take it from the device as well, so reject a zero frequency while the
device is registered.

The data bit timing builds on the nominal bit timing: CAN-FD requires
CAN-CC, CAN XL requires CAN-FD, and the XL PWM constants require CAN XL,
validate the constants along the chain.

Fixes: d58ac89d0d38 ("can: dev: register_candev(): ensure that bittiming const are valid")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
[mkl: rewrite commit message, also check brp_max]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/dev.c | 85 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 81 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/dev/dev.c b/drivers/net/can/dev/dev.c
index 3207c0e08712..50fd17035d8f 100644
--- a/drivers/net/can/dev/dev.c
+++ b/drivers/net/can/dev/dev.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/netdevice.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
 
@@ -595,15 +596,65 @@ static int can_get_termination(struct net_device *ndev)
 	return 0;
 }
 
+/* Upper limit for the bit time in time quanta. This limit ensures that the time interval scan in
+ * `can_calc_bittiming()` remains within bounds.
+ */
+#define CAN_BIT_TIME_TQ_MAX 1024
+
+/* Upper limit for the divisor of the maximum bit rate. This limit ensures that the result of
+ * `brp * can_bit_time()` remains within the range of an int.
+ */
+#define CAN_BITTIMING_CONST_BRP_MAX 65536
+
+/* Ensure that the constants are chosen such that `brp * can_bit_time()` fits into an int. */
+static_assert((u64)CAN_BIT_TIME_TQ_MAX * CAN_BITTIMING_CONST_BRP_MAX < INT_MAX);
+
 static bool
 can_bittiming_const_valid(const struct can_bittiming_const *btc)
 {
-	if (!btc)
-		return true;
+	u32 bit_time;
+
+	/* Controllers may read the bit timing constants via USB, check the
+	 * minimum/maximum values and avoid overflows in the calculation.
+	 */
+	if (!btc->tseg1_min || btc->tseg1_min > btc->tseg1_max)
+		return false;
+
+	if (!btc->tseg2_min || btc->tseg2_min > btc->tseg2_max)
+		return false;
+
+	if (check_add_overflow(btc->tseg1_max, btc->tseg2_max, &bit_time) ||
+	    check_add_overflow(bit_time, CAN_SYNC_SEG, &bit_time) ||
+	    bit_time > CAN_BIT_TIME_TQ_MAX)
+		return false;
 
 	if (!btc->sjw_max)
 		return false;
 
+	if (!btc->brp_min || btc->brp_min > btc->brp_max || !btc->brp_inc)
+		return false;
+
+	if (btc->brp_max > CAN_BITTIMING_CONST_BRP_MAX)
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
 
@@ -632,8 +683,34 @@ int register_candev(struct net_device *dev)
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

