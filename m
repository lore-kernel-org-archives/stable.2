Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804801;
	b=X/1qXrKZ4GfI7lxmfbT7Gm4Zt2fAJj/DngDkKDsS7dL1jP5COvr+blHAzANpt+Tlup11
	 ysWHe29BoshhCj8DB1bNoTzyRfAHxq94qMr3sICJC+d2BHn+hSWOgeUjupUu3mRsHfTK2
	 z+ymolrnqpNpeBX7EzYrb0vcEVjxi0ONBJhdlfQ09Bf7G7lInU3ubMXtuERRmfg2uglRW
	 +GIQely3Q18H+igTJy2NrUBBue8/XGzd7zRWN68mMTRdRfmNbBwXDQr3fhXHTsDOBjQy1
	 7TK7SiTHgLSIqM8SCcFb+9gD6VYsSKj7peBB04L/OYc9nud630SWqWG3HMlDCo/Hvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TqA0wVO1yM7Tl/kTp4QCfeSeSbX7DdkbShBVJg7zycQ=;
	b=4CjWBAX/L9DDdTTBRez9yShpmwYYFLugNADfMGLmKbsX1jSmDPmPm0R49FTZvavh7iTZ
	 pJ2phaOgNnPwwFgqqcn/Yq7NCs3h7u8DzZvc4FOxDr6KE5dyeYgtaZL1bJWG//f8GAA5o
	 lJXA0dFTc/huvS5a2hI0721wmQYw8DxjKGAuKk30dwBbIiQ4vPVBWeO9ZmeSHua8/swBu
	 lnXOAse79ZVV2dOIOaEXsaklWlvdtEdItn/vYWTE3dfdJcqvDRyp+Hil5oa0iX7GTJn7D
	 n/VrgjWmSoY/gXaN3AfihleZTsHGDsm19T+2g8sXbqJasB9J1uTTyvOE5vuWXwmodWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gok3lWrw;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB37C606A339
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB37C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gok3lWrw
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so1461890f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804799; x=1798409599; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TqA0wVO1yM7Tl/kTp4QCfeSeSbX7DdkbShBVJg7zycQ=;
        b=gok3lWrwI8xTaRco1Lp/Cd4auD6XSITW8YQWZIvLuvtCq2OY39kiIIoeZSJqgTvpW0
         V6UuuEfFmLg4R8hb9jyUeJGvf2KAfa+X5pXSYbGEwFU5TO76Hfkn3kmtZ3tvN6UUJBJ/
         BEo3smrTWGoOwOx+uXshB5u2gAkEnIee8yDQB01diLjlZfDiW5alLCFZWuL1Goy215P6
         RK0WSzaQAOMsuUvfDcdMhSdjRRYxz6FOHUXQ71VhGYZjYN+YondyIYZna8RLrLbok4fX
         5FR1OeyPYXOeojZ74oRSyHdCHiwjHdszNhP2o6C0Dc4IZaSEPRDm0suWljXRHkMeF1rd
         HHKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804799; x=1798409599;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TqA0wVO1yM7Tl/kTp4QCfeSeSbX7DdkbShBVJg7zycQ=;
        b=b+kyyAHWEchh4/b1hm2Ny4Rg+nmtx7KQywJZpjqv6D+K2rqSt8xnoHk12qsByPVkuN
         FbE3pdFoNxTsCBY3rj3km6mHMWO8y8SpZzIINTO5I0uLWD33km34xZjGT5fIbLt/etGU
         6dzgtQ/swMoRUceygLR2aznW6rlwFUik4vfO8Zcp4/Jgd2QYEAUIFrZtSc3Vr/NY1URN
         sGEs5qYKmUB3qNnVth48RWXVmMZ3tShniEA2b854B7qnR852/tZ1qUXicn2/V0NCOcT5
         GjU94XKvPMpDtlNYPhGSoxp75KVebDZdSStgi6PGth6Hkpcaxvcl66aKmoQ1yje9eNYB
         /Bpw==
