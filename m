Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366879;
	b=S0iqwmXdj5yL76WyJDvig4UOXorZh3syJIHOG6TM9v8Zzb8p5EGJ0LUIFnuFApe/5XkF
	 hXr5Zxd6+d6wI/2U62R5kbytrLV9m6/XsaPVFbnuilWb6mT3TepKKhGw8tk1x3V+YZ2e2
	 DOnTB5rTXsdr+ymrQ29fS4jCp12O72BZWSJgw1AYKvAmoZZAt2g52Ei1YEA4T65WlUXsd
	 4BzfEU4Zvi/vWK+Tbt5HOkj3/c/DZiQwwVlvylVQKOUXMvrl92vtx6f3BOzGyVWSKXBwW
	 iuPiCaRcsiEyVKIM/VKk8Jt9xrT2cTZW0XyIBPB0Y98JawvF16Edo9S4TpUiEg6ACRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
	b=mo7dO6We6xDEJCyZ50K6TgU49O9QfAa2BmEesXDFkdq27/msFUgIBM2yC4s944afsS2h
	 /y4kLGDadTEbPH/mKXyl6EtOpmXE9NerXhAlmXH18Iqd2zgjsnQhnORnRbosh7qdzpore
	 r8jmQybhryBS4DSoABkyUjbBifoJkNqcV/018X2rJMbAdSZRkwAkTvkidZksfVaOHSVzo
	 dRksT+PSFMFcNHDa6gzTYQeQimC3c6lSWvux5Nijn4IPEVh5UKxgKmCjndv68dNY1omwo
	 9ErjHwFKckh4GkDKpht0Tx4j5w9Mg3QPkmjB53lftwPw2yfr9oechZdTCZjH4h2ZQtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ftzBLd/G";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82C9606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 06:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftzBLd/G
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so363590b3a.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 22:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366878; x=1796971678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
        b=ftzBLd/Gq3WcnQpjx2+RCesVgb3v3QUyctN6/Q+996PWqCBNJdcMsBOywEztanhKUK
         6VnbeJwvkUfvByw2K2F9LePwS8FiCFhPU0+JDyAGKVMRLO+rUVoy9++l0riYD77eQDPk
         w9UyqeMgXzi4xoFJZ4f/1axaCOsVaqC+lBUn1Q8B8bo35bwWhkTfmh2BKisO99tkYgkb
         ANvixyfK/t1yR6NWNW341oPouwBnDbx0LIZki5RpLbBhtIJBA4XOLh3aeBSkAuxB95X5
         avvvWssl1TuVNWiUywchSVOEY9+7KIrSPeRAWOeTfahwnQrlBpT0YkrZg0bTEjzREYi1
         YAyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366878; x=1796971678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
        b=drnohKL5JPHP6eyPpZZ0Uehj+EKXWXt+3O7gu8e7TZQuopuEo/fbZLjQ6UjVizGKxR
         GIswL6BmuYzEi4EY9zVQ9UnXU0YdrUmnaGGEWas/Duc7iPHPVyXTmQY33HsWlOX6mpFA
         3PDyxgKxKYVGicQma7c7StgPBxiwN/TzNwmkooCk733FEK1Dxj8XGFxVxf4RDtelOnwu
         0iarltzSb636lsNucs/6SBFmyeNueoMgNW/i8DwQa9bpCPfMb0rHMdTvbo8L5F8nP7Il
         G1hczkBgTiBbi83OjuqEpjFZdhNQMKY88ZaM1AVV3pav7Rvb4aEi0h0Gqju9H0nEpaEb
         LUjQ==
X-Forwarded-Encrypted: i=1; AL+hErGUoWSD59oBlI2GOD5C/wKY9wCs5sg9bOBb0ps/VjrdKZjvgCTKZZ6exOfy3IaDPfCsmsoC6tw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NeHQNwXHsMBTXTnYxf69ZaDVLuWI0tirHHXotynBaWBfI9ONb
	emu/ckSP9lk20X10vWniaA45qgEa12QYxFYfzsMDIjUQsZSP2qrxVaHu
