Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044025;
	b=0xQvrADt2VLJpPLW5lXwflH6LZ70FDJycRrzpOB/Hy9+TnRk4WUAGa75bfvPgljiZPAm
	 qc06LyU5qSfka4jIwqEu1T9vxpxfwJZDXKNXPTyWxEi7iC9wj4CMy+FQtqdj5b3tbwFvk
	 OuQ9Hu2qKkQm4xIVsUnZS1IttzPcBHqspteRRcxG+jdF9+v2Hg0VafqlJnF9qz5Q3/Te3
	 xxv+zldWwWCOTnHVuCBT+nii+5WDIlsdYX5VvjLLr3E/sJj43SPpYBvCIiEoXTIuDO5MG
	 LlE/ssUNzthpPf552BPrkQB3zuoPN0vi1kZjGVlKzes1r6nH4fUS9nOTK8YnxQkjQ1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044025;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9/tv4mG5XfHiQcVqoazWxS0Xnu/eIW4VrhD3VWaOHeo=;
	b=IpO53uUET30SVdmZZT8zNYxt93B3+YOQRpwsSrZhutA19J6VSixUlmvFmwaduTco9ZzY
	 DrfU546bVnp3+Ck5gXQgcl+p1YOjwwbIefcDTuJcO6lkkoZqWRoiCbwnr1X/ChT69fWhX
	 wX+H4Bht2rer1Kr74UIX4p7xGzCcAPmT60gb4pTCjgMDZ+pPGBgM/S7e0nOZLyXJ2LS0R
	 UY7OJfTK+cUEw1P6P31ZQV+YTgSfSTUIZmpGMpUzD+QMLh5u+H2cc5+QpZijdZpF+yTHW
	 GkNf/nPX43sCgXNCvvuLliCvdWQAISwgK5TXkzSy/LWK0SeGQ8ahHJ/4Q5GA26dmGMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PRBqQ2iR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E198606A327;
	Mon, 30 Nov 2026 13:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E198606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PRBqQ2iR
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 155E6205BA7;
	Mon, 30 Nov 2026 14:07:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9/tv4mG5XfHiQcVqoazWxS0Xnu/eIW4VrhD3VWaOHeo=;
	b=PRBqQ2iRLFZ1RNxS1mq5fod1sWGtR/zcZ/4d1zWCm69Fx2oAMT8bsbd7+LQavjeKPQ8VlQ
	zSmOTB8uGCWf/Zzht/Yx4mv3/kgGl5gu8xAfKyNOFMRv20Waj/QEWlXuRqHuCI1e9X5uq1
	yXAVCxLTGinapJzYMRXVvbjqfOH6v+Zrbb5vSU2acRZz/pgJQH5Ah5vtehfOmmNSfT4api
	8RRhu+LeOeQieLDsfOzxp6wgUvL8Mnz86QAS0k2dwjSoa51OccZ31VTEhtZiHeeATk+OOF
	DIkFsU/1KTP763ATJLdzRecqdKq8md7Mx9158lkXhEHFgdoUUYVHEKzAagPcAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9/tv4mG5XfHiQcVqoazWxS0Xnu/eIW4VrhD3VWaOHeo=;
	b=AKuGGx2KwB8KAIagDtU2mgMnOsIOdgBulz7ZIir5WVp26YVIncS6J22EnfYU8mXxwLjpap
	ecPto8QIGrhp5AXYm2vqbRbY/TThOzqsiefAG6IUC8lknYbKjCCNY9XZb1I/qPjne3C3JN
	1ppyqfM/yJtwVg+V/FpiqoZ839lmxjkP0Gu+FGe+/NVHLl7LuLK3CnZ7Vad9JTf5IA0SE4
	L+mpL9KPmn7CXm/qBTx4H4OsO/clEwleTHLaxIkZBwIauMrmG9mjuvuoN2sGmNoJnQWQ2b
	TZ5WTMBFRGJnsfu5i4Wy8XwbZ1Lf6e+pmsaWvw4Lh6lGQMbTqBALzb4Dpp3XIA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796044022; a=rsa-sha256;
	cv=none;
	b=LWSczUKYOY4eU+bVTNoY4GMqdb3f1o/sdFPXUN+k4xf4rf6ixIteJ8CFXkf5C03TQmZmXX
	swBdDw1wLLoRTx6QGG4OTotZh8Q+YnHVN8xMP3DJdlaXwI2GCqjr0PdoQS+fW/PytumCBt
	PaJlKZyI27oaNB4oZrfKMeSqAQeHAr5bn9CBB0l2Izz8bGN7f8BD8rZdm3knwr5A+U7A+y
	OcRB+60U1F+YXwGQK4R/VYGlUMhe36i+HtnM31SecAJBlv4+itGZgWNWEAK9TVWSLnPfwY
	U7ll6BbbXQiLfNGT5gSmt8h0G4bokG8niLtEO73r5ayoSSjumY7lniKGYpXjqA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 14:06:51 +0100
Subject: [PATCH can-next v3 4/6] can: bittiming: register_candev(): reject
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
Message-Id: <20261130-bittiming-fix-conversion-v3-4-e61f92dc76d0@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
In-Reply-To: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, stable@vger.kernel.org, 
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=5563; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=REjI7Qug0oX1kBb3pBsM4WZyl29rWcR9fQOs+3jG078=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmLfmQWKpckR/MUS6l/uT/kqCpoqqrD1rpNCqdVZ/Pm
 3l2XqF6RykLgxgXg6yYIsvSHycUBQIdSntfJkyCmcPKBDKEgYtTACbS+4iRYeO2kInly+boXbSS
 /OCTaPio437KG51tl7ZuYZ/sx+PYUs3w31HtkX5/h4z/ebm+86q/Htt3rTobe+ai3JqM5Xe25We
 UcwAA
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
 drivers/net/can/dev/dev.c | 74 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 70 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/dev/dev.c b/drivers/net/can/dev/dev.c
index 3207c0e08712..705c1968b3a6 100644
--- a/drivers/net/can/dev/dev.c
+++ b/drivers/net/can/dev/dev.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/netdevice.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
 
@@ -595,15 +596,54 @@ static int can_get_termination(struct net_device *ndev)
 	return 0;
 }
 
+/* Upper bound for the bit time in time quanta. The limit keeps the time segment scan in
+ * can_calc_bittiming() bounded.
+ */
+#define CAN_BIT_TIME_TQ_MAX 1024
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
+	    bit_time > CAN_BIT_TIME_TQ_MAX)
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
 
@@ -632,8 +672,34 @@ int register_candev(struct net_device *dev)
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

