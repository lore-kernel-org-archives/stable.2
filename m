Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571740;
	b=LZl27YfFYXVu0SBkLz0Q4XUdI3R6VvB6C6wttpecNOgnFgyuwI6v99klrh6AYDT9ULh6
	 YQCG+uZEtW+OblSflO701KcUQgMIIn3zaNDkaRNHXyCwZT2oDPJeArm6TfMyj3n1xSJ0e
	 fp8N+SSRKVIWizxcDyQDGPa+F4PNH1S3K2ZMfec6ST7yZcybjxIkPtYAPTHKEJW4rEuo/
	 kw/sc81aEZc2P5TmkRsvMiQSj5dr2mR/x9/hPkMWZ/YkzPbIMo34VTezedUIbP6otRXr4
	 Ju43DHkQj8Dz/LLA4ocCA1xxC3sEQ0NzF/GsTc6GAgTmX8C2/V1VmRlZzA74CEHeQWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M7Oqyszx5bGGzDFYmNhuaU9XstEiQNiW0oeOkXRV/DU=;
	b=fEg+RMcEMBLKk6xkDcNypJjpGvRzX+07EomRsv3o/kqAzKC0tgjgFP6Edu63DO0b9plM
	 mv6s7sBTah53xUycHRNLCDEvsKBK4iyLZUx29Nq7UHftxk4mHcqAQJnwmgFvJeLL3dmGG
	 W8tob8Ogd1F5dGCjLUOGMenuA8UrowwF50uVIp50FziepawssVIeE3UV9dKJcxtGNsA+1
	 SbtlmsgQEy+oEpJZRxNAGJcE8dZ+kCVvWLMaTvGHrzjS6BpnvaDAOArjeV1ACk9Rr6z5g
	 VrDX85Ujs2IE3yFUc97k5QWvamz5QG1qNhyKhrLxSLLiNC4L5f4ob5QaEnK64h+E4lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqwUy0b5;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80981606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80981606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqwUy0b5
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b7839816d1so2110638c88.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571739; x=1798176539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M7Oqyszx5bGGzDFYmNhuaU9XstEiQNiW0oeOkXRV/DU=;
        b=ZqwUy0b5FaACGqn5AHiSmKf1XMgkCGsGcPmhlh+C9xIVFF+t59K1T4Ez2cQcCUjbg3
         uHRlVs/aHWMwmkIegMwG0PBgF6163vv1SaCsTEClbA8jb0JV5RVlCo6M3OlC2VKhyYNj
         UZTqAGMDDVXJlDR88R63jbE1uHRUf3EbxzuTZghtQBuvmiJXxJ4qM3Zjirji+CL9I++B
         jItgWCJXkCmy6Zqsv+MeOFHuY4EyMkgos4V+vnzPOQs6B3fzO///sWdDfueUJpYv4wQS
         GIeSSOs7GDo2iMptztvm9vn7c8Fr3TQNsQZZJm9JyHqdd7SPS4hB5Z8EHVg3amaGogqC
         aLaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571739; x=1798176539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7Oqyszx5bGGzDFYmNhuaU9XstEiQNiW0oeOkXRV/DU=;
        b=sAJp1/hu4E1NbF820wTtv794uws69G4qaZN+A2W2RzGcMNI2qaQT3uUlsEemF4bsaU
         M2nu2ka9UU3lrKzi9MhEyuQmx4OAmh9jP0H5B2uq8V5avEYQOkXU7i4jtrkhL5RtMxtG
         3Opf3kqFovjOfeny3DQoxxS2sS/gf+34REd+MH/GsaUgnkE5VvR930IU+f3N7H48kRzl
         uDPo/c4hQ3KrSA0EFP/e4V070lUfYfmEpx963XWBNWKP5d36KYRjDR8KD82tkXPQ//XH
         3eNdkFspF9kRw/KeEYf3/929T4g+m44j3E+umo6+dPdV4ZZDoNZDMhikKQktz3DzZsjL
         /Wkw==
X-Forwarded-Encrypted: i=1; AL+hErGHRVjnQYUNtvWpZrUCA3Zm9ZVxEzUxXkgo08HSKkblV3a1lfz2urEgZ0tKPCGBz3lC0tbB+Rc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJf9ffx4skz2AJBeVYDEoipfXGZhho47lghBFCYsBn732pdMqz
	jBOqVdc3ucRpm+s24/Z470nE0Hsm2pcyK05yTdKqO06XQfEXukYHOqPL
