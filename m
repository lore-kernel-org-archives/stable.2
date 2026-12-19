Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658371;
	b=Hd14eQDQHv/nMxlPD+1UToUSSPTrMFSmd39ujW32wxD9LhnsUuLfPXDuvgvBT7UhxpsB
	 EOn0EN/PnfC22R52X8AVDzT3hnEPBlGM4yK/QhDzM8RE/KyWNW1pCm5QghoWHv/4fM+9F
	 YVz68jOev7GvRXvu5RcTAgwXkwjvZbVG+qu3bfOT7g9EhxLkIJy9U+/TKZoJvTVsiUuh5
	 6nO8VG9Uv+hX2IKrXADkriuUNx0P4A/oHBsARR59U7M0BkxP6hCz4HmdlN3m2ZaSeVr5y
	 nBnXQCz9dvswz5op5aSpcLFcP21CUXD7MXNlo86O16t5G6auqPwdt6BdkpTfqmCwfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DOxwO276dHmRJaBvYrZm36QFJpGur+w5BtsN17qyOeA=;
	b=XqwrO2lg9lOckC4NraN+bE7szjMh6C71tFtrc90kIRqd2PLNI1DYZjfPaYR1dDlrTxDv
	 b8ol3kPVzxbjtDsG+9YSD/6jNd2/xdLoNZIVJyWBkIKQFzWI3nesyPmPyzN9cgROwhmbq
	 eUAxc+/a82EW4OxskUlGdzkXsdclwqQqeVFIiHUtHS15elk1fwfX7emrC9qKAexO9X+pQ
	 AO17P92dgv7BsQDL67wNsiRiiHMA3IWi8CIU7vTQrHHaVHyvgy7D61+y49QF9wKOe/ulU
	 3ytVbOuSuoTu7S0YPtGT6/mbHY+v1EWBEITRe8fViiZdBsZ7adSWzgnpiHvZrbMDh4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Umou3j1E;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B60606A339
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B60606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Umou3j1E
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-863208c7496so963247a34.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658370; x=1798263170; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DOxwO276dHmRJaBvYrZm36QFJpGur+w5BtsN17qyOeA=;
        b=Umou3j1Etere8sn5Y0jAS5rp4M6HgeGybnjt9R2962QnIMgiVFGfhBWcBxapiWETuI
         hqO+PuTGrpwHqXRxEtzIO1Dc+7OGhu7jUIOiqL6hTV6vHbIk32mHmclxwPljV1qHQOLt
         8yTKC7Z9cQuz865DBXuC5Q43CGBYgkkFzKU6GfSWecmLw0dU4etBvnC2E2qQzzBugW1b
         HCAOAx+7YSQOVLkMUFbDDXd7Mh9N4+sJhMhhfh7s4BWjo8tbgMoSlvq3Jf22lZ9ub37p
         c/vRA/VumH/Re/uAcpEj+kK9BDcE0wkE0sBX2XK6r3ZLd6v0TkyW74ykXZkVb+3dG94h
         EDXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658370; x=1798263170;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DOxwO276dHmRJaBvYrZm36QFJpGur+w5BtsN17qyOeA=;
        b=uhVmCb9LiNG+aj7o6bRgdCfGaxCdzrnf/diXhr231eUr1EfpKbOg9bzQjwGbxxZ/Vb
         4Ll81njSezHvndf1nFwtkpgigkmSB7JUuj1NwFFHcjaS+pKUL9IoNeuDhGzKn+UY/fpT
         VkIrqfE05rXNWyvuarqpT0ri4qd5Od4H8hg0aqmOQpON4OBOwYn0LU/veC1GCvogTU6w
         Jz54cZEUJvkbrTHlsGeVX3zpLFiNTzUjCwdSp9OaiVsHUTfqF+TK6Kh+7UAZQzUL9zRu
         jpSgbMUnI83Tl11EfZC8rzsBKg4iEEafUkptEkLZriP/DYTOkiqVnkLBn1IjJ1a3I1Ku
         SVoQ==
X-Forwarded-Encrypted: i=1; AL+hErESJ5mhfwCoD2WdEvhgzDyUxcjZYAFDvUU+xXMgZqljue1gMGEBHw7RB1rYjcrmO4RtQJImwEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmFvYHpuyjO4Rw/0QTlQFYsFoiP9zOT30fRjDYIf53D6GGwNft
	uqIsF1QHmaD6Hs9gzYNecLPWCV9O0TlVoOg93ivcBtPv8ZHDKioxfQC0
