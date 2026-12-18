Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571742;
	b=SOZiuF3fyXycZRTfV72wGfKX6iNbwLq2DXLzjSg4tSYo3FLY26Zq2C4vSXyXbsinfp6o
	 m8sW8kugBHJgFxNH6dggY+3VWCwiM2MgPTDkV21BRHkQRoFfcm8rU1Pqr7ZAq79Oy5a1Y
	 QjZiVyovW6oPAuTl0xEWf/tHWyzrSLVFWOg/9FS2oifhqNIT0RYYa3NHT1jhjQ/ICze4o
	 GteX+jN2sG7IQHpK8a2lHUvc/fRm6a38OnkeIgJWD8VqSfPDoMIcUVy5L/eNX63cCq92K
	 19DDjqoKNUCXVVFkucqgo0Q8kcMoq6Y4+xZCXV48iOhEIanPFuRDUHE47klgjURGnYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n1Xe2rw4tv+sWweceXCeyJihYnCWc6pe4eMw+TQgDuk=;
	b=iXeynWxkTWVPeioVnECoKsBpLSGPgtI+EitTTEh5xsfzZNBkDUiPXy2RN3JfQ8nxO9xb
	 xWw7Ydf49fegZ56UDfhD1GMr1CXBoDSt54LKZQCOtEKwVY6TZnkqcVQTcFMtvX8SRsnom
	 nh/qY9C0mQbM2aWYVIVhqAgDs1j7C3Rf123KAHFbETH/tOJt9VNQeSJIa0LMF9evqeih+
	 kpXVHbNOi0UzRtCWWh9d5zq1bbu9mAateD1sqEREAx9pxmfTfqyec1/otQQUjakwCrn7g
	 Qa5DSyW+QJ8mvUqB9bbRhWC+tTNZKMFnOhLllbNwbCWF4vkFX6y35m5mxk9TpoBWH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qa/9v3Gq";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E18C606A690
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E18C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qa/9v3Gq
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1913343c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571741; x=1798176541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n1Xe2rw4tv+sWweceXCeyJihYnCWc6pe4eMw+TQgDuk=;
        b=qa/9v3Gqs7JYre8BnlgUF8eKVvNMktDe0S+RwX+xFY6bSyJVwC6Nm+V1JDK3iGXTjI
         gknapKKhHLgRsUnU8NEqWygvujjNnPbHgHnqHKCKdIdR1OnTHgr+EbE6TkW+/QAWh/cY
         Ylz/N+Vofkc08LdeDlwZrMO81AJ8gdyL7sXYdjdp93ttG28fUPh/eGPZI7XXBGnH6HQt
         HSaJ1ySBExQ77k32zs8Azo1lr9siMCHSwW7uqywC3Eyk3dr9fzC5haqFI7M7tW78bK6e
         hc9Dl8T2kJpffMJFZipx92Bf6d9iCyLarIQwsE4BuqaChRpq6aLYEtihXioE+0prBTW7
         P9HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571741; x=1798176541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n1Xe2rw4tv+sWweceXCeyJihYnCWc6pe4eMw+TQgDuk=;
        b=GxZKL1faAusvLeD31jaAsUv+X5JCpHxHEw7T5MXrMuWbtIaGcER6nZmejaFFVGtvuM
         OdxbGj++SOlzrkFv6lSAvl+TQXLx1XyPwWaMl5/ReGZekS+2FmOfjBIM6ZunXF+ZvaV9
         Fnzu8Humw/RVzaovRd7HsSDNPgk7rON0a1+ZDzME41UishHiXYEStLeslKYsapd02bfX
         OWlA1GvDtQiMLQUj76ybH8Wv5h/2k5sgr7wZtpLhcbLcWXN5yTxJ91VjCOaGzm+SYHU5
         3Gg6bk7oE7jZjggdvb2MrqOLuKPVRWeeQk3VxfMxYhwnr7DsuSSzl2Zu4Po380fYUQTq
         J5qA==
X-Forwarded-Encrypted: i=1; AL+hErHh6F7CW6YgSwyzqofpNXCLr1OUF37OWzyz5MyPvAhTrcYoS+U0cMvjzl1lEI6z7bAh914WdnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcI/EZf/zSvJicvaqKMH8ifONzxgEwHXUJcvQtnF9GgckGIpLD
	3Ae6no+oaMql6BX9B4dhdVyCe5jVnDgpMzyDVzl/FBMCL1n22T6rnGdy
