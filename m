Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436443;
	b=NPJdeoWGarFneVw4A5CzOOnBYp7V3m9Uj6rpvpGgtBAfAJlfoJw/SSnzGJJcrTWqxbMc
	 hdziCNR4vIwq4z0/mcXpbnoOfl0iUZggGLZt9vODdsyQgic6dPPnnVh9OzL75zaQpF31o
	 +kMxDmP+CXtRYRTK1FGeGBOuooVm22BQX7i67DQB//np8CycxvmJ7TkRw3akR12it3yOg
	 Y+E19APSM8zf0zfLw+1zT+Q24P9cPahO2pNHK5ox8BWbX26toeCk11TUNygGPHECSUPfo
	 AbP4a70mmdmi0vSxib9EWWo3Y5RQD8jxbcdx3H4zkPYvfeRQqWQQoJv+5TmudCe86AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cb6rV3h8e7BDogxCep4d0f5e+rL7fG1HUCWPQcqFwU4=;
	b=JvmnnDbbAplgIf4CG9GuyBwE2HMX/a2+LV6kgz8lkqM6RoTuBEO9jAoJx7kAUHpZzPeQ
	 fSDrEGiHk5J2ZD6tSA8BqZUMXEgYr7hTqgueJ8O1dGQIvdxd80pYdQXJrRnEBciaMqacY
	 VBkwravKSu5FvggmTFDlQcGsOAU6ZGx6ejjSAVEfDWpNsbwqwjLhmDbhYn43nO2K6NPpA
	 v3JHjk1bgObvilDmiAsxyTcxG5Kuy7JtSLg7iBxf2AW9RhASEwbdX4chA7+X3a1XKJ6Pf
	 LpiwHW0YqmF8Jo4pfyQcnlNuQvCWn0+fChzEwypImVGRPjneqiL7kRfx2/QDTg/8BNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6iM1GrN;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2A5606A332
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2A5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6iM1GrN
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so993780b3a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436442; x=1798041242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cb6rV3h8e7BDogxCep4d0f5e+rL7fG1HUCWPQcqFwU4=;
        b=i6iM1GrNumIh4eZ1s+ZDf5/LIlYDDW7Ps3ngohaYzLM3zWbLnI8q9NfH6JocwkNzti
         /OQjNrjSHyiIjdLCCktfEskIOANKYlL3DIx8emeZtdd27pdTF+7m04HcV64r2En4ksb+
         GUjTye0mI4WMFcpXftuzGh1uVdSrqaOh5JyO5cA0yYoUvKI/7kblqtJDZpX6PhkR7i0B
         inBV2I04aAWN/iIN34tmRRfzS2+CtGg/uezrDgNAl0GGJbvFmREJDuKd9YWWIT9QFGV6
         R32EF2gV9YsF/8AusOLDVZumMvbvkSFLoeAJhWpJMy4aGe5a/lIbJgLYwC8T2n7fuppS
         pxtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436442; x=1798041242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cb6rV3h8e7BDogxCep4d0f5e+rL7fG1HUCWPQcqFwU4=;
        b=dOSx5qtIdc7W2t0/nwF238enlbcBC6SNzKD5k3MkGm5wKryMkeb+3cCrQuGh/8bcjs
         +TzvJvCowyGPXcVLQtpu9Xhz8/zdczEenzguPhhdFNSNG2LdU9UL6HZsrYmMZ2d0XnxB
         KA+bNrzp7H97nGVkfw/qelHo9Ccsath5ylWKksAe4WXAYtG89g1rc820A2jxg1et7Rl+
         QTGpgjiFRmgaeQlkPGipcZBa6I19ZrAHJss/5o7HdfWWc2GaMB75sV/J2zU1d+zreRrY
         biw8ZYMn67y1zdst8+zbjITIMpa3ybnYuWtvDB07m6boaUjLSTVhmn+YTl+XNo1/4n1n
         uwtg==
X-Forwarded-Encrypted: i=1; AL+hErHA5O8ZamusXLU8c1Kc99i/sIwIP2MMWm9lzRViS7yXmAuQwZxClR0JuWUt5uFmAX6hSpqqtgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uENpteP9sdD+mOMrwKr+Bqee9WIiuG1HKsLmcUnY1opOlYzqqjQ
	EA3TtatQGNzbwLIhURJTJDJfU7ge49JNENIEK5LDDVAZPHTB97GmY/bU
X-Gm-Gg: AZFdTZeXzQs3tkP4GX5M9PrYCicmfaKr3Mh/Pt3ol6AXWLXDCMGwHFAK/YAx/+Twdhg
	yQbY1YfpXMvtw8c9Wwqjjbz2U1aeW5K1BdFmL0N41KE/h3fXbpqZTN+Zzh/T8fd6GvNOFcodX8+
	Ie3tMqNJYh7d9PYeNjA2vTdNuhU/Ly94Bokb1Fepn8nCHGVo6xGMjcA2U/Z+hiNA+giEbtagKEe
	2alHzv8s13eZFrLF/9u+5fM2H0mGO/1Xf2dO/ysDpeELAg41PU3sryCmMWtqgVkyNUN0Ku8cQVM
	dLWmbARX24SpTddPeVriBgr2TDmaL3clDEfrZO6IzRY1hvFkE01FzjiUA95f0e1mzz0EGq1jAoE
	PYE6IwZgLsI+qpSMVo3Z52WOQZ4oaIt/qj4KIVovu3LCtQbK6UYE9nF3ubnZT+xewa4IEiGguhX
	BaHiHeiPnmJ0M4VAPkSv+mJwjRUi9/oAn1+qSLCGZDtA0UgBcBvG1vMoCu5kmXu1hB3xdkutLZN
	9ziDITZCqH8ShWR77AIO7oymsiu2OzClM7ezC8WOkGWeLjjPBk+7qZl6X+oQXZegc7YgdowdvX7
	b7SxoGpyNoFyJkb+phpYTPQMp4cdemxH6m+ssRV0jh2CocPGhmDlti3qJO2EHIp9MBsGQfWstBA
	=
