Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447046;
	b=XVPaHXafSoMHEXzwKCVQ6UnEc8WSFM23iAT215D3Wnh0KNXRQcFYXmdj0P0s5iZb5W77
	 WaPTl+t1ym3Thz9rpxN1Q8koOR6i0J3wxH9e+5nNMhrJMH2n9DJzb5NHTqr30sTsT6mIO
	 TGTUAXR9OIiSAFJ/mKJQq/xtx5JB2YUhqJS0EH9rvObqUc7KVRfiS8ldscwhjUmBXLRkF
	 ZBwCxRXyNlWDre09P4kCv6Vq6LSsMF0BlKt6ngnRywiqtPd7gyXbN5j7Dd+7txkS7jPIx
	 gv4G9ZAIVsaTjdO7lUbLmB8vmfYxsWpRJYw5iy5Evo595rUQAEa7g6m0wTTJqw82lIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=log2Om1F1rQYXn0GWrqZqsFdoKerE4UnJZNcOaMJ280=;
	b=xXItKQtbR7C+Q3vJ/or/UXsg/CzDkpD/+i4ga8YJ736GJj7Aw7TsV2lyFAcAPFtAaaw8
	 btCTPN73CKDM6buMIuqS8TCjmpcYl39A2QKkdgXFDLUP5GOnBaqTo0DONb5cqErRdcGJz
	 S7SJJ2iVZfeanNGp8uJLZQaD6GVjDcVuez1cJWOEvJAbfT+deffruVmHnwysJLf7tm87Z
	 Koty6eD5gEqR352GjR3oAyz/0LTkwR0HJrRxcCDth4G0WOKEMdzHMRZhaMgFoGOk0huTA
	 nV0UCAlR/A4wU53pEjn6QhC1rFCPx1LD8h9l5y7qe7biVdGbQIlaWE9nMK63fQILeLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFQ0f13T;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64C2606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFQ0f13T
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so5720827eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447044; x=1798051844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=log2Om1F1rQYXn0GWrqZqsFdoKerE4UnJZNcOaMJ280=;
        b=PFQ0f13TOhuRmKiYnFRpzkCmysWl9+Aks9LYPHSKYfe2wZ5q4xUKp/EGkoK5TyRn8s
         vFrq0ABEOFvLx2gRSsZOOC1zAI5BiiMeHFJtjPt4iYCNBXv0A9yVcpRdcXRJUa7tHTZ2
         fSMPeTpquVwy2fumLJupjkp94GWUSIdnqAUcYiNDNSbS0la2thyOpp/tQKm2th4XCpPO
         zIbzkXYheqDgET7NzwegPyF+iYnFbjKFXoEGx6+S3LPIm3u85W0w5Lnq63YDjFdIWqGb
         PrpdNvqfnk2BWSnXT+KvtZ0b3uCFVD2QdsxBNiar1/Yw0wbjBnzApqPjzO3M0dClkUHK
         Bupg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447044; x=1798051844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=log2Om1F1rQYXn0GWrqZqsFdoKerE4UnJZNcOaMJ280=;
        b=22vfP2AeeL3fqu+Z88crw8/C1sYn20TRR0eGKvPV4oShuD1N3BmiNwZSCmGBs+KOkA
         xOypxrjjicwkAk2CKPWKHFAvqigZnhR9mAKrwQA1u8DcJCHSTwx88P2pH237S/w2cQIv
         8LBgkoIHD5BFjYXMULl2UVkRfGURvL1QmS7GKTEtNoWqnbuq4hGtSSXv2CCgoaWU8qTk
         sjgwb2Fc3eF8LFSQFb/k8Rtr5W1oBWEOpOeVW/RP6iyj045K26ixxMf4hnwFg0dkcAv8
         muUo4lrbF8MIBwTKeKHWu6b7Sngatec1L/VXn+lCYdf1aWPBI0DaX/3p3PzeMOquwJ6G
         3Hrg==
X-Forwarded-Encrypted: i=1; AL+hErGXwFYAJ76nqhh0+A3DPJMN2asxo3ogC7GgxOPn4/gcoL9hiEdT7GWxBF547Ni/g2ssfK+yh+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTyyHw5ITuoBYUZsUhUNWXTeryZCh5OVu5D/8t7f1MDLx/g585
	H9d0u5hmyBJrGRwsDI6fyFsqtOZU/UD/Txmq4e0VJGh9Ds1EyvLSFj9L