X-Gm-Gg: AZFdTZdJQW2zEWtXTY7s1BZoR/5FcMIT0HJEetWJxmSjDm1Sy90sLOEapzCPlHvVxVu
	mNovZa/6OvXSNqPuYYDDeFGvA1/BUQCh9fLpUwLUBH6HgRQIE2OlKUBMmq/ZviU0NzVOvMglS+E
	6oBA5oy2vxIsv9SzZlZzeGeqyRi0FAvRBgHlO1VjaNz9Wmz0NxrNMnCNmmrHq3Wyi6CeSxR4ECJ
	kf60uxFYZwH0tZbIH6uw/hwbSNDYRjB5rOSaSRhbRoFr6OWF9JwWOioSMExbZjGZ9jYJ5tG5fDM
	Y2jmtETzLA5GsRF6eYwG20IJ2/xwBWdby3WPANTB6lxJ1V9JMFBwV/n9BWCIxzGWCyuH/eN8Klg
	a3eqmDGSdK2xLMCSZJEoV1yzXSKhTzJD9E4HM6MgfYsb/NPqKIKPuypN2X2IV+3UTX/1j6kGIaU
	YslZQoECrnByrxO4o3GeJATEknlGJB4xA6MHshQ+FnYYB50DoIMpSOvGj/Qvaw+pzMdb+ms+nxx
	4JLSlB8Od1fEkv1NCMPklqu80Oe049cr7QtkLLfLJzWiUDAoWL6plyJy8EN2QlZjuCVgTF2GF+o
	SmOadeVxN8EvZQdBLm/nVSpCDaUADKLyHD6KK3aIFxByZ2tbUNYEtKIQPHbk41iS/InMKs1Dh7S
	knf2MyJ0wiv9KyLa0uXw2iQlFR/V3jtY7LqCcj2qjO/bgOaN+S7g=
X-Received: by 2002:a05:701a:8145:20b0:166:b307:5855 with SMTP id a92af1059eb24-1bbffe3335emr4299518c88.0.1797571739000;
        Thu, 17 Dec 2026 21:28:59 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:58 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v5 4/9] HID: hid-msi: Track queued RGB state with a dirty flag and sequence counter
Date: Thu, 17 Dec 2026 21:28:45 -0800
Message-ID: <20261218052854.3224704-4-derekjohn.clark@gmail.com>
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

An RGB update that lands while a write is in flight, or while the work
item is cancelled, is lost: the store has committed the new value but
no pass ever sends it to the MCU.

Track pending state with a dirty flag and a sequence counter. Stores
bump the counter and set the flag under frame_lock; a write pass
samples the counter before composing and clears the flag only if it is
unchanged when its frames are out, so an update landing mid-loop
replays. The worker re-arms while the flag is set, setup skips the RGB
read-back while pending, resume replays, and frame 0 keeps its bytes
but skips stale assignments. The brightness store ignores writes while
the LED class is unregistering so a rollback cannot wedge commit_store
on -EAGAIN. The resume replay needs an early return, so the
registration condition and its pairing comments are re-bracketed
around it, with no behavior change.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 125 ++++++++++++++++++++++++++++++++----------
 1 file changed, 97 insertions(+), 28 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index f3285a6a3974..c2f3f7242489 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -372,6 +372,8 @@ struct claw_drvdata {
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
+	u32 rgb_seq; /* Bumped on every queued update, guards rgb_dirty */
+	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -454,6 +456,10 @@ static int claw_profile_event(struct claw_drvdata *drvdata, struct claw_command_
 			if (f_idx != 0)
 				break;
 
+			/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+			if (smp_load_acquire(&drvdata->rgb_dirty))
+				break;
+
 			drvdata->rgb_speed = frame->speed;
 			drvdata->rgb_brightness = frame->brightness;
 			drvdata->rgb_color.red = frame->zone_data.zone[0].red;
@@ -1261,7 +1267,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 }
 
 /* Send RGB configuration to device */
-static int claw_write_rgb_state(struct claw_drvdata *drvdata)
+static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
 			drvdata->rgb_frame_count, 0x09, 0, 0 };
@@ -1291,13 +1297,22 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		/* Serialize the rgb_report and write it to MCU */
 		ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
-		if (ret)
+		if (ret) {
+			/* Pairs with smp_load_acquire from cfg_resume_fn */
+			smp_store_release(&drvdata->rgb_dirty, true);
 			return ret;
+		}
 
 		/* Increment the write addr by the offset for the next frame */
 		write_addr += CLAW_RGB_FRAME_OFFSET;
 	}
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		if (drvdata->rgb_seq == seq)
+			/* Pairs with smp_load_acquire from cfg_resume_fn */
+			smp_store_release(&drvdata->rgb_dirty, false);
+	}
+
 	/* MCU will not send ACK until the USB transaction completes. ACK is sent
 	 * immediately after and will hit the stale state machine, before the next
 	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
@@ -1318,7 +1333,7 @@ static void claw_frame_fill_solid(struct rgb_frame *frame, struct rgb_zone zone)
 }
 
 /* Apply solid effect (1 frame, no color) */
