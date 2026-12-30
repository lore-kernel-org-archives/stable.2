Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622976;
	b=RymKcVRLtx3MhppVQuzGNv/hXy9+OszA5kzsAVa3h/O4CbxRcWZjfEiDEHN+Oe5pHqu1
	 LSgCdZI5IMgSzI+ioOoxb48i22woQRS5t79ohnvg1yEaT8BgAsYfsAgy7wMzYK0tUln5Q
	 lK1u+se2FEi+6DkO1vHexEp1KZiWukeh06tEKvyHHYz/4t3kP5/zLVz3be/i17QI042n8
	 v+0nDg6NAF13ubxmKa4F161HyXfAd4vd2D9xhSb3CK3w935qZeqT52667mABUf4a9mDR9
	 o4x3xe/h1K0mEnkfhyuhKkFjjMArzg/6r/oWPo/ilXo6iXA+QYPdVMBOOpIXoyX+Yjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=amGJammFvEF09a/wBIugRLyikOAV4m+SC1Ycb65hfLA=;
	b=YDiSdxyqerG9qnxE9ggocngwdWl7basoiuCrHIkV1cEIKDhSQ8E03FlFTyPfzkDNKObu
	 mGHx3GsExy1mEoGcMu9jl0O9GBf0nSMuTF0Z/HtDT4x36X2vYTRS3RY/TLCDpYL7+l2NF
	 MuU+R3hebKTsiiIF3HTXYAwX5Nms4biEIqeEcQwB1LALHsnstPsK/NZ/tVcnhlw+MJX/5
	 lFTUCcxqAhIeNBMiWmRLGpsYQRTiN5lTqwv60YvvDxbeDQWufwrOjM5kszWuk2q2h3Y9+
	 D2UzNYWh5d3AnXyKtUAcrS0pjgzJOjrCqzq3Y4+sQSr4UYLkmAG7iikKQj9tQSdUTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDhaZePg;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D844606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D844606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDhaZePg
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f76f7542edso49748995ad.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622975; x=1799227775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=amGJammFvEF09a/wBIugRLyikOAV4m+SC1Ycb65hfLA=;
        b=nDhaZePgXWxiCp/6MAngjXMXPmZ81JszStaxMZ7E4qc4Z1wmn+g0Usqfi5KfbKpfJ3
         bebRkQji0C3SUR6HaonU/hsCJVw+CDtgGNCcq7JemqfZp/3WaxC7LrpU1UnzMOuPyhZB
         TjNCpp2tolgZ9S2Zwvr5NFcSODSukvLgtD4y3p5YIcDRRGztSjH0hzjv0pPJTSZ/4Jwf
         8BRGDTzfvO4EMeif1SBVC4GLv1+rl995PbPvPQCB4X7vHoJ7RTNcEytQMKb/iVTyJzyx
         YqGLRxRT1B1EzsOrwYNIqeJNazo6B9ulD7sQHKe6XKEmaik0VNS5ExfIpmk7waK7CFQz
         0l5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622975; x=1799227775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amGJammFvEF09a/wBIugRLyikOAV4m+SC1Ycb65hfLA=;
        b=Xybe2ddxYJYvzkh5lqwG5wEKKjE9c0Gns47ImAh2Eu2C+c4kapIIgv3WrbDMkO2K0Q
         DeXNHT763/gZbf/0ddDv1xkQMdEGJ3HW0UHdy6oy7xDwLHYTwLN7alu+Lah+WCu7otLV
         ihPHhcUYeAE+pQY2f0Ek3nbcHVFZRSUk6Jr9mJCgB+4UonR/AD5OA7FTrDoeQri9dP2k
         UYuUIgj6ZR7oWz2V1hagdIpHGh3jBki9veasdSuRClBHvADfNfEexR1lyF90XzgTUH0O
         E18RhubD5NFIVD1BMJEwO2L+14oEB9p1YVkwV/ZNjEhFi1UZq8QQWn9WdcJoIbPAlwKK
         bnCA==
