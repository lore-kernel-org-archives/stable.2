Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571743;
	b=U/GjQ/ibwjRlm4FbPahj9Dms5jowZ8X80yQ10O9Bh9PsJT+hITVsufKt0gZm23Qtq9Rl
	 /CbI+GEuYY87lyBh5WRWABI7EbWsdsstEH1uaf1vu/WmMCUFIstKx15ZUAWwtlYEWbWNU
	 fSHnVuMMIuEgmr0hpAWJL4o5WrwpoGabMxQ0bGfMEHRzwRKpIQbZBhuZ2Ulbp0ZVO/jXt
	 WBxeL+lVyHD7L5DOheZVXbrBWiaPBEAFlpunuoNzXGmgGCyIzhQoFl9cFtSym/eiY4EMc
	 Ylgrdul/JuTXJ3ltr+1D3LItwRxQL0aox2Loa/CTtbrFV6eDuKENmO5rAfWT+WL6IfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scqYMv9Cbqjk8C3unBt1FL2MI3+hjEv+EU5/HEGzj90=;
	b=EGN26EhKk3KXHff1a2f4uZ1S13Mm8RmHnWYD0gn5O85TxbMIk+qZ1uPAWIE+KmIh/j36
	 1s1PK54K/N51N7RSTIawFD1T9klUz7AK/mhCA97+AM2gOh65NH3b6kQbffkWcNEb4LUnc
	 /2iyRYyzWjLaMVehgNlI0Tjq3YctkC2onhVmfoJcvzBphaDx6LIc+bf6z3LoI9Id32Qax
	 shkYhsCO6+kL6ZwScjvs7xZeNBUuaXEWlZF0g6TPtUvecQpmVzA/pb4q+BXElWRVEyIm7
	 vE7Ha/ZRlpO/hZX3/wHBJZGjUEgyYBaTVVyaGvrXn2qe+cSEGrMopUUg5UBGCnz/7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jd2Q+aZd;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7EF606A692
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7EF606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jd2Q+aZd
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1913376c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571741; x=1798176541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scqYMv9Cbqjk8C3unBt1FL2MI3+hjEv+EU5/HEGzj90=;
        b=Jd2Q+aZd/PN11svKHcpqZLbI/aGL7uKYA0MhLrGnNTe3WwiJJ+AYcknbgGLqH48eFw
         GIuXUBn4dv+Bl/UivSsmqYs/vHKudl5LqYZbE4WCI0vfgzn8n/AWfuSqw2WdYp4aeFv0
         iAPOF0SKMgJkFswackyOdhiWBu6lwGEDJuLBbZAYyoeAhkmzFEvF0iPOqenWszBQjliZ
         G+pawH0VlUx1/TlAisqxF6IGP0g96miH6k3V/mst3SSJvE64sBCua35Urbw9pnLGeHfj
         wQW4M7nPMORewKdvw49kdAOHm9kGASKEUWUYLnYesFywzz1qtPcuzsIEaUfbeR9Zn7Ol
         hQIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571741; x=1798176541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scqYMv9Cbqjk8C3unBt1FL2MI3+hjEv+EU5/HEGzj90=;
        b=MwWaILuoPHtAyiJe97uc4SVOjnsDsM6OkhOJ5fKTs/Tlnpw1JbqcfxUz7Y76rC31lH
         gIzPmpR4Hl29oXGoZsmtoBLgss7CPlWIYC72T5u7h2xYIKXyoyUOZ00G5guILfApoVnw
         e1CRON8lzKH3r1c+NL5JUTtfFR60aJ/F7JYXRwk0zjSUYPGiuT3+PcBtgvTUCsDMSice
         RY+Fwz6hCzJK0hXYY97VrC5d3jxJxLZawCc5nRzA4Ju8KHeKN81CV3lW0/+MEYApjY6F
         T95ZBCW3F25Bh7+gz/veLWC6tjJr6oQ5D5DMliCN/kDaqQGw0FwIWQzhsPGbzdcfXp9O
         HdFQ==
