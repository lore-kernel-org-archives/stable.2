Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958530;
	b=Jt7ASN9Jr/zn1v6IkNuySskay9cHZTvyhUcDe5AGlxldOGaAwOnj2nB5xZwVn//pY8yK
	 kZ9GiENr2zrgmyZWjCfr6LKuDHVQnO7HAt2s6N6V+rDBM1BJOsP1ISucjmz6Y/UB3SL1J
	 K3MuAyhK5eJTYiXIdjDXM8Q9tN/Bey/kQoTm6Lt6ziGSCP8FVtHJa9WwWUwCK431n7tzI
	 SmmYf6NR9jHM/+JjcLKuz70c95QD+1JM3ZN1z8/5M/izlBCyuF2j57EGQRM2wFeFpk95t
	 PU2OM3PtGPpYoPHd6RnHaV6x1Vc9//5hLtTjuJ1jQsHL0z7imz6Itxd4n0Ws7NRySQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nblPFV31eEmZH6ddyEpRU/GGbBOO7/lw3/Tsxj6T8e8=;
	b=Hk9IcPUPhI+VDrMUcGqbN6/B66aKupS7+Zc17mzJnDxocON5JM7QEDFisQpyHWeZ4mbk
	 ub/MbJR2P9Dy+XzVk5SUd4kECqCW/GHdg8LfkR5O19EnNDFkZXE53v/zc+Qr99jawSudl
	 sg1bOMLA7dw3NTAx+uOmBQkVWqV12sYL9K9pBkk1qI6+75FzSewJxYUB/Wk9eZyg226Ip
	 EqRWE1dl4Ewq7N1Fg07nMWMVAhcfMdrxf4NEMSlFlitL4Zv39iaWAb7Qz0NDbUR6mGIxS
	 4jjyVzqHstyUmxO5DXWKiAIClJ7cDeoIaTlR6pUYKBxKoG17cvBAPfKC7XuCxeDpI5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tNkWp/HA";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD42606A69E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD42606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNkWp/HA
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d60183f9so978760c88.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958529; x=1797563329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nblPFV31eEmZH6ddyEpRU/GGbBOO7/lw3/Tsxj6T8e8=;
        b=tNkWp/HALYxfXJEhYjBwtI0KW9pDxXVdi0gBnLGK2Nc36A+CZw9EXJXua/z8soVa53
         aWBJ9jbZ/G2HGPq9ooQc0ed7lEDOeD2lGFAAphMaYPldPJhu+oIw3DKFt7YL2YL+1B22
         GSXDa7kQKIacFbi5+WNJyQi/9GIMRLM4V0yt7feKR95/OvZMTBboPMxdBz/iCGwWv5nd
         0a0cN59IGyP6Y+4JQjE8MBZVxTUicXTTB1JY8BBO0tZSe0m+qdHvgd8ve7Av6xGQKMrz
         I6ofD7HE5Snpepm8KH/fc6WuWxlQBBeEYR0OqP0preo9AfKooSmJhYnwXnyYN4QwZZ1O
         nOpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958529; x=1797563329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nblPFV31eEmZH6ddyEpRU/GGbBOO7/lw3/Tsxj6T8e8=;
        b=JtGLrHPZKqH+nqxKoPktGAjqNsUNX1sJQO6LQ9mwkKfj2CSyENoAY7ACheUhKva3+F
         ZtU4G1KUsJ5lt3TUrxwpDybQSAVbHeojQ+wPj8IA6Sxld4YLzKCj9MsH7QmI7sF3SG7L
         Sfx6LOPYHskdtmEr5qiHFOqiLHRetGEmvb+0JYBs/Bxs5Y7WWKqiWEv2/s17DIp3IFq4
         m/Pb0iY4EH3hMpRYDsOENz3RULun9VdRhQ0+iXmcolnK0/g7yjKvvUXWAy6ff54thWq6
         CBuzUhxPF/7wWWhZYpIvJVq1lyvPjUhm0QVwgQtNDTVxcx+LDC+itFQ5SiRWIlcPQ7+R
         Klbw==
X-Forwarded-Encrypted: i=1; AL+hErFckRive4i77RTrPvum4P/vZruwZYhA8Vls6RR31RdjjGd2CujgzWtA3wIiL3BmD9WdEjBmrDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQMNc0GIgBZlW0nzdh5C+JJZAY/yvnjEAPZ4VwmPAPz3/dcIX9
	HqkR9OGIYjF+9b9HhvMEfxAfW40Hd2HSVLHwXeYhQTf9HtngdSP7Q3fo
