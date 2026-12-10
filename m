Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916369;
	b=fQt2ax+GTZ5Vta45XYdTRthdeYMv/32R4EUAalKdSawj7raMuKcAYMRg/4eXp3+vOndV
	 /Og9kWWFqMs95+DKlyorGlRiYB8pFitNRSpXo+HKGDWN9e7GHOlS3cMofEb1vCM3w8Rme
	 p1jqOecy8lQSlPdKJct3gk4MTdtlGmEr+jsIFF2BiDUwOpplLHDwdkkZ0fU15xcObfaVT
	 XDDt3a+vbgBI7MXaNbeiajqMRHfiJRaftwiITbxP4GpWe4loziT2X8kou0ICJi4q06058
	 FSvy0Dk6VcMA3gzCXLy38H3kZtfEVB4BQG8WjZQ56wfg80DY2S3S07ovSkgBGJUBEVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0iTbsPzX85akczWD0KuoXj7dYIVDjQIopTlll9h47kg=;
	b=fqRX8J0QTTzQ8rzDUWUmMxgFBCf8DBwiXNaC+ucaqFEAi6TTgnp8V6611HfsqmEey8g5
	 imadfHrl4va2PWQvT7g4aj0Pa06EQsRafXPhB9ZyukLdycFKVc++wKbWS9DDBybsj3dkh
	 pV60nQybA5VavkHBnC+xtYcwiX9/8zK5pxrZehh1KOjH4xVS3Zhs0jBokh5lWf+utr0aQ
	 U2/ng8X3G5HPXxuEzTqKcB3ZkJ7sV4m2ICebZOSvYfyISocIMBrGWVVB56S2n8SUs5D6l
	 vkdB7k2ZYxXWEPlgZe4XabXh/V7uWMKZdLE5r9Kojh/RDlyqUJXUlzlB/0jIaxZLMSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=poorly.run;
	spf=pass smtp.mailfrom=poorly.run;
	dkim=pass header.d=poorly.run header.i=@poorly.run header.a=rsa-sha256 header.s=google header.b=WL87XusK;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F47E606A681
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F47E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=poorly.run
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poorly.run
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=poorly.run header.i=@poorly.run header.a=rsa-sha256 header.s=google header.b=WL87XusK
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f04c29b1aaso420224e0c.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=poorly.run; s=google; t=1796916367; x=1797521167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0iTbsPzX85akczWD0KuoXj7dYIVDjQIopTlll9h47kg=;
        b=WL87XusKUxFvojjsoAMd+vHuZbWsMyQmi2Ak48nx6W8sVN5x8aPVdfz4WYQlR+4Ao5
         jD4T5vZQk0dnrar3egTcDNXnVfWBI3rbxYpydpotng0IWY3FOG3v7uOKToXLhsIFSfsa
         9umYx7QerTopd45n83RN7+ebYCzWXRAvZnxIcTpEzT35rsaxwMOjNaPnN7N/afbkuaaK
         Ni3J6WAcjjn/w46PJ9RsZf5GLAC5toVFARb24i3hYrItorGkKfC4kTGLItp8qgss7cRo
         gOe+U49LBpggy/xRfc0/pQtBjhH/cars7op/LxHcOOdxpEQMgysPky2GCYOPOVr6UB2O
         8/ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916367; x=1797521167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0iTbsPzX85akczWD0KuoXj7dYIVDjQIopTlll9h47kg=;
        b=x+BYxoQndk2NFALZNBpZbDEJp2F0fEIxxjmjFPQkBzxS0eloxb0rYKlDRWUXRtmSWH
         QPLJnXLvugJTFs/ArRe3bUz7LWZgo/IBaSL022e58ZFqc1rnWBko+s3sTaGADLBIUGf5
         6GyWHYl/bqLWIJN1b7JR+KslBNLGoT5IEfjaBOYU4xIr9j1HQvU4bUzDZI0jCeb3IxR3
         VFzzd41mzOy0z+ySiTHY1Q1POtOn+MjUbUOHa7vLd9OZbwIcIKk/xnXW3RREUIjvY2Lg
         V1byn+TrDLG64hoUwtyJfi5dLomMw6t1uVpXS2sqB4FnLx2aQ5EG1osAQAKsboZXyPs4
         mh7g==
