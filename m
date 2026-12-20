Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804810;
	b=apGFvxDzUsFM3r4aN+69UNQr1Dgrmp/LNz2aSxuV5dSh9bqIYhdujNJgVJ3A5NLVo5uz
	 3MuerVOgQof2W04B7dV6AzUY1twmoDgqrXOu6Cfuw/KyuGcR7zKKhpnCE2Xzb6y9O420E
	 CuRb1NHGN6nnTzezoP3S3tQfMJOnIHfnjwOKasvWGNJ3jPJoqyW/tAXmimBmqCGBr/zKj
	 Mr/5DNJc8BYYWIDOYSt/MBgCFvGIiww3SNGiLlhTulSfdcIFxrAlTR5Je6c/joLR7Bm18
	 kLoMJcQQmRtjvdZ4bgF3CziObzZ0azhWWAu2vyNGoDbmFIhQI6blflx1FUifUsIb1aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=m8+tCXgS/lVUVbb9xS7zLQ7nSy4bw70UKYNP4E/TIIQ=;
	b=kpchwKoJ8M1C1fEcYnwyOHx1ZX0HkoA6kLYPQ9P2oLU7aHgdFIfmyNsyJbBpl63Kclym
	 nmhJRlu6Hc/afZnsoonZW8pxjZW6Zyc/ADD1C2Nx+j6113hrU+UaL1hvNmFpafK+qCyrx
	 LSc8NbOLaa8Olg4kRq/l+XddhXXibp86yQ6vBs9ky10FZnjWhCVJIAWMS2wQYTjR+V/xn
	 YVmLJUEyQIAXpZcZFbslcFkXiMJvyZrgEGms/VTZ2fYf4s0OYryFZAKI3LVoY+QNAB4re
	 v4y83OKwTTGgIf4UZqR+pYd2xJ3Ed49dtmSZmftxJD0l+JfMyX4qefqZP3CNLeS0NQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOyepcmA;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B29606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOyepcmA
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd81927addso28370375e9.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804808; x=1798409608; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8+tCXgS/lVUVbb9xS7zLQ7nSy4bw70UKYNP4E/TIIQ=;
        b=dOyepcmAgKE6ojOy4Z9zAK/s0I4UQ1B0ZGNW9IKRZ6qC8USTDyvhlc0GgIETTwzCju
         a1EAgWBMZgjrMFM39qbPNbYtFtcIBidMNWDi8hPCg8BdRO6rmmTjJm99m4u1ZCtqEeLy
         lORbEaOZEzZyn8BqtUqUI2oc8Mf8Xe/HEvpo+W5QLOkf3mNpBoQWPJSan3tTe9kACrL/
         o5gb8MiaK5TlTs8D5yuCcpHoYpzBN7BqiNLI50KqYAvTlu3mlMgWaoZiLOMmD4kTVwmq
         6tU6ToHDGYnxvS6hdSyYr4bTo39wbKMKVInapx7ZpNiLmhDm65I7dhxWmozpXU5cTYWy
         vpXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804808; x=1798409608;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8+tCXgS/lVUVbb9xS7zLQ7nSy4bw70UKYNP4E/TIIQ=;
        b=WH/Pdvc7SO6OF+S4tBCF/ddYcv32JXQU+yIrQW7Chl3AOPCP3JkvGSBHzjeRi08GGo
         cdmDywrFQuZt+G81pkklVkJKorzXRxRPnAD5+n0+wwc0EyR4NqVaIuN/TX+vSLXZ761p
         jQkBrnVvhqKUAYZXDOTzogzvu+fZhT4xFubq8JmhHMIO7NCI/FHkdKGbvE2U0eNfzfss
         pnwgU8WQBwQWdyrkoN6M9y4LR9HFBSZJBV+zanKgqDNJgWVpJfd/rmuiiH1Y4zbJV5lJ
         kMFNqBulUw4KqShUh/EGI0kUpY6ksCXp1oz+Sef2Z4mgnFXAxs/SULPxv6WhTkrPWJRl
         sJBw==
X-Forwarded-Encrypted: i=1; AL+hErHCyTvRuOgS3jKX947oDXCVXykoUlw2dA5Ztg9MR5ErYPk6Yf/7EQ0anAK+iR+R0jxUdcpjWoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGevnXYufsyTr4VByRNTHm7t0angh3mwWioY0Td0eNSElxXAMnr
	ltWjgZcpVSK5FVRkMYocqupt49H11VpFZDODMkIswkVgZYkAwmxJexHA