X-Forwarded-Encrypted: i=1; AL+hErEy7k34yGdmOXAj+DQlKfXF9w/NDP7Lyppt4kVxCPfmzY6eFreZbAxHR5p6b0gg44r7/1dP8qo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd98CfnKaC6k8qWF41F0Bu/SF2U7zllmyUTW6wIa2TYedHrCIf
	JY81/50D8GA0G92j0keeQkbhy0qzuaGf6CSiztELy7LQ1mPG28A2AAaa
X-Gm-Gg: AZFdTZcAJ5M5gej8Zzm8SgUiIKyEcgYaFGcUQ0aXvQLpTG7QULU5Pp969VnVc9+5Ak3
	KEKdD5o8VaJoqbnPHiDK7kOW16vhsJ+ogzgcEE5OoKYNEoB71YXEOV0GK8c0js8L4ZAw/HTH+qy
	KYYEl6/QdmQTV+YSm3c7I6cvhg/TQZDr9zWGhoDbEo7cyGkRkYMQFcda5NXxQ7KNbRVIsP33M53
	JG77dqEo3NUe5rcWnRQ7KTKQzXLLQ+oNXuBtP0vnFIg+EZdqCKy8C/LUdFMTYXOwicdLrLZvD1D
	iaGHk10xkCsUrjwMDjc1MOO/iKBQf271x4l2EKauwuUuyiIMnvkzzvKvruR1Jhocc0gPZH7dKwR
	Yz85Nx6beR55kKh5Z9Zmgs8/Rpma5uD6OzO6igamRJlYSzSQ8FXwFK8l+FAB4ZmVexQaiNUU14E
	Xau1+nfeLH+4zzKAZuM8yRWaLcCLODaGe81qp0e5xzZzGcINVI8EM96x3/i2ZVwShN30Lz6S8DD
	bo7jjxMDj0i688gm7KgHrpL30n9wOi2X3msHb5C77NbP0vlG5+OiUO/u9e0TbCxqrzNPbiIVPDg
	6nP4/pQbflZ4lDam2tYY8gkK/47Yt5wwlN8=
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f7abdb1511mr160737985ad.36.1798622974663;
        Wed, 30 Dec 2026 01:29:34 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm201616455ad.57.2026.12.30.01.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:34 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4] drm/etnaviv: quiesce GPU and disable IRQ before destroying workqueue
Date: Wed, 30 Dec 2026 17:29:28 +0800
Message-ID: <20261230092928.1506460-1-0xbeac@gmail.com>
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

etnaviv_gpu_platform_probe() registers irq_handler() via
devm_request_irq() with the interrupt enabled by default, while gpu->wq
is only allocated in etnaviv_gpu_bind() and is destroyed as the very
first step of etnaviv_gpu_unbind() before stopping the scheduler,
draining in-flight jobs, suspending the hardware, or disabling the IRQ.

If a sync-point interrupt fires during unbind after gpu->wq has been
destroyed, irq_handler() calls queue_work(gpu->wq, &gpu->sync_point_work)
and triggers a workqueue slab-use-after-free:

  BUG: KASAN: slab-use-after-free in __queue_work
  Call Trace:
   __queue_work
   queue_work_on
   irq_handler
   ...
   etnaviv_gpu_unbind

Request gpu->irq with IRQF_NO_AUTOEN in etnaviv_gpu_platform_probe()
and enable it at the end of etnaviv_gpu_init() once gpu->wq is ready
and the hardware has been initialized while clocked, avoiding any
runtime PM usage in etnaviv_gpu_bind().

During etnaviv_gpu_unbind(), reject new job pushes/runs/hang resets and
stop the scheduler workqueues (drm_sched_wqueue_stop() and
cancel_delayed_work_sync(&gpu->sched.work_tdr)) before quiescing the
GPU so no concurrent submission or event_alloc() can race with teardown.
Then wait briefly for in-flight events to finish (exiting early on MMU
fault), mask VIVS_HI_INTR_ENBL, disable gpu->irq, flush gpu->wq without
restarting the FE, reset the GPU and abort any remaining events on
timeout or fault, and halt the FE before tearing down the scheduler
(with .cancel_job implemented to signal and free pending jobs),
suspending/disabling clocks, resetting gpu->state to
ETNA_GPU_STATE_UNKNOWN for clean rebind, and destroying gpu->wq. Also
ensure clocks are disabled on platform removal if the device remained
runtime-active.

