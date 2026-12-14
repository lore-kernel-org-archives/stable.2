Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278896;
	b=p3yJIOxAHR9VqSfDCzs5oMhpK96d9gMawwp8A5j9lP4itDCl+CXPIKQNHXXmVuXvJ0Ry
	 fFCc+T6DSljtbmAKLF3+911oAZZSwzV+tMb5vyDLoU6g7K+0kd+mAKxA/T9T39CXZXdOh
	 0qOdAGUdDazfv+9myRMi0JTb94Sieqw9u4SguryLBIlpj1j7bd0HFalAaTzTMQI/0A2Pz
	 6P0pNRYLx881qof5pxSkNrnuADP/3hM5hB3EZL2pzkXyY6+VOeCQl5UFnUARBNhVY8CZa
	 oPiFo8EfDnUWfQYcyvvbzttLnQZegCEEd2r+usF56Bl91h3IcTJjWycxI6vfYX14mdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278896;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=myVhKDyn1HPZ9qinV9M2UBf4BewsUETsTK4NSZtfneE=;
	b=kYVlAhOTtwuQNaMKQe69s5MfsnR0IODqlNz8afNf+mEzajdp1RGOQRSA9wLxQD6G1qEo
	 n+LRb2KkHq0/P5ZQ4+6y+cQW3WV9rctvk9TXRBpESPPUhPnwBIAim46GQoSQv4utJV/N8
	 chfIyqoi2BMx5uRztBvyd7PE4pVWceC+WPYqlzysQnjmBk14GAW4/qYN5iuAiO7iub8/c
	 muNpxxPQDkDgay7D6PfHzjNm5cXPev5jdqGGoREvi2Pxo+/SccFko1sRc93BLApwVGM2c
	 B6U9IN1nkyeadVFIuXO8QCRgzOEaGk7AVZzginStb9J7g7zUkUi2ou6HpIeivmotM1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=UB4wVqny;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32ABA606A31D;
	Mon, 14 Dec 2026 20:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32ABA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=UB4wVqny
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 9BA4E1F939;
	Mon, 14 Dec 2026 21:08:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797278885;
	bh=myVhKDyn1HPZ9qinV9M2UBf4BewsUETsTK4NSZtfneE=; h=From:To:Subject;
	b=UB4wVqny3WPtTiEpWnuFqfYPqBvn5xk1BrnwlG9WdE5z7juwHM72MLRwnPifXM4la
	 C07GHCwOnBBHtmy+WfuflhuABqc35IuCMNDvLsYCBoFkgXDc/clbD7m6sBE22tUxfP
	 sYklxDdkfEo1rxumBtON48A6B8UVNmZjqtjWDezV0CZ6KDCpkOtM1bqYVvBRWpr0MQ
	 i2ZBwzHxmG/WI0BkojBzVoUImG0Q+CJwLkciyz5ZaFGeNem2SzJsvsiQgSFvq8Cg+X
	 gLPZdFs5wfb3BfKyoiXQOH/xoSL2NQlskEWDD/BK3fuiqG1dbWP4kc2woFIrB6rY96
	 SpYlwDRrhgDRg==
From: Francesco Dolcini <francesco@dolcini.it>
To: Xu Yang <xu.yang_2@nxp.com>,
	Peter Chen <peter.chen@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v1] usb: chipidea: fix race between probe and role switch requests
Date: Mon, 14 Dec 2026 21:07:58 +0100
Message-ID: <20261214200759.6759-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

ci_hdrc_probe() registers the USB role switch before the initial role is
started and the interrupt is requested. From that moment a consumer,
e.g. usb-conn-gpio, can call usb_role_switch_set_role(), and
ci_usb_role_switch_set() runs the interrupt handler on a controller
that is not ready for it:

  ci_hdrc_probe()
    usb_role_switch_register()
    |                              <- (A)
    ci->role = ci_get_role()
    |                              <- (B)
    devm_request_irq()

(A) ci->role is still CI_ROLE_HOST from the zeroed allocation and the ID
and VBUS events are not enabled yet, so the handler falls through to
host_irq() with ci->hcd being NULL:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000138
  pc : usb_hcd_irq+0x8/0x4c
  lr : host_irq+0x1c/0x28 [ci_hdrc]
  Call trace:
   usb_hcd_irq+0x8/0x4c (P)
   ci_irq_handler+0x74/0x150 [ci_hdrc]
   ci_usb_role_switch_set+0x58/0x70 [ci_hdrc]
   usb_role_switch_set_role+0x4c/0xa8
   usb_conn_detect_cable+0x78/0x13c