X-Gm-Gg: AZFdTZdeSWkOsAp46hcIR5jA0T+KxsmgpkksXwfx4ojuZi7jBHUN5JI4+YAAD9IMHoA
	/KZFKHmBhrW2daMz2AkMnlpGx2R0UAq6GlSIIWqSrkfcWUxvUdWnS+v6xdMJTlxUnRJi6bYAw7h
	u84TaQIKhyWnGy9hbInKTM6xQlbRUQvuiIxn7+PYHL+/HVMaTQOO24BKznbipenAg8BllPZObKd
	B3w6j7iW7apyO5QjC+SXwObPoNzQH3Kp2Z5xNWF1RGPLv4F0DxxFim+zynfMc5K7sR19+PvIu20
	gbbPfNQ2Up/OJNCyb/HkoCK/QmTEC/JrUU4EPcBRfuGTLpw8n8JjTtyUEEb+iM5/1KOz2pdI/eH
	J6kV6F5/sKhnXls0sGcuvk4uJjcVNLotU+5tpzrlW2vM1wRV6i+jgI8EzxEO4khyFIJ2XZ//Bmh
	v+mq7IHXsWTy0Y/4dsdAz9fjkXw+8YZ/DVwdtX9Tw8OeeC9M/sjlX2wwJyl9cZRC8MW91xt1bfW
	b98UHDOHfaxsgLcVM+x06/vAbkN2+vMyJsDpw+ZPIvuoMifUQb2YAwpDo7xMAfXEB8JRgGnFEjy
	2Mmwz7FTSrIpdz4GvemJIJMVGgNZF5mmXw4Q0vPeRMiYYiWZ4BdVaaF9qFFLL+Kmnqy4nFyulIj
	5hFQI/ALK7Nq1PM6UTKLeoJ55zOTF8qaxO5LEQnsmIculrbesWcaxSAv1xpqFh0o7qu8KRRvb
X-Received: by 2002:a05:600c:8b17:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdb254c0d6mr94429865e9.8.1797804808334;
        Sun, 20 Dec 2026 14:13:28 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:26 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:14 +0100
Subject: [PATCH v3 4/9] drm/etnaviv: Register the cooling device last and
 unregister it first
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-4-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Christian Gmeiner <cgmeiner@igalia.com>

etnaviv_gpu_bind(..) registers the cooling device before the workqueue,
the scheduler and the clocks are set up, and etnaviv_gpu_unbind(..)
unregisters it after they are gone. So a cooling request can come in
while the GPU is not set up yet or already torn down.

With CONFIG_PM the GPU is runtime suspended at these points and the
request only stores the new state. Without CONFIG_PM
pm_runtime_suspended(..) always returns false and the request accesses
a GPU whose clocks are off.

Register the cooling device as the last step of bind and unregister it
as the first step of unbind. A following patch makes cooling requests
wait for the queued jobs and needs this order too.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
Reviewed-by: Lucas Stach <l.stach@pengutronix.de>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 41 ++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index a5ad7a13cddc..693261c947fe 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1804,19 +1804,9 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
 	int ret;
 
-	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
-		gpu->cooling = thermal_of_cooling_device_register(dev->of_node, 0,
-								  dev_name(dev),
-								  gpu, &cooling_ops);
-		if (IS_ERR(gpu->cooling))
-			return PTR_ERR(gpu->cooling);
-	}
-
 	gpu->wq = alloc_ordered_workqueue(dev_name(dev), 0);
-	if (!gpu->wq) {
-		ret = -ENOMEM;
-		goto out_thermal;
-	}
+	if (!gpu->wq)
+		return -ENOMEM;
 
 	ret = etnaviv_sched_init(gpu);
 	if (ret)
@@ -1836,20 +1826,31 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	INIT_WORK(&gpu->sync_point_work, sync_point_worker);
 	init_waitqueue_head(&gpu->fence_event);
 
+	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
+		gpu->cooling = thermal_of_cooling_device_register(dev->of_node, 0,
+								  dev_name(dev),
+								  gpu, &cooling_ops);
+		if (IS_ERR(gpu->cooling)) {
+			ret = PTR_ERR(gpu->cooling);
+			goto out_clk;
+		}
+	}
+
 	priv->gpu[priv->num_gpus++] = gpu;
 
 	return 0;
 
+out_clk:
+	gpu->drm = NULL;
+	if (!IS_ENABLED(CONFIG_PM))
+		etnaviv_gpu_clk_disable(gpu);
+
 out_sched:
 	etnaviv_sched_fini(gpu);
 
 out_workqueue:
 	destroy_workqueue(gpu->wq);
 
-out_thermal:
-	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
-		thermal_cooling_device_unregister(gpu->cooling);
-
 	return ret;
 }
 
@@ -1860,6 +1861,10 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
+	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
+		thermal_cooling_device_unregister(gpu->cooling);
+	gpu->cooling = NULL;
+
 	destroy_workqueue(gpu->wq);
 
 	etnaviv_sched_fini(gpu);
@@ -1883,10 +1888,6 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
-
-	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
-		thermal_cooling_device_unregister(gpu->cooling);
-	gpu->cooling = NULL;
 }
 
 static const struct component_ops gpu_ops = {

-- 
2.56.1

