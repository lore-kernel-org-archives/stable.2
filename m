Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658365;
	b=mU9U0UDiIwypRaRN5LO+T24SS6xwwy849wEQFQNsc0BmmLdtTMpO8YtR9i8nK014N4y+
	 byNXhl9gDGkXO++haIP6SKwNAwEY76Q7izdbJS4N4SJFWQJ7na+WNHwstdq2mE2H14Thz
	 1es3vCxOFS46OLBRY7hdxiITprS+aJv9DpHJ9fBGKlGwOEmLu11tV6tODM2g06WlFRCb0
	 E4NNJAuUzXxN9+CZeHV0oSJhj5VNC/0erHRVnXPhq9Se1ohqygDMpEP4wegSSwCO8H/AR
	 lcu1S+5CDKwk4c4AlIJX52rBV2UdRtnrLoVOvgtCPi6O/vGqgghoSLIRhqp545xgqMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=s4mUDxq+rHWeMdlqBnNcNayg5P9lHiPVWQW7Dr7ILpk=;
	b=KbAennZDekLHgICC0AQ0JFl6uI3pTGlbYu1X7uegmJX1GgKOC5sn7kV5LAPzg8iqsbWM
	 4DtYXlYlthbYLJvyUqChu5LFx4nqQxZ+UBqWiyDSqbtP8sHiQiPKzqkeQC1a1XY1xCmZT
	 jo4S9DpCq4blmmtYpRe76P2leX8qIhuDW23kIG1hOJ6DQzF8eyONPMC0g4NyOrMOkHgyV
	 lm4Z6BuiHM9UTBlCmE3RqvkE2Mnh6QTZD5rAMBQQKlBnYFP2LBGy/e0y9VNxXuyrLlQ1j
	 GwiW50U7APCLP2OP6Xy6LPDyVS+1kuDmAcE4KF61vn/kO3hltOf2wqlWIfvjonfp+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ld2w+/S3";
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD61606A336
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD61606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ld2w+/S3
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-7033e26cb19so785386eaf.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658364; x=1798263164; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4mUDxq+rHWeMdlqBnNcNayg5P9lHiPVWQW7Dr7ILpk=;
        b=Ld2w+/S3LOle9nBq9biVOd/clywH6qIW7EpM4BnZJygsVkOklV4PZUbMXC5uQ+wO4g
         ikMxxX+s4d2kLNbT9dZXptWu3ZLjaZ/PHaVloFM11R1dy90FP534LfVe1xHZJTEVhUnl
         oluKiUrhPbH9Swdj42Y0GYys27vOLx7Nj78dQHDEh+v7JPuay8trGXXVQ2qkm1UFGotl
         u7Ujg3ZlwKiAme/Vd/Gbc0gVVeMT3sqjt5hR/WU+YEarBCQja1eg9SbrqiZKNBTdNtAq
         yLOPpjekL2/p+HWpqKjmbLcyKzW1fF3jnpstTXgPbGJEiDz4AxZkoOlmiN6dsOkjlkOX
         9cQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658364; x=1798263164;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4mUDxq+rHWeMdlqBnNcNayg5P9lHiPVWQW7Dr7ILpk=;
        b=ClZ8JK6EE9IcYQH/Rx6Kg/AzTsGvMO4ksn96ys8Tc4GHgXQdpF0WyoeQs5K2WjXV1n
         ZfL6vBT7VQvYM5Tnnq+bSwo0Yi64qnbPKIVqd6jP/3a3CP19IEmZ/0JifC7uEQ8FFb0U
         UW+D9fySA63BS9fmKJtdTfIoSPHVVVuYPtpHIdfS3BQsx4twcELEBK/hd91cVF0fNUCL
         3EnQ2pS9J37SKqfIZBRN0uQe8VfuXLS3E/R+VDYkbGZTyM48uMefYJPXNmrcBJBx5/9K
         9V2UnmW+alQcLsvtX+dmgg89XR4vCRvtRsbAWeVnF8rZrwbsNHKisdv9vpSIbJSSwh0f
         UVQA==
X-Forwarded-Encrypted: i=1; AL+hErEe/SCtoYsEgHQbuuahLlKMDyxkq+wULEff3GKw8pM7EOPzDkgmHJp12cakKuHreYDtLbYnup4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9WN7ZgRusHW0PZsVFOIrMk72UNY+P7K9oE29SKWLBh5GcpCl9
	gU5n8WmvoJlXmvOK4UtmHgtKWMw2j+cI58kK2i8dtmfvIsm5WqG6G6dz
