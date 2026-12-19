Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716374;
	b=sb8ocjDQZMeTH0mJHgHqODNSZmhTKLHtyJb8d54RCtR6Bcxk50Fn8DzHzzFo6c0eK2u6
	 68U93FZsR2TJvLs7wtWxrDKCuV74CGGmXaz5gH6SWrnUgzaUGBBfNGWKolBesarRTVBpf
	 MDBag4OVS90kE06cNVFd8R97Qn62aGBpYtLJ1WYWyK8lYFJ1D4v9b1QeDL9ljiAPet9vQ
	 w0ClJqg1NxPGxMzzw315YF7FirE/hlgQoAfpQ00VyGIyj7zsc8m8pG66/xwOz8VhYTMHd
	 z/tkSgOihNqM3pRGkwRPls1pBOuRUhM0rMaBLG659+Rgx1n7ex4OsK3jx6hGu9Wq4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DU0x+Dl6Pa39RiqYS3CEVxoZLBJ8cAm4rhbhx355+tE=;
	b=lo5eNj/61ZoFmE2LGSr9BoWVJdfcA0P73yb0qtLfHpskxdoKTlM8/cf+oBKE6X+rPLv1
	 4gBGGxjxfDPTSnPzDMsisEwsHlQkstNg1LPS8piKeMbBhs6d5DyQ1CTpSvqRdsSc7vw+C
	 4Ba9tkbZUuWW5cRGqCHA2/kOniQxLThwmmBgLlP26UD+zJOL5OHANsZEscRrDif+7r+mA
	 yXaRYLHfqGAIrSI+/4pz79jMvYsUp0b5PLafSO8fQuWBa1oauhLwlc82tRepKW1zOWF9+
	 R3dpmuLnrYcA+vEyXGdgvXN44iU9aPBiIM9FJMUsrKR7wKC5YtgCCx1rZ/ukrz1lZBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRnlVZYn;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C30606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C30606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRnlVZYn
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso14929525e9.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716372; x=1798321172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DU0x+Dl6Pa39RiqYS3CEVxoZLBJ8cAm4rhbhx355+tE=;
        b=rRnlVZYndvDsiegSIl8p6qJPlefqWVzBrwI1WbeBCipRQtWUb8sD5iToxI9KTlP4z9
         gv74TMzjEZtKN5W9RaeqhrIk9NGJ88QRUxkzdYGtxewYiaZBs6GJ9hhyZ9ihg2KTuOyw
         bFZg47fS/2sCfiwEe5N+FsTAClMHIyf+Ts1AuWIqdAFOd6W8oVUhY6FxSufBi4ctIt4Q
         bntKKW8Kiwmlo7+Ycrz2FO2ieF9xplkwWTYuCjVtd14uzmDa+VyOEojoxkSGeqdSC85p
         Vwqe6p5ytA/T7XsRynGmcoEKFPnGCbWaQ1DHDnXX9v0fT7JD52f7B9bIPmnyvSZwaDO/
         WfZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716372; x=1798321172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DU0x+Dl6Pa39RiqYS3CEVxoZLBJ8cAm4rhbhx355+tE=;
        b=UKOLgvu3xl0Za+nyI0Ytk19UftZqm4tXrq8v/toXpWvFJZLo0UADk5ipPZ6S8hgn3W
         QH5G1EinigZsjQj1qWX1foylfIF8DVPPlDxZAJeySH2gsTleRrYWWtaDHr5Af/rH1szI
         tmZShgPJPbD6PcnM7ZJg5HUVqudLhoISNvGeHpNjsbW1xywXs21oNxO/XuwfGQ8/T5JC
         ftoYI5MbZmIdRAgc95jbejDZGYdsjS5KkB7vWZ/JOZVG/W2PepZ+WIpi9Oyqi2kCVGv1
         X6jB2bYlz60JUbBPyMEnDo36EsEG6n8f1kJqHAu6UYgfv1LpMUxSTzHPCiK7Vaz7e0xm
         8glg==
X-Forwarded-Encrypted: i=1; AL+hErHSe2bfJAOQn89ympw/y2FWl3rig46BFpzy/58bSun4ldttf1k//cWRDR9sOs46VauO7hhj7lc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOZiAQEPvPPuZ0mL6EaGAYh+wwdIG50HAAlfh3xyOhZVIl3J8J
	76BLC2ijCfHfqsvwaA06sNAgGBqQt2+Edf1S/TpG5I3hs1TOnKgILZzt