(B) The event is handled and ci_otg_queue_work() disables the not yet
requested interrupt. devm_request_irq() then resets the disable depth,
and the enable_irq() in ci_otg_work() is unbalanced:

  Unbalanced enable for IRQ 218
  WARNING: kernel/irq/manage.c:776 at __enable_irq+0x5c/0x78, CPU#0: kworker/u4:0/12
  Workqueue: ci_otg ci_otg_work [ci_hdrc]

Register the role switch after the interrupt is requested. The code
running before that point (initial role selection, OTGSC emulation, MSM
glue) only needs to know that a role switch is used: make it check a
new flag, set from the usb-role-switch property, instead of
ci->role_switch.

Fixes: 05559f10ed79 ("usb: chipidea: add role switch class support")
Cc: stable@vger.kernel.org
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
The oops was first hit on a downstream v6.18 kernel. On v7.4 it
reproduces on a Lino iMX93 only with an artificial delay, and no longer
does with this patch applied. The unbalanced enable warning was seen on
an unmodified v7.4-rc4 PREEMPT_RT kernel on a Colibri iMX6ULL.
---
 drivers/usb/chipidea/ci.h          |  2 ++
 drivers/usb/chipidea/ci_hdrc_msm.c |  2 +-
 drivers/usb/chipidea/core.c        | 34 ++++++++++++++++--------------
 drivers/usb/chipidea/otg.c         | 10 ++++-----
 4 files changed, 26 insertions(+), 22 deletions(-)

