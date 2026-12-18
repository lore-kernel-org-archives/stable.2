Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571738;
	b=P8UptyLeukVywXI5yMu+Xfd/uigeBHTdzUm6dm86zry4GDJDwWObzpninN6xr6YS9r2z
	 WOTyTx8QQDZUTl5dpsG0QPyA+JVmHjoCggo2kOLrrq3P/rsGpKw4RqnJmX4eBXrgRG+sW
	 nEdeIMpLwZP5M06c2p/h6VTSdNlOoSo399kgawOWaxHP9ZPN2W48U20okT41uesJp3r62
	 SLyO5bJdDxnwsodFclsydzgF681MKRvGlcnR1a7w+MS+hcELPICbgW148Ob6XRdSNLHOe
	 dqJ3H3BQvBeqq0ioi7JZvpXoyXE/Dxj9tjvdzupg8plryhXwWhV0pqGiKUSwHJ7bEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
	b=xmFXfl/LVnqN8SsleUB+v2gdXwZjYZ1CP+vRhPJtEOA69xYjAzcSyGyZ+XtoP0IbJgJL
	 FumTKop4i7BoYe4LiyYRxnmyqQT77KG26H9naUn9pyFKSnFNGsSNITcOmN3ZjYuYjBrNr
	 LtU75KYmtPIHq9bt3fwb1TK/nbZmbs7z2vVDymDJAfjkG+VhOM0KxLb6GwHlF7anowvYP
	 W34WgU5GIzTFildtQmr0JQHqjhw5h3sIwNdrIp2YO5FbQD94g8v/QuZosDf89VahIBKaf
	 yz/j30Usk5E6Pn5d1/QDqHPWAJmBhUzOcswyOwWJANzfKlrJS0ZxyC3/SkG9MHK7bgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItUxOfzl;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F381B606A33E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F381B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItUxOfzl
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a4e434818so278864eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571737; x=1798176537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
        b=ItUxOfzlaHQzMftYs6p/ChWZdNBmBEqRUYS4P20LpQHU0Dm/DL9PJddyMOm49+hiRX
         G2D3LM/u95SCeUb4XTTwdEn+buDMaFxLcUVfQbIYY4/Oytp98db2zFtlqQEU5LcTrURV
         i4F5yh08pnvEh+aBeiOu+rrPmMIBopq9A+sLk75R9vxStSu97isbjISTiUrlKjcwgo4w
         5+iPXLqJ/V1J/TCmMX3kE3cPGUTAvyrYtRQYHDVlUKSkn8/GUSPiYOnJwx6UZTNfu77w
         nmgUMFoWY0Lx7ZW6TGGS2B13S8PnaQE/KgULyvDSeR12jSroQcOTDZRO2FjiituoXGg7
         3jwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571737; x=1798176537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
        b=te8h2+YBMyr9CZqL9NBerqOIskuE5Hxqwj0q6JciYeqSIINI5su0BePOlOIl5iuyIj
         IU7acYgPYPFvadaMkh1NHekK1O+aSxl8AKrJJ0evFQ7+P3QRZ9V0Y8OnETTW9kW/SYeI
         0dtcZ/glM6HbO+LnPj2zgZPkAqFR8IZxlf5Yj2ZW2JN7qe78dCsLMDCIgrnA1eVypcPh
         Yh5XKRsu6LsHtF9AenUsIlcBr8attP5ZSZmthODM+9bnzsJUl2853Ej6t+wwJaCiZYva
         if59FalVITDOuxo1Hx6i77F840WIY9Ws0RoejJrAU/omWzgTP2PSkCb4IUQ7qwuDekOu
         yYsQ==
X-Forwarded-Encrypted: i=1; AL+hErGKrRHbObqpMPZjI/bnQBD8JXD1L4s9BmpDLAi+wq5nY79CbIe+D1sW68fQNcJntqEp2Z+xXak=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ+vh0j5gtHBRCUOROgB3TU7vzGJA5jZYR0U3//ln5UU0c9axQ
	7/N+LxTHSX6mdxt60PT8rrFDk2XxteVrk6W7hdeaT4q+RQgQbcJxRcGgiWFU8eiL
X-Gm-Gg: AZFdTZc7zvTFNKtvqxk7eWg4jE5psvrIUl3Pnvv5of4GvEY7yMpAJagZ+M4nsJgEh0k
	b+d23UTKT/9lL2J0Z+yaM91fterSM1UmT07s5cKZlpIAe2IHq3lYbWnY3dby5nAGz/IVUW5cAdz
	7FVBAYKb48sa0x/nqjSPAQrqN7JFfTSzX0goMmLFBRXtS8Q3dLc9TNpTfPR3qnVtCJjBDLaxARw
	RDAvlrDjdNt5qKRtj1mlrqteXbk+9T75+8O42dLzCXSsWge5rP3GKjIaJILfsTp7NTCXUUNWI2t
	eqiPP4CPKh3ptjR9aYhmHfaLkVDHKAkkQXJc+T458uExONrIjO7QSzc0gXwlylfb7sKmXHodurC
	Fv696W6clrEtv0KAmWR0/zCMNAHKRB5FJcn047DG+vppwtdG1Q75bg5Lct0cUywL1H9Bz9c9eEw
	On48Rkqx4HAr03h9j37uGcqcUbK8R+BP/10YU9jEXNO0wr6lxvWf8XtcDceKzgIJbtZBmUR9B4o
	IY0Xtd19aZ6+aHg5Wvm8MGe0IVFBdXftAc4R+f7Xjoq0XjbC/gGKs4v8XCrM6js+BI9VEarDHyB
	PjBji4ze1zjcTX+uSyuSKXti3b81RuN2AfsiOz955W7NuQAfuKSNCl1P12JVWw0ZjtHOOof4wCF
	Ldn7ThUYHj4NL8D1AlLd0HhnJvcMamLqwDD1fZ5qt6opKHxF8KtU=
