Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622982;
	b=ZShIVhvMBqgVZaLKWRhEbkA9l4Ssi5lYRtZzYPoPhmPqpEvGWNjkf4o7/hWG+EiY+L2x
	 kpTPaEzAv0MvIw9YciXAlZiueI8PuIl6Jj6dMiwzwo4yb98nspItxzSsKun3BQmMbB1bJ
	 A81DIPAG9KeAKUnzucssvfM6MMDkzOF7icdMzIPEBRgFw77SLKqd12N0C6980GMOTt3XE
	 G99lKm4fhsE7ykrikEXn0DfVCKCgq08AnbX5h/vXgasgzooPj13Fdh/5toKSKclJUgtye
	 LrB+j7rw/S83S5Mxv/nBJDr0QTpUVouGjlrv+kmy+Bk/MkEd6oCgJhycyOOtiiWxIIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O+g/hNpaV14PvrqCZ8iMhfHRDSH9zuzFzRyw2p5gwSc=;
	b=FFunkRhewalz79ELHo9gJUHFAg7rldd58lAszLwL8HFmpFYPXv/gZrjszvMMJv7GeQPY
	 gq+DYIWsvN46Wef7Z1f9BlyegFDGjXm8OzvcqGZstB0wDfSe9xSHfcEbx9OwjuEzXqZMI
	 sFjTFkfGAPlqoOqa0rLsefO0BbA51/SGem/H09+V3BDfRE5iMhlb6B2qU0eBqvaMjryB3
	 wlCWtfYaX1YTZFC3HBj4tOj/fkkC1qxv+e41qCVW+aoXJR2bW/TTETllSjMB7C0HEc5/5
	 7Am48MRGicBrrnDovRS+SF4EOdf39Dvcte7aile5DD1PYE6P3+0bIJSDmzo5oLqJbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wIdQa/cb";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6DA606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6DA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIdQa/cb
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f262056765so3468375b3a.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622981; x=1799227781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+g/hNpaV14PvrqCZ8iMhfHRDSH9zuzFzRyw2p5gwSc=;
        b=wIdQa/cb8fGPA2QbDUBJOlUBphiQEe8M7Yvhm8IpYIAACJMgMkYlOHTIWRwiMX5pnD
         ypWRLFlrAX1tnZaHgAmrcxXgNCf4pN5RwA7UwiNutHXuehY/qLRKw284kSngmNW1byyw
         s3njyrjCKHemYpzA9QLWvEPg+xWyvdvkCDucEkRtlC2US4Ehi7ryd59yK62KpTpIS3Az
         SQyib2VKFsDYD9rMK31bTtUJ/b1A5Mim2eTaOAHo+qKSGEiwh4tVsDe4UqAWRCF3H5ec
         8Re5tPmcspb2U6C6IWjORrykzOSkbZfttNQHI1HsyUW4v6oRIlOdEyA3+Lc0NagPV4nh
         hRug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622981; x=1799227781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+g/hNpaV14PvrqCZ8iMhfHRDSH9zuzFzRyw2p5gwSc=;
        b=1CgrwyNw8a4FM8eHpaNmZwd4nFyYhiv3K3hFH2ANRRfqwTiOfjGS2m9Hg4mh6QFYGR
         tvSiiceVms1S8RK9r5rNLRrZXlJ1up5VtdgvX19sWUWhPd2e51s42D9exfnvRTdKFvK9
         DWV4byIpRuuBMR522yS1OA3wv/USvbqsE9s0OPTA0E4TJ1RpvxrVEG27XyPb29vtq4kj
         W76z1E4aUgwdYPBaRNEhHSbIl85MNnXYrRJqWA2yeMItdV2EzDLCL1zDj95VMkmYqbuL
         g6CYo5/YPrDv64CafTpN5zl6Q2BWe/xUL4JkHnS5aFmim6wGxgcxnBG+zwDqdENeYqK5
         XIRg==