-static int claw_apply_disabled(struct claw_drvdata *drvdata)
+static int claw_apply_disabled(struct claw_drvdata *drvdata, u32 seq)
 {
 	struct rgb_zone off = { 0x00, 0x00, 0x00};
 
@@ -1327,11 +1342,11 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply solid effect (1 frame, all zones same color) */
-static int claw_apply_monocolor(struct claw_drvdata *drvdata)
+static int claw_apply_monocolor(struct claw_drvdata *drvdata, u32 seq)
 {
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		struct rgb_zone zone = drvdata->rgb_color;
@@ -1340,11 +1355,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], zone);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply breathe effect (2 frames: color -> off) */
-static int claw_apply_breathe(struct claw_drvdata *drvdata)
+static int claw_apply_breathe(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone off = { 0, 0, 0 };
 
@@ -1356,11 +1371,11 @@ static int claw_apply_breathe(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[1], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply chroma effect (6 frames: rainbow cycle, all zones sync) */
-static int claw_apply_chroma(struct claw_drvdata *drvdata)
+static int claw_apply_chroma(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red     */
@@ -1380,11 +1395,11 @@ static int claw_apply_chroma(struct claw_drvdata *drvdata)
 			claw_frame_fill_solid(&drvdata->rgb_frames[f], colors[f]);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply rainbow effect (4 frames: rotating colors around joysticks) */
-static int claw_apply_rainbow(struct claw_drvdata *drvdata)
+static int claw_apply_rainbow(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red   */
@@ -1407,7 +1422,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /*
@@ -1416,7 +1431,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
  * Left joystick: ice blue -> dark -> fire red -> dark (counter-clockwise)
  * ABXY: fire red -> dark -> ice blue -> dark
  */
-static int claw_apply_frostfire(struct claw_drvdata *drvdata)
+static int claw_apply_frostfire(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* fire red */
@@ -1439,7 +1454,7 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* multi_intensity_store() writes subled_info under led_access */
@@ -1463,6 +1478,10 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
 	enum claw_rgb_effect_index effect;
 	bool enabled;
+	u32 seq;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		seq = drvdata->rgb_seq;
 
 	claw_rgb_snapshot_color(drvdata);
 
@@ -1472,19 +1491,19 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	if (!enabled)
-		return claw_apply_disabled(drvdata);
+		return claw_apply_disabled(drvdata, seq);
 
 	switch (effect) {
 	case CLAW_RGB_EFFECT_MONOCOLOR:
-		return claw_apply_monocolor(drvdata);
+		return claw_apply_monocolor(drvdata, seq);
 	case CLAW_RGB_EFFECT_BREATHE:
-		return claw_apply_breathe(drvdata);
+		return claw_apply_breathe(drvdata, seq);
 	case CLAW_RGB_EFFECT_CHROMA:
-		return claw_apply_chroma(drvdata);
+		return claw_apply_chroma(drvdata, seq);
 	case CLAW_RGB_EFFECT_RAINBOW:
-		return claw_apply_rainbow(drvdata);
+		return claw_apply_rainbow(drvdata, seq);
 	case CLAW_RGB_EFFECT_FROSTFIRE:
-		return claw_apply_frostfire(drvdata);
+		return claw_apply_frostfire(drvdata, seq);
 	default:
 		dev_err(&drvdata->hdev->dev, "No supported rgb_effect selected\n");
 		return -EINVAL;
@@ -1509,6 +1528,20 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	ret = claw_apply_rgb_state(drvdata);
 	if (ret)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				   msecs_to_jiffies(50));
+}
+
+static void claw_rgb_schedule_locked(struct claw_drvdata *drvdata)
+{
+	lockdep_assert_held(&drvdata->frame_lock);
+
+	drvdata->rgb_seq++;
+	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
+	smp_store_release(&drvdata->rgb_dirty, true);
 }
 
 static ssize_t effect_store(struct device *dev,
@@ -1530,8 +1563,10 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_effect = ret;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1598,8 +1633,10 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_enabled = val;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1659,8 +1696,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_speed = speed;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1701,10 +1740,15 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
+	if (led_cdev->flags & LED_UNREGISTERING)
+		return;
+
 	/* LED core blink teardown hands over an unclamped value */
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_brightness = min_t(unsigned int, brightness,
 						led_cdev->max_brightness);
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
@@ -1756,6 +1800,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool dirty;
 	int ret;
 
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
@@ -1768,6 +1813,13 @@ static void cfg_setup_fn(struct work_struct *work)
 	gamepad_ready = true;
 
 prep_rgb:
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	dirty = smp_load_acquire(&drvdata->rgb_dirty);
+	if (dirty) {
+		rgb_ready = true;
+		goto try_gamepad;
+	}
+
 	ret = claw_read_rgb_config(drvdata->hdev);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1832,19 +1884,36 @@ static void cfg_setup_fn(struct work_struct *work)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	if (rgb_registered && smp_load_acquire(&drvdata->rgb_dirty))
+		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				   msecs_to_jiffies(50));
 }
 
 static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
+	bool gp_registered, rgb_registered, rgb_dirty;
 
 	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	    !smp_load_acquire(&drvdata->rgb_registered))
+	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+	gp_registered = smp_load_acquire(&drvdata->gp_registered);
+	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+
+	if (!gp_registered || !rgb_registered) {
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+		return;
+	}
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
+
+	if (rgb_dirty)
+		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				   msecs_to_jiffies(50));
 }
 
 static void claw_features_supported(struct claw_drvdata *drvdata)
-- 
2.56.1