X-Forwarded-Encrypted: i=1; AL+hErHNnNP9CBxYSntLZUh6849ZUdCw8WzcUC5OoWUgikEKDDYEdCKwMOScJM64fyrLBcisvPbCKcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFp4aj5d3Ot099uDPvFRw8LLLz6yWWi9voAGyUYIfEzUN2twrB
	fO/uEqP2CiUrBoFkhfvW1V1p3AQt1qP+td6Q3cGSXELO5hm05i5a+n6trtR/5LXxv+0=
X-Gm-Gg: AZFdTZcU1C+WYFBcLsrxkcM3VjGv/Ptp1Nv5MXCyM4CCteGTiggkO96+0Hj89BsU3oY
	ISMyNLtcEE2tvguDJOozMYAZduAlwyzVZyX6RWm79dwcCLopv1UuNzRVkD2U43d/e5703Jcoc0Q
	hBT8KlaZ+I/lm4iHuXT52VTrhtlyJ87F8SD5d3fBMJdh998lJT0Zgac+FFuMNEi2bcd0JusRx25
	twpzrZYRjL75bOuSizwhV6zx2QxIW17PKHpgTxNPnNjXM292LaKOcnT/bThXzU9A36Dr7UEAgcG
	cNjo6VXaX10cAoWbAD2UZ97dBPsGtRUlrEKPJPSf7kl/eFqaFUu0CE2fjGlkCUvzC7DXQ9CXZpg
	UzsrI8BsohhCn6ax7TN2KRKwsZkNb5ffjGwt6di08OIMi9Rtse73PqiWAJK/fZnrXml/IWXsVxu
	/2Mjl4ctv3cCnTEJ3hpsbNXcftSHVErZHdiiwIffN7RCzI+P5Pkcp+ZPJD5cQ9Uk30CAMHRRYJJ
	FcIw0mIiESGs707DVMS26xItn6zmmZK/rNNJHzVQYC8HMzj5dVBfmpJpxD7HdN7n4Miea62+jjl
	hbY1HhoOLdFSRb1mMvyLA/8mv0rFhvb4ePpOdYRLME4M6a5f8JtMY64TBqISUdWrkvIVazLRKRA
	f+a8S
X-Received: by 2002:a05:6122:e44d:b0:5f0:4e7b:1d40 with SMTP id 71dfb90a1353d-5f0532cf74cmr3511466e0c.8.1796916367330;
        Thu, 10 Dec 2026 07:26:07 -0800 (PST)
Received: from localhost (15.216.85.34.bc.googleusercontent.com. [34.85.216.15])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a110020b8csm1872438241.2.2026.12.10.07.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:26:06 -0800 (PST)
From: Sean Paul <sean@poorly.run>
To: dri-devel@lists.freedesktop.org
Cc: Sean Paul <seanpaul@google.com>,
	stable@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Subject: [PATCH] drm/probe-helper: prevent output_poll_work race on poll_fini
Date: Thu, 10 Dec 2026 10:25:43 -0500
Message-ID: <20261210152606.1128442-1-sean@poorly.run>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

From: Sean Paul <seanpaul@google.com>

drm_kms_helper_poll_fini() calls drm_kms_helper_poll_disable() to
cancel output_poll_work before clearing dev->mode_config.poll_enabled.
Concurrently, drm_helper_probe_single_connector_modes() (holding
dev->mode_config.mutex), output_poll_execute(), or
drm_kms_helper_poll_reschedule() can observe poll_enabled or
poll_running still set and re-schedule output_poll_work after
cancel_delayed_work_sync() returns, leaving an active delayed work
timer embedded in struct drm_device after the device is freed.

Split out __drm_kms_helper_poll_disable() so drm_kms_helper_poll_fini()
can clear poll_enabled before cancelling output_poll_work without
triggering the uninitialized-polling warning in
drm_kms_helper_poll_disable(), while preserving suspend/resume behavior.
Acquire dev->mode_config.mutex when clearing poll_enabled in
drm_kms_helper_poll_fini() (unlocking it before disabling HPD and
cancelling output_poll_work to avoid deadlocking with
output_poll_execute()), and serialize output_poll_work scheduling and
poll state transitions under a per-device leaf spinlock
(mode_config.poll_work_lock).

