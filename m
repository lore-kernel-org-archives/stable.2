Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861855;
	b=NIcatIhU5zVZmDBhNMqNmkDsqv59Cz5eo9AtPKe/OnGDYHDepD+/1RVe6xrMef7XBmQl
	 0ZcPBV6AV2GOlR4gAPoAf1MJC5+GSJ5GONdc0rUBXuPn8snnsF1Ko6sAtbmDcbPGOnUsi
	 6DDY2IY5JtkIRgI/W+opyMtIzJDpFzppndJ+7Qe2UR6jQPnMOnn30SJ9M4odvSU/QmuRU
	 NWNXFd/+zdfX4pIf0VI7CDKmCs54cThVtpEh3IqqFV39vfPeJikDSlWMl6M8fc0GjFx7s
	 wvUU23RCGXipMMYvQb+9J8UO7iHWy43siZk3bXkkq/JCym3vgsDRSGQzNlT6eDSN/Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
	b=3PH1SDzzrM7n5asZRD9khXyIWjnE0d2qMO58Yfr3+zK7X21d8Hj+KIzBrvY2LqbhNsG6
	 IUsmPokQCRkssKxOmPWXq8KJR3EWC4bMdBNZHUqe8iiEWK3/X9rh99GUXnTs/amfhhV2F
	 LIAUCyv5V/avFhm6dWvzScQTZod+k0tEy4hB6YAo12IeG8hTNU6GYKgkDwc4h4PiLw5/h
	 SNUYcR2rCWhbl9gMP4BRcsESkNWlJOR7h1wbkGWcsGXDnFu3oy5I2yZEZwusemLhSuw7j
	 KogfGuRizIKITOHnPyRYCUymlUg2JkJxfLB3axkwJXpvuE2hS4zoRasj0BUiIAVGVvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u9jx0/tw";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FDD606A68F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FDD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9jx0/tw
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so100846eec.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861854; x=1797466654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
        b=u9jx0/tw8jSPtwY+EpbQdpf9zX1MKmZH6CIuvn4saHNf6ikHsH0+xz5UDcMkgwvVDU
         T45856OYsMNb3Y+oZPHwpbuSht6bRdZ1qvHKYwXrDcDGlZDiLGeYhGrMiWHHy+MsKyzW
         +EA0BOdptIQ63p0aQwByggIzb5lQr2JsbiU5iPfBf7VB4Hh+UkhzMrKYPVndk/tQvLGU
         q66JSB8OqEfmBvanMzBbCeULrkr46rOCZlDqrn3fvqGPyuMJPlfzVZn5wPpM2pyj8NPL
         +CFESfIBAMTzGNtWo7/cY6hjwI+Nlw7xE88XqRr349oA7m6e2fA3Kq5Gf6/ZpLRnxk9m
         lfJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861854; x=1797466654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
        b=H0zAp917LQuoHtXmznX5picSRsZ/xiZ7C2+Rd+ACAW/v/QIxJOFwMw2hn+XBy0WF/q
         ZuNP7dqitkTu3bNCTlYdo98Sl1bvkJW5BPevcQxpYPo3K6eCYGeZ2V6MrXwrtqSi6E8R
         Y366yWo0fpmNJxkFZPUhrexCPOcE3jpIyMIQx3cqxmqcR5Q4/A4mfXMD4Aink+OLCI0F
         QQFCUwaes50dMEIL37I+QyV3TSojivk2cS9bwPWaUs+7YKTIdElRuCxYe5IdHMQXWHvi
         cWJL3S11uOJR4wsHsN7hQXoQpotWuitZuWfOsaxc26ivzzWISI/3ItkYGzzMmtFhXYJQ
         8kyg==
