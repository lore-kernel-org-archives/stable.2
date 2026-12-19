Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658367;
	b=lFQ4N+mGBzDzdaKIyNdaqx5LfNF4c/B0dJ8ZPNgeY2LF0HviKdihKveFh94CSSeyOSKe
	 kPpDFw29pdqirFYLgRcwzbfRZrhoNFsi0A02HGCOLedq6FQcbNR7rjKaO7pE9SMC++zhd
	 pyAvk9E4iVaMOrncx5/rEHfWxGOsUcTN3+E20NxP8a/UMKC3NA6qQauBdn1upPS5GH6ov
	 YjITL3nMAeBmW06q85XiUNC3iOrsUj2w03KX2iZzxxOwW1kjSSG4chZnO1Vd5BoNrbawI
	 YcR2J/0lb5daYPNWJzIICKzqp8et8TGRkc3B9HiGYKcCGqpB4GnsMxaICDKzunXmKaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wtNggigqPscmBjLAueVC8IbTijUcorYP77blO+vp1jY=;
	b=Q+jhTsPHWljVroQOtfi8YfyrCdhDFPHyx77KDsKwuQ7MpSxwDPUH0CfdvYPp0uJ1pS+m
	 mhNZxPZXJ6VNY68jU0xpvLN8AUzgwV7+/1269TX2RVnMH2b2Qz1lDp8L9JHw0NBLrZPeP
	 +A3DI9J0WBnke2gjBcEccmmvzmX3K/31r1URgwxNYBQNEUcVsubeZxzpKBG06rrCQV17v
	 Fcstf1SXe/2rkABdnTEjbMC7YkI2W9Rul5dXPuX8ugr5sOU4bHf1jkvlvj9VO0yc5HPdI
	 I4puc83hLx0rg5CGbqtfN3Z6E8yEhftcHIDrq4tNnc15/XnOh07xAFgnLYOVKOgT9xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItTzvb1X;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9C8606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9C8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItTzvb1X
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-49e2cb73ba3so572118fac.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658366; x=1798263166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wtNggigqPscmBjLAueVC8IbTijUcorYP77blO+vp1jY=;
        b=ItTzvb1X0S8tlerAWIzGVypE+fktqzdm8UrmQvPkjNmWyozQHaleZxIUFUsRPHDepD
         D2OkbrgApPFLYxJf4Kxp9r0cy2JnDw+JlTWE6m8KI4u0X/PuoA2y8XODXqvoWrY3LoGf
         4TP3kuDnPUmWxULioByjizqJUaPkQ34/tvkAaDFa4wcBf6oouIpqLsVNxFDgZltqarfD
         HyYSF5ssb3LsPxJukI7ke1d4YuCopbzd3dJCW6l9Mr+iwIkLsBmpKwWjh9vVukkSIaIt
         0GaBfMTTxEONAPFxz+DyQXLKto5ZsM4qWTIdHOS4UjL+2tcGy0uq97h1in7MVKJQoloF
         osUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658366; x=1798263166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wtNggigqPscmBjLAueVC8IbTijUcorYP77blO+vp1jY=;
        b=kueWuWcYQFZ3mEHc/CrKfoxzSIiKbsv67MwzhIKg6jkHMMQoBxu7doWtSR7I+7i394
         o9wHYprn59Gkm2NrcojebFlkTPkjBjbOeXGJFW0IPV3jokySYZ2I4vHVwBeJ75heZCL2
         9C1fSfVZDgb2laa6wbAfFVU+hRdiZvuRZwIVmMaJ2+ytTasAm28tDULn4VFBfTSyGi+v
         NgGeyRDYk3yAfjpDGNz93VWAoFEQ4juIFFeC6vOJgW7ABSBxEQ7LeCIVKMmQJL8ka8cb
         H8+Ni/MGI008ZROBztI+nU+WCyT2I4JfqnA0rUzo+m0eRxoKdc56jXTkKdnZ/UKv/c3R
         wagQ==
X-Forwarded-Encrypted: i=1; AL+hErHdSd5jp3vtWP33ScqrmBLuJ2D5a6PNjt9IkBygFfRuk/0A3rEqjEHTzJ99muNNWsqZk65FQNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uELYHg6l/gLbVbSZWReze9KMruHJLTj4ytA2wzHMUnAQ5bPBbfY
	PXi9kvsXPAiHzESNa5AJy5WHFwZ7AXJPNWfNLvjXOX/XOF4neWYtwRWj
X-Gm-Gg: AZFdTZeyBdJN8amDAcsJ9CrEvrK56UObDvI7ptQcNS7xYn1R9/u0kISYROLRJKewIvG
	sS5omhd636AQ+HsilOsPuc8xwIVBJXtwXAIHP/vxHDsfZmp5U16nGvAkevmlhreGLvW2ffdEzYp
	LJWI0vdPDwf6Buley+0F5ht26/HUvDCoU/rNtVCFIWT0kRYV1mH0G9s6ut+sPjU4CUoHObTOl0O
	Fxojw0na6rPo+YR/Jj4+RbtB+jepNYJDMuoCerY/nXRnHFUap+3es/CbJMl6phIvgLLy504FKyc
	kQ9gMYVk60j7IwaIA27FThP/JUt5NK9PIZhW9eHoIrpH7oMpliF6ToqoBR7oxorthpZCOVvJD4a
	EZW05IgsNoS84NoCCjiXHPvpUqAn7jYl0KLg+nOu5FPDtM0QhGDrkg4EbejUsm9nvCVTiKFWl+t
	A4tuGvwo2BvcBkTjTNS0QFrc0JfJfzkNL1LKF40AQXBDADT10bIgee1LB4ssV3nvo8msey/cqk3
	qWoK53ZawwrGxlOf+ZvbcnzVqdEa5S5QejcvGLMRsMxHbqmo8NMLruwZ9ktwX0zskw0znB1r+IT
	As6BG4caPUetr3C9aFsQw737Zrq0OuFfU0WGtEbUz8r/9io7fZbOMzRiUZNfsEcWyAA=
