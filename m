Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083627;
	b=VLIGusDWydTMJR9qWpfbltT5uzhVc4xGqV+NbCF83N2YA/ljf1QWQtF1KO2nJaK7vOW5
	 Vgs9E/eto0WtF1Fe94U/RFSAsg8cI+T33FiMil9sR7jaxE/Vuyq5Fau8sqsnX1BH6PvEh
	 FE6a/5yVCyVdfQbxGZLusmkH//LIcwNiEBebe4Hou3+kg+VWDmthguQecMzyz/Z70Y+8Q
	 jN8Ey3A8SYsuoAEW8e5cpQkWxJrP9wMXSgNw7+SjoZmq996X3/+caAxW9VL7xYtO2PwHV
	 cBOjoZncgMQIkJPepBr2ik4IkLuFdFKcWPIl2+A0iMsE/hWmXNwT7UEkzLPP4jHY57A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083627;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:In-Reply-To:
	 References:To:Cc:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=0uAR46uulo2Tq4lHzBxiBtVeaeJEyUDq4vRbRvXtW0w=;
	b=mS/Fp7Qa37zLQFii+lkJT7rjfxKUAt7lIgBfS5vsdXwu1X2ttt202E9A96EGo36u7kP1
	 2k0AzZtBb1r7UrgPQydB37dEDXBfp8Uaum+EIb60U/sAc76JiUmoceHOoxXaqJQYQ+Dml
	 T6OZUiaqgwq4AqodhoO3wuBFPtJb9F9/B6HQ29pxcqqE15SvJYDp/0TbVH6wxCusznAgY
	 W07nbWsbI7S35e4EuUKr81gEKhedNI1xKYYI1sC7DAzlHy1Wwc6L55PpaEYL5fwueFEvv
	 huCACpEviEK5MbrFN35OM6xQO9kUY4KbP6qjETaU6uhQKcMiRJxF3b60fALyE3VOMGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Obmdyzuu;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA225606A682;
	Sat, 12 Dec 2026 13:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA225606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Obmdyzuu
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70afe742e;
	Sat, 12 Dec 2026 21:53:35 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 21:53:36 +0800
Subject: [PATCH v2] usb: cdns3: fix NULL deref in cdns_role_stop() during
 probe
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
Message-Id: <20261212-b173-v2-v2-1-8739b92c5c62@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAN9RHWsC/zXMQQqDMBCF4avIrJvgTFq1rnqP4iLVsQ6FKIkRR
 bx7U6HL//H4dgjshQPU2Q6eFwkyuhR0yaAdrHuzki41UE4FEpJ6YWnUQsreuOKisMZgC+k9ee5
 lPaVnk3qQMI9+O+EFf+vfQLwTXlETmSrPS4Vqi9b1cRV+hDnq6RM1d1G3DprjOL6+Z6NaowAAA
 A==
In-Reply-To: <20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn>
To: pawell@cadence.com, peter.chen@kernel.org
Cc: stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
 gregkh@linuxfoundation.org, rogerq@kernel.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26a87d24903a1kunmdbdf241011e10a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHhpOVhgaSUgdTEIYSEIYHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Obmdyzuu1wyWe+h5GDvN4E8LuUfSd8JeFCRsFZGJ9VgRkmIVEnaSfFD/ojLw71ztNXj1vQo86A1mnh6RVIrD3hF6ry7+//Tz+LwOT2FIidOwujFi2Jr213cAH4VWgIk0jwsOJaAefBrjw1Aw3HArMEqODbvdA3iehpC++KI/U/A=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=0uAR46uulo2Tq4lHzBxiBtVeaeJEyUDq4vRbRvXtW0w=;
	h=date:mime-version:subject:message-id:from;