X-Gm-Gg: AZFdTZd0/5UO4ZOSFOHyOSxfqxT+ErKOhB8wJfpgfjK1M8y4s8Vuu8L3kSSzZWopeH0
	07q9dUlj5lqPgDR7/seS+zLT1zojgYSk2QlHuvBPlL2weS9mmySf/6UCo+ISBi4dpB0+hN+jfys
	5n/arQ4E/G7EhKOVmaV2ouG65573yqZAbYIqyXeYHzOjxD4StpANoubTsOcrMJX7AfVvdI8GfbH
	+CxaVS10HGCx9o1+LasizIoR0fA12YjaYEqghCNN8NnP6MnB/1xS4niHHb3/qKBr+juxm454g0g
	s6F7uzXmpwXjS+MeQ3CuqxOX1HdlY9FeexDSuOj19LmgvxgmP5wzTKPYW46os6SivbPJGDeijur
	O/vZZhGDjde4OO3xgXi41iOGBxQX/bFCGPJpB7b4atAbnWoO7Xe6iGlWjIp9wd/FhTLHS25rDEq
	/6OnWXfh9lPPZX0Twe9xpB9qaYZQdkBHG9wmqAEhybcuVYXxCvmrNKdLNo+1y0BUcAYk6f7qjD5
	WCGHJRZHvm514EuUQS+uCIcPy01O4CclaS3cB0xxGiBc8hpr4jMBqfaHhDDJBaBJSlRtlqCr89z
	UrALxUaJz+E4+TdTZV+T+FnBjlPKM6XVSJ5UvUz1ApJPsq27VMzkh5AlVcEquHpaQIR9XzKGY6D
	aPvTiyKJFSGC315esCJMo3WVRCJ9AoA==
X-Received: by 2002:a05:7300:cb07:b0:384:6487:b155 with SMTP id 5a478bee46e88-389e3639ee7mr1588394eec.29.1796958529263;
        Thu, 10 Dec 2026 19:08:49 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:49 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 5/9] HID: hid-msi: Re-init on reset during resume
Date: Thu, 10 Dec 2026 19:08:40 -0800
Message-ID: <20261211030844.1379480-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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

A resume that resets the device goes to .reset_resume, which hid-msi
does not currently implement. Reads query the MCU live, but the cached
gamepad_mode and mkeys_function pair that claw_switch_mode() carries in
one report, and the RGB attributes, keep the driver's pre-suspend view
after a device reset.

Register msi_reset_resume and mark that resume as a resync so cfg_setup
re-reads the gamepad mode and the RGB profile. The flag clears only once
both reads complete, so a re-read cut short by another suspend is
retried. A re-read that fails is retried a bounded number of times, then
reported and cleared so the attributes keep working against the last
known state. Failed attempts stay quiet: KOBJ_CHANGE is emitted once the
re-sync finishes, not on every retry.

A reset reloads the RGB profile from ROM. rgb_enabled has no matching
field in the MCU, so a resync restores the driver default instead of
keeping a value that no longer describes the hardware. The refreshed
profile is also published to the LED class so brightness and
multi_intensity keep reporting the device state.

A mode write sends both halves of the report at once, combining the
requested value with the cached value of the other half. Refuse mode and
RGB stores with -EAGAIN while a resync is pending, so new writes cannot
race the re-read. claw_read_rgb_config() takes rom_mutex so a re-read
cannot interleave with an RGB write, and clears the pending profile flag
on failure so a late ACK cannot land in rgb_frames[] after rom_mutex is
released.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 106 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 96 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d72a0ec08b80..94c9afeb0a28 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -36,6 +36,8 @@
 
 #include "hid-ids.h"
 
+#define CLAW_RESYNC_MAX_ATTEMPTS	3
+
 #define CLAW_OUTPUT_REPORT_ID	0x0f
 #define CLAW_INPUT_REPORT_ID	0x10
 
