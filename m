Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958529;
	b=WFoajU/QxmPwEJuzVlNPO4bI/enQWDOhVaA9usXIqgG6jTSPaAcLNfRbyfp+9g6z2lDa
	 ZPRC8J8SBr0rTptLNw/gJmgI/jbKDgZ5KWkjOy0Yo0z5W2B7ftbvnnrpiKYRCsVUmBK7r
	 blUlFgfTiePldTsm/AxmdkKgDqbmgZmBIHdIO4mvsFpJVc+uqQfWyVgrP6N9Q4YOOMKYb
	 ajSDo99JAIiafRUhNV+BgjoPoqJ2CsFPESLtlaGCcse7NiYd+aCQsdLujA3XhOkWRTajl
	 /0fKSCzHy496gbuYvDZXBrD8Cj4YA2c4wli1uiJtJ/6zG0c7Bx43Bagi8Sh8YIKAFjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
	b=3o8jKsrSurnCW8MnKxGbAzNqAsk0EDkaGGMcDwb0yCVkhquzXhFfOYxexqpybEA0T1dm
	 5Tm3qcBU6HTXtt03NpalNVkzbD3koH97prrToMeTDeWe5T8S9jMcwqQLja74MUAuNpJ3D
	 5e5vNMeXeNJibve1QnSSCymqcarqqs72YAktb7lZusMWH6VfjgBZdv7mYz/HgeMRD+Gl3
	 o+oKzm2OS6ys/81EHsDiOQ606OGrXovpXAC/3RcMqq0+a/h6E3P5ISs8SGbqNnfCoj0VF
	 UW62JBu9uN2q5HMAc8+Y/mgEe3vR/QGG198G4iLrsrzXApUm8KfS0zPKcthiau0kr7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRu3e5LQ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014EA606A685
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 014EA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRu3e5LQ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso815824eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958528; x=1797563328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
        b=KRu3e5LQfYfNU2oZXenn6Ah+lrL9BGWoxwPRTpx4IS1npuyRVCEUQWkSI7tZW+2NzU
         ML50hqKC4oUtxQc4v3Qwoorjpa/dUZ4gpJZrGRXpo4VjoGqPSUAuU99QrOIFJSLD+h8s
         /Cb1BJ8lwSYw8fmRANOZiC7gUFLJmYnsO7Rn/YON+qqEe8/0vMUWlXHztzK8ikHYH0yI
         LWITq0ytyxTeo64zzkio0FDgCQJyWhzETCfiYUqImZG/JA++3gDdzsF0Sknw32CU9TRs
         v+7MRK1MJaBDg/Sn2AVq24KP6JUCu8/Z2sKQkbgK24jM9Ax7dUWsXwiLkWr5sx+Ln+KR
         3clQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958528; x=1797563328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
        b=Lh0g6hsvwABtV9MTG9d1BBR1l4wauMzFLj0V1vskuvzzJoLGayFqdbnM5IAIrQCrVs
         zoVjK5bUygsXcPOOn8mTRAYTZOun7wa5eq/NGOmFOWE2uIFi9p3URKQ12iotvoBb356j
         KVA7hBQUagEExYMW3g0UzqwOJXr4D3ggaKgfCYGu/PLAwDF/lj3VlhIs54pcT05t5FJn
         xgZqAn4525A/C709O31AZylstYcU2kftCExy8YZS4IQ/cPtUdMAzkN/G+neDkArw0m+a
         ngdwnFVAd6f82/shiNN2Fz+SdpE3CGjBYYn19HJJloz3WOdXKzz/ndh4cidnq2qc0VzC
         cqxg==
X-Forwarded-Encrypted: i=1; AL+hErHErI0UnTrsVBZUWV6COxJ/ORUVKhOpvEiIntve08xPJ0/KtFRc0l3kwJSIhN9ahNPAg9PYcrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHQAPKEDCZcHnd73GD//sxxvf7LhApgQD8RWiWTk7+cnxFKomB
	ORyqc4fOG5MxPCxUyhxTe3pNv4gGfPV01bRdCEwVozyTbnpQ+S7EieLwFEhANw==
X-Gm-Gg: AZFdTZdbjMFIbE+3l1Mc/msd7NQPpCRZuRHs7zRraWS3lbTHlc15i8b1/Kg2sGZEsBC
	IUXlcYbFnQvT2ow7uym5mbAjFWzMZi9SPu/XjTt+sIck85Wnp1U7kAYFVlTAHtHlhFnuM/Gbcc5
	0/7feahIvmmj/l1SimsXLkZMPtS/SjNN22J6aVGjgwBSCSskcGsPjTDz6BusQ3f3/OBlmmpsxsH
	wdAxtbxky/VQANyfw1FwKvxDWqp7VfZ00HpQD9iqb/WS3s7mWa+bWnb3Kw/lv5Pc4HvlBRmnHW6
	dlzKUvtE44kLUUq+Jw7KfIIW14qdsYXvpRwGM1IXhzKwGIuHGCvK5zeX+e87Kn3dfjRZ5eFwKKy
	NzFjAf4+fvGhMt3mleTqJS49ci85HhZlj7DEFYeY2OnYCAYhnScuWAjFwQPz7dEsNqPfhzReqNa
	LI9DkxKAXT792FpzK1LivwDQ5Nmc+bOzuidCVGA9zOr/RHJqoAcdeR4KwXypmPaCg5c2cdiO1x1
	0P0gTF3fYUV1/BvER1Y3qHvof0EIoM4Q4tUCGF8Db4kjvUD4EacIj/WKM8iH0diHqObcuMdoBop
	bp+AzVX8LwsPyCfY7TEX57VCd7Mlyfb06BKSxkQQPUpRQKn1E4vjkyNUJMyDJaX4LOTaod1iz1O
	BCPmqrLVY2eEpddmSgyr1nw2DpzPALiN9/RyidM4NALrYj7m8XUM=
X-Received: by 2002:a05:7301:9c83:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-389e36b25e6mr1233158eec.32.1796958528099;
        Thu, 10 Dec 2026 19:08:48 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:47 -0800 (PST)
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
Subject: [PATCH v3 3/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Thu, 10 Dec 2026 19:08:38 -0800
Message-ID: <20261211030844.1379480-4-derekjohn.clark@gmail.com>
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

