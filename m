Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950756;
	b=MwP66+/gUvIGD7JOVsIbJulymC79e//SR07jDjirRpyRzb+hFpq6SehbSd0nLk7s++Qj
	 mCvXeVXZft7fmfk+2TvUd14nukl25m5hkhAJYg19DAQx7VeLHraJUoVcH94PxZ0OlnUzW
	 MSJXu6DbsYVZOXaxqxX3BaaGE2bmzwbh1J2ck9NvdQYHYBwwCVZcEHhLuVzFzDPIYVlEg
	 lT54d/h9KJc5cM2ELnZ6Ajgr3ONQg4VjM0D8naFYdLAkGkR1E3fOMNxn8hs4fNjUqGayy
	 DvMKVsEb3kPfY3ozMnNTyRRUr0UVVHB5yvfjhf5oMdhgBEhOumfeGWE9x3MhyM2ocyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g+SPmj8Amq3LswuZh118jnvfc1PD4FP+hlD5Tbw71hM=;
	b=JgjQrLtwjxbLVQex0hNvABVFrBskP2Cm/suDVP2q1YQWKl7bd7NDG1wUArGTVCodLK0v
	 fo+wX6KOXi8e5GSzmHpSyGX3RMGUH7bkMCD+Jh/FmS5x6xMpVSA9j88JloYYNm6bnSvl6
	 Rgpmffgtr0V8jzz6JFHhduS2nv4YgIwaUz4FHngkdHzdMen0jRCC7JBnsJ9eOlEtyLkZr
	 ciVzi2ZkXlidVjJK0++SCQiJ0TJvfVCMABktdIEcstnjJGNtMeOoKSvaEyQ1JQsBa9P7H
	 /46nfIvBJNdj1HCHwO3sd3QRMCi88nQEk1JUAIlrdeJ0ZsFASMdisksISdIdcGhyKFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO7pMaen;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD63606A6B1
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD63606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO7pMaen
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso76129c88.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950755; x=1797555555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+SPmj8Amq3LswuZh118jnvfc1PD4FP+hlD5Tbw71hM=;
        b=CO7pMaenrlHztfL4+Y/OQ5na3P/5tOlPdH0p1OGcOTniR/Nuhbh2PjmdnyeUpWdqlG
         HlH22d9oPpU2VZ7/u0gU9nyYsNbSqqA9qIW6fSQUMiBtvgJgU/zlqHEfAJr5wNhNrJHE
         Xed8mCXnL5ZxmuRiBNXTeokiKxzeEMSO/yxND0QqAf3SG3A/9TqBo0PSW7bsXqrS/fEC
         Q/jn+dDEibyc9x7Qqzw7+bSNozqLBPY5DzWUcOJ+QDCe/jpO90LYhJlHF4cujnDyRbnA
         atm+PEUT7AiwTA9vJN/zUCnufhw/sgxONNJqAChXzA7gj50/2sqCjbNVas9k/ja23UYK
         oRwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950755; x=1797555555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g+SPmj8Amq3LswuZh118jnvfc1PD4FP+hlD5Tbw71hM=;
        b=iBULQtjsFW9+ZLzyrm8cbfOULwWXRClFguhuw/+H3NWjI2/WtoXJYZGXSO89fpCx1r
         lWKt9di3mMt6S0kdvX6yzrcEDCCfoilJygkK9HdYBbmAJ8kYvkjwo/heJ5+87+EXWTpy
         UzIvFlo2OECdiBaXsu21oAx6UhMtdmq50QTDDYrxoewVyRjRwohnIu9V/KRmAYUeJdFQ
         GnUEBETcIgl/D3lrxnQBO8IgQg+ylbyKXJ56SFcHKUbOP/U1Fk5rS8gzI0SSaNBwkYMX
         E48wRa/nfP+94FVnnxTurIXwRX6pGW/IisvjVq753vQY26YEtpxUKlYM/TtHzJjCBjvz
         Voaw==
X-Forwarded-Encrypted: i=1; AL+hErHFRyqVFXOvyLwhx0KcQ7n+JKsjt0j6lO42vjpDrT95Lpr/fpqtC8Nl4tb06M2gnzVP3EuZDjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BODrZmV6DOJq8JxF2PKp5qJUVMnHGABWD08aT0rxq3kTuZdl9
	fHzIbRSKtQiDwN/C5ZjfAEngl72Bhxmy9+5NLV3WZpUqpDd7k4YTcsEX
