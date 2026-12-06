Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593564;
	b=eSsTXqvVNlXy2RFYtMAHtp1WkjHixzoRyoNE8oryTrrhbV0ELWEh7CyUc174yNY3cTkM
	 xa0HCn8V5ci+0h8dupcfVMqrI3n9/KX/rTqbQJuXvb8pjz8VsJKJk/dGmCs5YvnUmCcPC
	 yV15UByZax+Lcnexu/wTb6BxMGG6Kh91JRMSRqpYc+c5SkXe4cn6/HRugmS6EeXmAUhSQ
	 Cwut+xZqCDI48RkAUHm2+GgtYkdXoMd2NaA+orOG/D9nNlEQmDAJ0rAtkH1q9WT8F4kHJ
	 ViCTnFvCCuD5vWrJJtLssWRVgUOW74237RFVhM7xdCk1Xz2FP/TKKG6FovlKoVwitYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593564;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GI+PRBTl5KjRvg3sd9Refta8i2wm1EF48ksq6Nv1sHg=;
	b=O+52NVwgus2n0+f2TJxaO2U88Xr5Odv+k/hIpOD8MCrK6ErQI1mY5HfzuvGqZ0NAhpVW
	 MKvKKwpnNjIq0QDmMEJrIggZSux45tPXORMJjNfhkXRO50tkBPD4au4O6Fh2tk+9DBOs2
	 U1Shy49s01k//DVbV+RPz6Ofy7+FFyW8trzdYs3PEIS0mg40JtBiSs0wJ87BAL+aXYpqk
	 U3e8ZNTUSUmgcuPRfwnzhhhAQffvSMoIn1ALgyZ06yEyKgni1DSyEWgyx7VzWRvvozn2Z
	 hNiNL3W/brqqyTRMaFnVLqEy1udRJFy9qlcUEuV/fXZe5IofwnzBtr3Zhe4OylHIEog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KcGW0ceQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5B9606A322;
	Sun,  6 Dec 2026 21:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C5B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KcGW0ceQ
Received: from pengutronix.de (p20030102af17cb002bab8040d808c877.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:2bab:8040:d808:c877])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 02EC120013C;
	Sun, 06 Dec 2026 22:46:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GI+PRBTl5KjRvg3sd9Refta8i2wm1EF48ksq6Nv1sHg=;
	b=KcGW0ceQqm5cqvxPmtVaQRFrey9dEeIS9AsYLHirbIfgC2FhyT9ywqDiYNvth78KQ3+JGQ
	Ca3x6BXaDxBWA37X79Rh+wfP44MaDsnefrckhUAkUBAHnxTpwZky0ekSlumjot0WLZ4DAT
	6k+LrzOFxs5p28ld3WpgANnGCOGHEp7jesmORxTaSQh7IIcWVAICtSz+ktPBxhknE07oeJ
	JD8gKzNvkfk134KiSyBj6atwA1jKgSyPO9NqObe9kJe+06OJOkYwO1Z3uUcpJucPwBGDWq
	VNPyWGBZc4QMTMoFrdsjY78TfdqBge7kl1bOdw1sJ9+/2ufrsPbt7Im0ED55vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GI+PRBTl5KjRvg3sd9Refta8i2wm1EF48ksq6Nv1sHg=;
	b=a4kF9qbQgRTWpnf9jZ2xNR9+wRcUw3lbImkj45IQ2OKZ5r/vTyLk0ElyP41JaJ0eTcy79t
	QDCH3VcmtakfnowKmgQVrcPcbJYTuoP8MR9f1aNIieCwPp+ZBQ/8R4z/+oZ6ntGZkwRBkX
	SZtovVn79wahaIp6XVvs1OGJijhpi9on7k+RVaCxVLGxnpRajqO2RergfzCGTPMJ0qZhH8
	txzVMaFUphg0GRJxqrbF65N59oidXshXRjbpTS17BEAV+k4YXQjWheO92iywQlxdSx8Nks
	4ipZ5l50nJ5BFXwpjpLfX42nOFiu3Xsj25nqOxOFEGv1YQ5UeNwINI2kPNdDkQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796593561; a=rsa-sha256;
	cv=none;
	b=Lg+MELPblIRTdwT6WPRvG9HKdk/huWp8uEk6QlTmUk4Sj/OHxrfilD9DgJzF/TvFVcwIHz
	bSSolz19Wvlun0voCn5SbSsF4fcjDhWacQ1fZqNLEl0seIXdeE5t1N1AQKH3zaZ/KjlZap
	O9GtbmrsvHDyNgy2X+JqDKPE5vM81ZJO84OsFRxcLnofZglMi9gMl9F66gCYF3yK2B+5pC
	ULJl1e9scYKpuKujlnHErY6VuPwUEt3MK2RNmFS2XtZjzjcWWEkkBN5UIoSqA+30Yu1o57
	ttHzK6+UkX3lVDOtUefDs70BRv9ztQFBFLdjX26k0mcFmXjNBvoBB2Kzx/YPAg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Sun, 06 Dec 2026 22:45:44 +0100
Subject: [PATCH can-next v5 1/4] can: bittiming: register_candev(): reject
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
Message-Id: <20261206-bittiming-fix-conversion-v5-1-ad91d197836f@pengutronix.de>
References: <20261206-bittiming-fix-conversion-v5-0-ad91d197836f@pengutronix.de>
In-Reply-To: <20261206-bittiming-fix-conversion-v5-0-ad91d197836f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, stable@vger.kernel.org, 
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6336; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=3jjm37Dbczv25fmVfhwEEZcJIwxkQfA94ztkt0X8jLI=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWvT7ZY+vHJEMNQ841jXf3rJuQcPnApwcByR8yd01xV
 tJ4d+TBxo5SFgYxLgZZMUWWpT9OKAoEOpT2vkyYBDOHlQlkCAMXpwBM5P5rhr+CRfp8qzPLt/df
 u2jTXzOxoPn77dXR3+QKFJ+c7I3nilnLyNDYJd6woiswbMKBkNZwc6Wf889xKrTUJtpt+L78777
 36/kA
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
[mkl: rewrite commit message
[mkl: check brp_max]
[mkl: check pwm{s,l}_min against 0]
[mkl: ensure that pwms_max + pwml_max doesn't overflow]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/dev.c | 93 +++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 89 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/dev/dev.c b/drivers/net/can/dev/dev.c
index 3207c0e08712..5c7117b23a4d 100644
--- a/drivers/net/can/dev/dev.c
+++ b/drivers/net/can/dev/dev.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/netdevice.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
 
@@ -595,15 +596,73 @@ static int can_get_termination(struct net_device *ndev)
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
+	u32 shortest_symbol, longest_symbol;
+
+	if (!pwm_const->pwms_min || pwm_const->pwms_min > pwm_const->pwms_max)
+		return false;
+
+	if (!pwm_const->pwml_min || pwm_const->pwml_min > pwm_const->pwml_max)
+		return false;
+
+	if (pwm_const->pwmo_min > pwm_const->pwmo_max)
+		return false;
+
+	/* can_calc_pwm() divides by the shortest PWM symbol. */
+	if (check_add_overflow(pwm_const->pwms_min, pwm_const->pwml_min,
+			       &shortest_symbol))
+		return false;
+
+	if (check_add_overflow(pwm_const->pwms_max, pwm_const->pwml_max,
+			       &longest_symbol))
+		return false;
+
 	return true;
 }
 
@@ -632,8 +691,34 @@ int register_candev(struct net_device *dev)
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