X-Received: by 2002:a17:90b:390c:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b94c8e5f07mr2151944a91.20.1797436441918;
        Wed, 16 Dec 2026 07:54:01 -0800 (PST)
Received: from surface-pro-9.tail7acbcf.ts.net ([2001:e60:8568:9b67:2548:14fc:875e:a2c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm3258735a12.0.2026.12.16.07.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:01 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: hid-sensor-trigger: Power active sensors back up after resume
Date: Thu, 17 Dec 2026 00:53:55 +0900
Message-ID: <20261216155355.10149-1-26rote@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When the last user of a sensor goes away, runtime PM keeps the sensor on
for the 3 s autosuspend delay. If the system suspends within that time,
hid_sensor_suspend() powers the sensor off, but its runtime PM status
stays active. On resume hid_sensor_set_power_work() does not power it
up, because user_requested_state is 0. The next user finds the device
already active, so the runtime resume callback is not called and the
sensor stays off: raw reads time out and return 0, and an enabled buffer
gets no samples. This lasts until the sensor is left alone for long
enough to autosuspend.

A desktop that releases the accelerometer when it turns the display off
for suspend, and claims it again after resume, loses automatic screen
rotation this way. A program that polls a raw value every two seconds is
affected too: it reads 0 after resume for as long as it keeps polling.

Decide by the runtime PM status instead, and hold a reference so that
the sensor cannot autosuspend while it is being powered up. If it has no
user after resume, autosuspend powers it off again. Sensors that were
never used are still not touched, as their status is suspended.

user_requested_state has no other use, remove it.

Fixes: ad7532cefd11 ("iio: hid-sensor-trigger: Don't touch sensors unless user space requests")
Cc: stable@vger.kernel.org
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Tested on a Surface Pro 9 with next-20261215. Raw reads of the
accelerometer work right after resume when its last user left just before
the suspend, when it was polled across the suspend, and when it was in
use. Without a user after resume it is powered off again, and sensors
that were never used get no power-on request.

Commit 6f92253024d9 ("iio: hid-sensor-trigger: Fix sometimes not powering
up the sensor after resume") fixed the same symptom for a sensor that was
in use, but counted as unused. Here the count is right: there is no user
at the time of the resume, only an active device.

An open report about the accelerometer of the Surface Go and the Surface
Pro 6 and 8 looks like this bug [1]: no automatic rotation after resume,
but on the Surface Go it keeps working if monitor-sensor is left running,
that is, if the sensor always has a user. I have not confirmed it on the
reporter's machine.

[1] https://github.com/linux-surface/linux-surface/issues/1681

Claude Code helped find the problem and write the patch
and the changelog.

 .../iio/common/hid-sensors/hid-sensor-trigger.c    | 14 ++++++++------
 include/linux/hid-sensor-hub.h                     |  1 -
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
index 4709f74381a7..bfd61c8c53b3 100644
--- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
@@ -187,18 +187,14 @@ int hid_sensor_power_state(struct hid_sensor_common *st, bool state)
 	if (atomic_add_unless(&st->runtime_pm_enable, 1, 1))
 		pm_runtime_enable(&st->pdev->dev);
 
-	if (state) {
-		atomic_inc(&st->user_requested_state);
+	if (state)
 		return pm_runtime_resume_and_get(&st->pdev->dev);
-	}
 
-	atomic_dec(&st->user_requested_state);
 	pm_runtime_use_autosuspend(&st->pdev->dev);
 	pm_runtime_put_autosuspend(&st->pdev->dev);
 
 	return 0;
 #else
-	atomic_set(&st->user_requested_state, state);
 	return _hid_sensor_power_state(st, state);
 #endif
 }
@@ -225,8 +221,14 @@ static void hid_sensor_set_power_work(struct work_struct *work)
 	if (attrb->latency_ms > 0)
 		hid_sensor_set_report_latency(attrb, attrb->latency_ms);
 
-	if (atomic_read(&attrb->user_requested_state))
+	/*
+	 * System suspend powers the sensor off without changing its runtime PM
+	 * status, so a sensor without users can still be active here.
+	 */
+	if (pm_runtime_get_if_active(&attrb->pdev->dev) > 0) {
 		_hid_sensor_power_state(attrb, true);
+		pm_runtime_put_autosuspend(&attrb->pdev->dev);
+	}
 }
 
 static int buffer_postenable(struct iio_dev *indio_dev)
diff --git a/include/linux/hid-sensor-hub.h b/include/linux/hid-sensor-hub.h
index aa4ff9a95d86..0506e20a9e30 100644
--- a/include/linux/hid-sensor-hub.h
+++ b/include/linux/hid-sensor-hub.h
@@ -272,7 +272,6 @@ struct hid_sensor_common {
 	struct platform_device *pdev;
 	unsigned usage_id;
 	atomic_t data_ready;
-	atomic_t user_requested_state;
 	atomic_t runtime_pm_enable;
 	int poll_interval;
 	int raw_hystersis;
-- 
2.56.1

