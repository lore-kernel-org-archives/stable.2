Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379638;
	b=4sIOh5uj19ZSzsYh9X2UAMFMHRmOlAtOHXErwomb6IfMgRqwWQWSLA+RTSMMJXE2w/sT
	 0bVQdleM2GwE96Jp5sTLA05QuCy8dydIpnXBsWtvmungJy5CncSb2mGrQ73kVfJsGiVyQ
	 +/k2+YOOAfHL/bO9HLW6sGd3k9T0LiqwF27vr0xrS4Iea/GtQTHQz69/lPapH6/GoHleR
	 GqTzx4re6MLGo8TX7EAA09xAV2U7+F9Ns7wN/NY5XRwxaBBBYNq0yPhbb+hUeD5V2Nr8b
	 8zt7SRPzVjBPK+mbSAP+6Sl27Zp38bKnSLhV31O8Yqh44l/ewpEnmFWy89clpCbmNQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nqk8K8R5QGjkoPdkIPgVrvsuW0ShE/0ZAQTl7UUhMHw=;
	b=3SUmpRi65AWMDeP3FEYBEKO23PFGvlP4FbBrMb4V6Vgd6Q/VLI0jcyFTHSg5TiLeuMTB
	 P0k2LBVBD+SN0lOLyoGwIdHIblyIEkqyi1O6sKQpDiUMioMC9Z3cFBjAedXjM+Hh9jAga
	 fxbNffLRRXpSfFXW4lzis6uewIO4r8ozwct7GT72YTwYlZaZYgSLkkazzdzNlrxPNCwZ3
	 MQjgqXXM0Tot5Oqgzgl5JJV0SDjXYokURy6TJkAbYSQqKMj4v9T2NshvyQd5T8UhUvkE6
	 4FoXEJ9Y/u+/mmgblSnvt6HCmwcMkQwZ4KtVsVw/dYm8EHGW/UwehBv7s0UKrbjHLPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1F6fRFa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B78606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1F6fRFa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771141F00936;
	Wed, 16 Dec 2026 00:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379638;
	bh=Nqk8K8R5QGjkoPdkIPgVrvsuW0ShE/0ZAQTl7UUhMHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n1F6fRFau0uhnZvllJPdS64qz+wrBxT7tZxw1bWkpQAbMaBQtnsKmABQhu/exQ/O2
	 vQivyIVbTwYzpvMQ5vDQSgqyEZ49HimSPOo3jZ0IhmoJsbYGNMGwFnF/187sNdQ9LE
	 dLlpUQL8VwL6FkW/F5MLHn2UH3dYDJypIbueLBsu54/7jcV0II8vA7hkSf8tdAzE02
	 Bu5paF9jcF5V8IDaor7ACOekfhfZsPpKmY5J5Q3eWQjp1YZsLrjOldDzdeLc7u+han
	 1pNrF/cskJojX2osli3GelpF9cH7gcYla+kjxMGEIBjxgNGNsajDbbB6Dl+mjmrShq
	 Nhj8dsZwc8EHA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Connor Abbott <cwabbott0@gmail.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/msm/a6xx: Reset preemption records across suspend
Date: Tue, 15 Dec 2026 19:07:16 -0500
Message-ID: <20261216000623.537251-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121547-plow-rosy-3ade@gregkh>
References: <2026121547-plow-rosy-3ade@gregkh>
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

[ Upstream commit 034b2e10481fa8900668eacea00bdb2efe2bc125 ]

The preemption records are initialised only once at probe time. On every
resume, a6xx_preempt_hw_init() and a8xx_preempt_hw_init() refresh only a
subset of the fields (rptr, wptr, rptr_addr, info, data, rbase). Whatever
else the CP wrote into the record before the GPU was power-collapsed
is left in place and gets consumed again by the CP on the next preemption,
now carrying stale context state.

