Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804806;
	b=qZY539TcTkm0KqUbV0ksYZva021QaHHrbwFmPo84Roiygf7jlk+w9sVJG4f2HGJbbdmh
	 kbv5WYUjY/X8JKZWvkuYaMEzkqf54rb14AJFRNyjpvRsAxszgHF08ETt5ZgBvNEz1oWwg
	 lfbWCMzOHOa7mYhW+/hsW1Gwj/ch3cHzocMzOi1iTRu3Sjo3ZdA9lri2MDIE2DVXN6OGn
	 rGXnMEAiW+LIFArg1UikybPzLu/QwYODMPKbyfOoXMaS5eaiEM2iqvGxcVL3Qq+ZpdsTQ
	 Mbr+NLYBbSjihKUP2Ho8mXAMrQXAaPZJux6GWh6gUMjUWEsI8O3UHalT0Nz0UsoqvAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2zd5CvrNf3FcxeymsRSxxQW7OmBMqtB/lL6As0Kphp8=;
	b=UHGSnIxtUUo1ijBSMybGkXw2vZ5F978YfUB4rB3TLZtGsIaY3OgmyzOO7+g+BCWv9EAN
	 gxjRx+aXabjiqEYhbwszynh99lBVorX32QaEOXZAms85wjwHz00T+L2Hxt82sAShNSSFx
	 g6BvYmzZrhj2I+HkBylZ8Ln578I64EllRS9EvLoovKKXZbPScTaRkzai7BE6Kg16LmwVh
	 ZMkmfbUR5AVxkMHUomd+SsP6EvW0vccAtq9Wd/ngUYE7GXViBzDLQE1VbDnoymLpQJa72
	 B0WAZfGPBPKKsyHUucP92BBspyoyIqlAi8Tae+jMTE+YK1Dze772Mq1pIVGNaAN3C7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dy4Nv8cY;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8952F606A336
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8952F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dy4Nv8cY
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so2542521f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804805; x=1798409605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zd5CvrNf3FcxeymsRSxxQW7OmBMqtB/lL6As0Kphp8=;
        b=dy4Nv8cYP4Wc1bZEytaLNfld1qoGJl/AKexSYYebMDHx1RgK4U+LYsgDqzZj9Xka9E
         k25tK+bKQ1xU8haW7IMMigTMCvtDUo9fwpefXjDIshxLbepvyOamPjWuVhJGN/bNBaTo
         QXMB+PIPxY3k51SCZ2QX35DoeA6xXMzJAc7XD9RBtVbfj700Uvl9Mml833+o9otHXlvU
         +a2qo35bhp0vB3kWCaWnTnqaHkAh5LwZNBGrGUPrRmx3XEK0hG+mLK6PORAjTDTpe3Cv
         q/mnkSOfNSl9kWONvGpeuvqw/xSF452BwPJACnUrlAfJOniqlJxrRwrUBkniNY8bbviI
         qCaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804805; x=1798409605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2zd5CvrNf3FcxeymsRSxxQW7OmBMqtB/lL6As0Kphp8=;
        b=eceQxQ7QzZPCFpo1dlsK/cB9f0Bbu75aXJFJdFVqrv7rieqDoa+Y5fdUiaT0bayxSz
         SodsOivvVwIoYKPbgXla5qD9poZWigWiciTnj0T1SLDHV7EWhb0yI6tfkq9iXvrdN+Cq
         wLWKv3+p/jILtcmkptjz+eGgqO0l6PFk3CHk5BMdKs6E6Yhr5fasNsdAJvT6tLiMf7PY
         HX7ZK8VOJeJbfY/Zvvh2iH7DXfupSN5ONwjmITG3ZQLUuLAZuYYRnR1xnLDjUMht/MK6
         Nzn/JEr5O0WOHVoaT4iPrZMpjJK15abxYvgGGW1nWn6F2BHqGPb+xzgIsYgWX4NnV3A3
         gIUw==
