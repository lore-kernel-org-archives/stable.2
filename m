Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604329;
	b=uT9GKQjQn0GUXFyzlwtFy9voLuqNQSb1ux2BcGOiy2PwESeU561SN4PiXsQbbpPMsXU3
	 Snfm8GIz2uzcFJVkitcBoRny1zMfdSqnOsfoKUKoSxbON2G1l7fn5S4cNK7UBm4t8vIM7
	 uAFpvv1fnOVjDkAbReyJEtmEdD0qdHaIQc0vD5qT8Ts9qKkXg7JZGtKeEpZM+UyGP1QBd
	 RDKh9IPvQUoarsqOQf9WswvxPn+aKJ+6z9AiYwFfHwcNpYqlXlVXPKLymJCXoDdkDSjII
	 ucZEtpGG5Gm0c5yNkDaD+0ViGIKn5pRZt7gUpvXztVokmgegE5hlnVkwKkmGnj+wZCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604329;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ENoRSEDBpjyKEIxYEkdCXK7JV252WnDxxHMyO8xJVfQ=;
	b=RhVS1qZ5AeAERhvM2NLbUMx541oThQT2LTz/ok1+nMVlonJDqDRiza1ngrmpgLO6rjDX
	 JnutNZubbQ1mQGLk+qy01OgfzTDyhvKtGgmAWK2a4vwSTcRvKi3c8BC1hgQQo//DgAADF
	 5S1Uho+oD4BKKzZqL5GX7gpRyRWoboDtvVoFPO9+o9N2BzCvl50pgCcGgdZGbfeBR1TWn
	 9BYrADvfOpgitXPUahoswonzDhqaE/1z2gOV1WLNceO9W+EMgU+atbv4AsAmXGLAgXXxZ
	 rc4zPqnFnucjxlUqEniutCUERPjyVMSBOUiLHbvBD0wEAj5DR0jut0sckZhKEwNKMDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g3j00dCT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6888D606A334;
	Fri, 18 Dec 2026 14:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6888D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g3j00dCT
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E9D47201F1A;
	Fri, 18 Dec 2026 15:31:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604317;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ENoRSEDBpjyKEIxYEkdCXK7JV252WnDxxHMyO8xJVfQ=;
	b=g3j00dCTw85XSkf0EzrVMCSNl5y4QaG59klT3YhLFEAo5ng0JqXflrOjuOV5plTnhqchxt
	/GeWHj7gmZk/r5AGjqWPjrfIxM3XNT3mLyBEa4mWmyGvWedn1gcINFf5M0zo7psPfopodP
	FjjKahBCMF/qTC5k/p0upo+CcXfnpVeKyzYmO6PxOqIZVm5caOktCJCwFX6FEEC+Es5r+z
	XUUK3aqcdpJg51c7zbqdWRbWjy/Q6ikfUO9FbGavSw4KL34JKKnkGBGxDKZje1xvG71+Ts
	VsG6pJVQ7s9lUwvHlw17qbCpfRwrOEQYOvHs9sV+NzQr0RDRSsPyDVOO6wAbqw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604317; a=rsa-sha256;
	cv=none;
	b=SbQ/rg99BtNgCARTV7nhJCCf0EOj+SX7s4KGmGcHuwkM2siwZ+u+sPDMe3XTC1aldURJv3
	3LaCbbENCQblLkchduLcOWCmYVoUgCYdtOLI9FFT/LGGWoO6BZ8U62pQZpnTFXMWM0CNJa
	vwJ4WjpdIMvKbn7tyQ4JTq9UYoas1HDOohY5YovehKwvJ7UC2oXB/5bxSYxjl3BqjgvLF3
	oxl4GEprILG69dTHatkg2RviAxFEhEnxjS51+GWBZXuPL08sl7K5Nnhn0vFWJVp1sbdAuP
	MKuYj5OzO0z/vZNJcIkOzJ0i1YVCNB05JyHT6/0JLcwmq5u1gdZfkBoGojUGAQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604317;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ENoRSEDBpjyKEIxYEkdCXK7JV252WnDxxHMyO8xJVfQ=;
	b=W8qzCgj3stHWnOst19Vbq2u/LWFSloOjR5gRYLFOZ4uEOUSuxAkYeVFipHKiORQiMPHezL
	ZqQE9/V93HMvhXyq9KyTgwRE4IYvCjkrcv0Xtpj5Fy4uvwbS2AeMtLqaY/3+kPPwscLncy
	oFXe521mG10dt4Moc92IiUeT+Dm3cB4BPOc5zo89tFEc/8gN2Emt48+Ozb8xYFk+9J1K3M
	DvLNJTAzBYEhejq9Z5QYUfDO5DtugPfH/LWdbx3fZB80zKhlJ6X/N7bhe88xR/TPTWZC4O
	Q+AVUk4wMR8Wv7t3CIofbHa/mxtCi2QfvgwcwcnKzc+Bb9LgEkKOxS3+rjN5RA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 1/8] can: bittiming: register_candev(): reject unusable bit-timing constants
Date: Fri, 18 Dec 2026 15:19:06 +0100
Message-ID: <20261218143146.824403-2-mkl@pengutronix.de>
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
Link: https://patch.msgid.link/20261206-bittiming-fix-conversion-v5-1-ad91d197836f@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/dev.c | 93 +++++++++++++++++++++++++++++++++++++--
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

base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

