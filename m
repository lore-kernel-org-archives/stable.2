Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804814;
	b=xMcqxei+6NihbRkWj+64dy9O/jeEGhxtSNR/MbmALEIpqEew5W/75sSgvoGsCpKbvPQN
	 sLYH5ejrUtzSM6wQI/HecFFoA9+XLdcXnARc4aCoMImUG9Njzm7Y3emNab30UD5iYhXCq
	 Mc1trdiSdCq+W26spnWPTOttsiIfGG+KQDdpZdO93CbTls5uQGgbNAllWxCG5U4Mi8sxE
	 RKWxdc4XKcYU1RFHKWWVSfgB77bzVcQrq3OqwGeF5Cx19R3el8gzyUjPqrEgE1Hs8uYlc
	 trEns15/EohZw1enCTY77zo3dKBmeBI/iZS+ZI3VuJx1QTaIm6YcKnEaMvwwlcSG9UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GJxrzePN1qZp4aLWQU+tKWaYRG9OtP/AHoE8romVf/s=;
	b=iU8E7vtUzs51Z+yzCeE9r4CAAwFcM5KDaAnH35xK0Bifn6busWjdjVRb8DYyvDgKH+up
	 r5+viLFU+/qj1T1GPvlP4g9rOiE9SD++rpI2QJqr5yqpWfOh7cRJcTmoALUi/QxXBHOq0
	 1n540QS+0+sVh+85fvuSZRmehhRqm8Vtc4X8vuLQB7Ad1gLZJ/tUlvn159hwhRJqiDDIz
	 9PlxjbU8MUi+ZS1JlqZBgdqh9EBmaJut5CvqQGZJjRv+eVygKYojk+uAZoyT36veqlUQM
	 uZ/sznmL5BtNKyRU2fJ+3flX6WH708TyS6G8kihQmfLJ/iZljci2z9YJ+WxAhvxDvJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tT5XKoNr;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC89F606A33E
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC89F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tT5XKoNr
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so33529635e9.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804812; x=1798409612; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJxrzePN1qZp4aLWQU+tKWaYRG9OtP/AHoE8romVf/s=;
        b=tT5XKoNruXcap0zkXadwg5Iss21etA1o9cDXjkSJc2vvDcH9xEbUblf4AXwwAWDs5M
         a2DsTYtyD+YglygOH1TWxCv+jPLL8M96q492GMMG8E0OcUjnv22oS14P2+fX5Dg/CadK
         LRfcdl+hmxUnMqIojtg+wYBENusOC6bFnXxdEDXb9VVIfLmCdLMBUsm1x0B6TFZ6aWZz
         YaD70UsS+hfDa/ZEz+8OFoKuGk9HzYVNVkdIik8S2dpFApPgCxoKxJMPy+Q6dAi6GuSG
         weYNQ/qWYaNET24t1A6r7LzGNVaKDvwAmZkOSVKU6T8cxaY9MDudl4gvAYpyAG/ZtNez
         nCGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804812; x=1798409612;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJxrzePN1qZp4aLWQU+tKWaYRG9OtP/AHoE8romVf/s=;
        b=joltn4xZLi0uIfJxBNr8acVag7lz0okGVaM6pmKxOpWhL2c04seyLC18HzlrPz/0rh
         CYfReILuIaCKKwOs0g5uEx/U4FPI44ctanUPaNRt40c22sw8mTx94Y2x/ljuoTbtGt39
         fd+dra/UrDmg2wwLEpnyw+3MTPp4YFDwSk8U1e1JWhy5KWbPOEdRw/1gsCztfLpeAK2V
         WHRSvrgFgwFLafEjUL5vZfrSXf1W85y/gTQfzPfA0r+z45yaNmJXkcorJKyhR1+k0yNY
         ZDOgZKBbAMyFPH+eKbqe7rv3Y9Yiz4znP/ctDbxd9FPhDfw/Qq2uU8XXUSk32HpMxuUl
         xdxA==
X-Forwarded-Encrypted: i=1; AL+hErHJeXOJx4vIv1LhRQpOy29MI9POYnJ85SuQAUFIonPhxuh/pHojY4BdsDiOMzLUtEL8gFmRySA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjYVnj21CsooCzXpT0u8kSsAFCkcdaZj56pTuoew94SiQ+5kBg
	09T8VLNpyVG3K5S4c2KzZMMyH2cDinsjV0UBgr58DourLbhh1HvUtLBf
X-Gm-Gg: AZFdTZd62zBJL1XlztJt4Q9mBoRxGLlSDExlCJAm10JGl/H+zj5i0RS77l3zjpsk+am
	5VzXs2WNwix6k4qr4fx8/J+0JDmVmCkyRhWl287lXNqpPzkaDeD/ujalvjcuIy0eU4p2ivEtyC1
	pbfIxoHr05Vzgi6JXAcVi1r2UwGHx1+3Ysk26TFhhFwfDe4PBJ9rjxq+vjkYTeg0oZkfJRqljHa
	5IkDMjjRLH8wBCGx0HATxc7K0zkBYdcwd8rAq7p0zUPW6eVCiEJpI7ghsFlSHv6giMOTDR7eub+
	/s3G4854utVKWJh08cWzC5bGfLlNZc3l3FFKRBz0vb/8VMDmdlesH52xrsBmAKf/lfL2Hrxkoo+
	hqlX//kxJU1pTrc0WKwmRUUjFXs/Kq2T5L9p9b3a+D/KPa+kyib0wHqJFoTIlbjqYm1crbXmNoN
	/be7A6+lPemSbpSctR8NaIuTZF5soqnU6GSm611Brc1Ruj0eOSutLm06m76CwFCPqz6vfw7SxNt
	oEOoD/8SMN8wNLOKNgNc16v9GYiIFSLMBbPAa+J19nOx41ogQCYfIUlDK1R0hzJqGOU2W0LACP5
	nWJ9y2EPYmnfPd7TRZLfh2M/JQjgTij3b5KBaN1jBjEf1YF6mBByts/J2hnDscRceGk2cODfkuR
	khtx5an7eXax4gD0fIGav47XcVfJZO+uMPOXMA3THlggDkBfwgdk2FYe+3mWY4m+eKfMPGZqK
X-Received: by 2002:a05:600c:a00f:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bdb25585a5mr98855735e9.20.1797804812031;
        Sun, 20 Dec 2026 14:13:32 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:31 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:16 +0100
Subject: [PATCH v3 6/9] drm/etnaviv: Don't change the clock of a suspended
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-6-87db5bb351af@igalia.com>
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
index 872e0cb61c9e..fb7013609ea0 100644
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
@@ -1720,11 +1723,11 @@ int etnaviv_gpu_wait_idle(struct etnaviv_gpu *gpu, unsigned int timeout_ms)
 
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
@@ -1788,7 +1791,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	if (!pm_runtime_suspended(gpu->dev))
+	/* a suspended or not yet reset GPU picks up freq_scale later */
+	if (gpu->state >= ETNA_GPU_STATE_RESET)
 		etnaviv_gpu_update_clock(gpu);
 	mutex_unlock(&gpu->lock);
 
@@ -1877,7 +1881,11 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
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
@@ -1893,6 +1901,8 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
+
+	mutex_unlock(&gpu->lock);
 }
 
 static const struct component_ops gpu_ops = {
@@ -2024,10 +2034,11 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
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