Fixes: d33a54e3991d ("drm/probe_helper: sort out poll_running vs poll_enabled")
Cc: stable@vger.kernel.org
Signed-off-by: Sean Paul <seanpaul@google.com>
---
 drivers/gpu/drm/drm_mode_config.c  |  1 +
 drivers/gpu/drm/drm_probe_helper.c | 91 ++++++++++++++++++++++++------
 include/drm/drm_mode_config.h      |  8 +++
 3 files changed, 83 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c698..5d0e2309234c 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -658,6 +658,7 @@ int drmm_mode_config_init(struct drm_device *dev)
 	idr_init_base(&dev->mode_config.tile_idr, 1);
 	ida_init(&dev->mode_config.connector_ida);
 	spin_lock_init(&dev->mode_config.connector_list_lock);
+	spin_lock_init(&dev->mode_config.poll_work_lock);
 
 	init_llist_head(&dev->mode_config.connector_free_list);
 	INIT_WORK(&dev->mode_config.connector_free_work, drm_connector_free_work_fn);
diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_probe_helper.c
index 856b40fdaac4..d063fdc100c3 100644
--- a/drivers/gpu/drm/drm_probe_helper.c
+++ b/drivers/gpu/drm/drm_probe_helper.c
@@ -31,6 +31,7 @@
 
 #include <linux/export.h>
 #include <linux/moduleparam.h>
+#include <linux/spinlock.h>
 
 #include <drm/drm_bridge.h>
 #include <drm/drm_client_event.h>
