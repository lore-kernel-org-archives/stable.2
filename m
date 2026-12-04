Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343535;
	b=MK/+F7wD7X3cmdnYCmqaF89ofT+o9cfdiDCaWPCJ4MnnX9jVR8b25ifeveq4jOTQI1Sf
	 O4SPlFo+qGPJCIgXZ7rRozOZd6hl68YjbQz1DCK95/Lh2hjNwYiZSVmkO8SSpzCWEQeRO
	 2dGkS0GiPDPDTsBHqLDSro9gE3Vjn5F7V67EiXCV38yNKd10J256YD6aOcqecd7M0EZhc
	 kJlbf3zqzWidF0gEkSxtfzTZX117g/dXFgDumEhLeULSflIG8PsuhfWTvmmKeYuJ2SHTp
	 52ZDXF41lRwuWEKvlPoPPne8yr89mnSgxpi0tIb/SB//0WgGA0E9ZWKkrc7XUJdxn1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BHdHi0ELZkqfx35bOm5iFQQk1v+Sq2NpPLxyfkShXH8=;
	b=bJhqbL8LEWtlPU2rgFMJrx2GsmUqxelvu5HT31nzMl8gbWtHnB94AV3ONxe7/MrIEWEF
	 PWvu9OCxQZ9y7NOpce8we90HLSq0akX5XtsIWCNm91crsUug7uss4I0e/nqkT4dvGMhw3
	 HgEfD9nuqJvK/IJE1V5yJtV3CjeKqhmT+zZm5vf89V1BUDb17TaJD6NSiKgIeAFmmdgSp
	 VEQ4tIuUXsdSmWAYMavCGuM7CgwQUkJqOu132sYw7C7JP72Hcgz9vtMTuAZk+BrrfkZ3b
	 RIGwTr29kpy9Qy+sGPD8qv1EhzVuda1RehY6ZIkF8Lll7Iwd/WGlPvYWqLrbzt6nFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brhQdMfg;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B9A606A6A9
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B9A606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brhQdMfg
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5df1f13so118425c88.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 16:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343534; x=1796948334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHdHi0ELZkqfx35bOm5iFQQk1v+Sq2NpPLxyfkShXH8=;
        b=brhQdMfg2D8PnhSUn6PK/kxUla53eyQA8+zfkIerVUXJMqYJSgl2EWyaxyRpsyNCmB
         z8cI4rKpet2twE80i9a8ZwhRWqJlt2zRCc8AgIfQKmdyv6eSw9YzDp5tYO0/zq4IZ0+8
         J/qeo2sEh+EQPYyk6Fw+Ay47fdcCqdquqW5aUzIFs/KrlXcjnaZ4mTdBIyh5rZFU5ijh
         nZ39aYKSFczPivioAOxwk0CStQaYqByVv1Kz3o606IpJIKNuygE2BzUNVEx1SOw5q8A0
         vVzlN1GHMkT3IgF2Do9V224a2eE+RLreBg5QL9lMzKiAd47q5x1u28smk2U76YJcTw+y
         vEGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343534; x=1796948334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHdHi0ELZkqfx35bOm5iFQQk1v+Sq2NpPLxyfkShXH8=;
        b=dImVDQdLbIjRX6tQ1Z+OF9gq9s3cXfx6HbOMCi7tJDAFQYLThGdcJfZbjH3lZUU+Jd
         CF6VZMgTTRPF6gBjG1sQ7NzTDaR5RHgggplm27RitSNcjV10pNqitF/fDMZe/S4JXuVq
         ibDfajTY/PvUgQZAyIj8m2/19rm9ayoP6L2umkX4yPdsMivQ8OnBYSE75Elw/zIq2v+Z
         pEEbmOFvgFxQE3BCnsAMj2Sw4JmnOq5OO/5p82v92yndB7Wq6dEhfGr2Ts2hOmjcY2Sk
         Z/WAqo2GA5Vewtcy4fhhnKINZ5ZjwoyYx9N0MFQyzuIWvY46I6VhZXvMc+8/MUVcK/Sp
         ODFA==
X-Forwarded-Encrypted: i=1; AL+hErHCMI059IA6rYauZujSr5vx0j9G8e380lYH84GLquPYoNgeQBS3Sof07QcLtKl+owBJvSfJSec=@vger.kernel.org
X-Gm-Message-State: APuU4Z94BgGIGL4mMZeXidxmOl4EAmxL6bDhZmi93d8VQmXINM5r+76T
	Xft5hkMIxMrc/SJXJjM5o28K82X8AhUsooiOLtLVDc62QMdLbmWuUcsqAB8zZg==