X-Received: by 2002:a05:701a:8159:10b0:1b7:735d:e4e with SMTP id a92af1059eb24-1bc04582837mr4056015c88.1.1797571736453;
        Thu, 17 Dec 2026 21:28:56 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:56 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v5 2/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Thu, 17 Dec 2026 21:28:43 -0800
Message-ID: <20261218052854.3224704-2-derekjohn.clark@gmail.com>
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

The driver keeps one spinlock per data family and takes it on both sides
of the MCU. The reply handler and the attribute paths use the same lock
for the same field, and profile_lock only publishes which reply is
outstanding. The RGB family does not follow that. claw_profile_event()
writes rgb_frames, rgb_speed and led_cdev.brightness under frame_lock,
while effect_store(), enabled_store() and speed_store() wrote their field
under profile_lock, and claw_apply_rgb_state(), effect_show() and
enabled_show() read them with no lock at all.

Take frame_lock for the whole family. claw_apply_rgb_state() reads the
effect selection before calling the apply helpers, which take that lock
themselves to write the frame data, and claw_write_rgb_state() builds
its report from one critical section, so a store landing mid-sample
cannot produce a report that mixes values the MCU was never given.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 47 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d4128955e463..e9fe843398a3 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -366,7 +366,7 @@ struct claw_drvdata {
 	enum claw_rgb_effect_index rgb_effect;
 	struct led_classdev_mc led_mc;
 	struct delayed_work rgb_queue;
-	spinlock_t frame_lock; /* lock for rgb_frames read/write */
+	spinlock_t frame_lock; /* Lock for RGB state read/write */
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
@@ -1262,8 +1262,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
-			drvdata->rgb_frame_count, 0x09, drvdata->rgb_speed,
-			drvdata->led_mc.led_cdev.brightness };
+			drvdata->rgb_frame_count, 0x09, 0, 0 };
 	u16 write_addr = drvdata->rgb_addr;
 	int f, ret;
 
@@ -1273,6 +1272,11 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	if (!drvdata->rgb_frame_count)
 		return -EINVAL;
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		report.speed = drvdata->rgb_speed;
+		report.brightness = drvdata->led_mc.led_cdev.brightness;
+	}
+
 	guard(mutex)(&drvdata->rom_mutex);
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
@@ -1442,10 +1446,18 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 /* Apply current state to device */
 static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
-	if (!drvdata->rgb_enabled)
+	enum claw_rgb_effect_index effect;
+	bool enabled;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		enabled = drvdata->rgb_enabled;
+		effect = drvdata->rgb_effect;
+	}
+
+	if (!enabled)
 		return claw_apply_disabled(drvdata);
 
-	switch (drvdata->rgb_effect) {
+	switch (effect) {
 	case CLAW_RGB_EFFECT_MONOCOLOR:
 		return claw_apply_monocolor(drvdata);
 	case CLAW_RGB_EFFECT_BREATHE:
@@ -1501,7 +1513,7 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1515,6 +1527,7 @@ static ssize_t effect_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	enum claw_rgb_effect_index effect;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1522,10 +1535,13 @@ static ssize_t effect_show(struct device *dev,
 			return -ENODEV;
 	}
 
-	if (drvdata->rgb_effect >= ARRAY_SIZE(claw_rgb_effect_text))
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		effect = drvdata->rgb_effect;
+
+	if (effect >= ARRAY_SIZE(claw_rgb_effect_text))
 		return -EINVAL;
 
-	return sysfs_emit(buf, "%s\n", claw_rgb_effect_text[drvdata->rgb_effect]);
+	return sysfs_emit(buf, "%s\n", claw_rgb_effect_text[effect]);
 }
 
 static DEVICE_ATTR_RW(effect);
@@ -1565,7 +1581,7 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1579,6 +1595,7 @@ static ssize_t enabled_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	bool enabled;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1586,7 +1603,10 @@ static ssize_t enabled_show(struct device *dev,
 			return -ENODEV;
 	}
 
-	return sysfs_emit(buf, "%s\n", drvdata->rgb_enabled ? "true" : "false");
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		enabled = drvdata->rgb_enabled;
+
+	return sysfs_emit(buf, "%s\n", enabled ? "true" : "false");
 }
 static DEVICE_ATTR_RW(enabled);
 
@@ -1622,7 +1642,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1636,7 +1656,7 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
-	u8 speed = 20 - drvdata->rgb_speed;
+	u8 speed;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1644,6 +1664,9 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 			return -ENODEV;
 	}
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		speed = 20 - drvdata->rgb_speed;
+
 	return sysfs_emit(buf, "%u\n", speed);
 }
 static DEVICE_ATTR_RW(speed);
-- 
2.56.1

