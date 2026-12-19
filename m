Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716369;
	b=nBqAOgugFII7rf70HbNxLpDcInvH6jh7xZUzxyHAQdjLyLM3roaZqQ3YHTtjqOx/Cis+
	 wy2IIuOWnCk9hLsZ9vPGh1C43jlW8Yq4fLVbMb0mSv8/jpTbZbHc+vu+++PbPjEvfXngS
	 W5jXR8sYZk8q48wKGsDSDsvSVy7MQoCBba8Cbd4U8nJTDvsXA/9/MPjLmAhYlTzJ8QYAl
	 Xbf23z+Drur+Wr4nl3Yj2j+8GscfEBYMD23GMhRcNaohYZOYjBZwWIMDtElrQZLEmoPGF
	 wzrwD+9cSdEMElFwgP5R6kbC9DZ7PqnpkmWY7uaiX0hK5NHHlKSRUsxh5H8XwSGkfhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AxUoW0tr1pPZclb1g2oSRGzRNJtaQ/7UolYwmnka41M=;
	b=oVgMWcS3FVjFJh5zwD5ZwEpNEax7nBhFETGOg8/n3JSIKi1fEY3FNz0ddYHSLMq9LOWU
	 tWpYAVa9wZVQqwv1m3oX54PAEH068wEgvr4fogISRDzh6pD8hfecxheV+uNpoYh2b5ZdU
	 Nv88eYv+0NF1miHcgqz8Es7tNZz8Q75UfAxZP6hkdkp5KRSZ1McSMbpBsDRemPCn2G9Ho
	 WlTUSzICYLhk2Cw+OLsl5Zzy9et0D1vq6nHfDIQIg8c4ImrElYyl6n7fa3fBcbNBk07cH
	 kW8gT2x/cd2t46quanQ7N7jAiRTAN0TMfavjm3FeW/81CHQxSgjYJ98Mi7i/eAjX5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdCmYgQs;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12383606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12383606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdCmYgQs
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so1999355f8f.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716367; x=1798321167; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AxUoW0tr1pPZclb1g2oSRGzRNJtaQ/7UolYwmnka41M=;
        b=zdCmYgQs992qMsnc4eREfWOuVtbCW6t2kVzaM/J6Rx1rgP0laOtvBn8nEM/t8pbBex
         gz2wIo8qQkcWkDKBWw8Y37nBtFU5vEVHpY5a9Y2vBrbSAjFJPmraIjwMDZKA0sxjX+MG
         51gOoJH1P5Jyy7lvk41UGN4NlBLPlhskvhvGkNIx5TkUjyH5p0oV2wJZk/IPuNR0+G6i
         uU3jLA4FBx1Z4Et2myrOBUxUe+U8BrTeKSgcn+gEUfIklRmUVKdDwfUqktB60Nl/aXPt
         ZDN8G3MUoWFwZ9Mzjc1vsLQ3zLVkxAYt9YOiB1nKZ7mbPfDuYeGbbxoWLXiDRrPbXoM+
         /sdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716367; x=1798321167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AxUoW0tr1pPZclb1g2oSRGzRNJtaQ/7UolYwmnka41M=;
        b=HqcJOfJjySbOHCnz47c5jZTIVuMLNWNOEPmEd59T2ulbMsVQF2xut5XA7kUQzRI0iG
         d5BTiARhGWiUmrqIFwKmRDEAY4JlODXSGnE4Jqndq1443iftSXYs1A36zSxcn65TWra5
         1aelj76QiAEXeHSFaUvx33t4vbl7f96LAwq8TOfaYyItlTaeVsiHeGsbLvaRoNDo2sdE
         jhpowrNxTT/4rJfDaEhS7Nfyoxnrkr8sjw/TItlFNIZY+IKiWiP4LH1mqDB/jDJpsgmL
         FTh1vM6Z5GMgSbP2n3ALZ8Hd7jydus3bBwqa+Okkjxc75XggJhNX7Ttsp4wbuPPf6sMB
         YMTw==
X-Forwarded-Encrypted: i=1; AL+hErGn5uP7Cnd7RDHg4VG7KEBrBWbpywhi2F10g8DVEUP+DYLNnnuITocDZUZMYfMJbUcmXcASTJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZiXL4AGubGEwVm+wrCEZVStsHuMlilFp7KWn4Az3B0e/00DvP
	N8VtbB//+LPP7IniWf2XSkF0vcVaJdfCsvob3Rq4BB7StuuG+ro29xvk
X-Gm-Gg: AZFdTZc22eaGKveS2EXX+8XEd9YIRCOXBFeh/dU/22K5vrNSk/Dd3uiM+YDHN3KsbqD
	cAATSFKh7AGsLZBTwBHPC4l66nHZmKjokXdZ2E0d7fGzFeEtarbBHVcrZ8t6PmCuOhkN61ponuG
	R+OFs4QcWmK6tR5KQhMlHs+ibSvl6T9tTSNvm7wRhEZ3pA/+jpkKTdBx+7T2xrJvKH2D7qon9LD
	u8smYkkmAYDa1fxZJvgoYQIfM2GDj7Pynu2iICQUW6o6Cl4aG19hK6XsCQqNtmYtDC6N5kpH8QT
	JjNjJ43FhAzvGIOIYtIxy2GWX7rXfRfB48BlJl93vrfB3xyDN0aA0U6j33lHx7bmqQOiHweeF4m
	70Zm0mQr792QGh8ev6rA0pBL7dYHIPPg2li10QjVkvzyU70xWsY6RVB1bGKie8Rc1Zk/m9X9cEZ
	hE77Ghf06DqWrTwVE1UA3pOZlTB9Kkgs+XrxgpmjFEjrR7SDh5QFSq2P7M3/BDMOAvM8iWz9Meb
	WIifMHhrI4ECfBgGW6ShP3dnwcUWpdjgsWNF3xymacplJOfdpW2Ue4BBFTlsilRrK0C8med1hGQ
	HMz09YLHKToSdCXPkcuCoYEVOiPRy0xdfvelQwFjGOVsCAhhZQat0KPCSFRKZQ7MjgZHbl7EL8c
	RY/j2aBPStc/uY6OFyRv2LUHKSjIHLDY/6fT6gT5WLsvHI9dyclLWhng7k6kJ5n3CD/4WDvuq
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr574995e9.11.1797716367398;
        Sat, 19 Dec 2026 13:39:27 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:25 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:13 +0100
Subject: [PATCH v2 2/7] drm/etnaviv: Register the cooling device last and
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-2-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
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
index 3a1a81fcf6d2..827673f8758d 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1800,19 +1800,9 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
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
@@ -1832,20 +1822,31 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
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
 
@@ -1856,6 +1857,10 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
+	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
+		thermal_cooling_device_unregister(gpu->cooling);
+	gpu->cooling = NULL;
+
 	destroy_workqueue(gpu->wq);
 
 	etnaviv_sched_fini(gpu);
@@ -1879,10 +1884,6 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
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