X-Gm-Gg: AZFdTZcQ7dbHySFMPaEwIrKMsAaVoaRwd92PRcisKrWZAxQzNmrQ7bPaLW5Vvxv3/ga
	icMugla6cMiF0UK9QDJUGjvmROrVDNzD1NQrfW1d58veFPL3dHuIabHNtfQcsXIQs3cOKCQxO6U
	XUUP67wS/dQxtzIdFtDAakcweOiSdjwJtP6uz6zCepbOjKUI1CVdwbEJZHQfOHNFkafuI/d0MRr
	NhyoLv1+tWvUnKzmYP6T1Z+Xp9kZtkr5PFSploiwVj3F9wbrgLkwBQsL4Ce3xJOMb86G46LC3k8
	EDBGHtVjqfKU0WFkbjXKcGzdsccaF0bESXoFWZWbSgzlbzWHzx4Bctwc9SF5FTWn9r8p1PR3Y1V
	B5h4HlT81OFUGw1eH7X2bQtosguelEt7d+3X8oebZmuxvLs4wdBuvy9LgGHqQVtT4tRYRSlhYNe
	+PLajKZr8ZiQjQXdKhOSB+fYsiKfK43cz79BE+lNNYMbBZbc3pNjZcUQj3Zk1avA+jiYaqEppXw
	oUgIkgUjg7zLFV6jl5kPaZY1p5cWn/gGVP+fV8y5tOaavUl8TVTZQe5UeLl271cKQ/IgtVKv/IF
	f1/QHvztd7QHW16ng3/Wapuvp/04rsZO0IN74tf34k3hqKWLS/4DI7Zlvq55+5MLAafIwiXFeyb
	C0t3ydbrbbqRv3S9L4Ry8v/d5U+qktA==
X-Received: by 2002:a05:701a:ccd8:20b0:1b5:3819:f8f with SMTP id a92af1059eb24-1b5d72690e6mr429131c88.36.1796343533614;
        Thu, 03 Dec 2026 16:18:53 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:53 -0800 (PST)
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
Subject: [PATCH 6/8] HID: hid-msi: Defer RGB updates while the MCU is suspended
Date: Thu,  3 Dec 2026 16:18:44 -0800
Message-ID: <20261204001846.3801336-7-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
References: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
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

An RGB update while the MCU is suspended, or still coming back after
resume, is rejected with -EBUSY and lost. The sysfs store has already
committed the new value, so it reports a setting the MCU never got.

Mark the RGB state dirty when an update is scheduled and clear it once
claw_write_rgb_state has written every frame. Clearing it while the
report is composed loses the update. The suspend gate sits after
composition, so the state is marked clean and then never sent. A dirty
state is replayed on resume. claw_rgb_schedule takes no mutex, so the
LED path stays non-blocking. cfg_setup_fn skips the RGB read-back while
state is pending, since the read would overwrite a newer change.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 49 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d6134ff310f3..d2cd0d7397aa 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -372,6 +372,7 @@ struct claw_drvdata {
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
+	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -1319,13 +1320,19 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		/* Serialize the rgb_report and write it to MCU */
 		ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
-		if (ret)
+		if (ret) {
+			/* Pairs with smp_load_acquire from cfg_resume_fn. */
+			smp_store_release(&drvdata->rgb_dirty, true);
 			return ret;
+		}
 
 		/* Increment the write addr by the offset for the next frame */
 		write_addr += CLAW_RGB_FRAME_OFFSET;
 	}
 
+	/* Pairs with smp_load_acquire from cfg_resume_fn */
+	smp_store_release(&drvdata->rgb_dirty, false);
+
 	return 0;
 }
 
@@ -1513,10 +1520,18 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
-	if (ret)
+	if (ret && ret != -EBUSY)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 }
 
+static void claw_rgb_schedule(struct claw_drvdata *drvdata)
+{
+	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
+	smp_store_release(&drvdata->rgb_dirty, true);
+
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+}
+
 static ssize_t effect_store(struct device *dev,
 			    struct device_attribute *attr,
 			    const char *buf, size_t count)
@@ -1539,7 +1554,7 @@ static ssize_t effect_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1607,7 +1622,7 @@ static ssize_t enabled_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1668,7 +1683,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1713,7 +1728,7 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 			return;
 	}
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 }
 
 static struct attribute *claw_rgb_attrs[] = {
@@ -1750,6 +1765,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool dirty;
 	int ret;
 
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
@@ -1762,6 +1778,13 @@ static void cfg_setup_fn(struct work_struct *work)
 	gamepad_ready = true;
 
 prep_rgb:
+	/* Pairs with smp_store_release from claw_rgb_schedule */
+	dirty = smp_load_acquire(&drvdata->rgb_dirty);
+	if (dirty) {
+		rgb_ready = true;
+		goto try_gamepad;
+	}
+
 	ret = claw_read_rgb_config(drvdata->hdev);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1828,13 +1851,20 @@ static void cfg_setup_fn(struct work_struct *work)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	if (rgb_ready) {
+		/* Pairs with smp_store_release from claw_rgb_schedule */
+		dirty = smp_load_acquire(&drvdata->rgb_dirty);
+		if (dirty)
+			claw_rgb_schedule(drvdata);
+	}
 }
 
 static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, resync;
+	bool gp_registered, rgb_registered, resync, rgb_dirty;
 
 	scoped_guard(mutex, &drvdata->rom_mutex)
 		scoped_guard(mutex, &drvdata->cfg_mutex)
@@ -1843,6 +1873,9 @@ static void cfg_resume_fn(struct work_struct *work)
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
+	/* Pairs with smp_store_release from claw_rgb_schedule. */
+	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1852,6 +1885,8 @@ static void cfg_resume_fn(struct work_struct *work)
 
 	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+	else if (rgb_dirty)
+		claw_rgb_schedule(drvdata);
 }
 
 static void claw_features_supported(struct claw_drvdata *drvdata)
-- 
2.56.0