X-Gm-Gg: AZFdTZdyv8aK6aCRFk8aBll0Cbw1zSWCHJWmYIeAGIfRfBTD/1yonHFn4gZj2wpQZfR
	JNdhprwMyMd7UQX0zA340AO+CDQMaP5ZmEdT0g5n2Pgrh0iXzHa7k4DTJK5HqdWpoHsM9gWnPEs
	r4GN2yaiwaS/sEA28eYRvAtwlj9RHoce6bkw0hXQj8AuSmJH9013wEj6+F52T43dADNwmrblQP1
	9UYr2/ha88KFStLqHqZrAGaWCGEzKpru5YDg4hsuuR5Mc4IO4hTwKtg1EjqT7BqmBCT9J6VVCU6
	gB2687pHgO8HxOT2hMkFJWZ6m31tEKcIouDnVo6iN93JcZuP/IbG8iK6eHRJ1w5on4naBRlaRdd
	C2+iPaNfRAbiTh5ymSh5NPcXVpAiZnJ/swvlKVxv9Y9/gpbfnX/naUCoF62IQGysbV97P521Zv1
	yvhPO/0gVHi17nNqKI4Gb0K0/dbD+PLUnnUNcSzv0TPTX4wqYI8hlKCaR6EfCnJdUB6KjnJcU0K
	9DOowWixNZpkZ8eqHhjsUYrseW113hvH6hOL1Ld3IxLeNRJ2gRbGJ4LYC/FksqQa/719R1HQx6a
	x6cMCraGOrJxndnBrpDcS0JsiPdwz4GRayFTepdhEOWfIQ==
X-Received: by 2002:a05:6820:2d09:b0:72f:5928:e2fa with SMTP id 006d021491bc7-72f59291b7fmr118440eaf.38.1797658363592;
        Fri, 18 Dec 2026 21:32:43 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:32:43 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:32:37 -0600
Subject: [PATCH v2 1/4] drm/imagination: Release jobs and free lists from a
 work item
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=7084;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=EG20tOi7aNnipYqblonW+NZldGGMChXsGLripcLses8=;
 b=eMdayPzjaT5QUcXFV4zWAyQ+6yDsG4xwefckYHmzLl3ID96o94alYu1o66Hfdvh+19Iw5JZCj
 Nzsu1jfTH/FCj4l/26iiVGI+AlTflQyOxIv8PnuguAFO1pOArV/dyKb
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

Releasing a job or a free list takes reset_sem and waits for a firmware
reply. Neither works in the IRQ thread, and a job can also be released
with reset_sem held. Use a work item on sched_wq instead, and keep that
workqueue until the DRM device is released, as jobs can live that long.

Fixes: eaf01ee5ba28 ("drm/imagination: Implement job submission and scheduling")
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_drv.c       |  3 +++
 drivers/gpu/drm/imagination/pvr_free_list.c | 26 ++++++++++++++++++++++++--
 drivers/gpu/drm/imagination/pvr_free_list.h |  4 ++++
 drivers/gpu/drm/imagination/pvr_job.c       | 16 ++++++++++++++--
 drivers/gpu/drm/imagination/pvr_job.h       |  4 ++++
 drivers/gpu/drm/imagination/pvr_queue.c     | 11 +++++++++--
 6 files changed, 58 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 5c965ef0274f..9d5696a7b536 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -1469,6 +1469,9 @@ static void pvr_remove(struct platform_device *plat_dev)
 	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
 	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
 
+	/* Let finished jobs be released. */
+	flush_workqueue(pvr_dev->sched_wq);
+
 	WARN_ON(!xa_empty(&pvr_dev->job_ids));
 	WARN_ON(!xa_empty(&pvr_dev->free_list_ids));
 
diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index faf5e586d8dc..67607e22037a 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -357,6 +357,28 @@ pvr_free_list_grow(struct pvr_free_list *free_list, u32 num_pages)
 	return err;
 }
 
+static void pvr_free_list_release(struct kref *ref_count);
+
+static void
+pvr_free_list_release_worker(struct work_struct *work)
+{
+	struct pvr_free_list *free_list =
+		container_of(work, struct pvr_free_list, release_work);
+
+	pvr_free_list_release(&free_list->ref_count);
+}
+
+/* As for a job, the IRQ thread can't release a free list. */
+static void
+pvr_free_list_release_async(struct kref *ref_count)
+{
+	struct pvr_free_list *free_list =
+		container_of(ref_count, struct pvr_free_list, ref_count);
+
+	INIT_WORK(&free_list->release_work, pvr_free_list_release_worker);
+	queue_work(free_list->pvr_dev->sched_wq, &free_list->release_work);
+}
+
 void pvr_free_list_process_grow_req(struct pvr_device *pvr_dev,
 				    struct rogue_fwif_fwccb_cmd_freelist_gs_data *req)
 {
@@ -386,7 +408,7 @@ void pvr_free_list_process_grow_req(struct pvr_device *pvr_dev,
 	resp->delta_pages = grow_pages;
 	resp->new_pages = free_list->current_pages + free_list->ready_pages;
 	resp->ready_pages = free_list->ready_pages;
-	pvr_free_list_put(free_list);
+	kref_put(&free_list->ref_count, pvr_free_list_release_async);
 
 	WARN_ON(pvr_kccb_send_cmd(pvr_dev, &resp_cmd, NULL));
 }
@@ -601,7 +623,7 @@ pvr_free_list_reconstruct(struct pvr_device *pvr_dev, u32 freelist_id)
 
 	mutex_unlock(&free_list->lock);
 
-	pvr_free_list_put(free_list);
+	kref_put(&free_list->ref_count, pvr_free_list_release_async);
 }
 
 void