@@ -345,6 +347,8 @@ struct claw_drvdata {
 	u8 waiting_cmd;
 	int cmd_status;
 	u16 bcd_device;
+	bool resync; /* Re-read MCU state, set on resume after a device reset */
+	u8 resync_attempts;
 	u8 ep;
 
 	/* Gamepad Variables */
@@ -660,6 +664,10 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 	u8 data[2];
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	guard(mutex)(&drvdata->cfg_mutex);
 
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
@@ -1254,7 +1262,8 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 	if (!drvdata->rgb_addr)
 		return -ENODEV;
 
-	/* Loop through all 8 pages of RGB data */
+	/* rom_mutex keeps a concurrent commit from interleaving with these reads */
+	guard(mutex)(&drvdata->rom_mutex);
 	guard(mutex)(&drvdata->profile_mutex);
 	for (i = 0; i < CLAW_RGB_MAX_FRAMES; i++) {
 		scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
@@ -1262,8 +1271,12 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 		data[1] = (read_addr >> 8) & 0xff;
 		data[2] = read_addr & 0x00ff;
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_READ_PROFILE, data, len, 25);
-		if (ret)
+		if (ret) {
+			/* A late ACK for a timed out read must not land in rgb_frames[] */
+			scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+				drvdata->profile_pending = CLAW_NO_PENDING;
 			return ret;
+		}
 
 		read_addr += CLAW_RGB_FRAME_OFFSET;
 	}
@@ -1530,6 +1543,10 @@ static ssize_t effect_store(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = sysfs_match_string(claw_rgb_effect_text, buf);
 	if (ret < 0)
 		return ret;
@@ -1598,6 +1615,10 @@ static ssize_t enabled_store(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = kstrtobool(buf, &val);
 	if (ret)
 		return ret;
@@ -1653,6 +1674,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = kstrtouint(buf, 10, &val);
 	if (ret)
 		return ret;
@@ -1766,8 +1791,12 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool was_resync;
 	int ret;
 
+	/* Pairs with smp_store_release from claw_resume */
+	was_resync = smp_load_acquire(&drvdata->resync);
+
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
 				    NULL, 0, 25);
 	if (ret) {
@@ -1788,6 +1817,21 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr)) {
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		if (smp_load_acquire(&drvdata->resync)) {
+			/* The MCU reloaded its ROM profile on reset. The enable flag is
+			 * driver side only, so restore the default here.
+			 */
+			scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+				drvdata->rgb_enabled = true;
+			drvdata->resync_attempts = 0;
+		}
+
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, false);
+	}
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
 		/* Pairs with smp_store_release from below */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1838,22 +1882,47 @@ static void cfg_setup_fn(struct work_struct *work)
 	}
 
 update_kobjects:
+	/* Pairs with smp_store_release from cfg_resume_fn */
+	if (smp_load_acquire(&drvdata->resync)) {
+		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
+			drvdata->resync_attempts++;
+			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
+			return;
+		}
+		dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
+		/* Pairs with smp_load_acquire from cfg_resume_fn */
+		smp_store_release(&drvdata->resync, false);
+	}
+
 	if (gp_registered)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	if (was_resync && rgb_ready && rgb_registered) {
+		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
+		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
+		claw_rgb_seed_led_state(drvdata);
+	}
 }
 
 static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
+	bool gp_registered, rgb_registered, resync;
+
+	/* Pairs with smp_store_release from claw_resume in process context */
+	resync = smp_load_acquire(&drvdata->resync);
+
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		gp_registered = smp_load_acquire(&drvdata->gp_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+	}
 
-	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	    !smp_load_acquire(&drvdata->rgb_registered))
+	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 }
 
@@ -2042,19 +2111,25 @@ static void msi_remove(struct hid_device *hdev)
 	hid_hw_stop(hdev);
 }
 
-static int claw_resume(struct hid_device *hdev)
+static int claw_resume(struct hid_device *hdev, bool resync)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 
 	if (!drvdata)
 		return -ENODEV;
 
+	if (resync) {
+		drvdata->resync_attempts = 0;
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, true);
+	}
+
 	/* MCU can take up to 500ms to be ready after resume */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
 
-static int msi_resume(struct hid_device *hdev)
+static int msi_resume_common(struct hid_device *hdev, bool resync)
 {
 	int ret;
 	u8 ep;
@@ -2066,11 +2141,21 @@ static int msi_resume(struct hid_device *hdev)
 
 	ep = ret;
 	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN)
-		return claw_resume(hdev);
+		return claw_resume(hdev, resync);
 
 	return 0;
 }
 
+static int msi_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, false);
+}
+
+static int msi_reset_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, true);
+}
+
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -2118,6 +2203,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.1