X-Gm-Gg: AZFdTZckgRAInfoEFcKM/7MLIt6PXwKU757lgntc3E+NPDl2wvPfEPNe5xYCOP1CUB7
	GKqlSbk/fujQX+hpFujlnw7ZctOkkBxegMdyRn1730sjZ04MJNo+i4PGR6gVKbPyx3hxobbF/ZK
	W+N4wmXARttj7zlZFDvi8mAA6XvI/WjvZ4GLCWIMsKYQ5dZ9R3jKDHJuUk8hJqvuurbf91pqdlj
	+iyshrXx9abLJV7PvRkQNEC7DRbaMGAC4sNDEmx7P/lkPZR2aPVg2qSes8lOUkjsBUlnRxGJ9Y9
	41RhZzqgpfXNEZfb1puxWEFI99nqrrnMP5kHuID4vZHEgL2zmYXbR9JABDqrGKzDNfPV3vQXaC1
	gDxOzH52AqlbrjFIB+KJs4SBDiXCWGX94BAvSzUhGh0X4C/aeHlnz1ULUV3iKez8oqy/fVlkQI5
	r44SogaTV5qrfy3i+iJ3O1iciPlIx2wAScESMQ0oOaLsQgZRsbAUGqKiHfSXMC8MYip70Dq9vp9
	3WAbp4Qvxk29hkdz7vnHH3/ysXdJooSajJsBpuCJOOpTPq1Z/Ry3W9dgghmvOojucIso2gJSjo4
	N98JbPUsvABk6ifS+y+pGgfH/oXge9gV7sw/CNF1EvMELIsa4Yrf70glhGAGFLTCd6WViv6NHOH
	TKsRX+4ovLgb0Lhr6rAlgfaQkqfwJ49+FmCLtxMEJuNHIzqZQGi4=
X-Received: by 2002:a05:701a:698c:10b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1bc0b6773d6mr4149628c88.19.1797571740225;
        Thu, 17 Dec 2026 21:29:00 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:59 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	kernel test robot <lkp@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 5/9] HID: hid-msi: Add a commit attribute for MCU settings
Date: Thu, 17 Dec 2026 21:28:46 -0800
Message-ID: <20261218052854.3224704-5-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797555152.git.derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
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

Four write paths end with SYNC_TO_ROM, the command that copies the MCU
working copy to its internal flash: the M-key store behind button_m1
and button_m2, rumble_intensity_left/right, and the RGB state write
behind effect, speed and enabled.

Changes without SYNC_TO_ROM survive until the MCU is power cycled, so a
write on every change adds unnecessary wear on the internal flash. Add a
write-only attribute, commit, that issues SYNC_TO_ROM on demand and drop
it from those four paths. The name matches the write-only commit
attributes documented upstream, qat_svn/commit in 7.1 and
/sys/bus/cxl/devices/regionZ/commit in v6.0. The attribute lives in its
own group so a device whose gamepad interface never comes up can still
flush RGB settings to flash, and it refuses with -EAGAIN while an RGB
update or a resync is pending, since a queued write has not reached the
MCU. The replay path that clears the pending state arrives with
"HID: hid-msi: Defer RGB updates while the MCU is suspended".

This changes how userspace interacts, though it isn't a critical
difference. Users who want the changes to persist will need to do an
additional step, but most users are using userspace tools that set the
last configured state on startup already. Every store currently reaches
the flash, causing excess wear, and the life of the chip outweighs
userspace ABI stability in this case.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261216152341.uRF5WbXf-lkp@intel.com/
Closes: https://lore.kernel.org/oe-kbuild-all/20261216210153.HjZRsIlx-lkp@intel.com/

Fixes: 93ff13ed1c4b ("HID: hid-msi: Add M-key mapping attributes")
Fixes: 95547c53f1c6 ("HID: hid-msi: Add Rumble Intensity Attributes")
Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 132 ++++++++++++++++++++++++++++++------------
 1 file changed, 94 insertions(+), 38 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index c2f3f7242489..8c26ac5d08d4 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -340,7 +340,7 @@ struct claw_drvdata {
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /* mutex for synchronous data */
-	struct mutex rom_mutex; /* mutex for SYNC_TO_ROM calls */
+	struct mutex rom_mutex; /* Serialises profile writes and the ROM commit */
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
 	u8 waiting_cmd;
 	int cmd_status;
@@ -370,6 +370,7 @@ struct claw_drvdata {
 	struct delayed_work rgb_queue;
 	spinlock_t frame_lock; /* Lock for RGB state read/write */
 	bool rgb_registered;
+	bool commit_registered; /* commit attr is exposed once for either interface */
 	u8 rgb_frame_count;
 	bool rgb_enabled;
 	u32 rgb_seq; /* Bumped on every queued update, guards rgb_dirty */
@@ -860,6 +861,49 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
 }
 static DEVICE_ATTR_WO(reset);
 
+static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
+			    const char *buf, size_t count)
+{
+	struct hid_device *hdev = to_hid_device(dev);
+	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool val;
+	int ret;
+
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		if (!smp_load_acquire(&drvdata->gp_registered) &&
+		    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		    !smp_load_acquire(&drvdata->rgb_registered))
+			return -ENODEV;
+	}
+
+	ret = kstrtobool(buf, &val);
+	if (ret)
+		return ret;
+
+	if (!val)
+		return -EINVAL;
+
+	flush_delayed_work(&drvdata->rgb_queue);
+
+	guard(mutex)(&drvdata->rom_mutex);
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		return -EAGAIN;
+
+	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
+	if (ret)
+		return ret;
+
+	/* A store racing this sync misses the flash copy; make the caller retry. */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		return -EAGAIN;
+
+	return count;
+}
+static DEVICE_ATTR_WO(commit);
+
 static int mkey_mapping_name_to_code(const char *name)
 {
 	int i;
@@ -926,12 +970,6 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
 			return ret;
-		/* MCU will not send ACK until the USB transaction completes. ACK is sent
-		 * immediately after and will hit the stale state machine, before the next
-		 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-		 * for ACK that ill never come.
-		 */
-		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	}
 
 	return ret;