The issue was found with a static analysis tool, confirmed by manual
code review, and reproduced under KASAN in QEMU with mocked hardware
registers.

Fixes: a7790d78092e ("drm/etnaviv: move workqueue to be per GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v4:
- Stop the scheduler workqueues with drm_sched_wqueue_stop() and cancel
  work_tdr before quiescing/aborting events in etnaviv_gpu_unbind(),
  eliminating the race with concurrent work_run_job -> event_alloc()
  and removing the redundant unbinding check from etnaviv_gpu_submit()
  (Sashiko).
- Drop the extra dma_fence_get()/dma_fence_put() refcounting on
  gpu->event[].fence (which raced between irq_handler() and
  etnaviv_gpu_recover_hang()) and let etnaviv_sched_cancel_job() inside
  drm_sched_fini() signal and free remaining job fences once the
  scheduler and IRQ are stopped (Sashiko).
- Move enable_irq(gpu->irq) to the end of etnaviv_gpu_init() (guarded by
  gpu->irq_enabled) and remove the runtime PM resume/autosuspend cycle
  from etnaviv_gpu_bind() so commit 448406eaf6c2 ("drm/etnaviv: avoid
  runtime PM usage in etnaviv_gpu_bind") is preserved and gpu->state is
  not prematurely advanced to ETNA_GPU_STATE_IDENTIFIED; reset
  gpu->state to ETNA_GPU_STATE_UNKNOWN on unbind for clean rebind
  (Sashiko).
- Keep etnaviv_gpu_rpm_suspend()'s idle and credit checks active until
  gpu->irq_enabled is cleared in etnaviv_gpu_quiesce(), and cancel
  sync_point_work with cancel_work_sync() in the suspended fallback
  branch instead of flushing it with clocks off.
- Drop etnaviv_gpu_isolate(), which skipped VIVS_MMUv2_AHB_CONTROL_RESET
  on ETNA_SEC_KERNEL cores and left ISOLATE_GPU | SOFT_RESET latched
  across rebind on platforms without an external reset (Sashiko).
- Use WRITE_ONCE() for gpu->state = ETNA_GPU_STATE_FAULT in
  irq_handler() to pair with READ_ONCE(gpu->state) in
  etnaviv_gpu_quiesce() (Sashiko).
- v3: https://lore.kernel.org/r/20261230064426.1395786-1-0xbeac@gmail.com
- v2: https://lore.kernel.org/r/20261229095335.2923222-1-0xbeac@gmail.com
- v1: https://lore.kernel.org/r/20261229044906.2618216-1-0xbeac@gmail.com

This conflicts textually with patch 4/9 of Christian Gmeiner's
"Report GPU clock changes to userspace" v3 series. I can rebase on top
of it if preferred.

Notes:
  Compile-tested with `make W=1 drivers/gpu/drm/etnaviv/` (x86_64 with
  CONFIG_COMPILE_TEST=y) under both CONFIG_PM=y and CONFIG_PM=n
  (0 warnings), and re-verified under KASAN in QEMU with mocked
  registers (10/10 iterations across idle, in-flight completing, hung
  timeout + cancel_job, power/control=on, and MMU fault + component
  rebind modes, 0 KASAN errors). Not tested on physical Vivante
  hardware.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c   | 148 ++++++++++++++++++++----
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h   |   2 +
 drivers/gpu/drm/etnaviv/etnaviv_sched.c |  28 +++++
 3 files changed, 158 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 9faf528..8ad3de3 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -939,6 +939,9 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 	etnaviv_gpu_hw_init(gpu);
 	mutex_unlock(&gpu->lock);
 
+	WRITE_ONCE(gpu->irq_enabled, true);
+	enable_irq(gpu->irq);
+
 	pm_runtime_mark_last_busy(gpu->dev);
 	pm_runtime_put_autosuspend(gpu->dev);
 
@@ -1483,7 +1486,8 @@ static void sync_point_worker(struct work_struct *work)
 	event_free(gpu, gpu->sync_point_event);
 
 	/* restart FE last to avoid GPU and IRQ racing against this worker */
-	etnaviv_gpu_start_fe(gpu, addr + 2, 2);
+	if (READ_ONCE(gpu->irq_enabled))
+		etnaviv_gpu_start_fe(gpu, addr + 2, 2);
 }
 
 void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
@@ -1596,8 +1600,9 @@ static irqreturn_t irq_handler(int irq, void *data)
 
 		if (intr & VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION) {
 			dump_mmu_fault(gpu);
-			gpu->state = ETNA_GPU_STATE_FAULT;
-			drm_sched_fault(&gpu->sched);
+			WRITE_ONCE(gpu->state, ETNA_GPU_STATE_FAULT);
+			if (!READ_ONCE(gpu->unbinding))
+				drm_sched_fault(&gpu->sched);
 			intr &= ~VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION;
 		}
 
@@ -1833,6 +1838,10 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	INIT_WORK(&gpu->sync_point_work, sync_point_worker);
 	init_waitqueue_head(&gpu->fence_event);
 
+	mutex_lock(&gpu->sched_lock);
+	WRITE_ONCE(gpu->unbinding, false);
+	mutex_unlock(&gpu->sched_lock);
+
 	priv->gpu[priv->num_gpus++] = gpu;
 
 	return 0;
@@ -1850,27 +1859,119 @@ out_thermal:
 	return ret;
 }
 