diff --git a/drivers/gpu/drm/imagination/pvr_free_list.h b/drivers/gpu/drm/imagination/pvr_free_list.h
index bfb4f5fc622c..427dd4dfeaeb 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.h
+++ b/drivers/gpu/drm/imagination/pvr_free_list.h
@@ -9,6 +9,7 @@
 #include <linux/list.h>
 #include <linux/mutex.h>
 #include <linux/types.h>
+#include <linux/workqueue.h>
 #include <linux/xarray.h>
 #include <uapi/drm/pvr_drm.h>
 
@@ -48,6 +49,9 @@ struct pvr_free_list {
 	/** @ref_count: Reference count of object. */
 	struct kref ref_count;
 
+	/** @release_work: Work item for a release from the IRQ thread. */
+	struct work_struct release_work;
+
 	/** @pvr_dev: Pointer to device that owns this object. */
 	struct pvr_device *pvr_dev;
 
diff --git a/drivers/gpu/drm/imagination/pvr_job.c b/drivers/gpu/drm/imagination/pvr_job.c
index b8a58d817009..f7fda0be3b46 100644
--- a/drivers/gpu/drm/imagination/pvr_job.c
+++ b/drivers/gpu/drm/imagination/pvr_job.c
@@ -21,9 +21,9 @@
 #include <linux/types.h>
 #include <uapi/drm/pvr_drm.h>
 
-static void pvr_job_release(struct kref *kref)
+static void pvr_job_release_worker(struct work_struct *work)
 {
-	struct pvr_job *job = container_of(kref, struct pvr_job, ref_count);
+	struct pvr_job *job = container_of(work, struct pvr_job, release_work);
 
 	xa_erase(&job->pvr_dev->job_ids, job->id);
 
@@ -39,6 +39,18 @@ static void pvr_job_release(struct kref *kref)
 	kfree(job);
 }
 
+/*
+ * Releasing a job takes reset_sem and waits for the FW. The IRQ thread can't
+ * do that, nor can anyone holding reset_sem, so leave it to a work item.
+ */
+static void pvr_job_release(struct kref *kref)
+{
+	struct pvr_job *job = container_of(kref, struct pvr_job, ref_count);
+
+	INIT_WORK(&job->release_work, pvr_job_release_worker);
+	queue_work(job->pvr_dev->sched_wq, &job->release_work);
+}
+
 /**
  * pvr_job_put() - Release reference on job
  * @job: Target job.
diff --git a/drivers/gpu/drm/imagination/pvr_job.h b/drivers/gpu/drm/imagination/pvr_job.h
index 0ca003c5c475..3f237d4f47d9 100644
--- a/drivers/gpu/drm/imagination/pvr_job.h
+++ b/drivers/gpu/drm/imagination/pvr_job.h
@@ -8,6 +8,7 @@
 
 #include <linux/kref.h>
 #include <linux/types.h>
+#include <linux/workqueue.h>
 
 #include <drm/drm_gem.h>
 #include <drm/gpu_scheduler.h>
@@ -34,6 +35,9 @@ struct pvr_job {
 	/** @ref_count: Refcount for job. */
 	struct kref ref_count;
 
+	/** @release_work: Work item releasing the job. */
+	struct work_struct release_work;
+
 	/** @type: Type of job. */
 	enum drm_pvr_job_type type;
 
diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/imagination/pvr_queue.c
index 24a8645aa913..15eb42326fd5 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.c
+++ b/drivers/gpu/drm/imagination/pvr_queue.c
@@ -1473,6 +1473,11 @@ void pvr_queue_destroy(struct pvr_queue *queue, bool cleanup_queue_entity)
 	kfree(queue);
 }
 
+static void pvr_queue_destroy_wq(struct drm_device *drm_dev, void *wq)
+{
+	destroy_workqueue(wq);
+}
+
 /**
  * pvr_queue_device_init() - Device-level initialization of queue related fields.
  * @pvr_dev: The device to initialize.
@@ -1497,7 +1502,9 @@ int pvr_queue_device_init(struct pvr_device *pvr_dev)
 	if (!pvr_dev->sched_wq)
 		return -ENOMEM;
 
-	return 0;
+	/* Jobs can be released until the last file is closed. */
+	return drmm_add_action_or_reset(from_pvr_device(pvr_dev), pvr_queue_destroy_wq,
+					pvr_dev->sched_wq);
 }
 
 /**
@@ -1508,5 +1515,5 @@ int pvr_queue_device_init(struct pvr_device *pvr_dev)
  */
 void pvr_queue_device_fini(struct pvr_device *pvr_dev)
 {
-	destroy_workqueue(pvr_dev->sched_wq);
+	drain_workqueue(pvr_dev->sched_wq);
 }

-- 
2.56.1