cdns_init() registers the USB role switch at drivers/usb/cdns3/core.c:439
with allow_userspace_control set, so /sys/class/usb_role/*/role becomes
writable as soon as usb_role_switch_register() returns.  cdns->roles[] is
filled later: cdns_idle_init() stores the idle role driver at
core.c:279, called from core.c:114, and cdns_core_init_role() runs only
after cdns_init() has returned (drivers/usb/cdns3/cdns3-plat.c:169 and
cdns3-plat.c:175).  cdns comes from devm_kzalloc_obj(), so
cdns->roles[USB_ROLE_NONE] is NULL from the registration until
cdns_idle_init() fills it.  Between core.c:439 and that point lie only the
wakeup irq request at core.c:447, cdns_drd_init() at core.c:456 (ioremap
and register reads/writes) and the spin_lock_init() at core.c:460, so the
window is short rather than blocked on any outside event.

A write to the role attribute inside the window reaches cdns_role_set()
(core.c:378), which calls cdns_role_stop() with
cdns->role == USB_ROLE_NONE.  cdns_role_stop() reads
cdns->roles[role]->state at core.c:61 without checking the pointer
first, so it dereferences NULL + 0x28, the offset of state in struct
cdns_role_driver, and the writing task is killed by an oops:

 BUG: KASAN: null-ptr-deref in cdns_role_stop+0x53/0xe0 [cdns3mod]
 Read of size 4 at addr 0000000000000028 by task repro/86
 Call Trace:
  <TASK>
  cdns_role_stop+0x53/0xe0 [cdns3mod]
  cdns_role_set+0x9f/0xe0 [cdns3mod]
  usb_role_switch_set_role+0x6d/0xd0 [roles]
  role_store+0x85/0xf0 [roles]
  kernfs_fop_write_iter+0x1f3/0x2b0
  vfs_write+0x5fd/0x7d0
  ksys_write+0xc9/0x160
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000028
 RIP: 0010:cdns_role_stop+0x53/0xe0 [cdns3mod]

cdns_role_start() has had the matching check (core.c:39) since the
driver was added, and both functions are called one after the other from
cdns_role_set(); the stop side never got one.  The role attribute is also
writable by whoever holds the role switch through the role-switch class,
not only through sysfs.

A guard in cdns_role_stop() alone still leaves a race open once the role
drivers are published, because they are published before the controller
is set up: cdns->host_init() and cdns->gadget_init() store the host and
gadget role drivers, and for OTG the following cdns_drd_update_mode()
sleeps for 50-60 ms in cdns_set_mode() (drd.c:76) before
cdns_role_start(cdns, USB_ROLE_NONE) at core.c:162 starts the idle role.
A role switch write that lands during that sleep sees the non-NULL role
drivers, skips the idle role in cdns_role_stop() and with it the
phy_reset() in cdns_idle_role_stop(), starts host or gadget and marks it
ACTIVE, and the cdns_role_start(cdns, USB_ROLE_NONE) that follows then
sets cdns->role to USB_ROLE_NONE without stopping it.  The role stays
active and orphaned, a later switch can run host and gadget at the same
time, and cdns_remove() only stops cdns->role.

Register the role switch after the role drivers are published instead:
cdns_init() records the "usb-role-switch" property in cdns->role_sw_used,
and cdns_core_init_role() calls usb_role_switch_register() as its last
step, when cdns->roles[] is filled, cdns_drd_update_mode() has set the
controller up and the initial role is running.  cdns_hw_role_switch()
keeps skipping the hardware state machine when a role switch is used by
testing role_sw_used, which is what it effectively tested while the
switch was registered before the role drivers were in place.  No
userspace or in-kernel consumer can reach the callbacks before the
registration, so neither the NULL dereference nor the concurrent start
can happen any more, and the plain stores that publish cdns->roles[] no
longer race with the unlocked reads of that array.

Keep the early return in cdns_role_stop() for an empty slot as well, to
match the check cdns_role_start() has had since the driver was added.

Fixes: 7733f6c32e36 ("usb: cdns3: Add Cadence USB3 DRD Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- Register the USB role switch at the end of cdns_core_init_role(), after
  cdns->roles[] is published and the initial role has been started, instead
  of from cdns_init().
- Add a role_sw_used flag so the hardware role state machine stays disabled
  until the switch is registered.
- Keep the v1 NULL check in cdns_role_stop().

Link to v1: https://lore.kernel.org/r/20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn

Testing: v2 was re-validated with the role-switch PoC on 7.4-rc6: the v1 base still crashed in cdns_role_stop() (KASAN null-ptr-deref), while the v2 module reached the registration point with a real host-role driver (dr_mode=host) and the trigger fired inside the widened window with no target signature. The original stub could not reach the v2 registration point because CONFIG_USB_CDNS_SUPPORT is unset in the test kernel.

A reproducer is available privately on request.
---
 drivers/usb/cdns3/core.c | 48 ++++++++++++++++++++++++++++--------------------
 drivers/usb/cdns3/core.h |  2 ++
 2 files changed, 30 insertions(+), 20 deletions(-)

diff --git a/drivers/usb/cdns3/core.c b/drivers/usb/cdns3/core.c
index 0c455a46a8f9..38adfd255afb 100644
--- a/drivers/usb/cdns3/core.c
+++ b/drivers/usb/cdns3/core.c
@@ -24,6 +24,8 @@
 #include "drd.h"
 
 static int cdns_idle_init(struct cdns *cdns);
+static enum usb_role cdns_role_get(struct usb_role_switch *sw);
+static int cdns_role_set(struct usb_role_switch *sw, enum usb_role role);
 
 static int cdns_role_start(struct cdns *cdns, enum usb_role role)
 {
@@ -58,6 +60,9 @@ static void cdns_role_stop(struct cdns *cdns)
 	if (WARN_ON(role > USB_ROLE_DEVICE))
 		return;
 
+	if (!cdns->roles[role])
+		return;
+
 	if (cdns->roles[role]->state == CDNS_ROLE_STATE_INACTIVE)
 		return;
 
@@ -184,6 +189,26 @@ int cdns_core_init_role(struct cdns *cdns)
 		goto err;
 	}
 
+	if (cdns->role_sw_used) {
+		struct usb_role_switch_desc sw_desc = { };
+		struct usb_role_switch *sw;
+
+		sw_desc.set = cdns_role_set;
+		sw_desc.get = cdns_role_get;
+		sw_desc.allow_userspace_control = true;
+		sw_desc.driver_data = cdns;
+		sw_desc.fwnode = dev->fwnode;
+
+		sw = usb_role_switch_register(dev, &sw_desc);
+		if (IS_ERR(sw)) {
+			ret = PTR_ERR(sw);
+			dev_warn(dev, "Unable to register Role Switch\n");
+			goto err;
+		}
+
+		cdns->role_sw = sw;
+	}
+
 	dev_dbg(dev, "Cadence USB3 core: probe succeed\n");
 
 	return 0;
@@ -291,7 +316,7 @@ int cdns_hw_role_switch(struct cdns *cdns)
 	int ret = 0;
 
 	/* Depends on role switch class */