X-Forwarded-Encrypted: i=1; AL+hErErJTaXm0hLiKmNyBqGccYJ3TMKXlQM07f2LL/aFTANB6fJxXrWjP2GoBvwAsKrlHo79E/BCoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaHAaNjy6SAKsqgeEmrahhjWldSJWVjDWE02WFBoMQOnS/hHA1
	+H/GnFKL7vkFauC3CHaoc+M3GCUYNJmLtyZwnvvHwRqnqY5RJ84tpKJL
X-Gm-Gg: AZFdTZdfrukBUCKJIQinjR0dhgmi8tJAxnxY0PQvdOc1lNIMLLvZXQyuRMlKp0aAgrB
	N3jMdFBaSO1RQYSuhNVFefHq6kja3XGXVxFCJFU8Fsl8YxNlLc+MBqZMETYVBkQpqhpJSfJzGD2
	dsVwm/osuUWAeKSGbcmGl823rTIDi1XLcANo/n8TnGJX/IncfD1h7Iq/9LGZcGDSsTLgjkQkIvL
	1vh80V8pKeiPk2X72bxXrJBxGbJbS+U7Y6FleyGmFQXYF0Iz8L0GwNvl58qu7r9viP6Vvf9fNu5
	t31Qk1uZ8FwlvZxo7xifZEJ4IAdUL6xaT6csIQs266+su6wyKTcWTr/jbGCzm/X25r0KEK+8jrG
	qjhwP1NuftETBi8B3djXDi71Omyjk8oIfLEL6uZnsyd+8jhjMYZ2j53CENVS4mb46kwJJ4i/7i7
	LtYkAooCtpr/WSEhZ3gslFOOGC3R0yp6MJjc3DrKEfReYQ8ossOcWKEk7cKf227vJgMawrL353w
	pFEFSpx6xSu4E27fj9+aqzA04P+uQZTBJyuS57fgqh41CPQS/JLJ2i0cppi4AdxXXhhfCtYgkW4
	1d5tyKd38DEXJE2+IiI6RIurvVvQavcAKWM=
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr16246552a91.20.1798622981181;
        Wed, 30 Dec 2026 01:29:41 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34921689a91.2.2026.12.30.01.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:40 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jean-Christophe Trotin <jean-christophe.trotin@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] media: sti: hva: unregister video device before releasing m2m_dev
Date: Wed, 30 Dec 2026 17:29:35 +0800
Message-ID: <20261230092935.1506587-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

hva_unregister_device() calls v4l2_m2m_release(hva->m2m_dev) before
video_unregister_device(hva->vdev), and hva_open() initializes its m2m
context without serializing against teardown. A concurrent open() can
enter hva_open() and pass the freed m2m_dev to v4l2_m2m_ctx_init(),
causing a use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  hva_release

Unregister the video device before tearing down hva->m2m_dev, detach and
clear hva->m2m_dev under hva->lock, and hold hva->lock across
v4l2_m2m_ctx_init() in hva_open() while checking video_is_registered()
and hva->m2m_dev so in-flight open() calls past v4l2_open() cannot bind
to a released m2m_dev.

In addition, hva_remove() destroyed hva->work_queue only after
hva_unregister_device() had released hva->m2m_dev. hva_device_run()
queues ctx->run_work on hva->work_queue, and hva_run_work() finishes with
v4l2_m2m_job_finish(ctx->hva_dev->m2m_dev, ...), reading hva->m2m_dev
without hva->lock. A job that is still queued or running when the device
is removed could therefore see the NULL hva->m2m_dev or use the freed
m2m_dev. Pause m2m scheduling with v4l2_m2m_suspend() and destroy
hva->work_queue after unregistering the video device and before releasing
m2m_dev, so no new run_work can be queued and any in-flight
hva_run_work() completes while m2m_dev is still valid.

Note that file descriptors already opened before unregistration (or an
open() thread delayed until after remove frees the devm-allocated
hva_dev) still require converting driver state to a reference-counted
V4L2 release callback, which is left for a separate patch.