X-Received: by 2002:a05:6871:4410:b0:475:e066:7714 with SMTP id 586e51a60fabf-5121f6e6615mr566762fac.27.1797658366512;
        Fri, 18 Dec 2026 21:32:46 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:32:45 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:32:38 -0600
Subject: [PATCH v2 2/4] drm/imagination: Serialise the job timeout handler
 with hard resets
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
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-2-eb74ddfaa7a7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=4038;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=GB2Yg9gRBVUG9vgTijQjn8fo7rUMAGrSeYm1pTZs1vo=;
 b=W6df+Zg3duYJapfx0+pDvPGXNKQmJixTbedR7H8dG/ql+bOLtnNmQD5yPRV4D7xtVmnzhpiej
 prtuMoHhtV4CllIbcMZKhfvgB5uMNS8uPdB2q9jb7i4wb40eOO2uOzR
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

The job timeout handler and a hard reset can stop and restart the same
queue at once, and both walk the scheduler's pending_list without a lock.
Take reset_sem for reading in the handler. If a reset ran before it got
the semaphore, the job is lost, so just fail it.

Fixes: eaf01ee5ba28 ("drm/imagination: Implement job submission and scheduling")
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_device.h |  3 +++
 drivers/gpu/drm/imagination/pvr_job.h    |  3 +++
 drivers/gpu/drm/imagination/pvr_queue.c  | 22 ++++++++++++++++++++++
 3 files changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index d51c57cf9332..86de00658cda 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -325,6 +325,9 @@ struct pvr_device {
 	 */
 	struct rw_semaphore reset_sem;
 
+	/** @reset_count: Number of hard resets. Only changes with all queues stopped. */
+	unsigned int reset_count;
+
 	/** @sched_wq: Workqueue for schedulers. */
 	struct workqueue_struct *sched_wq;
 
diff --git a/drivers/gpu/drm/imagination/pvr_job.h b/drivers/gpu/drm/imagination/pvr_job.h
index 3f237d4f47d9..9d7e00eddf84 100644
--- a/drivers/gpu/drm/imagination/pvr_job.h
+++ b/drivers/gpu/drm/imagination/pvr_job.h
@@ -35,6 +35,9 @@ struct pvr_job {
 	/** @ref_count: Refcount for job. */
 	struct kref ref_count;
 
+	/** @reset_count: Value of &pvr_device.reset_count when the FW got the job. */
+	unsigned int reset_count;
+
 	/** @release_work: Work item releasing the job. */
 	struct work_struct release_work;
 
diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/imagination/pvr_queue.c
index 15eb42326fd5..6cf8081e2a1b 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.c
+++ b/drivers/gpu/drm/imagination/pvr_queue.c
@@ -674,6 +674,7 @@ static void pvr_queue_submit_job_to_cccb(struct pvr_job *job)
 	 */
 	atomic_inc(&queue->in_flight_job_count);
 	pvr_queue_update_active_state(queue);
+	job->reset_count = job->pvr_dev->reset_count;
 
 	xa_for_each(&job->base.dependencies, index, fence) {
 		jfence = to_pvr_queue_job_fence(fence);
@@ -866,6 +867,7 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
 {
 	struct drm_gpu_scheduler *sched = s_job->sched;
 	struct pvr_queue *queue = container_of(sched, struct pvr_queue, scheduler);
+	struct pvr_job *bad_job = container_of(s_job, struct pvr_job, base);
 	struct pvr_device *pvr_dev = queue->ctx->pvr_dev;
 	struct pvr_job *job;
 	u32 job_count = 0;
@@ -875,6 +877,22 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
 
 	dev_err(sched->dev, "Job timeout\n");
 
+	/* Keep a hard reset from stopping or starting the queue meanwhile. */
+	down_read(&pvr_dev->reset_sem);
+
+	if (bad_job->reset_count != pvr_dev->reset_count) {
+		/*
+		 * The job is lost, but the reset didn't see it: the scheduler
+		 * had already taken it off pending_list.
+		 */
+		atomic_set(&queue->ctx->faulty, 1);
+		dma_fence_set_error(bad_job->done_fence, -ECANCELED);
+		dma_fence_signal(bad_job->done_fence);
+		up_read(&pvr_dev->reset_sem);
+
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	/* Before we stop the scheduler, make sure the queue is out of any list, so
 	 * any call to pvr_queue_update_active_state_locked() that might happen
 	 * until the scheduler is really stopped doesn't end up re-inserting the
@@ -913,6 +931,8 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
 
 	drm_sched_start(sched, 0);
 
+	up_read(&pvr_dev->reset_sem);
+
 	return DRM_GPU_SCHED_STAT_RESET;
 }
 
@@ -1410,6 +1430,8 @@ void pvr_queue_device_pre_reset(struct pvr_device *pvr_dev)
 	list_for_each_entry(queue, &pvr_dev->queues.active, node)
 		pvr_queue_stop(queue, NULL);
 	mutex_unlock(&pvr_dev->queues.lock);
+
+	pvr_dev->reset_count++;
 }
 
 void pvr_queue_device_post_reset(struct pvr_device *pvr_dev)

-- 
2.56.1