-	if (cdns->role_sw)
+	if (cdns->role_sw_used)
 		return 0;
 
 	pm_runtime_get_sync(cdns->dev);
@@ -427,21 +452,7 @@ int cdns_init(struct cdns *cdns)
 
 	mutex_init(&cdns->mutex);
 
-	if (device_property_read_bool(dev, "usb-role-switch")) {
-		struct usb_role_switch_desc sw_desc = { };
-
-		sw_desc.set = cdns_role_set;
-		sw_desc.get = cdns_role_get;
-		sw_desc.allow_userspace_control = true;
-		sw_desc.driver_data = cdns;
-		sw_desc.fwnode = dev->fwnode;
-
-		cdns->role_sw = usb_role_switch_register(dev, &sw_desc);
-		if (IS_ERR(cdns->role_sw)) {
-			dev_warn(dev, "Unable to register Role Switch\n");
-			return PTR_ERR(cdns->role_sw);
-		}
-	}
+	cdns->role_sw_used = device_property_read_bool(dev, "usb-role-switch");
 
 	if (cdns->wakeup_irq) {
 		ret = devm_request_irq(cdns->dev, cdns->wakeup_irq,
@@ -450,7 +461,7 @@ int cdns_init(struct cdns *cdns)
 						dev_name(cdns->dev), cdns);
 
 		if (ret)
-			goto role_switch_unregister;
+			return ret;
 	}
 
 	ret = cdns_drd_init(cdns);
@@ -462,9 +473,6 @@ int cdns_init(struct cdns *cdns)
 	return 0;
 init_failed:
 	cdns_drd_exit(cdns);
-role_switch_unregister:
-	if (cdns->role_sw)
-		usb_role_switch_unregister(cdns->role_sw);
 
 	return ret;
 }
diff --git a/drivers/usb/cdns3/core.h b/drivers/usb/cdns3/core.h
index 8c492fda924c..c059663dbb13 100644
--- a/drivers/usb/cdns3/core.h
+++ b/drivers/usb/cdns3/core.h
@@ -75,6 +75,7 @@ struct cdns3_platform_data {
  *           This field based on firmware setting, kernel configuration
  *           and hardware configuration.
  * @role_sw: pointer to role switch object.
+ * @role_sw_used: true when the USB role switch is used
  * @in_lpm: indicate the controller is in low power mode
  * @wakeup_pending: wakeup interrupt pending
  * @pdata: platform data from glue layer
@@ -119,6 +120,7 @@ struct cdns {
 	struct mutex			mutex;
 	enum usb_dr_mode		dr_mode;
 	struct usb_role_switch		*role_sw;
+	bool				role_sw_used;
 	bool				in_lpm;
 	bool				wakeup_pending;
 	struct cdns3_platform_data	*pdata;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b173-v2-a5e8e66a331c

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