X-Forwarded-Encrypted: i=1; AL+hErGxl9Jecvy2Lcog5djwrttx167B/kICZngG6bktvxP8uY2kmpE+l8/H1oe8OzB4w11Uzvw+z7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6jzW4JzzbAYBoc85N4woDowgZy9VAxBlbwWeYZTbQkqQVhrt3
	dyxLEJd8FBEAZqwXvdY7NOXfQfpF8K7teBQ0iuO+cfNZoEba+pDOe8YJ
X-Gm-Gg: AZFdTZdt3G8lQo24KvVtc1Wut54wQYohxIi/g4yBXC1bRCRohWNXLjxr9U2hoTJvtSc
	cYutCr55tnuOWhsduSFekcUpIgSeQuz+vVs6NZqHJpzLnh/o3mjtAOKQvZ1Koyi4dBjGMhK6cVs
	8bi+YKq+tzna5s4DtM9YTrCHoWPB+s29HcdS8DAQ7lQuTAkEeLiO4lDAlBVvgFdhybXHOZEyAGf
	HJJH1JMQrc9HEiF+7RxJOKWlJoFfLg8HCdbrTL8gUohnha9SuHy9LXWmODU1G6Xw58X4T+MvxMD
	SLLk/bS2QYbYYA+m1Nal35OjoIMPjkUgKpkHOCr5uKI1s1sNAVql5gKs83TfADNRFtptZQj1CbN
	lKuJigNS5OvxWtrIiNpaOWuksI0OWWBgs7QMM2qcQHfXswHHvoK8cX7w2skgLVImj68ECxtCIGJ
	z116LdPY9t4NehbbIVrxUVGrQ/Ybyo6/nO7d5LrpNpDUuvXIyUl+nfBmwDwCwzLpyF4hQYVWeeM
	ojagxhJ4VZgtqXJfMCZMPO9WvNWfiBtorXvGrwII6btNkeGKCiokn4wqTHpht0YOm3XAqNvZy9/
	BRlyOD65HEXYm70PMqerPqGVjPGqvG6X7h96bRus/2dUbCJhhEsqk8kQ7pf0bStJqvBDV6F8MvF
	E7mrDf7XDhXheyhwUX8NNMuQB367iCm0f5Qytioz2EpY2hAQEH51h4wbLnATZdVak5mrI1liA
X-Received: by 2002:a05:6000:2405:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4eee1cc0b4fmr9184645f8f.30.1797804804945;
        Sun, 20 Dec 2026 14:13:24 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:23 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:13 +0100
Subject: [PATCH v3 3/9] drm/etnaviv: Don't set up a GPU on resume that is
 not initialized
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-3-87db5bb351af@igalia.com>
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

etnaviv_gpu_init(..) can fail, for example for a VG core with FE2.0,
which is ignored on purpose. The device stays bound and is runtime
suspended and resumed later.

etnaviv_gpu_rpm_suspend(..) sets the state to identified without
looking at the old state. So the next resume programs the clock and
runs etnaviv_gpu_hw_init(..) on a GPU that is not initialized. An
unbound GPU keeps the identified state as well, so the next bind sets
it up before it is reset.

Go back to the unknown state when etnaviv_gpu_init(..) fails and in
etnaviv_gpu_unbind(..), and keep it in etnaviv_gpu_rpm_suspend(..).

Seen on an i.MX6Q with its ignored GC355, and with its GC320 on every
bind after the first.

Fixes: 647d817d8071 ("drm/etnaviv: better track GPU state")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index af0db49d351e..a5ad7a13cddc 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -951,6 +951,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 	return 0;
 
 fail:
+	/* the init failed, treat the GPU as in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);
@@ -1870,6 +1872,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
+	/* an unbound GPU is in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
 
@@ -2015,7 +2020,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 
 	etnaviv_gpu_hw_suspend(gpu);
 
-	gpu->state = ETNA_GPU_STATE_IDENTIFIED;
+	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
+		gpu->state = ETNA_GPU_STATE_IDENTIFIED;
 
 	return etnaviv_gpu_clk_disable(gpu);
 }

-- 
2.56.1