diff --git a/drivers/usb/chipidea/ci.h b/drivers/usb/chipidea/ci.h
index f0151b471154..58f49cc2f877 100644
--- a/drivers/usb/chipidea/ci.h
+++ b/drivers/usb/chipidea/ci.h
@@ -209,6 +209,7 @@ struct hw_bank {
  * @supports_runtime_pm: if runtime pm is supported
  * @in_lpm: if the core in low power mode
  * @wakeup_int: if wakeup interrupt occur
+ * @use_role_switch: ID and VBUS state come from a USB role switch consumer
  * @rev: The revision number for controller
  * @mutex: protect code from concorrent running when doing role switch
  */
@@ -227,6 +228,7 @@ struct ci_hdrc {
 	unsigned			enabled_otg_timer_bits;
 	enum otg_fsm_timer		next_otg_timer;
 	struct usb_role_switch		*role_switch;
+	bool				use_role_switch;
 	struct work_struct		work;
 	struct work_struct		power_lost_work;
 	struct workqueue_struct		*wq;
diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
index cec8474d7a95..0c17c662c7d1 100644
--- a/drivers/usb/chipidea/ci_hdrc_msm.c
+++ b/drivers/usb/chipidea/ci_hdrc_msm.c
@@ -114,7 +114,7 @@ static int ci_hdrc_msm_notify_event(struct ci_hdrc *ci, unsigned event)
 			hw_write_id_reg(ci, HS_PHY_GENCONFIG_2,
 					HS_PHY_ULPI_TX_PKT_EN_CLR_FIX, 0);
 
-		if (!IS_ERR(ci->platdata->vbus_extcon.edev) || ci->role_switch) {
+		if (!IS_ERR(ci->platdata->vbus_extcon.edev) || ci->use_role_switch) {
 			hw_write_id_reg(ci, HS_PHY_GENCONFIG_2,
 					HS_PHY_SESS_VLD_CTRL_EN,
 					HS_PHY_SESS_VLD_CTRL_EN);
diff --git a/drivers/usb/chipidea/core.c b/drivers/usb/chipidea/core.c
index 9d2e478340a9..97e5977bfda5 100644
--- a/drivers/usb/chipidea/core.c
+++ b/drivers/usb/chipidea/core.c
@@ -1172,19 +1172,7 @@ static int ci_hdrc_probe(struct platform_device *pdev)
 		}
 	}
 
-	if (device_property_read_bool(dev, "usb-role-switch")) {
-		ci_role_switch.set = ci_usb_role_switch_set;
-		ci_role_switch.get = ci_usb_role_switch_get;
-		ci_role_switch.allow_userspace_control = true;
-		ci_role_switch.fwnode = dev_fwnode(dev);
-		ci_role_switch.driver_data = ci;
-		ci->role_switch = usb_role_switch_register(dev,
-					&ci_role_switch);
-		if (IS_ERR(ci->role_switch)) {
-			ret = PTR_ERR(ci->role_switch);
-			goto deinit_otg;
-		}
-	}
+	ci->use_role_switch = device_property_read_bool(dev, "usb-role-switch");
 
 	ci->role = ci_get_role(ci);
 	if (!ci_otg_is_fsm_mode(ci)) {
@@ -1205,6 +1193,21 @@ static int ci_hdrc_probe(struct platform_device *pdev)
 	if (ret)
 		goto stop;
 
+	if (ci->use_role_switch) {
+		ci_role_switch.set = ci_usb_role_switch_set;
+		ci_role_switch.get = ci_usb_role_switch_get;
+		ci_role_switch.allow_userspace_control = true;
+		ci_role_switch.fwnode = dev_fwnode(dev);
+		ci_role_switch.driver_data = ci;
+		ci->role_switch = usb_role_switch_register(dev,
+							   &ci_role_switch);
+		if (IS_ERR(ci->role_switch)) {
+			ret = PTR_ERR(ci->role_switch);
+			ci->role_switch = NULL;
+			goto stop;
+		}
+	}
+
 	ret = ci_extcon_register(ci);
 	if (ret)
 		goto stop;
@@ -1228,7 +1231,6 @@ static int ci_hdrc_probe(struct platform_device *pdev)
 stop:
 	if (ci->role_switch)
 		usb_role_switch_unregister(ci->role_switch);
-deinit_otg:
 	if (ci->is_otg && ci->roles[CI_ROLE_GADGET])
 		ci_hdrc_otg_destroy(ci);
 deinit_gadget:
@@ -1318,12 +1320,12 @@ static void ci_extcon_wakeup_int(struct ci_hdrc *ci)
 	cable_id = &ci->platdata->id_extcon;
 	cable_vbus = &ci->platdata->vbus_extcon;
 
-	if ((!IS_ERR(cable_id->edev) || ci->role_switch)
+	if ((!IS_ERR(cable_id->edev) || ci->use_role_switch)
 		&& ci->is_otg &&
 		(otgsc & OTGSC_IDIE) && (otgsc & OTGSC_IDIS))
 		ci_irq(ci);
 
-	if ((!IS_ERR(cable_vbus->edev) || ci->role_switch)
+	if ((!IS_ERR(cable_vbus->edev) || ci->use_role_switch)
 		&& ci->is_otg &&
 		(otgsc & OTGSC_BSVIE) && (otgsc & OTGSC_BSVIS))
 		ci_irq(ci);
diff --git a/drivers/usb/chipidea/otg.c b/drivers/usb/chipidea/otg.c
index 8ac8969a45f0..bb18fc827bad 100644
--- a/drivers/usb/chipidea/otg.c
+++ b/drivers/usb/chipidea/otg.c
@@ -36,7 +36,7 @@ u32 hw_read_otgsc(struct ci_hdrc *ci, u32 mask)
 	 * detection overwrite OTGSC register value
 	 */
 	cable = &ci->platdata->vbus_extcon;
-	if (!IS_ERR(cable->edev) || ci->role_switch) {
+	if (!IS_ERR(cable->edev) || ci->use_role_switch) {
 		if (cable->changed)
 			val |= OTGSC_BSVIS;
 		else
@@ -54,7 +54,7 @@ u32 hw_read_otgsc(struct ci_hdrc *ci, u32 mask)
 	}
 
 	cable = &ci->platdata->id_extcon;
-	if (!IS_ERR(cable->edev) || ci->role_switch) {
+	if (!IS_ERR(cable->edev) || ci->use_role_switch) {
 		if (cable->changed)
 			val |= OTGSC_IDIS;
 		else
@@ -85,7 +85,7 @@ void hw_write_otgsc(struct ci_hdrc *ci, u32 mask, u32 data)
 	struct ci_hdrc_cable *cable;
 
 	cable = &ci->platdata->vbus_extcon;
-	if (!IS_ERR(cable->edev) || ci->role_switch) {
+	if (!IS_ERR(cable->edev) || ci->use_role_switch) {
 		if (data & mask & OTGSC_BSVIS)
 			cable->changed = false;
 
@@ -99,7 +99,7 @@ void hw_write_otgsc(struct ci_hdrc *ci, u32 mask, u32 data)
 	}
 
 	cable = &ci->platdata->id_extcon;
-	if (!IS_ERR(cable->edev) || ci->role_switch) {
+	if (!IS_ERR(cable->edev) || ci->use_role_switch) {
 		if (data & mask & OTGSC_IDIS)
 			cable->changed = false;
 
@@ -191,7 +191,7 @@ void ci_handle_id_switch(struct ci_hdrc *ci)
 
 		ci_role_stop(ci);
 
-		if (role == CI_ROLE_GADGET && !ci->role_switch &&
+		if (role == CI_ROLE_GADGET && !ci->use_role_switch &&
 		    IS_ERR(ci->platdata->vbus_extcon.edev))
 			/*
 			 * Wait vbus lower than OTGSC_BSV before connecting
-- 
2.47.3