X-Forwarded-Encrypted: i=1; AL+hErGOr1duOypkx7vJGshHLvZ/fSQMPjf/+f05CT/qQN5JrNHm726334YbpbmTRpiDfWIlT79xeg4=@vger.kernel.org
X-Gm-Message-State: AB4q+uERKWeKVw5B+B2VwyLLZutiyT1Y/aflVSIj80xrzKvAuv4FTyzu
	G/Ij4CSrWS590umCKW2WgWRH781LT2Z2tVSx6Cp7joFM+wm9zjzlj/bX
X-Gm-Gg: AZFdTZeRxiBk7+eH1tC9RQVVBs8S/t8Xh2VVFssSIQ0jKGVKgHDsrvbyAgnPCg6bHtT
	5xb12ybwxOD0prTkFypt4IEbXx73sHYkbvNO5VM9qwFwlGduwGrgRKOMdI3WzjpvibvM5c3jL2u
	To9+5HovlOCgHDCQmY59LACYutJ1Y/hIE2bxI9Ckb4jqgCRptCF+WFzgUx8n4aJUSHYQzGX7yts
	uehOjebmr5tFW2w5j+DTY0uNEO4HuAGKFNJI24i4EFvBem9hOZaIvxEqHULXQ8tNzypiArdnltO
	XttFgc9CqM868EYJQk+HfQetRsWrydD9lgTqUaKqp24dnrP9jZ81GHNFmB6jttnIxksxtw5dsF7
	cWpTpjO0EAkGkKzRVhy5omkJGOSCQGUegG4/DZ/VCl3WuOV6a0MUZ/Hj7TuKBjlPyogK10ESMwM
	BkRqSO/cE3LTBTLeeIKU5km4kQhhJLSDqk3Gboecid0eGWfMMnUXGKBlFw2IQcudSxyplBWOFbD
	HbM5rWLl+LLj3YkJDhNXmHT3eJJfnkw4Xa+5hq2TeUiDZYMr24fiYhH8Ym+Ask0+psjEixs+ZPC
	4XIzaQQtTFaFTr4Gw9+l3QBr4BLIy+zdSHBsA7qHSl5rGW3ZhHdNHIu3AvHzyj49e+LAEpSbOLO
	i0J+hUIBYRis8Hi0Fc+4k9+NmPUROmTM3Kb5QnhgLGj4BVGvywgSNLjDOwl1wFl9wICBJY/OH
X-Received: by 2002:a05:6000:2004:b0:4ef:d963:2ed4 with SMTP id ffacd0b85a97d-4efd9633549mr1749531f8f.9.1797804799236;
        Sun, 20 Dec 2026 14:13:19 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:17 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:11 +0100
Subject: [PATCH v3 1/9] drm/etnaviv: Fix the event_alloc(..) error path on
 a failed runtime resume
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
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-1-87db5bb351af@igalia.com>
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

When pm_runtime_resume_and_get(..) fails, event_alloc(..) leaves the
events marked as used and etnaviv_gpu_submit(..) drops a runtime PM
reference it does not hold. Take the references before marking the
events and drop the extra put.

Fixes: f098f9b8042a ("drm/etnaviv: move runtime PM handling to events")
Cc: stable@vger.kernel.org # 6.6+
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 2744a2b6e74e..5ddc8175dcd5 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1236,6 +1236,13 @@ static int event_alloc(struct etnaviv_gpu *gpu, unsigned nr_events,
 		timeout = remaining;
 	}
 
+	for (i = 0; i < nr_events; i++) {
+		ret = pm_runtime_resume_and_get(gpu->dev);
+		if (ret)
+			goto out_rpm;
+		rpm_count++;
+	}
+
 	spin_lock(&gpu->event_spinlock);
 
 	for (i = 0; i < nr_events; i++) {
@@ -1248,13 +1255,6 @@ static int event_alloc(struct etnaviv_gpu *gpu, unsigned nr_events,
 
 	spin_unlock(&gpu->event_spinlock);
 
-	for (i = 0; i < nr_events; i++) {
-		ret = pm_runtime_resume_and_get(gpu->dev);
-		if (ret)
-			goto out_rpm;
-		rpm_count++;
-	}
-
 	return 0;
 
 out_rpm:
@@ -1431,7 +1431,6 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 	ret = event_alloc(gpu, nr_events, event);
 	if (ret) {
 		DRM_ERROR("no free events\n");
-		pm_runtime_put_noidle(gpu->dev);
 		return NULL;
 	}
 

-- 
2.56.1