X-Gm-Gg: AZFdTZd641PY17LSwzbyLJXTs9VzTExWOm18hfpAfOFLc2AtWUoomRb1sg39gR8uJx4
	N0lDL4+pnTg2j+RDQ4C+f8Vr50uaGIB8zRBuJdobaXLs0d4PDNwCJBxA2nOvjZr6hGiLg4fZa79
	WkV1P8q8r7amrRAbafy3UeRHEa3WB/q6cgKyVH/dmRZQEw7ESGVXpdHh5DiQP51RTnAsG3fRde9
	aezZ++JW4jqCA327bXSsoZqNr9YaBylmVOTKoFcDSJu5jip9YYYbOp2iz30erxwOQe+3qhEbhJc
	WZB1f3pGVvqeG+XNIFEi8OOBnieEQV1fxphZ/0gSs7pWbSdUWeCH7f60rVdPXz5qLSQSShpCxmF
	FELbLEO5p7zafMKlAjnDTshXhTj1hZuAKpou4Snwewv2K/0FEzmKDSEceLXFVfrJYXKS6uPyVm+
	8G7vM2AVmWOx9ylgi7dVhxRoTQGvN9VPoWzYEn4TN8b8PvUoa/H1cntxHFv93GHNEu0YuwExviQ
	kDgc5rzhm+OTP6yxfDsfulTsc9LtT6jO87GVadAqNDGiUk2rXu5c+6MWw15GqMfLeAC9R3WbNNF
	KtfRh1nN1/cPcM54jlpnz5fU7jUcsFot2Ak0oAxydgWbWhlXJ9fJROL6Lj4opnXDh/4=
X-Received: by 2002:a05:6820:1354:b0:71a:fa06:4dd7 with SMTP id 006d021491bc7-72ec55dae93mr351160eaf.28.1797658369671;
        Fri, 18 Dec 2026 21:32:49 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:32:48 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:32:39 -0600
Subject: [PATCH v2 3/4] drm/imagination: Don't hold queues.lock across
 drm_sched_stop() on reset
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
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-3-eb74ddfaa7a7@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=5026;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=NxOKEdHI0M0Do1AawaWiF5y+NqV4bALGGaF3coJxWOk=;
 b=uQersnoZFFoKfnQcUJlxN/dwTAqnAgEFS5ilV3aziRb/cbkvtGYDFIp/5ccn1CBlYcx6uBKIV
 X+4wwi3VTxsAxW/MpZ2YDcN1Rtbqwn4huvAabpHjVaoO8zJdBLhEcfd
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

pvr_queue_device_pre_reset() calls drm_sched_stop() with queues.lock
held. That waits for the run_job work, which takes queues.lock, so a hard
reset during a job submission can deadlock. Stop the queues after
dropping the lock, and take reset_sem in pvr_queue_destroy() so that none
is freed meanwhile.

Fixes: eaf01ee5ba28 ("drm/imagination: Implement job submission and scheduling")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260630095216.498D61F000E9@smtp.kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_device.h |  6 +++++
 drivers/gpu/drm/imagination/pvr_queue.c  | 40 ++++++++++++++++++++++++--------
 drivers/gpu/drm/imagination/pvr_queue.h  |  3 +++
 3 files changed, 39 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index 86de00658cda..80a112944028 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -236,6 +236,12 @@ struct pvr_device {
 		/** @queues.lock: Lock protecting access to the active/idle
 		 *  lists. */
 		struct mutex lock;
+
+		/**
+		 * @queues.resetting: Queues stopped by a hard reset. Protected
+		 *  by @reset_sem, held for writing.
+		 */
+		struct list_head resetting;
 	} queues;
 
 	/**
diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/imagination/pvr_queue.c
index 6cf8081e2a1b..09ec3692f6ff 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.c
+++ b/drivers/gpu/drm/imagination/pvr_queue.c
@@ -1395,6 +1395,8 @@ struct pvr_queue *pvr_queue_create(struct pvr_context *ctx,
 	if (err)
 		goto err_sched_fini;
 
+	INIT_LIST_HEAD(&queue->reset_node);
+
 	mutex_lock(&pvr_dev->queues.lock);
 	list_add_tail(&queue->node, &pvr_dev->queues.idle);
 	mutex_unlock(&pvr_dev->queues.lock);
@@ -1422,28 +1424,38 @@ struct pvr_queue *pvr_queue_create(struct pvr_context *ctx,
 
 void pvr_queue_device_pre_reset(struct pvr_device *pvr_dev)
 {
+	struct list_head *resetting = &pvr_dev->queues.resetting;
 	struct pvr_queue *queue;
 
+	lockdep_assert_held_write(&pvr_dev->reset_sem);
+
+	/*
+	 * drm_sched_stop() waits for the run_job work, which takes
+	 * queues.lock, so only collect the queues here.
+	 */
 	mutex_lock(&pvr_dev->queues.lock);
 	list_for_each_entry(queue, &pvr_dev->queues.idle, node)
