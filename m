Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519755;
	b=hrNtkUoVzdbXeFeJpG28XJofHobV8OeF7NpmWYQuP7Did8lZEu9uuUqTUAo4nrLSxdEM
	 qd/j/Zz+iCmGRqD7sH46NY/4a2bYgaiB1zkMQgUnncw+S1/I0OPBKhHq8XxPRbf+Vv97r
	 ZGk9NCSc4XRZpqImeEz2v2YOJnlri0mlh2cfYDDDw+J794tizQx10ySWlxcTWcSoKV6Xi
	 Xv4ekB9ZGExGpyESzhTVmNu6lEK9OnRrNgOU24UEtovXC4p1AlWaFQK7/hH3GzqoGdM+9
	 S3WnzavA1PP0kwG3bbbxFTUOLU5y2Uft/NGlh7Z3PuK8MEnI0mQuFDeL7ng5YAWCSiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1SipRjhwWX1m53KA8CaARFedbCFXbBe3jOUs7x8YsnE=;
	b=5UoOmaXeVxNkTI4cDRFtTEuU9rEFDFiGurXH8WCjxB9+U7YZvdOmxv/lDLQGpRfJpBdt
	 9e/y3XBizcSI2h0WpeXLQi63UkIjh8rd/aOidkxctrMHUUzBUi6s5pMev9HrCDVWlW6Hf
	 ntCG/M5TNy1CKi2+9AIZXXzof8lrIP+Sp+C9IVwMYKlFUAL8Wg0iuN08NtXJTEgu5zYVb
	 XI4vBdBiazMApHj6l225Kjl391OfqlwIQDXUOx/Q/CiA8BMsboFrozNhrXAXSBOZu1ddA
	 LoepfInlyn6lFhCEnrXZwWvTdgXC/NOgPSuHMjitj2dmmXzNX8YVBIsvQUQydmuvA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gepr8PPM;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D264E606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D264E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gepr8PPM
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso3762740b3a.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519754; x=1799124554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1SipRjhwWX1m53KA8CaARFedbCFXbBe3jOUs7x8YsnE=;
        b=gepr8PPMnRbtnirFslU2kTi/iL5uWPf7vvqkZnGIICh3+NCBwFGG5TSkKZRaO0G1wm
         vnLJl5Bks9Ixe0CJ8ZLg/mR3sB8OdPMk2VUMtpMk0b+ajHBDgZyr7H9E8PqLBWYKW7bx
         ylx7C0VcMci7385RTQuLJMGwHWdoCdbQagUIbEP0T7srF8ZswFui0OB9TFXYzgr17XaE
         JXZPfxK2tqk45m1kMMXaN8UKgzxV8+hTS2XDwtGYbFsiZMr4FdRSCZKbOjkJaIQKvGzP
         F5vbhhxNa0jW5joOVXP4nFCrE3FINekQ3m9JBoRAMjjN951bRiEIREd2GR9WLF3MtPMT
         Wvaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519754; x=1799124554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1SipRjhwWX1m53KA8CaARFedbCFXbBe3jOUs7x8YsnE=;
        b=U1VUEsgtwwUZ0fQ77S5ZP/EcrlL2u9x9g0xYcugyPXeFYmCiAZ0UhBNu5atM8xuGb6
         cFkb9Co+w/RAIhoZ5DfiK9mj3p7TxR6DsS0adil4nJE6nsc6NGxTpOOSYcYjETBcTkXu
         XhH4PK1K81xQNVeNASlm4+4IqrG/lCNrOJ6tVA/MVxkIPRvRqBJKvdc4tXfiqqYsG7kf
         DDntqPjUA5tQiI5OQO6LMAyzfnUdzousWCygaAiIWA9ZTkWJYxrmGtPLQkF6MqRNhbvO
         SKm5EZrWy5Mt161LEkKdNXv6NGEITv2V+S5s66lYac6WbzIE158N/bWqiE7zLNMNV1uV
         tZhw==
X-Forwarded-Encrypted: i=1; AL+hErFeu73xFpqOYb3g4xLtO+CnkIwSyBtooMrj/9xYNGfcYH/XRO77L2W/pTdXWsmzAQXqvXlc6a4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyKiTktmeEskZp8x4hrmo4+BwDwT+x4eODpATzDc42Pji/NrnK
	gbNkvxF6THaz3+Sx0CB92RBZul0DQMgjG9AzP3mfUzn8InJs8YGZaaIq