X-Gm-Gg: AZFdTZe9p7FIubwQfA9J+zCsQ1ODW52ewQu0a33cTkFfw1Eui5V5BwWxpyPEuUtNsyk
	30w1CzkXD94pK8/7FVCVPzG/eWdKc78aN1dgbCrvA4FyFWLbF2VU9YlnFlUrzG6cikFGHKq+RRu
	RR1hYGJhEuB7TKj7MrXRevVIhIz5Svc56L2QJBl+61sASrsn8kqT0/YLiyjrVpZN0Ewa7bdkGVZ
	X8f4tCIVNROUPB5tNvbrfFprJ2TwtqO0Soy2SAVY03zo+PbTYJNF57DiTPwgVcaDic2M1tjYOEY
	RYC3mfmM5ltDxBv2ATfkJmzq8sPTV95VfbEL9bOMxvChSWi6AfSDLoMrOrYTw01IUuRUd8eq+cA
	cCEfMLhiZJeLY9BXumr+eMS9K33W45R3bYK951KnOcdCNfbH1JO1khqzqTXFuB9CQS9wv8MeF20
	mERcFoEqCrCnm/p0ajts+qjrkQjcduOb91f8lOuJLskCEpilu//7WSd4up6B5jGNRuYo5hgt9gd
	NQn83tDgElie8WvZYoT37U2Zng/uYDQRR7IN/efuiYrn1Fef/AQZkJ77oPd66Ctfn9RPFkmVTQf
	FN+tNkGcGN8tEWayS9NO13TgFiKMDLfLFQJnXeLEOTYx5HugGIbCJ8QJPOL69L4w5hCUAm0G05y
	JBW5LD+k4+TLE68sW7iuutqQDT0pAmIQ3QbPPfPFjZTttyPagjFE=
X-Received: by 2002:a05:7300:7483:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38a577d2bc6mr3767050eec.25.1797447043960;
        Wed, 16 Dec 2026 10:50:43 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:43 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 5/6] HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
Date: Wed, 16 Dec 2026 10:50:35 -0800
Message-ID: <20261216185036.4054918-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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

The RGB brightness callback takes cfg_mutex, allocates with GFP_KERNEL
and waits up to 5 ms for the MCU reply, but brightness_set must not
sleep. Register it as brightness_set_blocking so the core defers the
call to workqueue context. The sysfs store returns before the MCU
reply arrives, and the core reports failed writes, so the callback
returns the error instead of logging it. The -ENODEV reply during a
switch to IAP and the -ENOSYS reply during module removal are expected
and are reported as success.

The workqueue path needs its own gates. Drop writes while suspended,
checked under cfg_mutex, so suspend drains in-flight sysfs callers
before the transport stops. The class device carries
LED_CORE_SUSPENDRESUME, so the LED core suspends the brightness
device and flushes its queued work while the transport is still open,
and restores the brightness on resume.

Hold a driver-owned rgb_cfg_lock across the profile composition in
the callback and in both stores, so a queued write never reads a
half-updated color. The callback must not take led_cdev->led_access:
the LED core flushes this work while holding that lock, so taking it
there would deadlock the shared LED workqueue. The lock order is
rgb_cfg_lock then cfg_mutex. Clamp brightness above the maximum and
publish the applied value. An ack timeout returns -ETIMEDOUT rather
than -EBUSY, which is reserved for the suspend gate.

Clear rgb_registered and unregister the classdev before closing the
transport, so a worker past the flag check cannot write after usbhid
freed the output URB. Unregister flushes queued work before sysfs
goes away, and one more flush after it drains a store that re-queued
in that window while drvdata is still alive. The later devm action is
a no-op.

