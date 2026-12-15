Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358379;
	b=aS+8WhYBkwlpzf3H5cP8v14DVjbakB/tG2/kXuCNPYtlsvWmLBD/v8KNc0nUE7g/ogQM
	 syZN38xywMB2qoU8nfRL4L2xZctkqKUVczrxyjZb8FMeoDY3oXSsMfkd2bUQfCzoKSC2h
	 ylsPIVF8ErktbND+pkSOi1oxn3nFR170NW2v5TJ0lSh0SH9h7oMJ/tHJ7wyd/Q6ZAAxHn
	 vmIiFSVBfCL7jtpHErson9yWlb/+Nz+0Ll75rE63QdoQMM9sNl/mkSAhLlceNCd9L1M1f
	 8KzpNirGqXSDLNw7SWU4vk8gMhlrHV6jNYBDE0Z18C3b7MusCVTm17qkuNm0YaInSCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=id0QdgdfMa5k5SkRL8RcW+46PA56HkslRDgKe6VFslg=;
	b=KdEQQ5++wqcPHhzWNVZUcC1eRGen2DXzX6JpZ904D88gffnwwwECpgMIGzdyzL0H5hbf
	 IGLlZR0/vqXe6vmDE9uJIuS5qASSm0wmnNdBqQL0PRZFPxC999uKSn4UDz27bMOjcF0wp
	 L1GCdwEqke8goB2vuQju4embnroZmSY3aA6A0kAK0x58oWWFKPckWnaK/yGoNynJJaU1z
	 ouMqymWaLKJLPsFgQaJkAPIGrS1QpdBFpcILby2ZTfEwDCDuAOz5jWCvUlomi2sg935eD
	 UJYxRUzNx9F8OmOgCYm8Np+F05zKHETmxF6cW7eXIhlp1KvlAsiUjVRIEME+Ltajavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxfRkCQg;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A24606A32D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A24606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxfRkCQg
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1916155c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358377; x=1797963177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id0QdgdfMa5k5SkRL8RcW+46PA56HkslRDgKe6VFslg=;
        b=zxfRkCQgh0uIBvaBgwnMF2oWRp9iXy9sAMQ2hTjSGI0CcTI4HV3bw09SVjUVHfEJJR
         0/opdzrIJK8hTRWB2trgbjUrSh0n0Xqz7X4SLLooTA1o0yTaFxAEbF0i2FVT4rwfN1VP
         zvOAnGLC+bm+NQ9sLOyxZGDoT2iLVVywpRPL33MLeY1AXn1wuWAqSJAsQmT7dNUXodGN
         mOQ/UBUdiDW+Qt377dKkhcY1prgZIet5pEy2o7pM8xG8ac+abt4gdzHXKBjm2QeDABqr
         gEQML5CT+e+eby8npm7SAAHOB/X016q4L3Zph+dA72jAwgbyNEbJ0TOEf4CJcF6WYIH6
         sUcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358377; x=1797963177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=id0QdgdfMa5k5SkRL8RcW+46PA56HkslRDgKe6VFslg=;
        b=nAAwbR4znPJIHTZDOyvUhlesF+e7rkvdUsBDmFHyjQQYJ0ZVrY8/NAzOMPFdV6vnov
         q66ILf1zut+P0F58+6BLiSOxRdrvUZLDThJxOoIFe1voHhTvOd62uURu7fxbwuEx0MLe
         sS+MdYof3mTP0dPCGRgqDRhP5Z8ge9Vbm7KEzvnY5T/uwPavKWk3l2coP+zGp53mvxrN
         QioyH2AACgDcFiu/TQcOFigWXALQ2anh6D1YTnhcZ7u7SU3b3sgHFjyuEeyD4cIsAkiN
         0H6PSRQ71P6oyqq1bEvECftFUhNkt6WwxIQMEnaK5F2vNJzio2WdQmD1pTF4O0NC/b9B
         +p5A==
X-Forwarded-Encrypted: i=1; AL+hErHCgHZPlMorapmPBXWbrqwmQnzEGFwJSyxSiLH0fVPMG28l/87nkaUyKJNT935W9CDG1SF9tzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCnCJxnfOB/3eL14w2Kj0ypFCTVb4BGebvYZYGG2ka7+ToUNWW
	MfMPtsVkdGfZuMTFCGVU59gVo2Jh1DT/rLV4xyl9AlZWFAiZ/oOemPeU
X-Gm-Gg: AZFdTZd58bsMCJQUQGtT3Hjl7RoXiCM3xKBzXQVDK4iAGkR2xCsPwd8qDGAiRx1sZXd
	YBBiLUtfIOZRDebjqz2WI2PgA2jQNquPR+LxrAaeJG28JcWndyhAJ65bX5ovoDQitv8dKvMeF3X
	wIoUpWBQaPIWjn6oIWKk2dBTWFAAjfflJiJ6dArrhBSrgVDYDW6PaEKBRTpAij7VkDj3g8TDjrM
	++glDp7HBowaBMreq+pIlYICWIsX4AscJEGpXN6F/QhvtsfTc+7jkRgImlxOiBvQwBJUsLkaVzv
	dJVdUcFwYgMY7RxS2vUxEQQWiqFl16uHOhytnFLMSlkYXtCCxauUAr32ItLipjhTsVQX4xwLnZo
	xBBt6BviUfOSxBYwW7wyGrEqcmaGOY3f3QwHldEQQWCyRL/2Q76fSecxEbOCypJHbrgw7t/MnR/
	dRi5iXHFRZoA0D4vvekTTpXJRWCKGGm/4DXq4g4ljmBaFynhM8ZmzJbZqtp0psu71M5WRYsco8k
	xCClgeum1KksSoWhSkvlqSmLjcFfWtKpLy2QqN0VWiZOo9wdwFhKXM9N6qlotZAMorsqfWw3wCf
	omM2a2xjjp4W8Lw4W8FHjyOEqlbMXCNlwVaJZuD9hFOlARvkhQ1vNuMhvN302YMiTyPWHJvfbf2
	I1BURW6ayyatmQ9CJKYrA5iMklWZtIg==