@@ -1062,15 +1100,6 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-	if (ret)
-		return ret;
-
 	return count;
 }
 
@@ -1136,15 +1165,6 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-	if (ret)
-		return ret;
-
 	return count;
 }
 
@@ -1237,6 +1257,16 @@ static const struct attribute_group claw_gamepad_attr_group = {
 	.is_visible = claw_gamepad_attr_is_visible,
 };
 
+/* Commit works with either interface, so it gets a group of its own */
+static struct attribute *claw_commit_attrs[] = {
+	&dev_attr_commit.attr,
+	NULL,
+};
+
+static const struct attribute_group claw_commit_attr_group = {
+	.attrs = claw_commit_attrs,
+};
+
 /* Read RGB config from device */
 static int claw_read_rgb_config(struct hid_device *hdev)
 {
@@ -1313,14 +1343,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
 			smp_store_release(&drvdata->rgb_dirty, false);
 	}
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-
-	return ret;
+	return 0;
 }
 
 /* Fill all zones with the same color */
@@ -1800,6 +1823,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool commit_registered;
 	bool dirty;
 	int ret;
 
@@ -1862,14 +1886,14 @@ static void cfg_setup_fn(struct work_struct *work)
 						       &drvdata->led_mc);
 		if (ret) {
 			dev_err(&drvdata->hdev->dev, "Failed to create led device: %d\n", ret);
-			goto update_kobjects;
+			goto try_commit;
 		}
 
 		ret = device_add_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group);
 		if (ret) {
 			dev_err(&drvdata->hdev->dev, "Failed to create RGB attrs: %d\n", ret);
 			led_classdev_multicolor_unregister(&drvdata->led_mc);
-			goto update_kobjects;
+			goto try_commit;
 		}
 
 		scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
@@ -1879,7 +1903,29 @@ static void cfg_setup_fn(struct work_struct *work)
 		}
 	}
 
-update_kobjects:
+	/* The commit attribute serves whichever interface registered */
+try_commit:
+	if (gp_registered || rgb_registered) {
+		scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
+			/* Pairs with smp_store_release from below */
+			commit_registered = smp_load_acquire(&drvdata->commit_registered);
+
+		if (!commit_registered) {
+			ret = device_add_group(&drvdata->hdev->dev, &claw_commit_attr_group);
+			if (ret) {
+				dev_err(&drvdata->hdev->dev,
+					"Failed to create commit attr: %d\n", ret);
+			} else {
+				scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+					/* Pairs with the loads in cfg_setup_fn and claw_remove */
+					smp_store_release(&drvdata->commit_registered, true);
+				}
+				if (!gp_registered)
+					kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
+			}
+		}
+	}
+
 	if (gp_registered)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
@@ -1895,15 +1941,17 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, rgb_dirty;
+	bool gp_registered, rgb_registered, commit_registered, rgb_dirty;
 
 	guard(spinlock_irqsave)(&drvdata->registration_lock);
 	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 	gp_registered = smp_load_acquire(&drvdata->gp_registered);
 	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+	commit_registered = smp_load_acquire(&drvdata->commit_registered);
 
-	if (!gp_registered || !rgb_registered) {
+	if (!gp_registered || !rgb_registered || !commit_registered) {
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 		return;
 	}
@@ -2051,6 +2099,7 @@ static void claw_remove(struct hid_device *hdev)
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 	bool gp_registered;
 	bool rgb_registered;
+	bool commit_registered;
 
 	if (!drvdata)
 		return;
@@ -2067,8 +2116,15 @@ static void claw_remove(struct hid_device *hdev)
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 		/* Pairs with smp_load_acquire in attribute show/store functions */
 		smp_store_release(&drvdata->rgb_registered, false);
+		/* Pairs with smp_store_release from cfg_setup_fn */
+		commit_registered = smp_load_acquire(&drvdata->commit_registered);
+		/* Pairs with the load in cfg_setup_fn above */
+		smp_store_release(&drvdata->commit_registered, false);
 	}
 
+	if (commit_registered)
+		device_remove_group(&hdev->dev, &claw_commit_attr_group);
+
 	if (gp_registered)
 		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
 
-- 
2.56.1

