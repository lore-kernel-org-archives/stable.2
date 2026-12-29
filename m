Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538022;
	b=QAtF/zRcHiM3Mrj/eKkGghcq1u5CiDEXTBSoPgbg9kax3Cp5BUJYL5JisqPsqHr88niR
	 rrLh9vQaKdakHJmPcsjexdGS08csDtGZg4v8OX1mvqjHHGA8FuxEL47DBYodM08JEcpw2
	 /+Pe7860hJTmEuvtPiW+U2UwCin4T860P1K/EBkKQ2qSYEmGoRRUmhrpDG5TkuyZpXNeL
	 YQBsYJjX2yknKEWceeObqsRxkyJOIWY+QudFE/GVcfO1M/aWXNxx/ULAngxuBYXnFsXRC
	 qu82h+tYFIUmlnsymKSNNIh8CuiRfUgWHUH81kYSriTqA0Rq1eKNXbVh+POCkchyktQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MHNqRJYM8Em3kXng9EyZ5fSP4jyMb7R9nzWko4WghQk=;
	b=rCwTbB1TDx5OTD4I0gDsiMkirQ7559f9TqfWYaj6sRMakSV3nGw7/8ivaL39TE5XYqkz
	 zK+cSKXaWREuYKhPtqIps+0exV/8dITLs08Q9ByVpcg9G2tX7J7ifvuHl9ZwubMGa2ZYv
	 wJc05xnuSoPPs+iI0vz/08nRg91PqrPDRNVVMs2G1UTg1/F0qd24/VeqbhGlhBWLQk+Pz
	 tfj4oGCaDSqoFubvaZcnOVnvkvYD1xtbL6UCSlw1RSX+9TogiFiftQoRo4H/FZUY76cbL
	 I9gxNZuplYvxxMCQtFodlF8XugwKVh8OcF251KaHAyRYnPdt9IRs/QRLCN7zSQi0I+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBznPFXS;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE21606A68B
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE21606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBznPFXS
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd69954c755so4699145a12.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538021; x=1799142821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHNqRJYM8Em3kXng9EyZ5fSP4jyMb7R9nzWko4WghQk=;
        b=LBznPFXSF3l7t83UhjgJc/OeOJk0PQAzCDIkQBTCA2dBcgzx04Wtv4BR9Ej8vxTvar
         hRSef7chRLcLyN2EkDdlIz5VNhGZsw8uf5gqBf/c6aAuSDRB0GW5YdkD6GLO3pXJrEhi
         G/3FRYuuRbxjTxnCb2dY/mWdKsUitBl+0PUxm4SKDJlTRxFjghPcZNgO24ZiE3145gN9
         9iV1GucFKa8frtewEJiczrmx0mjyYkgv+RLV/A5XLS1DCLl4miNzPKZIjnn90KtzNqG+
         nyN0fR0hommyY+hoH48+ytPfyO+eNoO98yZU0pVxG1tXbSHGvTHRfHUpDhmiO35Tv18t
         pyyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538021; x=1799142821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHNqRJYM8Em3kXng9EyZ5fSP4jyMb7R9nzWko4WghQk=;
        b=hawBpy42VmEW2EXZK3dWJ46fvcT+rW9wz8TbSDXkrdU89Futrq6kpyV0vjbIeFQFMa
         u2T+VeeINDYjSep5yQHqn7K3HUfD3klM7FDV5u8ZuabGqNC2ybBPcsaStSnOfAB2gLF7
         hUtC5v9SUOO84JjyTaYPl+8ZO5llWEpz+0lh4GTocgn5DCEhCB45jPevDRtDTp63veHJ
         GHf9zUbbDhodB+eOvE//v045gBoDPgS/RAc9RTGX8q8ZtbcV+XIL0r+gQjEcPKXHHwNX
         GBabr2AsCl5ax5pYpxTwdYc7GwNV979tlJMhZckwsy6lANOdG+XKoP7DiLuOJmwg95Fq
         zTIw==
X-Forwarded-Encrypted: i=1; AL+hErHkwRwP6xjqUpWR+oPwH47ZOm0y0b/Z0FIXWoIS+63U6z21lo0FvGNgge4UiGsedXTvMMHEds4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+tUGQ6PKmJ3Tqr+OuKR72j01nD1kjsOF8QzS+AmgWGs4y0DBa
	t5LOrTdk/V9WmrXLZdIxVTKGSahY8ud4ECBbkbuPREfGz5y7MFpFlGem