@@ -268,6 +269,8 @@ static void reschedule_output_poll_work(struct drm_device *dev)
 {
 	unsigned long delay = DRM_OUTPUT_POLL_PERIOD;
 
+	lockdep_assert_held(&dev->mode_config.poll_work_lock);
+
 	if (dev->mode_config.delayed_event)
 		/*
 		 * FIXME:
@@ -304,15 +307,23 @@ static void reschedule_output_poll_work(struct drm_device *dev)
  */
 void drm_kms_helper_poll_enable(struct drm_device *dev)
 {
+	unsigned long flags;
+	bool poll;
+
 	if (drm_WARN_ON_ONCE(dev, !dev->mode_config.poll_enabled) ||
 	    !drm_kms_helper_poll || dev->mode_config.poll_running)
 		return;
 
-	if (drm_kms_helper_enable_hpd(dev) ||
-	    dev->mode_config.delayed_event)
-		reschedule_output_poll_work(dev);
+	poll = drm_kms_helper_enable_hpd(dev);
 
-	dev->mode_config.poll_running = true;
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	if (dev->mode_config.poll_enabled) {
+		if (poll || dev->mode_config.delayed_event)
+			reschedule_output_poll_work(dev);
+
+		dev->mode_config.poll_running = true;
+	}
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 }
 EXPORT_SYMBOL(drm_kms_helper_poll_enable);
 
@@ -334,8 +345,12 @@ EXPORT_SYMBOL(drm_kms_helper_poll_enable);
  */
 void drm_kms_helper_poll_reschedule(struct drm_device *dev)
 {
-	if (dev->mode_config.poll_running)
+	unsigned long flags;
+
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	if (dev->mode_config.poll_enabled && dev->mode_config.poll_running)
 		reschedule_output_poll_work(dev);
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 }
 EXPORT_SYMBOL(drm_kms_helper_poll_reschedule);
 
@@ -626,6 +641,8 @@ int drm_helper_probe_single_connector_modes(struct drm_connector *connector,
 	 * check here, and if anything changed start the hotplug code.
 	 */
 	if (old_status != connector->status) {
+		unsigned long flags;
+
 		drm_dbg_kms(dev, "[CONNECTOR:%d:%s] status updated from %s to %s\n",
 			    connector->base.id, connector->name,
 			    drm_get_connector_status_name(old_status),
@@ -638,10 +655,12 @@ int drm_helper_probe_single_connector_modes(struct drm_connector *connector,
 		 * disable itself again.
 		 */
 		dev->mode_config.delayed_event = true;
+		spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
 		if (dev->mode_config.poll_enabled)
 			mod_delayed_work(system_percpu_wq,
 					 &dev->mode_config.output_poll_work,
 					 0);
+		spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 	}
 
 	/*
@@ -781,8 +800,13 @@ static void output_poll_execute(struct work_struct *work)
 
 	if (!drm_kms_helper_poll) {
 		if (dev->mode_config.poll_running) {
+			unsigned long flags;
+
 			drm_kms_helper_disable_hpd(dev);
+
+			spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
 			dev->mode_config.poll_running = false;
+			spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 		}
 
 		scoped_guard(mutex, &dev->mode_config.mutex) {
@@ -797,8 +821,8 @@ static void output_poll_execute(struct work_struct *work)
 	}
 
 	if (!mutex_trylock(&dev->mode_config.mutex)) {
-		schedule_delayed_work(delayed_work, DRM_OUTPUT_POLL_PERIOD);
-		return;
+		repoll = true;
+		goto out;
 	}
 
 	drm_connector_list_iter_begin(dev, &conn_iter);
@@ -869,11 +893,19 @@ static void output_poll_execute(struct work_struct *work)
 
 	mutex_unlock(&dev->mode_config.mutex);
 
+out:
 	if (changed)
 		drm_client_dev_hotplug(dev);
 
-	if (repoll)
-		schedule_delayed_work(delayed_work, DRM_OUTPUT_POLL_PERIOD);
+	if (repoll) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+		if (dev->mode_config.poll_enabled)
+			schedule_delayed_work(delayed_work,
+					      DRM_OUTPUT_POLL_PERIOD);
+		spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
+	}
 }
 
 /**
@@ -896,6 +928,20 @@ bool drm_kms_helper_is_poll_worker(void)
 }
 EXPORT_SYMBOL(drm_kms_helper_is_poll_worker);
 
+static void __drm_kms_helper_poll_disable(struct drm_device *dev)
+{
+	unsigned long flags;
+
+	if (dev->mode_config.poll_running)
+		drm_kms_helper_disable_hpd(dev);
+
+	cancel_delayed_work_sync(&dev->mode_config.output_poll_work);
+
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	dev->mode_config.poll_running = false;
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
+}
+
 /**
  * drm_kms_helper_poll_disable - disable output polling
  * @dev: drm_device
@@ -918,12 +964,7 @@ void drm_kms_helper_poll_disable(struct drm_device *dev)
 	if (drm_WARN_ON(dev, !dev->mode_config.poll_enabled))
 		return;
 
-	if (dev->mode_config.poll_running)
-		drm_kms_helper_disable_hpd(dev);
-
-	cancel_delayed_work_sync(&dev->mode_config.output_poll_work);
-
-	dev->mode_config.poll_running = false;
+	__drm_kms_helper_poll_disable(dev);
 }
 EXPORT_SYMBOL(drm_kms_helper_poll_disable);
 
@@ -948,8 +989,13 @@ EXPORT_SYMBOL(drm_kms_helper_poll_disable);
  */
 void drm_kms_helper_poll_init(struct drm_device *dev)
 {
+	unsigned long flags;
+
 	INIT_DELAYED_WORK(&dev->mode_config.output_poll_work, output_poll_execute);
+
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
 	dev->mode_config.poll_enabled = true;
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 
 	drm_kms_helper_poll_enable(dev);
 }
@@ -961,12 +1007,23 @@ EXPORT_SYMBOL(drm_kms_helper_poll_init);
  */
 void drm_kms_helper_poll_fini(struct drm_device *dev)
 {
+	unsigned long flags;
+	bool poll_enabled;
+
 	if (!dev->mode_config.poll_enabled)
 		return;
 
-	drm_kms_helper_poll_disable(dev);
-
+	mutex_lock(&dev->mode_config.mutex);
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	poll_enabled = dev->mode_config.poll_enabled;
 	dev->mode_config.poll_enabled = false;
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
+	mutex_unlock(&dev->mode_config.mutex);
+
+	if (!poll_enabled)
+		return;
+
+	__drm_kms_helper_poll_disable(dev);
 }
 EXPORT_SYMBOL(drm_kms_helper_poll_fini);
 
diff --git a/include/drm/drm_mode_config.h b/include/drm/drm_mode_config.h
index 545a5b684acc..75906e0467f0 100644
--- a/include/drm/drm_mode_config.h
+++ b/include/drm/drm_mode_config.h
@@ -562,6 +562,14 @@ struct drm_mode_config {
 	bool delayed_event;
 	struct delayed_work output_poll_work;
 
+	/**
+	 * @poll_work_lock:
+	 *
+	 * Spinlock protecting @output_poll_work scheduling and @poll_enabled /
+	 * @poll_running state transitions.
+	 */
+	spinlock_t poll_work_lock;
+
 	/**
 	 * @blob_lock:
 	 *
-- 
Sean Paul, Software Engineer, Google / Chromium OS