X-Gm-Gg: AZFdTZfRxDqkvJoRlirgK9aoOIgpsOHuFHZ1xcTay13Na5EhSlS0gNDKGPScXxzR22M
	c4WrcpNRvBejdNXLUi2goK44PDw6QMYtxFcpL8cMp6qb0iOV4wRJNFGVCpJE4JG/t+U1HlNNZ3r
	UnEUV80IvuNS4YTg3yfHa28Mis5vT77HqVJ4g3uISO8TtX3xlOwzJ3wPj4IBniQBS6AWTG+Y+kq
	Ph+hFdTIWcbVCTBfCeXL41tosmxpRk7VXNO87JV9IEyqZRD505izd3kMXhNrkPl7AsnMGCwG4V6
	bc4gF+TytZHcebhe6bSwkAzpI5Cup5trDyL1mMys/KEmvXnZDdI3wAelQKlzcXKv2Fhy2PmcoyA
	G1fsGHjAx6vczUYwCikj/Maey6la3WCF0CB6QRB0tl0odIOQaavhu0Kdl2NKoK+pILC7El/Odk8
	64l/FRpaXXCQaf9GESNgyeXZkw+w/GVUl6+KSvN9Wv/YdvqquPwiqqCky5NYp8Zhm2qFeQvRb7d
	Tir/oLK1cpn+iRVzdU+Dn9gmBqq1YSkM8WjNdnxgZEwrHGfjYVdd3eA2oFDCSYgrNrNkUyi03y5
	hcr1hR9xA1gAdnR+Tr7432gF0VzHZfZBkh+c2dAeeBW28zQPZHv1qOvqxoQ1XadK4lwpWHsy3Eg
	DUQ0uH7Ha1RbpPlGpuYTzgTijue3DVnlMDXaqGXcmHxzu5qE5FI473oHFcaUmUbOcAlDr8ysL
X-Received: by 2002:a05:600c:440f:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdbba83d48mr988075e9.3.1797716371629;
        Sat, 19 Dec 2026 13:39:31 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:30 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:15 +0100
Subject: [PATCH v2 4/7] drm/etnaviv: Don't change the clock of a suspended
 GPU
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-4-3cbae1b35172@igalia.com>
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

pm_runtime_suspended(..) only looks at the runtime PM status and takes
no reference. It returns false while a suspend or resume is in flight,
and nothing stops a suspend from starting right after the check. So the
cooling device can write the clock while the GPU turns its clocks off.

Check gpu->state under gpu->lock instead. The state is RESET or higher
only after the runtime resume or the init reset has programmed the
clock. A GPU that is suspended or not reset yet only stores the new
scale, and the next resume or the init reset applies it.

The state must only change under gpu->lock. Then a cooling request that
has passed the check finishes its clock write before the state goes
down. etnaviv_gpu_init(..) holds the lock for the whole init,
etnaviv_gpu_rpm_suspend(..) also across the hardware suspend, and
etnaviv_gpu_unbind(..) after the runtime suspend. Only the IRQ handler
still sets FAULT without it, which keeps the state at RESET or higher.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 3e35516c870e..eacc497e6b36 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -842,6 +842,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 		goto pm_put;
 	}
 
+	mutex_lock(&gpu->lock);
+
 	ret = etnaviv_gpu_reset_deassert(gpu);
 	if (ret) {
 		dev_err(gpu->dev, "GPU reset deassert failed\n");
@@ -941,8 +943,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 		complete(&gpu->event_free);
 
 	/* Now program the hardware */
-	mutex_lock(&gpu->lock);
 	etnaviv_gpu_hw_init(gpu);
+
 	mutex_unlock(&gpu->lock);
 
 	pm_runtime_mark_last_busy(gpu->dev);
@@ -953,6 +955,7 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 fail:
 	/* the init failed, treat the GPU as in an unknown state */
 	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+	mutex_unlock(&gpu->lock);
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);
@@ -1716,11 +1719,11 @@ int etnaviv_gpu_wait_idle(struct etnaviv_gpu *gpu, unsigned int timeout_ms)
 
 static void etnaviv_gpu_hw_suspend(struct etnaviv_gpu *gpu)
 {
+	lockdep_assert_held(&gpu->lock);
+
 	if (gpu->state == ETNA_GPU_STATE_RUNNING) {
 		/* Replace the last WAIT with END */
-		mutex_lock(&gpu->lock);
 		etnaviv_buffer_end(gpu);
-		mutex_unlock(&gpu->lock);
 
 		/*
 		 * We know that only the FE is busy here, this should
@@ -1784,7 +1787,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	if (!pm_runtime_suspended(gpu->dev))
+	/* a suspended or not yet reset GPU picks up freq_scale later */
+	if (gpu->state >= ETNA_GPU_STATE_RESET)
 		etnaviv_gpu_update_clock(gpu);
 	mutex_unlock(&gpu->lock);
 
@@ -1873,7 +1877,11 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	if (IS_ENABLED(CONFIG_PM)) {
 		pm_runtime_get_sync(gpu->dev);
 		pm_runtime_put_sync_suspend(gpu->dev);
-	} else {
+	}
+
+	mutex_lock(&gpu->lock);
+
+	if (!IS_ENABLED(CONFIG_PM)) {
 		etnaviv_gpu_hw_suspend(gpu);
 		etnaviv_gpu_clk_disable(gpu);
 	}
@@ -1889,6 +1897,8 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
+
+	mutex_unlock(&gpu->lock);
 }
 
 static const struct component_ops gpu_ops = {
@@ -2020,10 +2030,11 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 		return -EBUSY;
 	}
 
+	mutex_lock(&gpu->lock);
 	etnaviv_gpu_hw_suspend(gpu);
-
 	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
 		gpu->state = ETNA_GPU_STATE_IDENTIFIED;
+	mutex_unlock(&gpu->lock);
 
 	return etnaviv_gpu_clk_disable(gpu);
 }

-- 
2.56.1

