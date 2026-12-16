Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381260;
	b=MKkyDt5z9QD6KCw4OKcwO+hbZjiHj0Ibjt4ZojRCbZx0CSndBauiVV5PJ/kFaIbJIDVo
	 AYC9m28JVx4naK7zw55r/oc/bkRS6WIrUF5VMgUG4d3NbqSQYyciDQG+8LVMP5lYe75dP
	 rRVbRCk4ztVRV/M+SiT1wCsOyewYn35NQVd7tyqZ9OJWzAdPyWCEikGM6ZlT+zLUR36Yh
	 sBq6DKqFGWdVifcZFwIkGl0Xl6MoNR/0gsJkP7KqQ4A7BRP/0Y1GtsKghiTx1+zW9eHJm
	 2E5yVfWfI6id47ptw3MK5QkH+efGIb7HVUlpWUTu3XS96DcT34eSOid1gjbdNvSNpEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v9vAOgT2P89CHangjuOEuEzNJTSw2+qqpe4izzMrJGM=;
	b=PEEbcVEmiHEIL/bKarDHLfGzIjc4fspYi/DNWJt94SkR+i+qvU5QZ37g1ILsXTF2OpXy
	 d6Tb6j25IWxJ0OgLY89KcBlFNcgoWN5rLy6EwxsTAUQZJzMOxbbYzN4Xa58wUWOTU5Uos
	 VA1if66bzhGTpGpuJdmT1cQvaXZOE9OH7L2NZy5KWVLnjaMsnpMdlSF09Cly9+2A8/d+e
	 Hmpt2fW1Xl3qkXiDcDxSlaAUVXWaxkM/aUqub/LLRkHqp71NcjAwLuTMM66wvoLbGw4Fa
	 L199K2Q2XEFZCROfmfVBMQzlPN/x4uMtdfTB009e0U4UilcalMYW5i2YmKSZKpHLHSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0LCV2Ty;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745DC606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0LCV2Ty
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919621F00936;
	Wed, 16 Dec 2026 00:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381260;
	bh=v9vAOgT2P89CHangjuOEuEzNJTSw2+qqpe4izzMrJGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b0LCV2TyeXziA27nxvRZVFIGpuhfKE70Dwg60T+qO+8b7mmWEaz9MDG4oiwXzAvdl
	 v+2hkMDsbK4337EQAfGDMqcKHWquwJOD5swCs1QCQ26qetZHksoGDQAXihfEHEpVOc
	 /7RqseSCVWdFdidBy+UVFh25F4UqbauDHpy74LG94olNAXHTJaAlJLLoA+AF/Q+lw1
	 yk5trjo7NdeynQwId3vq9O0imBW5YXSJrF9MQfCLiUxdufewTReDxjtQzUJdCNRs+O
	 ZVcqoHmdQlgLYMO0EWQySyZ94BOj3ultcTCSvEqcFvLvH8tlKbC3cG7sO2M0QVKeOU
	 WyJYPZROCLi1A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/7] drm/msm/adreno: Move gbif_halt() to adreno_gpu_func
Date: Tue, 15 Dec 2026 19:34:12 -0500
Message-ID: <20261216003405.882295-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216003405.882295-1-sashal@kernel.org>
References: <2026121526-rimmed-skeleton-5ea2@gregkh>
 <20261216003405.882295-1-sashal@kernel.org>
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

From: Akhil P Oommen <akhilpo@oss.qualcomm.com>

[ Upstream commit d46b25b8c1e8dd82edd78032e51c913a08ed62c4 ]

Move the gbif halt fn to adreno_gpu_func so that we can call different
implementation from common code. This will come handy when we implement
A8x layer.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/689005/
Message-ID: <20251118-kaana-gpu-support-v4-7-86eeb8e93fb6@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Stable-dep-of: 0989920b0904 ("drm/msm/a6xx: Fix stale boot up BW vote")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c   | 4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 7 +++++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h | 1 +
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 80fbedc1272d3..80d9dc772201f 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1056,7 +1056,7 @@ static void a6xx_gmu_force_off(struct a6xx_gmu *gmu)
 	/* Halt the gmu cm3 core */
 	gmu_write(gmu, REG_A6XX_GMU_CM3_SYSRESET, 1);
 
-	a6xx_bus_clear_pending_transactions(adreno_gpu, true);
+	adreno_gpu->funcs->bus_halt(adreno_gpu, true);
 
 	/* Reset GPU core blocks */
 	a6xx_gpu_sw_reset(gpu, true);
@@ -1228,7 +1228,7 @@ static void a6xx_gmu_shutdown(struct a6xx_gmu *gmu)
 	if (ret)
 		goto force_off;
 
-	a6xx_bus_clear_pending_transactions(adreno_gpu, a6xx_gpu->hung);
+	adreno_gpu->funcs->bus_halt(adreno_gpu, a6xx_gpu->hung);
 
 	/* tell the GMU we want to slumber */
 	ret = a6xx_gmu_notify_slumber(gmu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 6e335907e4fcb..f3ea642f255dc 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1601,7 +1601,7 @@ static void a6xx_recover(struct msm_gpu *gpu)
 
 	if (adreno_has_gmu_wrapper(adreno_gpu) || adreno_has_rgmu(adreno_gpu)) {
 		/* Drain the outstanding traffic on memory buses */
-		a6xx_bus_clear_pending_transactions(adreno_gpu, true);
+		adreno_gpu->funcs->bus_halt(adreno_gpu, true);
 
 		/* Reset the GPU to a clean state */
 		a6xx_gpu_sw_reset(gpu, true);
@@ -2326,7 +2326,7 @@ static int a6xx_pm_suspend(struct msm_gpu *gpu)
 	mutex_lock(&a6xx_gpu->gmu.lock);
 
 	/* Drain the outstanding traffic on memory buses */
-	a6xx_bus_clear_pending_transactions(adreno_gpu, true);
+	adreno_gpu->funcs->bus_halt(adreno_gpu, true);
 
 	if (adreno_is_a619_holi(adreno_gpu))
 		a6xx_sptprac_disable(gmu);
@@ -2694,6 +2694,7 @@ const struct adreno_gpu_funcs a6xx_gpu_funcs = {
 	},
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_gmu_get_timestamp,
+	.bus_halt = a6xx_bus_clear_pending_transactions,
 };
 
 const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
@@ -2724,6 +2725,7 @@ const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
 	},
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_get_timestamp,
+	.bus_halt = a6xx_bus_clear_pending_transactions,
 };
 
 const struct adreno_gpu_funcs a7xx_gpu_funcs = {
@@ -2756,4 +2758,5 @@ const struct adreno_gpu_funcs a7xx_gpu_funcs = {
 	},
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_gmu_get_timestamp,
+	.bus_halt = a6xx_bus_clear_pending_transactions,
 };
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 4417c916822b5..d0ea173c6835b 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -77,6 +77,7 @@ struct adreno_gpu_funcs {
 	struct msm_gpu_funcs base;
 	struct msm_gpu *(*init)(struct drm_device *dev);
 	int (*get_timestamp)(struct msm_gpu *gpu, uint64_t *value);
+	void (*bus_halt)(struct adreno_gpu *adreno_gpu, bool gx_off);
 };
 
 struct adreno_reglist {
-- 
2.53.0