+static void etnaviv_gpu_abort_events(struct etnaviv_gpu *gpu)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&gpu->lock);
+
+	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
+		struct etnaviv_gem_submit *submit = gpu->event[i].submit;
+
+		gpu->event[i].fence = NULL;
+		gpu->event[i].submit = NULL;
+		gpu->event[i].sync_point = NULL;
+
+		if (submit)
+			etnaviv_submit_put(submit);
+		event_free(gpu, i);
+	}
+}
+
+static void etnaviv_gpu_quiesce(struct etnaviv_gpu *gpu)
+{
+	unsigned long timeout = jiffies + msecs_to_jiffies(1000);
+
+	/*
+	 * Wait for already-submitted jobs to complete while gpu->irq is
+	 * still enabled, so completion IRQs can release event_alloc()
+	 * runtime PM references and signal scheduler fences.
+	 */
+	while (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) &&
+	       READ_ONCE(gpu->state) != ETNA_GPU_STATE_FAULT &&
+	       time_is_after_jiffies(timeout))
+		usleep_range(1000, 2000);
+
+	WRITE_ONCE(gpu->irq_enabled, false);
+	gpu_write(gpu, VIVS_HI_INTR_ENBL, 0);
+	disable_irq(gpu->irq);
+	flush_workqueue(gpu->wq);
+
+	if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) ||
+	    READ_ONCE(gpu->state) == ETNA_GPU_STATE_FAULT) {
+		if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) &&
+		    READ_ONCE(gpu->state) != ETNA_GPU_STATE_FAULT)
+			dev_warn(gpu->dev,
+				 "timed out waiting for GPU events during unbind, resetting\n");
+		mutex_lock(&gpu->lock);
+		etnaviv_hw_reset(gpu);
+		etnaviv_gpu_abort_events(gpu);
+		mutex_unlock(&gpu->lock);
+	}
+
+	etnaviv_gpu_hw_suspend(gpu);
+	gpu_read(gpu, VIVS_HI_INTR_ACKNOWLEDGE);
+}
+
 static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	void *data)
 {
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
+	bool pm_tried = false, pm_held = false;
 
 	DBG("%s", dev_name(gpu->dev));
 
-	destroy_workqueue(gpu->wq);
+	mutex_lock(&gpu->sched_lock);
+	WRITE_ONCE(gpu->unbinding, true);
+	mutex_unlock(&gpu->sched_lock);
+
+	drm_sched_wqueue_stop(&gpu->sched);
+	if (READ_ONCE(gpu->irq_enabled))
+		synchronize_irq(gpu->irq);
+	cancel_delayed_work_sync(&gpu->sched.work_tdr);
+	drm_sched_wqueue_stop(&gpu->sched);
+
+	if (READ_ONCE(gpu->irq_enabled)) {
+		if (IS_ENABLED(CONFIG_PM)) {
+			pm_tried = true;
+			pm_held = !pm_runtime_resume_and_get(gpu->dev);
+			if (pm_held || !pm_runtime_status_suspended(gpu->dev)) {
+				etnaviv_gpu_quiesce(gpu);
+			} else {
+				WRITE_ONCE(gpu->irq_enabled, false);
+				disable_irq(gpu->irq);
+				cancel_work_sync(&gpu->sync_point_work);
+				mutex_lock(&gpu->lock);
+				etnaviv_gpu_abort_events(gpu);
+				mutex_unlock(&gpu->lock);
+			}
+		} else {
+			etnaviv_gpu_quiesce(gpu);
+		}
+	}
 
 	etnaviv_sched_fini(gpu);
 
 	if (IS_ENABLED(CONFIG_PM)) {
-		pm_runtime_get_sync(gpu->dev);
-		pm_runtime_put_sync_suspend(gpu->dev);
+		if (pm_held) {
+			pm_runtime_put_sync_suspend(gpu->dev);
+		} else if (!pm_tried &&
+			   !pm_runtime_status_suspended(gpu->dev)) {
+			if (!pm_runtime_resume_and_get(gpu->dev))
+				pm_runtime_put_sync_suspend(gpu->dev);
+		}
 	} else {
 		etnaviv_gpu_hw_suspend(gpu);
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
-	if (gpu->mmu_context)
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+	destroy_workqueue(gpu->wq);
+
+	if (gpu->mmu_context) {
 		etnaviv_iommu_context_put(gpu->mmu_context);
+		gpu->mmu_context = NULL;
+	}
 
 	etnaviv_cmdbuf_free(&gpu->buffer);
 	etnaviv_iommu_global_fini(gpu);
@@ -1931,7 +2032,7 @@ static int etnaviv_gpu_platform_probe(struct platform_device *pdev)
 	if (gpu->irq < 0)
 		return gpu->irq;
 
-	err = devm_request_irq(dev, gpu->irq, irq_handler, 0,
+	err = devm_request_irq(dev, gpu->irq, irq_handler, IRQF_NO_AUTOEN,
 			       dev_name(dev), gpu);
 	if (err) {
 		dev_err(dev, "failed to request IRQ%u: %d\n", gpu->irq, err);
@@ -1988,6 +2089,10 @@ static void etnaviv_gpu_platform_remove(struct platform_device *pdev)
 
 	component_del(&pdev->dev, &gpu_ops);
 	pm_runtime_disable(&pdev->dev);
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(&pdev->dev)) {
+		etnaviv_gpu_clk_disable(gpu);
+		pm_runtime_set_suspended(&pdev->dev);
+	}
 
 	mutex_destroy(&gpu->lock);
 	mutex_destroy(&gpu->sched_lock);
@@ -1998,18 +2103,21 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
 	u32 idle, mask;
 
-	/* If there are any jobs in the HW queue, we're not idle */
-	if (atomic_read(&gpu->sched.credit_count))
-		return -EBUSY;
-
-	/* Check whether the hardware (except FE and MC) is idle */
-	mask = gpu->idle_mask & ~(VIVS_HI_IDLE_STATE_FE |
-				  VIVS_HI_IDLE_STATE_MC);
-	idle = gpu_read(gpu, VIVS_HI_IDLE_STATE) & mask;
-	if (idle != mask) {
-		dev_warn_ratelimited(dev, "GPU not yet idle, mask: 0x%08x\n",
-				     idle);
-		return -EBUSY;
+	if (!READ_ONCE(gpu->unbinding) || READ_ONCE(gpu->irq_enabled)) {
+		/* If there are any jobs in the HW queue, we're not idle */
+		if (atomic_read(&gpu->sched.credit_count))
+			return -EBUSY;
+
+		/* Check whether the hardware (except FE and MC) is idle */
+		mask = gpu->idle_mask & ~(VIVS_HI_IDLE_STATE_FE |
+					  VIVS_HI_IDLE_STATE_MC);
+		idle = gpu_read(gpu, VIVS_HI_IDLE_STATE) & mask;
+		if (idle != mask) {
+			dev_warn_ratelimited(dev,
+					     "GPU not yet idle, mask: 0x%08x\n",
+					     idle);
+			return -EBUSY;
+		}
 	}
 
 	etnaviv_gpu_hw_suspend(gpu);
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591..f14ddd6 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -150,6 +150,8 @@ struct etnaviv_gpu {
 
 	void __iomem *mmio;
 	int irq;
+	bool unbinding;
+	bool irq_enabled;
 
 	struct etnaviv_iommu_context *mmu_context;
 	unsigned int flush_seq;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_sched.c b/drivers/gpu/drm/etnaviv/etnaviv_sched.c
index 3cc50d6..7eed645 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_sched.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_sched.c
@@ -23,6 +23,9 @@ static struct dma_fence *etnaviv_sched_run_job(struct drm_sched_job *sched_job)
 	struct etnaviv_gem_submit *submit = to_etnaviv_submit(sched_job);
 	struct dma_fence *fence = NULL;
 
+	if (unlikely(READ_ONCE(submit->gpu->unbinding)))
+		return ERR_PTR(-ECANCELED);
+
 	if (likely(!sched_job->s_fence->finished.error))
 		fence = etnaviv_gpu_submit(submit);
 	else
@@ -39,6 +42,9 @@ static enum drm_gpu_sched_stat etnaviv_sched_timedout_job(struct drm_sched_job
 	u32 dma_addr, primid = 0;
 	int change;
 
+	if (READ_ONCE(gpu->unbinding))
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+
 	/*
 	 * If the GPU managed to complete this jobs fence, the timeout has
 	 * fired before free-job worker. The timeout is spurious, so bail out.
@@ -98,10 +104,27 @@ static void etnaviv_sched_free_job(struct drm_sched_job *sched_job)
 	etnaviv_submit_put(submit);
 }
 
+static void etnaviv_sched_cancel_job(struct drm_sched_job *sched_job)
+{
+	struct dma_fence *fence = sched_job->s_fence->parent;
+	unsigned long flags;
+
+	if (!fence)
+		return;
+
+	dma_fence_lock_irqsave(fence, flags);
+	if (!dma_fence_is_signaled_locked(fence)) {
+		dma_fence_set_error(fence, -ECANCELED);
+		dma_fence_signal_locked(fence);
+	}
+	dma_fence_unlock_irqrestore(fence, flags);
+}
+
 static const struct drm_sched_backend_ops etnaviv_sched_ops = {
 	.run_job = etnaviv_sched_run_job,
 	.timedout_job = etnaviv_sched_timedout_job,
 	.free_job = etnaviv_sched_free_job,
+	.cancel_job = etnaviv_sched_cancel_job,
 };
 
 int etnaviv_sched_push_job(struct etnaviv_gem_submit *submit)
@@ -116,6 +139,11 @@ int etnaviv_sched_push_job(struct etnaviv_gem_submit *submit)
 	 */
 	mutex_lock(&gpu->sched_lock);
 
+	if (unlikely(READ_ONCE(gpu->unbinding))) {
+		ret = -ENODEV;
+		goto out_unlock;
+	}
+
 	ret = xa_alloc_cyclic(&gpu->user_fences, &submit->out_fence_id,
 			      NULL, xa_limit_32b, &gpu->next_user_fence,
 			      GFP_KERNEL);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