X-Gm-Gg: AZFdTZehZgtrRzKUvoHVj4rJYNBaG78edufdBrUDtxS1/dsi0XO2pOayKolUI3K0KER
	xvAiTeTEBMPYthr8CeN2fEjfcxSbvhw5fJVGAjhWfxPpn+dXJNKTYlrrGHb/vRZbV/gDMdLiVMD
	BwCVJMKREiCVqDZXsVmns+CrKbh1A9uYfV9IW+bFAjGUYYWbddV24x3lzLaHPe642Le1SC8u/Yg
	cPwEsm3kT1V9QBAzE+Oqxu/3trUFJJ6jtW6l7xx0gm/H+cW8mRBbhiFzQXnQ+W4Mp/0cQ4wItjH
	Mr0cnA3qd28wnSLXxBiQ+BnTJjYzdnRVCr92oOEhQYhKT59QCKbUrxGcfOYJGW8HfbivkfGbF4E
	5d+4AcotlN2bL1q2vFyOzIz9Vh5frUVcqPncFkGki9C9u8BgQzcIQHKpmIsYvlTWcVqTR/6IvH8
	kCOG3LXd5YEZ9JoAB9Xj7GotSK9HXve4FgOEMyeqpXVJ59nkT6Vizv1gGMDtivFLJL11dX4qaKw
	UGYsXEVI6iYBt/vdoQ+cCGc0qeq7B4hhKHyzoCrtYzvmqlSHQbSkXPV6oXgH/VOZv98+W+JCjBv
	7l7QJyl2SK8xNlMvnEn7AXJsxDUqonlzMuSzHBJLywBwX6sP1wfDn1b6eZZv5YGx
X-Received: by 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr16770897a91.19.1798538021296;
        Tue, 29 Dec 2026 01:53:41 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm46583345a91.14.2026.12.29.01.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:53:40 -0800 (PST)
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
Subject: [PATCH v2] drm/etnaviv: quiesce GPU and disable IRQ before destroying workqueue
Date: Tue, 29 Dec 2026 17:53:35 +0800
Message-ID: <20261229095335.2923222-1-0xbeac@gmail.com>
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
and enable it at the end of etnaviv_gpu_bind() once gpu->wq is ready.
In etnaviv_gpu_unbind(), stop irq_handler() from re-arming scheduler
timeout work via drm_sched_fault() and call etnaviv_sched_fini(), then
wait (bounded by a timeout) with gpu->irq still enabled for active
events in gpu->event_bitmap to complete so completion interrupts can
release event_alloc() runtime PM references and scheduler credits.
Disable the IRQ and flush gpu->wq before halting the GPU with
etnaviv_gpu_hw_suspend() (also covering power/control=on where runtime
suspend does not run) in both CONFIG_PM and !CONFIG_PM builds,
resetting the GPU and aborting any remaining events if the wait times
out or the GPU faulted so suspend can halt the GPU and disable clocks,
and destroy gpu->wq only afterward.

The issue was found with an experimental static analysis tool we are
developing, confirmed by manual code review, and reproduced under KASAN
in QEMU with mocked hardware registers.

