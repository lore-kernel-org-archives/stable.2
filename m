Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716365;
	b=mixAhIGcCm87lA+ZEXGKID8sssseFwzT3mo6xSKq+qETClvKe0s69So7VH6gP2yjKxst
	 2iDzD106M+CyCSqQqwhV2YWfiwUiz8krAiN2Mwg/TwN+MGhL1gdIHlpRMNJ1OgA0kVIBP
	 E3hhj7rpDu3v2q9d2yjOPYLzRaXAEPEABMz0Q6Xx0fjevkKOfM4Y4Opw0ja/+IM9OX7ab
	 fj1LW2LdJ8fnvwr9TemDbhHPKP8qHUXWM/AP/DUELSmOTLxENjczN3GxUgOn6UZVJ26dk
	 BamOVyHIn6BzaCIXuLnDJ1EFGKICk2RqV3crSL945P5mFctGPIDkz9AUGzqJoiQEFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uFqAlXK5HcaA6yeq04JnNBs6dwi4fPgkL54CsVhYBEg=;
	b=MzOi7464MWzf04Y9YSSonnjHR/RHQJo4yANW06kJhiJ9dABC4Bz1jSjLDLzmFKi5dX0B
	 Mwh+aIgdFCxn5Yq7Kd3vWYZQ5gxgEt5epKXVm3cCiWZ4XBy0kgTEL3UcA082Uq4efUb5j
	 M6FQ1dzrQtWd4zUNpUwlSy8GPLLLr5d+4R7n5x0FL2iFLt3dASfDCSm0a6LtL0ItXrq9D
	 GWML38ziX0GtFlVIDCZYaQ5Tbiv3/rJtC/wEZmczhtsesC9OAM9jkr6qCeAIQoHWiauHJ
	 65NU6jqWNUF4hOogjfBiI53asCdMpEtJLKJstrOQlROjFVRKYFYngl7qLe9Lkv2U9Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnA3Pyk0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DF2606A688
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72DF2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnA3Pyk0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so21649005e9.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716364; x=1798321164; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uFqAlXK5HcaA6yeq04JnNBs6dwi4fPgkL54CsVhYBEg=;
        b=pnA3Pyk0oJvXruJJsOHJDUfxKs3RCA6gavlepWw6p7UPkdxXxaKeW2JTPoYwUaG1vh
         TgY2dwnpK/J+5t8aRSFUAb3B0G4DHaRqpEb784ofYvDISqVLiEgUIKwfN5PpPqhZsmwb
         yCnHe0XP2NJ0xPfZ6DE/mTVow4UofGcrkUc3E54dBZS5s836fTJ6mO+Z5Gf4zGpZlWTQ
         Is4Uz2FiX5kaZADAYKuTbdk0Y1eB99pRE4zGG5aWfUrKM+2A0LZK7sUtBskw+zA2kvon
         9L2bWETg1V50M+8bxXXm0c3Y54EmNMAZFTRlVT2zELZjXrRCElN8/gUbh13Jrcu+zjBH
         Ld2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716364; x=1798321164;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uFqAlXK5HcaA6yeq04JnNBs6dwi4fPgkL54CsVhYBEg=;
        b=ftx+P9+hhSNQnMeT89bWA8w8gkr95S5XW81UmbCtRm+4/anqhpL/hmPED+OP6DADoe
         voE4EnAqnyVVBMpgOSGChErDawb7V2QDqtwXpyzTWLlczyk8g9h+KvpGwIYJENmMYsSy
         TXpe7WEujjUc+BF+uPmGuO+1Y4Txnvlo6Y4tadCHZlTh+dnzfytSeRaXMkXEXRzUAIzx
         MD3/P0ypJuBignkPanHlG50l43ZygUQ6DGhrCZ6KyJonkQnJhROOA0ZqM6Bp7FfxlA2+
         4ZXoWFEU/2kip3h07SpseSHgy9ZzJfxsXoFXCM8i088HcAcfi87P8qKydvand0DogS4y
         k+fg==
X-Forwarded-Encrypted: i=1; AL+hErHAX50YmZFt4+sEUvpZIxHweRW0f3gB4YB3UZ4QICyP60KnIjVCc2fxphHlKkJWJLQ7Sx4fU3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3gGrXVyoqXYZFOd5J/GAhrdEdDz51nrj5m0BRpVUb1wDZszWa
	zuZjt6XsuehZrXXGghXSWDcRT4jvu4WXt00vu6pv9fpc7+VmjnHEYHAW
X-Gm-Gg: AZFdTZep1WNyLBTbhOlZLvCJswd56A+NwMWGbb5zkRgDVRasqtrNgElyvJZxGw5i82w
	MKxWqXlB4P7XA8lQlOvMOctC9Lil6mTuAp6PwrzHxnUiIlROhICj/g3zUQ5irjggtU2xh5Fbrvy
	kYB/WCsNuJXW9NeV3JsdqqTOdKmzyfbFI7h0cH0r0Vfr/RMD+gPJ3JL/ZG5gvItOIBYXDToVLjr
	nPAs5uVlbnYAPHhv4IBpV36Rf23QzTtPVJdy5L6kGyX7GwsvtmfVyBuYjp5kn2DctwEpBAK8mRO
	isDoIxHBtX4ja9hgFWx/iHHjD5dRsP8uh6YWXaMNFVQDG8MD3z2zmvv0J7HgUHkq647vUOlBfci
	znQqTTw8Q3ftbotDfZnFBV2IrbRABJDoera4u29lC9KjuvRcIoc/qgBb2Cj2DR+i18lpeL1Dn6m
	rGPmQD4V3L21z2Rr2RiA5tsxV+FpU3ljIh1a0A54Y3X9w4Sz0ezyYhbQE95hGR3dtRumcuF1N2m
	05BZV6D7JqmY/3LWzVSfb81FR1TSnMwMx47Wu31wdo9ABosjGt/9Df/7WAihWNKMaT0CvdhOORB
	dJ4X/afGgD9YmOouQYVdpyKoBRbQUU/hegegyqJP5jpFrWeyp9wFpCm0WssRZrqPGuE84dc21AU
	NdWSDtqykGqBKEKPxQCt1+r+44ievRGipnShGhZDo8JGnSYlnTZqAdJe2bjWpSVyO7198quuN
X-Received: by 2002:a05:600d:82c4:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bdb253d3cemr46885115e9.6.1797716363789;
        Sat, 19 Dec 2026 13:39:23 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:22 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:12 +0100
Subject: [PATCH v2 1/7] drm/etnaviv: Don't set up a GPU on resume that is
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-1-3cbae1b35172@igalia.com>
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
index 2744a2b6e74e..3a1a81fcf6d2 100644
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
@@ -1866,6 +1868,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
+	/* an unbound GPU is in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
 
@@ -2011,7 +2016,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 
 	etnaviv_gpu_hw_suspend(gpu);
 
-	gpu->state = ETNA_GPU_STATE_IDENTIFIED;
+	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
+		gpu->state = ETNA_GPU_STATE_IDENTIFIED;
 
 	return etnaviv_gpu_clk_disable(gpu);
 }

-- 
2.56.1