X-Received: by 2002:a05:7022:7f15:b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1b85d013403mr274665c88.19.1797358377464;
        Tue, 15 Dec 2026 10:12:57 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:57 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v4 6/9] HID: hid-msi: Re-init on reset during resume
Date: Tue, 15 Dec 2026 10:12:48 -0800
Message-ID: <20261215181251.742256-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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
profile is also published to the LED class, before the change uevents,
so brightness and multi_intensity report the re-read state to readers
that react to the event.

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
 drivers/hid/hid-msi.c | 121 ++++++++++++++++++++++++++++++++++++------
 1 file changed, 104 insertions(+), 17 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 8426cc85983e..0b67f94bc6a7 100644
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
@@ -670,6 +674,10 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 	u8 data[2];
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	guard(mutex)(&drvdata->cfg_mutex);
 
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
@@ -1278,7 +1286,8 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 	if (!drvdata->rgb_addr)
 		return -ENODEV;
 
-	/* Loop through all 8 pages of RGB data */
+	/* rom_mutex keeps a concurrent commit from interleaving with these reads */
+	guard(mutex)(&drvdata->rom_mutex);
 	guard(mutex)(&drvdata->profile_mutex);
 	for (i = 0; i < CLAW_RGB_MAX_FRAMES; i++) {
 		scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
@@ -1286,8 +1295,12 @@ static int claw_read_rgb_config(struct hid_device *hdev)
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
@@ -1593,6 +1606,10 @@ static ssize_t effect_store(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = sysfs_match_string(claw_rgb_effect_text, buf);
 	if (ret < 0)
 		return ret;
@@ -1663,6 +1680,10 @@ static ssize_t enabled_store(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = kstrtobool(buf, &val);
 	if (ret)
 		return ret;
@@ -1720,6 +1741,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = kstrtouint(buf, 10, &val);
 	if (ret)
 		return ret;
@@ -1818,7 +1843,8 @@ static struct mc_subled claw_rgb_subled_info[] = {
 };
 
 /* So brightness and multi_intensity report the MCU state at registration */
-static void claw_rgb_seed_led_state(struct claw_drvdata *drvdata)
+/* Publish the driver RGB copy to the LED class */
+static void claw_rgb_publish(struct claw_drvdata *drvdata)
 {
 	struct mc_subled *subleds = drvdata->led_mc.subled_info;
 
@@ -1836,9 +1862,13 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
 	bool commit_registered;
+	bool was_resync;
 	bool dirty;
 	int ret;
 
+	/* Pairs with smp_store_release from claw_resume */
+	was_resync = smp_load_acquire(&drvdata->resync);
+
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
 				    NULL, 0, 25);
 	if (ret) {
@@ -1866,6 +1896,24 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr)) {
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		if (smp_load_acquire(&drvdata->resync)) {
+			/* The MCU reloaded its ROM profile on reset. The enable flag
+			 * is driver side only, so restore the default here. A queued
+			 * update holds a user value the MCU has not taken, keep it.
+			 */
+			if (!dirty) {
+				scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+					drvdata->rgb_enabled = true;
+			}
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
@@ -1892,7 +1940,7 @@ static void cfg_setup_fn(struct work_struct *work)
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 
 	if (!rgb_registered && rgb_ready) {
-		claw_rgb_seed_led_state(drvdata);
+		claw_rgb_publish(drvdata);
 
 		ret = led_classdev_multicolor_register(&drvdata->hdev->dev,
 						       &drvdata->led_mc);
@@ -1937,6 +1985,27 @@ static void cfg_setup_fn(struct work_struct *work)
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
+	/* Publish before the uevents so readers that react to the change
+	 * event already see the re-synced state.
+	 */
+	if (was_resync && rgb_ready && rgb_registered) {
+		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
+		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
+		claw_rgb_publish(drvdata);
+	}
+
 	if (gp_registered)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
@@ -1954,23 +2023,24 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, rgb_dirty;
+	bool gp_registered, rgb_registered, resync, rgb_dirty;
 
-	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	gp_registered = smp_load_acquire(&drvdata->gp_registered);
-	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+	/* Pairs with smp_store_release from claw_resume in process context */
+	resync = smp_load_acquire(&drvdata->resync);
 
-	if (!gp_registered || !rgb_registered) {
-		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
-		return;
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		gp_registered = smp_load_acquire(&drvdata->gp_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 	}
 
 	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
 	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
 
-	if (rgb_dirty)
+	if (resync || !gp_registered || !rgb_registered)
+		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+	else if (rgb_dirty)
 		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
 				 msecs_to_jiffies(50));
 }
@@ -2168,19 +2238,25 @@ static void msi_remove(struct hid_device *hdev)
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
@@ -2192,11 +2268,21 @@ static int msi_resume(struct hid_device *hdev)
 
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
@@ -2244,6 +2330,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.1