X-Gm-Gg: AZFdTZeGlxudCZ+GqhmfHXBo/JbOLy/wHBuSgc0XrMWNlayr+xxfG96QUOsSKLodSKO
	AAcvIguNppSEKUX7qdmRHFBK7xwHZXXhdEyE5blxfKoB4pKSSIvPCRuMlELYJIsh1aTyqt6jvEC
	QCZFy8tRirThPWJ80r3FT6c/dyG7qD+bq+ZZfGNVDTMR4HgmUhX+ho5pxLph4k0UXHHTWhP+38N
	w6YLi2Bdrnv2Uu38Xg7W6w3x8bOWvydHuIFzNre0uRwizaKOxmAVqBAOn9AJLZjCPrvN6cH4s90
	jBkjFWwDbmsODCre1JIiIOKDL3ihiwDX8Swpm9mNTHkdZxTBHo9nfUsF+Yn7oCPKNGtewAaYQ0K
	nNtdtPh/g9hEljvtgHiG55LSkvjzLD6wEk6Kb5cao1jVb2lds/p99VJHsV66IsEvR5pN8Y01eGk
	645JjpPxmoPkNnfZhukHrMMd/M4r6JoBkMV/rjIyEzTbWngGHFGdq2BS8iOnT6bJP3Y4hCzU2zY
	kQzh31Csygo4Uvie+a20iCDxPEYk5/tRdNrOaONfFjaDTKQ/rZof194/dQ1VEKJF+9GpgCBDtsS
	iTtIl1y9uOMyP65+j5dJzaswc9JKUFvWJIYGLVYTFH3N6FahvUDfGpc7EUT8qkWMXhcsbx9Ejri
	ntTDf8G/PWGfTemkd4uJqcegJ2yyCQFw0c4MPBBZ1Vc/rWdTnAgc=
X-Received: by 2002:a05:701a:cc41:10b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b618c94132mr35647c88.4.1796950754922;
        Thu, 10 Dec 2026 16:59:14 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:14 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 5/6] HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
Date: Thu, 10 Dec 2026 16:59:07 -0800
Message-ID: <20261211005908.1162868-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

The RGB LED is registered with brightness_set and the callback sleeps.
It takes cfg_mutex, allocates with GFP_KERNEL and waits up to 5 ms for
the MCU reply. include/linux/leds.h documents
brightness_set as "Must not sleep", and led_set_brightness_nopm() calls
that op directly in the caller's context.

The core reaches the op from a context that must not sleep once the LED
blinks. The driver has no blink_set, so led_blink_set() falls back to
software blinking, and led_timer_function() then calls the op from
timer softirq on every tick. That path sleeps in atomic context today.

Register the callback as brightness_set_blocking so the core defers the
call to led_cdev->set_brightness_work on led_cdev->wq, which runs in
process context. A brightness write is no longer inline, so the sysfs
store returns before the MCU reply arrives. The core updates
led_cdev->brightness itself and logs a failed write, so the callback
returns the error instead of logging it. The -ENODEV reply during a
switch to IAP and the -ENOSYS reply during module removal are expected
and are reported as success so the core stays quiet for them.

Clear rgb_registered before the transport is closed. The LED is devm
managed and unregisters after remove returns, so a queued write would hit
a closed transport.

Fixes: be6d7dbb368ba840d7f7624d90e93d0acb2a1e94 ("HID: hid-lenovo-go-s: Add RGB LED control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 80b5db72fce6..6069007a6c6a 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1256,8 +1256,8 @@ static ssize_t rgb_profile_range_show(struct device *dev,
 	return sysfs_emit(buf, "1-3\n");
 }
 
-static void hid_gos_brightness_set(struct led_classdev *led_cdev,
-				   enum led_brightness brightness)
+static int hid_gos_brightness_set_blocking(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = lcdev_to_mccdev(led_cdev);
 	struct gos_cfg_drvdata *drvdata = container_of(led_mc, struct gos_cfg_drvdata, led_mc);
@@ -1268,11 +1268,11 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 /* Pairs with smp_store_release from gos_cfg_setup */
 	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 	if (!rgb_registered)
-		return;
+		return 0;
 
 	if (brightness > led_cdev->max_brightness) {
 		dev_err(led_cdev->dev, "Invalid argument\n");
-		return;
+		return -EINVAL;
 	}
 
 	index = drvdata->rgb_profile + 2;
@@ -1285,17 +1285,13 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 
 	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
 	switch (ret) {
-	case 0:
-		led_cdev->brightness = brightness;
-		break;
 	case -ENODEV: /* during switch to IAP -ENODEV is expected */
 	case -ENOSYS: /* during rmmod -ENOSYS is expected */
 		dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
 			ret);
-		break;
+		return 0;
 	default:
-		dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n",
-			ret);
+		return ret;
 	}
 }
 
@@ -1641,7 +1637,7 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
-	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
+	drvdata->led_mc.led_cdev.brightness_set_blocking = hid_gos_brightness_set_blocking;
 	drvdata->led_mc.num_colors = 3;
 	drvdata->led_mc.subled_info = devm_kmemdup(&hdev->dev, gos_rgb_subled_info,
 						   sizeof(gos_rgb_subled_info), GFP_KERNEL);
@@ -1670,6 +1666,8 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 
 	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
 	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
+	/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
+	smp_store_release(&drvdata->rgb_registered, false);
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 	hid_set_drvdata(hdev, NULL);
-- 
2.56.1