X-Forwarded-Encrypted: i=1; AL+hErFoQOhLZ6RpKOvuHz6PIHTtZbEw3C8Zgtt6JHsareP/4Ny+c2BHr69+bVxfRwjcXXVEqqEqGEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8JLHSF1PWHvCtY5fJFT0qbKK24PNznJKnxWC/UrNL7/qkOfkh
	+OUSXLCvYcNOkB3GgEvHkEnVtS5MeY+TclV+IdH4KLuFruZPQFLikx9q
X-Gm-Gg: AZFdTZeB7Uui04h7FktoTHboU1a/IH57XB9WG77ghcZZJzU7UQ85rfwiXudxQ2A4tkl
	qfGRDdjLBznCdel4PczbWs++RMmopCuK4KxKod/BhakJEZ9dVWbI/X7IrMVV3bE+3a7DekLL2Oo
	+Lf8uw100UqQPlZNhONE7uVa+3wGE2YaA2QJZ3S8mUXjkljGEc3C1VR0RKPGSLZit3MY6J1BNOg
	QFdeDCtBu+uW75hc1Wl1U7lk1Fy6AYb0ys1QLwytD6WVaXMLKOnYXW01rctrJg23wYxyQlLUyrh
	5e0LD614OlAN/8FKt14eRISnPOcPoKu+5ocF7sRuUgSrtBVHA19powlC5UwBUdtBwup6eoYaGHH
	5lq/Y5rFhqd/zS54O1WUW0TdVmTduHamg7IBkupFgsPx5X+uAz70VFtc0GVCI2GRVYgrEABuQS+
	nrVBbg1qwBx6Qmw9ahLpU5FOzKfZnrxvrxJwtxsqhpkAjHaoT/UMEcNuPLLCryezwuhMDZlChMg
	iAQznzC+gPZYakvzrPJ+beP7ULHtcvHXtGTQD97hOXkPDf1ZgguQnSnJ4XL2cGG2sGcbH6m7KHS
	nXlc8tBJvuq1zTgyud8WQ9ZrWFW0qB6nMX/GmbM9u3Hi5fF9QrY93HXdbZw7umh1KNl3Wqk2sPM
	VdfUCVPanOsoiYPaSySGII3rGs9NaPReaep347DNG91I0ETM6ZyQy
X-Received: by 2002:a05:701b:60:20b0:1b7:7bb5:2d6 with SMTP id a92af1059eb24-1bc05ab9039mr4345897c88.3.1797571741339;
        Thu, 17 Dec 2026 21:29:01 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:29:01 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v5 6/9] HID: hid-msi: Re-init on reset during resume
Date: Thu, 17 Dec 2026 21:28:47 -0800
Message-ID: <20261218052854.3224704-6-derekjohn.clark@gmail.com>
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

Resume after a device reset runs .reset_resume, which hid-msi does not
implement, so cached mode, M-key mapping and RGB state describe a device
that no longer exists. Register msi_reset_resume, re-read the MCU state
on that path, and refuse stores with -EAGAIN until the re-read completes,
retrying a failed read a bounded number of times.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 129 ++++++++++++++++++++++++++++++++++++------
 1 file changed, 112 insertions(+), 17 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 8c26ac5d08d4..2de8488ca723 100644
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
 	guard(mutex)(&drvdata->cfg_mutex);
 
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		switch (field) {
 		case CLAW_FIELD_GAMEPAD_MODE:
 			data[0] = val;
@@ -884,6 +892,10 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	if (!val)
 		return -EINVAL;
 
+	/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
@@ -1279,7 +1291,8 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 	if (!drvdata->rgb_addr)
 		return -ENODEV;
 
-	/* Loop through all 8 pages of RGB data */
+	/* rom_mutex keeps a concurrent commit from interleaving with these reads */
+	guard(mutex)(&drvdata->rom_mutex);
 	guard(mutex)(&drvdata->profile_mutex);
 	for (i = 0; i < CLAW_RGB_MAX_FRAMES; i++) {
 		scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
@@ -1287,8 +1300,14 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 		data[1] = (read_addr >> 8) & 0xff;
 		data[2] = read_addr & 0x00ff;
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_READ_PROFILE, data, len, 25);
-		if (ret)
+		if (ret) {
+			guard(spinlock_irqsave)(&drvdata->cmd_lock);
+			scoped_guard(spinlock_irqsave, &drvdata->profile_lock) {
+				if (drvdata->profile_pending == CLAW_RGB_PENDING)
+					drvdata->profile_pending = CLAW_NO_PENDING;
+			}
 			return ret;
+		}
 
 		read_addr += CLAW_RGB_FRAME_OFFSET;
 	}