-		pvr_queue_stop(queue, NULL);
+		list_add_tail(&queue->reset_node, resetting);
 	list_for_each_entry(queue, &pvr_dev->queues.active, node)
-		pvr_queue_stop(queue, NULL);
+		list_add_tail(&queue->reset_node, resetting);
 	mutex_unlock(&pvr_dev->queues.lock);
 
+	list_for_each_entry(queue, resetting, reset_node)
+		pvr_queue_stop(queue, NULL);
+
 	pvr_dev->reset_count++;
 }
 
 void pvr_queue_device_post_reset(struct pvr_device *pvr_dev)
 {
-	struct pvr_queue *queue;
+	struct pvr_queue *queue, *tmp;
 
-	mutex_lock(&pvr_dev->queues.lock);
-	list_for_each_entry(queue, &pvr_dev->queues.active, node)
-		pvr_queue_start(queue);
-	list_for_each_entry(queue, &pvr_dev->queues.idle, node)
+	lockdep_assert_held_write(&pvr_dev->reset_sem);
+
+	list_for_each_entry_safe(queue, tmp, &pvr_dev->queues.resetting, reset_node) {
 		pvr_queue_start(queue);
-	mutex_unlock(&pvr_dev->queues.lock);
+		list_del_init(&queue->reset_node);
+	}
 }
 
 /**
@@ -1472,12 +1484,19 @@ void pvr_queue_kill(struct pvr_queue *queue)
  */
 void pvr_queue_destroy(struct pvr_queue *queue, bool cleanup_queue_entity)
 {
+	struct pvr_device *pvr_dev;
+
 	if (!queue)
 		return;
 
-	mutex_lock(&queue->ctx->pvr_dev->queues.lock);
+	pvr_dev = queue->ctx->pvr_dev;
+
+	/* A hard reset uses the queue without queues.lock held. */
+	down_read(&pvr_dev->reset_sem);
+	mutex_lock(&pvr_dev->queues.lock);
 	list_del_init(&queue->node);
-	mutex_unlock(&queue->ctx->pvr_dev->queues.lock);
+	mutex_unlock(&pvr_dev->queues.lock);
+	up_read(&pvr_dev->reset_sem);
 
 	drm_sched_fini(&queue->scheduler);
 	if (cleanup_queue_entity)
@@ -1516,6 +1535,7 @@ int pvr_queue_device_init(struct pvr_device *pvr_dev)
 
 	INIT_LIST_HEAD(&pvr_dev->queues.active);
 	INIT_LIST_HEAD(&pvr_dev->queues.idle);
+	INIT_LIST_HEAD(&pvr_dev->queues.resetting);
 	err = drmm_mutex_init(from_pvr_device(pvr_dev), &pvr_dev->queues.lock);
 	if (err)
 		return err;
diff --git a/drivers/gpu/drm/imagination/pvr_queue.h b/drivers/gpu/drm/imagination/pvr_queue.h
index 149cc6d124bf..67f1dfcf7fd3 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.h
+++ b/drivers/gpu/drm/imagination/pvr_queue.h
@@ -90,6 +90,9 @@ struct pvr_queue {
 	/** @node: Used to add the queue to the active/idle queue list. */
 	struct list_head node;
 
+	/** @reset_node: Used to add the queue to the resetting queue list. */
+	struct list_head reset_node;
+
 	/**
 	 * @in_flight_job_count: Number of jobs submitted to the CCCB that
 	 * have not been processed yet.

-- 
2.56.1