X-Gm-Gg: AZFdTZdNzpVybBsQeldKZRV5HWGA+CUNeqEhPyvcM8DBktZwzui+OM2k3BIjlr9ofy3
	nfQnbhuPYb4yyM+Y+VXm9mj41dpTOcx/q4dM81m87uQ+ardWG4j+GpQcGSTLnScr7kjDPolAH1/
	2NkBfhsBK4ifOnyvaYujNGkw60/hhKCoiXJocG16EDtF/HtuvqQIHMIr2y1O6CNYuPoHaDyQhHC
	s0ayZGVasCfJ2C5mNZj27Nlj9JSDJgCtp6L7sMSiPBF0/8t+7x3ORJYzezDpBxTiunQtoRfucFb
	0/O4GP7JrARco9zC+bBsn5pyh9g6Si6P7zGlUrbeZ55xSOXZNHcQtbJi87mgRkHCOGYsgzPQeZF
	6mzj+vRRCBBxRU+rWBUdfsPcWqpY4GEdGqFhtHvbFiTvAJenT3smWijYbM6dAReplZPq4PrND4/
	jVXVNvfE2L4BscEfxwGeNgcbWOvJzIgLBwUL6fOoytePJfQTgPRDzJ5HVfoVr+plKH59l86tYaX
	V0V3ePW0xkcwKL4wWe6BO470EG34K02kEtiacJcuZzWJa2Cx6qT0vFauPOpoCRIVUNHD15GFwzP
	U6rDmrL1oNZz8QY=
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr903332a91.38.1796366878079;
        Thu, 03 Dec 2026 22:47:58 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355f3f4sm727078a12.7.2026.12.03.22.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:47:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/msm: fix double put of memptrs_bo on msm_gpu_init() failure
Date: Fri,  4 Dec 2026 14:47:42 +0800
Message-ID: <20261204064742.851564-1-0xbeac@gmail.com>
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

In msm_gpu_init(), gpu->memptrs_bo is allocated with
msm_gem_kernel_new(), which maps vaddr, pins the IOVA, and returns a GEM
object with a single reference (refcount == 1).

If creating a ringbuffer (msm_ringbuffer_new()) or initializing
performance counters (msm_perfcntr_init()) subsequently fails and jumps
to `fail:`, msm_gpu_init() destroys gpu->rb[i] and clears each slot to
NULL, then calls msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm) -- dropping
the sole reference and freeing the GEM object -- without clearing
gpu->memptrs_bo to NULL.

All Adreno callers (a2xx_gpu_init(), a3xx_gpu_init(), a4xx_gpu_init(),
a5xx_gpu_init(), and a6xx_gpu_init()) respond to a non-zero return from
msm_gpu_init() by calling <gen>_destroy() -> adreno_gpu_cleanup() ->
msm_gpu_cleanup(), which unconditionally calls
msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm) a second time on the
already-freed object.

Exercising msm_gpu_init() followed by msm_gpu_cleanup() in an x86_64
KASAN QEMU guest when msm_ringbuffer_new() fails with -ENOSPC triggers a
use-after-free in msm_gem_kernel_put():

  [drm:msm_gpu_init] *ERROR* could not create ringbuffer 0: -28
  BUG: KASAN: slab-use-after-free in msm_gem_kernel_put
  Call Trace:
   msm_gem_kernel_put
   msm_gpu_cleanup

Set gpu->memptrs_bo = NULL after msm_gem_kernel_put() in msm_gpu_init()'s
`fail:` path so the subsequent msm_gem_kernel_put(gpu->memptrs_bo, ...)
in msm_gpu_cleanup() returns early on IS_ERR_OR_NULL(bo).

Fixes: cd414f3d9316 ("drm/msm: Move memptrs to msm_gpu")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Testing:
- Compiled drivers/gpu/drm/msm/msm_gpu.o with W=1 on x86_64
  (CONFIG_DRM_MSM=y, CONFIG_COMPILE_TEST=y, CONFIG_KASAN=y) with 0
  warnings and 0 errors.
- Verified in an x86_64 KASAN QEMU guest using a reproducer module that
  triggers msm_ringbuffer_new() failure (-ENOSPC) in msm_gpu_init()
  followed by msm_gpu_cleanup(): before this fix it reliably triggered
  KASAN slab-use-after-free in msm_gem_kernel_put() and a fatal wild
  memory access panic; with this fix, 10 consecutive iterations returned
  -ENOSPC cleanly with gpu->memptrs_bo == NULL and 0 KASAN, BUG, or
  WARNING messages on unload.

 drivers/gpu/drm/msm/msm_gpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 831911904..6d95d8cfd 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -1034,6 +1034,7 @@ int msm_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	}
 
 	msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm);
+	gpu->memptrs_bo = NULL;
 
 	platform_set_drvdata(pdev, NULL);
 	return ret;
-- 
2.53.0