@@ -1587,6 +1606,10 @@ static ssize_t effect_store(struct device *dev,
 		return ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		drvdata->rgb_effect = ret;
 		claw_rgb_schedule_locked(drvdata);
 	}
@@ -1657,6 +1680,10 @@ static ssize_t enabled_store(struct device *dev,
 		return ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		drvdata->rgb_enabled = val;
 		claw_rgb_schedule_locked(drvdata);
 	}
@@ -1720,6 +1747,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	speed = 20 - val;
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		drvdata->rgb_speed = speed;
 		claw_rgb_schedule_locked(drvdata);
 	}
@@ -1824,9 +1855,14 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
 	bool commit_registered;
+	bool was_resync;
+	bool clear_resync = false;
 	bool dirty;
 	int ret;
 
+	/* Pairs with smp_store_release from claw_resume */
+	was_resync = smp_load_acquire(&drvdata->resync);
+
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
 				    NULL, 0, 25);
 	if (ret) {
@@ -1854,6 +1890,21 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (rgb_ready || !drvdata->rgb_addr) {
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		if (smp_load_acquire(&drvdata->resync)) {
+			if (!dirty) {
+				scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+					drvdata->rgb_enabled = true;
+					drvdata->rgb_effect = CLAW_RGB_EFFECT_MONOCOLOR;
+				}
+			}
+		}
+
+		if (gamepad_ready)
+			clear_resync = true;
+	}
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
 		/* Pairs with smp_store_release from below */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1926,6 +1977,27 @@ static void cfg_setup_fn(struct work_struct *work)
 		}
 	}
 
+	/* Pairs with smp_store_release from cfg_resume_fn */
+	if (smp_load_acquire(&drvdata->resync) && !clear_resync) {
+		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
+			drvdata->resync_attempts++;
+			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
+			return;
+		}
+		dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
+		clear_resync = true;
+	}
+
+	if (was_resync && rgb_ready && rgb_registered) {
+		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
+		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
+		claw_rgb_publish(drvdata);
+	}
+
+	if (clear_resync)
+		/* Pairs with smp_load_acquire from the stores and claw_resume */
+		smp_store_release(&drvdata->resync, false);
+
 	if (gp_registered)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
@@ -1941,25 +2013,26 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, commit_registered, rgb_dirty;
+	bool gp_registered, rgb_registered, commit_registered, resync, rgb_dirty;
 
-	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	gp_registered = smp_load_acquire(&drvdata->gp_registered);
-	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
-	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	commit_registered = smp_load_acquire(&drvdata->commit_registered);
+	/* Pairs with smp_store_release from claw_resume in process context */
+	resync = smp_load_acquire(&drvdata->resync);
 
-	if (!gp_registered || !rgb_registered || !commit_registered) {
-		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
-		return;
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		gp_registered = smp_load_acquire(&drvdata->gp_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		commit_registered = smp_load_acquire(&drvdata->commit_registered);
 	}
 
 	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
 	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
 
-	if (rgb_dirty)
+	if (resync || !gp_registered || !rgb_registered || !commit_registered)
+		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+	else if (rgb_dirty)
 		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
 				   msecs_to_jiffies(50));
 }
@@ -2157,19 +2230,30 @@ static void msi_remove(struct hid_device *hdev)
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
+		scoped_guard(spinlock_irqsave, &drvdata->mode_lock)
+			scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+				/* Pairs with smp_load_acquire from cfg_resume_fn,
+				 * cfg_setup_fn and the stores
+				 */
+				smp_store_release(&drvdata->resync, true);
+			}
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
@@ -2181,11 +2265,21 @@ static int msi_resume(struct hid_device *hdev)
 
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
@@ -2233,6 +2327,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.1