Fixes: 57b2c0628b60 ("[media] st-hva: multi-format video encoder V4L2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Suspend m2m scheduling via v4l2_m2m_suspend() and destroy
  hva->work_queue in hva_unregister_device() after
  video_unregister_device() and before hva->m2m_dev is cleared and
  released, instead of destroying the workqueue in hva_remove() after
  hva_unregister_device(), so no new run_work can be queued and an
  in-flight hva_run_work() cannot pass a NULL or freed m2m_dev to
  v4l2_m2m_job_finish(). Reported by Sashiko.
- v2: https://lore.kernel.org/r/20261230064437.1395899-1-0xbeac@gmail.com

Changes in v2:
- Detach and clear hva->m2m_dev under hva->lock in
  hva_unregister_device(), and check video_is_registered() and
  hva->m2m_dev under hva->lock across v4l2_m2m_ctx_init() in hva_open()
  to close the race with in-flight v4l2_open() calls.
- Clarify the remaining devm lifetime limitation in the commit message.
- v1: https://lore.kernel.org/r/20261229044919.2618443-1-0xbeac@gmail.com

Notes:
  Compile-tested with W=1 on x86_64 with COMPILE_TEST (0 warnings) and
  re-verified under KASAN in QEMU with mocked registers (10/10
  iterations, 0 KASAN errors). Not tested on physical STi hardware.

 drivers/media/platform/st/sti/hva/hva-v4l2.c | 34 +++++++++++++++++---
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/st/sti/hva/hva-v4l2.c b/drivers/media/platform/st/sti/hva/hva-v4l2.c
index 47d84b0..41f2eac 100644
--- a/drivers/media/platform/st/sti/hva/hva-v4l2.c
+++ b/drivers/media/platform/st/sti/hva/hva-v4l2.c
@@ -1186,9 +1186,17 @@ static int hva_open(struct file *file)
 
 	mutex_init(&ctx->lock);
 
+	mutex_lock(&hva->lock);
+	if (!video_is_registered(video_devdata(file)) || !hva->m2m_dev) {
+		mutex_unlock(&hva->lock);
+		ret = -ENODEV;
+		goto err_ctrls;
+	}
+
 	ctx->fh.m2m_ctx = v4l2_m2m_ctx_init(hva->m2m_dev, ctx,
 					    &hva_queue_init);
 	if (IS_ERR(ctx->fh.m2m_ctx)) {
+		mutex_unlock(&hva->lock);
 		ret = PTR_ERR(ctx->fh.m2m_ctx);
 		dev_err(dev, "%s failed to initialize m2m context (%d)\n",
 			HVA_PREFIX, ret);
@@ -1197,7 +1205,6 @@ static int hva_open(struct file *file)
 	}
 
 	/* set the instance name */
-	mutex_lock(&hva->lock);
 	hva->instance_id++;
 	snprintf(ctx->name, sizeof(ctx->name), "[%3d:----]",
 		 hva->instance_id);
@@ -1333,13 +1340,32 @@ err:
 
 static void hva_unregister_device(struct hva_dev *hva)
 {
+	struct v4l2_m2m_dev *m2m_dev;
+
 	if (!hva)
 		return;
 
+	video_unregister_device(hva->vdev);
+
+	/*
+	 * Pause m2m scheduling and wait for any running job to finish before
+	 * destroying the workqueue and releasing m2m_dev, so no new run_work
+	 * can be queued and no in-flight hva_run_work() can pass a NULL or
+	 * freed m2m_dev to v4l2_m2m_job_finish().
+	 */
 	if (hva->m2m_dev)
-		v4l2_m2m_release(hva->m2m_dev);
+		v4l2_m2m_suspend(hva->m2m_dev);
 
-	video_unregister_device(hva->vdev);
+	destroy_workqueue(hva->work_queue);
+	hva->work_queue = NULL;
+
+	mutex_lock(&hva->lock);
+	m2m_dev = hva->m2m_dev;
+	hva->m2m_dev = NULL;
+	mutex_unlock(&hva->lock);
+
+	if (m2m_dev)
+		v4l2_m2m_release(m2m_dev);
 }
 
 static int hva_probe(struct platform_device *pdev)
@@ -1425,8 +1451,6 @@ static void hva_remove(struct platform_device *pdev)
 
 	hva_unregister_device(hva);
 
-	destroy_workqueue(hva->work_queue);
-
 	hva_hw_remove(hva);
 
 #ifdef CONFIG_VIDEO_STI_HVA_DEBUGFS

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