Fixes: be6d7dbb368ba840d7f7624d90e93d0acb2a1e94 ("HID: hid-lenovo-go-s: Add RGB LED control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 135 ++++++++++++++++++++--------------
 1 file changed, 80 insertions(+), 55 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index da9d89f863df..a197fdd45ada 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -37,10 +37,12 @@ struct gos_cfg_drvdata {
 	/* MCU General Variables */
 	struct completion send_cmd_complete;
 	struct delayed_work gos_cfg_setup;
+	struct mutex rgb_cfg_lock; /* serializes RGB tuple compose and write */
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
 	int cmd_status;
+	bool suspended; /* protected by cfg_mutex */
 
 	/* Gamepad Variables */
 	u8 gp_auto_sleep_time;
@@ -474,6 +476,9 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	guard(mutex)(&drvdata->cfg_mutex);
 
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/*
 	 * A reply to the previous command may still be in flight. Give it a
 	 * short window to arrive and be consumed before this call reinits the
@@ -514,7 +519,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	drvdata->orphan_ack_pending = true;
 
-	return t_remaining ?: -EBUSY;
+	return t_remaining ?: -ETIMEDOUT;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
@@ -996,19 +1001,22 @@ static ssize_t rgb_effect_store(struct device *dev,
 		return ret;
 
 	effect = ret;
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      led_mc->led_cdev.brightness,
-			      drvdata->rgb_speed };
-
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	if (ret)
-		return ret;
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      led_mc->led_cdev.brightness,
+				      drvdata->rgb_speed };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		if (ret)
+			return ret;
+
+		drvdata->rgb_effect = effect;
+	}
 
-	drvdata->rgb_effect = effect;
 	return count;
 };
 
@@ -1075,19 +1083,21 @@ static ssize_t rgb_speed_store(struct device *dev,
 	if (val < 0 || val > 100)
 		return -EINVAL;
 
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { drvdata->rgb_effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      led_mc->led_cdev.brightness,
-			      val };
-
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	if (ret)
-		return ret;
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { drvdata->rgb_effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      led_mc->led_cdev.brightness,
+				      val };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		if (ret)
+			return ret;
 
-	drvdata->rgb_speed = val;
+		drvdata->rgb_speed = val;
+	}
 
 	return count;
 };
@@ -1255,8 +1265,8 @@ static ssize_t rgb_profile_range_show(struct device *dev,
 	return sysfs_emit(buf, "1-3\n");
 }
 
-static void hid_gos_brightness_set(struct led_classdev *led_cdev,
-				   enum led_brightness brightness)
+static int hid_gos_brightness_set_blocking(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = lcdev_to_mccdev(led_cdev);
 	struct gos_cfg_drvdata *drvdata = container_of(led_mc, struct gos_cfg_drvdata, led_mc);
@@ -1267,34 +1277,32 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 /* Pairs with smp_store_release from gos_cfg_setup */
 	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 	if (!rgb_registered)
-		return;
-
-	if (brightness > led_cdev->max_brightness) {
-		dev_err(led_cdev->dev, "Invalid argument\n");
-		return;
-	}
+		return 0;
 
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { drvdata->rgb_effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      brightness,
-			      drvdata->rgb_speed };
-
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	switch (ret) {
-	case 0:
-		led_cdev->brightness = brightness;
-		break;
-	case -ENODEV: /* during switch to IAP -ENODEV is expected */
-	case -ENOSYS: /* during rmmod -ENOSYS is expected */
-		dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
-			ret);
-		break;
-	default:
-		dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n",
-			ret);
+	brightness = min_t(enum led_brightness, brightness,
+			   led_cdev->max_brightness);
+
+	scoped_guard(mutex, &drvdata->rgb_cfg_lock) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { drvdata->rgb_effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      brightness,
+				      drvdata->rgb_speed };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		switch (ret) {
+		case -ENODEV: /* during switch to IAP -ENODEV is expected */
+		case -ENOSYS: /* during rmmod -ENOSYS is expected */
+			dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
+				ret);
+			return 0;
+		default:
+			if (!ret)
+				led_cdev->brightness = brightness;
+			return ret;
+		}
 	}
 }
 
@@ -1638,13 +1646,15 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 	drvdata->hdev = hdev;
 
 	mutex_init(&drvdata->cfg_mutex);
+	mutex_init(&drvdata->rgb_cfg_lock);
 	init_completion(&drvdata->send_cmd_complete);
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "go_s:rgb:joystick_rings";
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
-	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
+	drvdata->led_mc.led_cdev.brightness_set_blocking = hid_gos_brightness_set_blocking;
+	drvdata->led_mc.led_cdev.flags |= LED_CORE_SUSPENDRESUME;
 	drvdata->led_mc.num_colors = 3;
 	drvdata->led_mc.subled_info = devm_kmemdup(&hdev->dev, gos_rgb_subled_info,
 						   sizeof(gos_rgb_subled_info), GFP_KERNEL);
@@ -1673,6 +1683,13 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 
 	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
 	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
+	/* Drain queued LED work while the transport is still open. */
+	if (smp_load_acquire(&drvdata->rgb_registered)) {
+		/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
+		smp_store_release(&drvdata->rgb_registered, false);
+		devm_led_classdev_multicolor_unregister(&hdev->dev, &drvdata->led_mc);
+		flush_work(&drvdata->led_mc.led_cdev.set_brightness_work);
+	}
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 	hid_set_drvdata(hdev, NULL);
@@ -1694,6 +1711,9 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
+	guard(mutex)(&drvdata->cfg_mutex);
+	drvdata->suspended = false;
+
 	if (cfg_registered(drvdata))
 		return 0;
 
@@ -1713,6 +1733,9 @@ static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 	if (!cfg_registered(drvdata))
 		return hid_gos_cfg_resume(hdev);
 
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		drvdata->suspended = false;
+
 	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
@@ -1829,6 +1852,8 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		drvdata->suspended = true;
 	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
-- 
2.56.1