X-Gm-Gg: AZFdTZfb/DZ455p/4Il84VE7Laj36JcBxmYwah88pG4G1F2Bzq5zRQkSRb/SsmYRprr
	oeRBgTDn0UlTRN6HxZS/wWwNxDVerZr8e7Y3qglBm6IwU6oiTTp9W4ClMkPlvi9fgiZi52QEg+6
	ezc3O5792PePkBTJ0smIdDxymVkkxtZfMBouqHOxMIrL9KWkJjM8Le6TLo5HWYqWQCdFoC01VhN
	jf8AyDTwnpUCH8T9SJSy+d5pWqHXDuK1bp1ZLosr+YORq2dMGaggpQKpJsq16MkSwwCt7S00oAZ
	us6d/kEmsPeVLpSAv54vs2Q+WHMLyXobjUcdZQN5Y3VHNJ3a2pw56iBM1wVlRdB3hVgaCruZHq0
	gF1m9BNyUOfQHQrzLy+RSDx0OnRTNheJLS2TTRZAh+TCemKLvZE2dauAiknmzKOuodQA+at1Xig
	tG/oeEwZB/AnyJvVCF9K5qxWLMMBOoslCalIZ/Q9LtyyVa9py/ZR1FCwM5m7SEGPifsdDuaJMcO
	+u/rpqiXWB/XjsjiFDzrADBW7B6k723KSrX8sWQuLodddAWNQ1QXJRuMMYmGDVX0uA/e88Gp08b
	EFi4ALOIYzxTWw3z9+YdmhDoWKjlsKvtqIUO2J58dxhFl2cvla6H2TmFg6p+Pv1uK9P5qnAf2g=
	=
X-Received: by 2002:a05:6a00:2e15:b0:8c8:f3d0:f85e with SMTP id d2e1a72fcca58-8f274c04facmr12921485b3a.4.1798519754042;
        Mon, 28 Dec 2026 20:49:14 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm21726600b3a.25.2026.12.28.20.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:13 -0800 (PST)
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
Subject: [PATCH] drm/etnaviv: disable IRQ before destroying workqueue in etnaviv_gpu_unbind()
Date: Tue, 29 Dec 2026 12:49:06 +0800
Message-ID: <20261229044906.2618216-1-0xbeac@gmail.com>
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
devm_request_irq(), and irq_handler() queues gpu->sync_point_work on
gpu->wq. Because gpu->wq is only allocated in etnaviv_gpu_bind() and
destroyed in etnaviv_gpu_unbind() while the devm IRQ stays active until
platform remove returns, an interrupt arriving before bind or during
unbind can queue work on a NULL or already-destroyed workqueue.

In addition, etnaviv_gpu_unbind() destroys gpu->wq as its very first
step, before stopping the DRM scheduler (etnaviv_sched_fini()) and
disabling the IRQ:

  BUG: KASAN: slab-use-after-free in __queue_work
  queue_work_on
  irq_handler
  handle_irq_event

Request the IRQ with IRQF_NO_AUTOEN in etnaviv_gpu_platform_probe(),
enable it in etnaviv_gpu_bind() once gpu->wq is ready, and in
etnaviv_gpu_unbind() stop the scheduler, disable the IRQ, and destroy
gpu->wq before suspending the GPU hardware so any pending
sync_point_worker() finishes before unbind suspends the hardware and
cannot touch GPU registers or restart the FE afterwards.

Fixes: a7790d78092e ("drm/etnaviv: move workqueue to be per GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
This conflicts textually with patch 4/9 of Christian Gmeiner's
"Report GPU clock changes to userspace" v3 series. I can rebase on top
of it if preferred.

Notes:
  Compile-tested with `make W=1 drivers/gpu/drm/etnaviv/etnaviv_gpu.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree test module with mocked GPU registers, and
  verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical Vivante GPU hardware.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 9faf52889..9182ffc89 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1834,6 +1834,7 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	init_waitqueue_head(&gpu->fence_event);
 
 	priv->gpu[priv->num_gpus++] = gpu;
+	enable_irq(gpu->irq);
 
 	return 0;
 
@@ -1857,10 +1858,11 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
-	destroy_workqueue(gpu->wq);
-
 	etnaviv_sched_fini(gpu);
 
+	disable_irq(gpu->irq);
+	destroy_workqueue(gpu->wq);
+
 	if (IS_ENABLED(CONFIG_PM)) {
 		pm_runtime_get_sync(gpu->dev);
 		pm_runtime_put_sync_suspend(gpu->dev);
@@ -1931,7 +1933,7 @@ static int etnaviv_gpu_platform_probe(struct platform_device *pdev)
 	if (gpu->irq < 0)
 		return gpu->irq;
 
-	err = devm_request_irq(dev, gpu->irq, irq_handler, 0,
+	err = devm_request_irq(dev, gpu->irq, irq_handler, IRQF_NO_AUTOEN,
 			       dev_name(dev), gpu);
 	if (err) {
 		dev_err(dev, "failed to request IRQ%u: %d\n", gpu->irq, err);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

