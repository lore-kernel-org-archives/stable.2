Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358376;
	b=COFnXaEHj+R2RXdBpCOws6+cPGFchdeN5Tluuz3jnznq0CwkmsEZyI2ICvWFeZ0ePacp
	 n/qI2rahDvSDNyZDHr+k8MdWsHU3uZiJ/Nif2CyF3eQFzP1dOXvBzRnvPk+cMGF/pzvaS
	 73xCJ3OItN4qgLlsVzJ63p+vDZdnXS2b5TBZG43mIJbKe8nQkJsZKQs/8301EKdNv9Izn
	 P5AR0M/t+fyqeh9Qf/Vx4WP24zR4cQfl2OJad9mj6QoxjWn1ukq3rCQNHq+74d/TwoxVg
	 amYs7FHQ7KLVgvpeTnr0w+CEvCTamQ/iHWgBL+TmmcVgy8R0mwXAQbak9Qtx//7TYrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
	b=U4K0aoiOj+tg9Ed81oydfLXfUyiT9C+qf/oYQmssEvD4owKlAGmZm6VC8ydt4bbiC+vW
	 ZYEKU/El5qf1HKL2+fZBmMQlpOpvSv78yUzWm/H2vNoa7NGypBlM1CaJitYGi0EHeq2F5
	 ntdAwYhCFMaoXPOx2pWXwEL1jExA6wuIK5mrOAtNV+jyBbfBhf8t71RvtTyOzK4oZN/VF
	 M2qyosjqSK8p88w0hzc/8YZazqiXeSrvVKxBbpzZ2bmZp9A9gYAHF6iGG/CjeiW8HuFUK
	 qXBjEMcLZcGYM1DIYUpBymoZYSkXhda+CU8AYwQxp2qyYMy1OH5hXiUJc/QO4Z6IFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tdgybb64;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1877B606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1877B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tdgybb64
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1423416c88.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358375; x=1797963175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
        b=Tdgybb64mhdLzu/ayxF3RqB2EZ+EoKFyL3cYPSATNbR3+szAuWAWH1ZpnYXzMvWbe1
         xAIemDCYuEwu5S/0bBzt6YpKRBBh8lWn7Fzct+s68V/fzsrtRV1QxEk2ATZX2EHrQ+st
         XxMypRUVDQ35R2pU9vmr9jJA83UBQcc7gS86O3UcBlS8r6cJPf1LTEtRy8iMLC6EbASL
         6Lc8TFyjgknVJMv+GodrmNNxvT9KAAXlNHER2nFltoyvK+rxkE7kNn7Eu4E5DUR+qmWP
         Th/IhDgc01O8uyL1hX8FE2vFd0RD1G0PkJ878FqeqdcLIg7Wi+DyjpeJt2lGbtWFbHl8
         cWtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358375; x=1797963175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
        b=zvKKiuAxfm1/ttyACU5P28WrQoz2GZ/dACE3vtwJSYGo8viZ6Zn3363sEA8wUbDHwP
         ChPcmIReUL/NDb5kOfqfavLtoLevJ+bgjO3euugTKSIItIro5BxLupXoBiNsieEpxl0T
         XzOtakHMyX3UEJI3NtWQ7WNPK6vIiscdQ0HFJwQo0NPKdqZAQaBH/6tbqZYsIpUNRlcl
         1xy8+I3X+c1Paaoaighg6QMEl1xurQdqWY3IBCVd95a9TMViFuqr0WT9gaxo8krNHZC9
         f/vNE292XuDAG4XdxE5Sx2z/E4/dDrVZqqj/CklxaEsrq5qogZQVBl7hNrS4RJYqP2u4
         IEfQ==
X-Forwarded-Encrypted: i=1; AL+hErH/xJnXoRPqx4EDYxqeHLnQY2t/pIv7sp3Ei7NYAaRkwi/fYi2QLlO5YHTYyW5mjKAXLrPqyms=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7qFS0LEKcHpu2EXzwuEyz94BRWt2ZYic6oju5xlUeIFDV3tcN
	UVYCfO46+lY1TSA6jPOpwg/8OIMabJ3ljqLGDv+cB7bawwFpK6hNJkw2
X-Gm-Gg: AZFdTZdO/auW5h5FaRWwpzIfeaOGFeXvbW57Bx4JLcQ/ldEnBdc2hCky2pOoN+Uf1d1
	rpByUXMh0jn5YZ2A9VApwj5BiKwRFGNSBISmEASRwzVyTUet3t1V+3nONRHDI/nUGO9PddHBe3r
	nIPWlEp/b+x25yM2hL1HtN7nth7yQHr1yafYx5wuOprW25E+HOAbRKKuMpk0OrvyLZfLjigzI9f
	RZuGCvxQmZ0UCXLiTp3kjY49daXgs+S+3e6WxXDvYrF4sAayQy5oo2mu7hkhzYj7315vA0IIXpb
	s2b70JqUOvs43dqedKrUV9m1qYrgvSCYg1X7smart4niUoZAba7GSdqEPBISQ0jN/nGQJkGTEdE
	4NZVmtXufO54rbsLR+d73oV/HdhZkAxdMAEpJB/9bY501Lv+BMEVC3reJWif+XS7L8fpsQLAC2o
	a1yUqZD/gGkBQlnBIeGOBTt3wYsTGg00PCPDqOtrpTJLB3ImtgahPfIOhzoBkizsKTjOwgp1yCa
	+NI3sJV2AdeZWUtrfMvew++xg4upnMlssoqybw9CsBtKmhNckqk6853iii9d35+g7muqH+jH25i
	ZO15Ys0yl+WIcetW8/8tpCq616OX3hefkCNI6LrJf1TqzCg8DYYcsImfvtWYcIGrS6xppdn/5JA
	LI5HOlQzglCbYd+Lz6dmI7YogZndybZdeje9C6oITwDErFe4b1k8=
X-Received: by 2002:a05:701a:c952:b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1b85898353bmr287535c88.15.1797358375113;
        Tue, 15 Dec 2026 10:12:55 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:54 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v4 2/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Tue, 15 Dec 2026 10:12:44 -0800
Message-ID: <20261215181251.742256-3-derekjohn.clark@gmail.com>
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

