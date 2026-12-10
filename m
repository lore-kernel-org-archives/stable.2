Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925068;
	b=MfrJP6oIzyWCQj3k9JADBCRkGsSCD3FSYWi6xQEspvJ0EgHMJR8NEF19vB2zTjMgKJB/
	 BbD4tXFUP2bvAo+KrvS6+/kA693L3dXS7VtWJy+yfpv+FosS2t844omaOJucf9RHvsX/T
	 RDr7mFnfoRsGBkAqFuVsxKDfV/p8YTmaIFx5AdO1qNt2kqex0YLrMg5aUhbBNRie7eS01
	 bINWXZpSdS85LQ3JlF+XsxMRouzUdzR91ioRLxot6JlRZI74OS4uNyXGU6BGYPFtMcNBK
	 xcnJm7UOPUQrHWKE7jKaeCFobRt7QBgQEZ6z/9N+nqaStepFQj89q+KTaIVtc7wC0mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5fOHGOcdrBG9UeATWyBeov6o8Cb0uXGIap4DX0ycKB8=;
	b=TqH3N2vgySNq9ynyhkU08Ev31HDL1hThrfPG078KM2zOnUGAFkrb8wkdWSqJZS5CjIeW
	 tMoaIMP7prQa/8Z5F7RDrZAZ9uqcwshHxjc6nhRMAKpCSKzCKaTGwcP5lsPFHc/ZZcSvM
	 D3llKct9Cbsz2VMPVOeY6lf6Bd8CBEUs+doNC7dyo81W0fHEZNhOBnoPtQr9A1Y2QqbaX
	 OXAWjkguLs07B3NWK6EhZl/p+yoLclbed5JB17lKaNiKDZVcw4DPMMuLL/ePrkZfvuu0H
	 XoSkg8EZlVjPwuBmQmsEdIIyw5l7oLJLUuyjvVufpZVUhxTQhimOcsewaXW+JvPEgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=poorly.run;
	spf=pass smtp.mailfrom=poorly.run;
	dkim=pass header.d=poorly.run header.i=@poorly.run header.a=rsa-sha256 header.s=google header.b=RnfgsG2b;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41545606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41545606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=poorly.run
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poorly.run
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=poorly.run header.i=@poorly.run header.a=rsa-sha256 header.s=google header.b=RnfgsG2b
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f038c6f3beso22034e0c.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=poorly.run; s=google; t=1796925067; x=1797529867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fOHGOcdrBG9UeATWyBeov6o8Cb0uXGIap4DX0ycKB8=;
        b=RnfgsG2bjRllc9WTZ9zmthQFtaf9ZLU1hQd8vfZzt5scapLqh5uVidbbBPMR7yYcPL
         j43g5s3+o7cLPsOqFC0yoh9nwYTYoqIgUR3QfpN42wUamiwpiE34036WYq5lVT66S/TK
         tjzMblweJ36Ky+dQNy1M7cHtCUJ1wQC3Sizkjh3tUfdHWoFZw611WSaaQwdRrpBHLTVK
         6cpn3P7XaYzgfIvhjy564OwWHNkzLA2a1B7ujYQt505dosvyDWp0jsqV37Qnt00Tq7OQ
         KkwDtSxTZ6T33xdjmPNMfypCCEwADfPF8Gm/Z/buFc05z6kbp59MKvT+2CNxqJCMmWoo
         GL/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925067; x=1797529867;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fOHGOcdrBG9UeATWyBeov6o8Cb0uXGIap4DX0ycKB8=;
        b=g3F+XHtV+kdk923/IO5/KFimZbpcDT2OTcUQYWrNfANSd57gvAf6iKtMJ7Odw0Sm0W
         6BI5jB2EwrDdhaUSLLk4tPYRWuMYipNzU8FMNrJ1c/s0VLt1I4sSmv9/G+e7Vg91gHkm
         /IEDVQJnmdImYxjF7tqNHedPNBG7Jq8QvoOK852XELBBA+8cKbhBIXVGmOtNO7wlqUsX
         S/hJvIBN2hubW9DXTfiUJ0MGCaJN01PXo5+U/ltoFEv4C9qsfmGQ73xjeX1tW+nX46lZ
         VVxF9PekpuDnW/0r6vtL0jmt8lCtNzBc14jg/WkdHrBpEEfqbWkWVsTyD4jtXGKtsXLA
         YKbg==
X-Forwarded-Encrypted: i=1; AL+hErEacZLOjqnvba0pOzfKiOtAMN4BT6BpBSUBS06U7h4gyl/kDVpoE0cDMfrwF6+yiMFJkMIqE/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwFCpSDxHc7CFWFOJh816KNkGkvbj7cMC1+LHSr9l/PwrwIX85
	amEgSJgWm7eUTnVJMFSMA1eVZ76bJK5XDf6sBxLeHfuprtn5nIKy45DGkw5mx3/y9Ik=