X-Forwarded-Encrypted: i=1; AL+hErGYIoRvhSLAC0/64ydcMsFOK3aqvdEknSIxR4svMGRt2ry977BItADewTiPRrej/ERtMnwl6Y8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCSo5PowwcC3jF2tz6e+kxwuM6yrY1KqPlwWWDB/6Z8FpI1q8n
	/iT6LNa2fZlSW0ayZAwK6YwXaTDUN1+IP24YpCEteazIaQuSPIyJDYPK
X-Gm-Gg: AZFdTZdxt+DKB/PYzYxQQpYPDHKkYc9hVjc0u4n3aq9gvczCQEv1KMivsORQ1NnkZxO
	VVd86cUs/8uVolnOadxMlJEimj5HCoSZZZxgBNnH1NJtWYHbGGvVlg20MThP/ApCGb0Ey/ZaEn/
	3WdvFetg8cWJL5WP8VKq+cNVF9NpiQm1548RGETChClcVTZYXC7xDMAFIao158GafPzHlTwHY98
	bo4ObRxnlYlc5cJCJpKQ0iqfRTAHAG4ea/8/Ml7VB+Iw5k6frWsPD6zQkhpaReaCCWaoGj/jHU6
	lY+y8EdS8o7XEt2AkPq2F1ITqkeY0yDk2wquuQ+5Qb7sOV5JmEXyTtYSEnOC1UPbSvu3irUzLtD
	J0OJ2z7pjQCdMTCmuoBGbKfrqspq7g8ZZ5OZePgO/YicABETaQ46ozIlO3rVoscGm7vDulQWe1e
	P0ZAvKFHEUGdNLHgvnZZ0YcFMI0K6pu2LitzF8FsQxCkjSLeib3XIpDHCi3rZa1V9/MraJrPLGj
	OmrYL20R3rn68e/oAZl6OsmRLbDN+M/NPPE+WVxqxi6xSTruKnhLgW8KcZeDGhgaEB1J/GegXrm
	M0jgOh00+02p9bJ8rkeW2aLs/+zaGzCVcLAVoPi1KjWdJUYTqYnYGm/uz5YYyh6Yjs4gHI1exWB
	6diWPfURp7pHdaU0jxBksrEkpnaxDKA==
X-Received: by 2002:a05:693c:864d:10b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-389bc38b853mr4342303eec.18.1796861853583;
        Wed, 09 Dec 2026 16:17:33 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:33 -0800 (PST)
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
Subject: [PATCH v2 3/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Wed,  9 Dec 2026 16:17:22 -0800
Message-ID: <fc7ce523d3acf893e7e7c94d2e1e1569cc982bc9.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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
index 48ce986a056e..4836d4e6490c 100644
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
@@ -1273,8 +1273,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
-			drvdata->rgb_frame_count, 0x09, drvdata->rgb_speed,
-			drvdata->led_mc.led_cdev.brightness };
+			drvdata->rgb_frame_count, 0x09, 0, 0 };
 	u16 write_addr = drvdata->rgb_addr;
 	int f, ret;
 
@@ -1284,6 +1283,11 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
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
@@ -1446,10 +1450,18 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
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
@@ -1505,7 +1517,7 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1519,6 +1531,7 @@ static ssize_t effect_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	enum claw_rgb_effect_index effect;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1526,10 +1539,13 @@ static ssize_t effect_show(struct device *dev,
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
@@ -1569,7 +1585,7 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1583,6 +1599,7 @@ static ssize_t enabled_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	bool enabled;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1590,7 +1607,10 @@ static ssize_t enabled_show(struct device *dev,
 			return -ENODEV;
 	}
 
-	return sysfs_emit(buf, "%s\n", drvdata->rgb_enabled ? "true" : "false");
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		enabled = drvdata->rgb_enabled;
+
+	return sysfs_emit(buf, "%s\n", enabled ? "true" : "false");
 }
 static DEVICE_ATTR_RW(enabled);
 
@@ -1626,7 +1646,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1640,7 +1660,7 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
-	u8 speed = 20 - drvdata->rgb_speed;
+	u8 speed;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1648,6 +1668,9 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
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