Fixes: a7790d78092e ("drm/etnaviv: move workqueue to be per GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Guard drm_sched_fault() with gpu->unbinding and synchronize_irq()
  before etnaviv_sched_fini() so an MMU fault cannot re-arm scheduler
  timeout work after the scheduler is torn down.
- Wait up to 1s with gpu->irq enabled for active events in
  gpu->event_bitmap to complete so in-flight jobs can release
  event_alloc() runtime PM references and scheduler credits before
  suspend.
- Disable gpu->irq, flush gpu->wq, and call etnaviv_gpu_hw_suspend()
  explicitly (also halting the FE when power/control=on pins runtime PM
  active) before suspend/clock disable in both CONFIG_PM and !CONFIG_PM
  builds, resetting the GPU and aborting remaining events (signaling
  fences with -ECANCELED and dropping submit/PM references) on timeout
  or fault, and destroy gpu->wq only afterward.
- Describe how the issue was found and verified.

v1: https://lore.kernel.org/r/20261229044906.2618216-1-0xbeac@gmail.com

This conflicts textually with patch 4/9 of Christian Gmeiner's
"Report GPU clock changes to userspace" v3 series. I can rebase on top
of it if preferred.

Notes:
  Compile-tested with `make W=1 drivers/gpu/drm/etnaviv/etnaviv_gpu.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN
  QEMU guest using an out-of-tree test module with mocked GPU
  registers, and verified 10/10 iterations pass cleanly across idle
  unbind, in-flight job completion, hung-job timeout recovery, and
  power/control=on (pm_runtime_forbid) scenarios. Not tested on
  physical Vivante GPU hardware.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 74 ++++++++++++++++++++++++---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h |  1 +
 2 files changed, 69 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 9faf528..18c12f6 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1597,7 +1597,8 @@ static irqreturn_t irq_handler(int irq, void *data)
 		if (intr & VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION) {
 			dump_mmu_fault(gpu);
 			gpu->state = ETNA_GPU_STATE_FAULT;
-			drm_sched_fault(&gpu->sched);
+			if (!READ_ONCE(gpu->unbinding))
+				drm_sched_fault(&gpu->sched);
 			intr &= ~VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION;
 		}
 
@@ -1834,6 +1835,8 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	init_waitqueue_head(&gpu->fence_event);
 
 	priv->gpu[priv->num_gpus++] = gpu;
+	WRITE_ONCE(gpu->unbinding, false);
+	enable_irq(gpu->irq);
 
 	return 0;
 
@@ -1850,6 +1853,55 @@ out_thermal:
 	return ret;
 }
 
+static void etnaviv_gpu_abort_events(struct etnaviv_gpu *gpu)
+{
+	unsigned int i;
+
+	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
+		struct dma_fence *fence = gpu->event[i].fence;
+
+		gpu->event[i].fence = NULL;
+		if (fence) {
+			dma_fence_set_error(fence, -ECANCELED);
+			dma_fence_signal(fence);
+		}
+		if (gpu->event[i].submit) {
+			etnaviv_submit_put(gpu->event[i].submit);
+			gpu->event[i].submit = NULL;
+		}
+		gpu->event[i].sync_point = NULL;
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
+	 * runtime PM references and scheduler credits.
+	 */
+	while (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) &&
+	       time_is_after_jiffies(timeout))
+		usleep_range(1000, 2000);
+
+	disable_irq(gpu->irq);
+	flush_workqueue(gpu->wq);
+
+	if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) ||
+	    gpu->state == ETNA_GPU_STATE_FAULT) {
+		if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS))
+			dev_warn(gpu->dev,
+				 "timed out waiting for GPU events during unbind, resetting\n");
+		mutex_lock(&gpu->lock);
+		etnaviv_hw_reset(gpu);
+		mutex_unlock(&gpu->lock);
+		etnaviv_gpu_abort_events(gpu);
+	}
+}
+
 static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	void *data)
 {
@@ -1857,18 +1909,28 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
-	destroy_workqueue(gpu->wq);
-
+	WRITE_ONCE(gpu->unbinding, true);
+	synchronize_irq(gpu->irq);
 	etnaviv_sched_fini(gpu);
 
 	if (IS_ENABLED(CONFIG_PM)) {
-		pm_runtime_get_sync(gpu->dev);
-		pm_runtime_put_sync_suspend(gpu->dev);
+		if (!pm_runtime_resume_and_get(gpu->dev)) {
+			etnaviv_gpu_quiesce(gpu);
+			etnaviv_gpu_hw_suspend(gpu);
+			pm_runtime_put_sync_suspend(gpu->dev);
+		} else {
+			disable_irq(gpu->irq);
+			cancel_work_sync(&gpu->sync_point_work);
+			etnaviv_gpu_abort_events(gpu);
+		}
 	} else {
+		etnaviv_gpu_quiesce(gpu);
 		etnaviv_gpu_hw_suspend(gpu);
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
+	destroy_workqueue(gpu->wq);
+
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
 
@@ -1931,7 +1993,7 @@ static int etnaviv_gpu_platform_probe(struct platform_device *pdev)
 	if (gpu->irq < 0)
 		return gpu->irq;
 
-	err = devm_request_irq(dev, gpu->irq, irq_handler, 0,
+	err = devm_request_irq(dev, gpu->irq, irq_handler, IRQF_NO_AUTOEN,
 			       dev_name(dev), gpu);
 	if (err) {
 		dev_err(dev, "failed to request IRQ%u: %d\n", gpu->irq, err);
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591..f8242ba 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -150,6 +150,7 @@ struct etnaviv_gpu {
 
 	void __iomem *mmio;
 	int irq;
+	bool unbinding;
 
 	struct etnaviv_iommu_context *mmu_context;
 	unsigned int flush_seq;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