X-Gm-Gg: AZFdTZdOj8TcFAbhEnZpMhUFlEdm8TdO22LSIi2tQeJobNGlfxYfA+KsJ13b8PvDMv5
	2TOZAQ5uoWLJ+Ldh7+337jYolabgkU7XkLakeQ32chg6FDwNc6mm19zDqb3KMyZ/gtZT/mZ5JY9
	vpJ2DJo5A6CpYHrs4ZBAMK6MvGtriKVwj3C6Wj59O9ei02v0j0Qp4DAPCJ8A4dRdjZREmlTyYFN
	zhIqIExPA9E0aMkVRHhYKv835KcgsCMGVBGb+My32oII7TYgve3GSZH/ItodhFbUO9vC1pLO2hO
	DnoSvU7L9Bhh4gG23jtbb+TGAjZ+Zm6PLZd3/hqSuHJm1DrWLrksCV898BBXQBbk8w9cs3uInw5
	kmesxQkGV42v4gNwTd+hyTfV63OQqzWS6VZ7U4JX25fwlNYtuSu8NKFW38H3fqWR41H/rPvmpCq
	RN4HBH8xd0EfZVMG1DRqgfPu2Y0QmI0ooJ8nRkGQGsmPAJjLigk5iAAN/H1Gysp8xBcxVSgKK2c
	FepQyIxfm+wOsiZZau3gvKyjAwmeRNNdTexgjANL2cF1d3SsBtVNccExlDI5X6lljqlJv9p6ZeF
	9F1dSwN50FOMoTg3O+rqoT6Pxxgx1cVyfKyIuhDYXqJOSDpQw4po6dcuzMk=
X-Received: by 2002:a05:6123:143:b0:5f0:452a:7a14 with SMTP id 71dfb90a1353d-5f0675e9eeamr120728e0c.9.1796925066972;
        Thu, 10 Dec 2026 09:51:06 -0800 (PST)
Received: from localhost (15.216.85.34.bc.googleusercontent.com. [34.85.216.15])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0530426fasm2266560e0c.7.2026.12.10.09.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:51:06 -0800 (PST)
From: Sean Paul <sean@poorly.run>
To: dri-devel@lists.freedesktop.org
Cc: Sean Paul <seanpaul@google.com>,
	stable@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>
Subject: [PATCH v2] drm/probe-helper: prevent output_poll_work race on teardown
Date: Thu, 10 Dec 2026 12:47:15 -0500
Message-ID: <20261210175106.1651450-1-sean@poorly.run>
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

Track initialization separately with mode_config.poll_initialized so
concurrent callers of drm_kms_helper_poll_fini() still wait on
cancel_delayed_work_sync() after the first caller clears poll_enabled,
without calling it on an uninitialized output_poll_work.

Link: https://patch.msgid.link/20261210152606.1128442-1-sean@poorly.run #v1

Changes in v2:
- Track poll_initialized separately so concurrent callers of
  drm_kms_helper_poll_fini() still synchronize on
  cancel_delayed_work_sync() (sashiko-bot)

Fixes: d33a54e3991d ("drm/probe_helper: sort out poll_running vs poll_enabled")
Cc: stable@vger.kernel.org
Signed-off-by: Sean Paul <seanpaul@google.com>
---
 drivers/gpu/drm/drm_mode_config.c  |  1 +
 drivers/gpu/drm/drm_probe_helper.c | 94 ++++++++++++++++++++++++------
 include/drm/drm_mode_config.h      | 10 ++++
 3 files changed, 87 insertions(+), 18 deletions(-)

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
index 856b40fdaac4..3648aaf33330 100644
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
 
@@ -948,8 +989,14 @@ EXPORT_SYMBOL(drm_kms_helper_poll_disable);
  */
 void drm_kms_helper_poll_init(struct drm_device *dev)
 {
+	unsigned long flags;
+
 	INIT_DELAYED_WORK(&dev->mode_config.output_poll_work, output_poll_execute);
+
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	dev->mode_config.poll_initialized = true;
 	dev->mode_config.poll_enabled = true;
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 
 	drm_kms_helper_poll_enable(dev);
 }
@@ -961,12 +1008,23 @@ EXPORT_SYMBOL(drm_kms_helper_poll_init);
  */
 void drm_kms_helper_poll_fini(struct drm_device *dev)
 {
-	if (!dev->mode_config.poll_enabled)
-		return;
+	unsigned long flags;
+	bool was_enabled;
 
-	drm_kms_helper_poll_disable(dev);
+	if (!dev->mode_config.poll_initialized)
+		return;
 
+	mutex_lock(&dev->mode_config.mutex);
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	was_enabled = dev->mode_config.poll_enabled;
 	dev->mode_config.poll_enabled = false;
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
+	mutex_unlock(&dev->mode_config.mutex);
+
+	if (was_enabled)
+		__drm_kms_helper_poll_disable(dev);
+	else
+		cancel_delayed_work_sync(&dev->mode_config.output_poll_work);
 }
 EXPORT_SYMBOL(drm_kms_helper_poll_fini);
 
diff --git a/include/drm/drm_mode_config.h b/include/drm/drm_mode_config.h
index 545a5b684acc..828d710877a8 100644
--- a/include/drm/drm_mode_config.h
+++ b/include/drm/drm_mode_config.h
@@ -331,6 +331,7 @@ struct drm_mode_config_funcs {
  * @max_width: maximum fb pixel width on this device
  * @max_height: maximum fb pixel height on this device
  * @funcs: core driver provided mode setting functions
+ * @poll_initialized: track whether output_poll_work was initialized
  * @poll_enabled: track polling support for this device
  * @poll_running: track polling status for this device
  * @delayed_event: track delayed poll uevent deliver for this device
@@ -557,11 +558,20 @@ struct drm_mode_config {
 	const struct drm_mode_config_funcs *funcs;
 
 	/* output poll support */
+	bool poll_initialized;
 	bool poll_enabled;
 	bool poll_running;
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