To fix this, zero the whole preemption record on suspend and fully
initialise every field in the hw_init path.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Cc: stable@vger.kernel.org
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Tested-by: Connor Abbott <cwabbott0@gmail.com>
Patchwork: https://patchwork.freedesktop.org/patch/762801/
Message-ID: <20261024-assorted-fixes-oct-v1-6-2977f974ddb7@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
[ sashal: Inlined the upstream reset loop in both existing suspend callbacks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     |  8 ++++++++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 24 ++++++++---------------
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 94543360c982a..aa0e573ee35ca 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2305,6 +2305,10 @@ static int a6xx_gmu_pm_suspend(struct msm_gpu *gpu)
 		for (i = 0; i < gpu->nr_rings; i++)
 			a6xx_gpu->shadow[i] = 0;
 
+	if (gpu->nr_rings > 1)
+		for (i = 0; i < gpu->nr_rings; i++)
+			memset(a6xx_gpu->preempt[i], 0, a6xx_gpu->preempt_bo[i]->size);
+
 	gpu->suspend_count++;
 
 	return 0;
@@ -2344,6 +2348,10 @@ static int a6xx_pm_suspend(struct msm_gpu *gpu)
 		for (i = 0; i < gpu->nr_rings; i++)
 			a6xx_gpu->shadow[i] = 0;
 
+	if (gpu->nr_rings > 1)
+		for (i = 0; i < gpu->nr_rings; i++)
+			memset(a6xx_gpu->preempt[i], 0, a6xx_gpu->preempt_bo[i]->size);
+
 	gpu->suspend_count++;
 
 	return 0;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 747a22afad9f6..18e6680b04510 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -215,12 +215,17 @@ void a6xx_preempt_hw_init(struct msm_gpu *gpu)
 	for (i = 0; i < gpu->nr_rings; i++) {
 		struct a6xx_preempt_record *record_ptr = a6xx_gpu->preempt[i];
 
-		record_ptr->wptr = 0;
-		record_ptr->rptr = 0;
-		record_ptr->rptr_addr = shadowptr(a6xx_gpu, gpu->rb[i]);
+		record_ptr->magic = A6XX_PREEMPT_RECORD_MAGIC;
 		record_ptr->info = 0;
+		record_ptr->errno = 0;
 		record_ptr->data = 0;
+		record_ptr->cntl = MSM_GPU_RB_CNTL_DEFAULT;
+		record_ptr->rptr = 0;
+		record_ptr->wptr = 0;
+		record_ptr->rptr_addr = shadowptr(a6xx_gpu, gpu->rb[i]);
 		record_ptr->rbase = gpu->rb[i]->iova;
+		record_ptr->counter = 0;
+		record_ptr->bv_rptr_addr = rbmemptr(gpu->rb[i], bv_rptr);
 	}
 
 	/* Write a 0 to signal that we aren't switching pagetables */
@@ -377,8 +382,6 @@ static int preempt_init_ring(struct a6xx_gpu *a6xx_gpu,
 	a6xx_gpu->preempt_iova[ring->id] = iova;
 	a6xx_gpu->preempt[ring->id] = ptr;
 
-	struct a6xx_preempt_record *record_ptr = ptr;
-
 	ptr = msm_gem_kernel_new(gpu->dev,
 		PREEMPT_SMMU_INFO_SIZE,
 		MSM_BO_WC | MSM_BO_MAP_PRIV | MSM_BO_GPU_READONLY,
@@ -404,17 +407,6 @@ static int preempt_init_ring(struct a6xx_gpu *a6xx_gpu,
 	smmu_info_ptr->asid = 0xdecafbad;
 	smmu_info_ptr->context_idr = 0;
 
-	/* Set up the defaults on the preemption record */
-	record_ptr->magic = A6XX_PREEMPT_RECORD_MAGIC;
-	record_ptr->info = 0;
-	record_ptr->data = 0;
-	record_ptr->rptr = 0;
-	record_ptr->wptr = 0;
-	record_ptr->cntl = MSM_GPU_RB_CNTL_DEFAULT;
-	record_ptr->rbase = ring->iova;
-	record_ptr->counter = 0;
-	record_ptr->bv_rptr_addr = rbmemptr(ring, bv_rptr);
-
 	return 0;
 }
 
-- 
2.53.0

