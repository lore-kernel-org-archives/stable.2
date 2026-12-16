Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381261;
	b=KyhBoUtSDNwZ/4/NifWu9qToT0CtfR1WJJ20AeKHuJV51fN7zz1XWXUHqBtZ7m+QfM0s
	 pDunCEgbra6KaKCcNyQhNf1QuUHSEqfEfu+9RnWvBgLswKH70r3V8jsQczzMvYhpgJtpK
	 HD1ffgAxQWWpEZovj9HSCDyMFVQebp+gaRZC7afr+jUNvucBy5X0yHH4NkUw9WueJbHxZ
	 5wghRIORvYg1FZwtN79YdBFlVbsXqJkadXWLqp5NqmrOPP6T4d40qnQRgWVW3f5YNXMqB
	 UL24+vEB0zx7ihMr4VxvdpUvPXBo9aqTQrVpME/nEonQk4BrA9+sPSXS5PxRw/dPSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JnV3A0SB3RljQICQt3ChNNBtg1e+l+rrjUhRjUvo2Jc=;
	b=w2b6oMIO3a8scjyGVw14YeXhZSAh6COSVfEYXosOpjYL8+plv/U/23LBm7Yow866R+2m
	 6t8GodWVGCdrboeE3sHjOYDntWpXJtFwtWGb41taJeFUJVQseY5pM9OgU+rtJHlCNMUmx
	 +MPS+5JUi/zNUgsfxjf8327x8Iv0C7Or6aQ5xKYF54I7M+P1trzNghbC01v1dBRQiJQZ2
	 pTQKTs186OiPvvowVa0maBq3iRnWWny6BrlKFhUPh03+kJJoi8TRor5RX+x/tB04x/PYR
	 ERHl3v+QNpEucPE+7Sjtpyl5WhgCjkSNHkbEwz4b5kiuPRyDvyk5RvszrPHXVFIwSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N87k5Yns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203F4606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N87k5Yns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D3E01F01566;
	Wed, 16 Dec 2026 00:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381261;
	bh=JnV3A0SB3RljQICQt3ChNNBtg1e+l+rrjUhRjUvo2Jc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N87k5YnsISt71Du8yxlThHPi6MOi6528I94y4HZ7lk6RQPMUbyJ9L46DzxbR0BQzP
	 vwcWNjnpyahl+iS0P4nNqVgQovhQp9ldCpC6ohxVnZOs2wZ22s6KQuKI+Nms7mrA2p
	 V0mzpuYMTsP39fhoFtElcpBNWTlJvfEB7bwRIcULZ+56lfL9TMjnDB/xoeAchorhUb
	 jrlp0qdgKknijpT3r7R2BhVec/WP2XKkULwi1yXekDbJtsQQCVsklmKB0PfOVG5Pug
	 Lvwmk7fVbs8dpRMJSzUpAAHGDwS9//vWudEfDuGlgEZBFQk4JNjp9nNU2wfoyaKS8B
	 zCP8baQ7JgdJg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 4/7] drm/msm/adreno: Add MMU fault handler to adreno_gpu_func
Date: Tue, 15 Dec 2026 19:34:13 -0500
Message-ID: <20261216003405.882295-4-sashal@kernel.org>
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

[ Upstream commit 0d9f5ee4583e770449c081460c2a3ff22532a1c2 ]

Move MMU fault handler for each generation to adreno function list. This
will help to use common code for mmu pagefault handler registration between
a6x/a7x and a8x layer.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/689007/
Message-ID: <20251118-kaana-gpu-support-v4-8-86eeb8e93fb6@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Stable-dep-of: 0989920b0904 ("drm/msm/a6xx: Fix stale boot up BW vote")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 5 ++++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index f3ea642f255dc..342215b290434 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2650,7 +2650,7 @@ static struct msm_gpu *a6xx_gpu_init(struct drm_device *dev)
 	adreno_gpu->uche_trap_base = 0x1fffffffff000ull;
 
 	msm_mmu_set_fault_handler(to_msm_vm(gpu->vm)->mmu, gpu,
-				  a6xx_fault_handler);
+				  adreno_gpu->funcs->mmu_fault_handler);
 
 	ret = a6xx_calc_ubwc_config(adreno_gpu);
 	if (ret) {
@@ -2695,6 +2695,7 @@ const struct adreno_gpu_funcs a6xx_gpu_funcs = {
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_gmu_get_timestamp,
 	.bus_halt = a6xx_bus_clear_pending_transactions,
+	.mmu_fault_handler = a6xx_fault_handler,
 };
 
 const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
@@ -2726,6 +2727,7 @@ const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_get_timestamp,
 	.bus_halt = a6xx_bus_clear_pending_transactions,
+	.mmu_fault_handler = a6xx_fault_handler,
 };
 
 const struct adreno_gpu_funcs a7xx_gpu_funcs = {
@@ -2759,4 +2761,5 @@ const struct adreno_gpu_funcs a7xx_gpu_funcs = {
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_gmu_get_timestamp,
 	.bus_halt = a6xx_bus_clear_pending_transactions,
+	.mmu_fault_handler = a6xx_fault_handler,
 };
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index d0ea173c6835b..3b20a4b1daf7a 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -78,6 +78,7 @@ struct adreno_gpu_funcs {
 	struct msm_gpu *(*init)(struct drm_device *dev);
 	int (*get_timestamp)(struct msm_gpu *gpu, uint64_t *value);
 	void (*bus_halt)(struct adreno_gpu *adreno_gpu, bool gx_off);
+	int (*mmu_fault_handler)(void *arg, unsigned long iova, int flags, void *data);
 };
 
 struct adreno_reglist {
-- 
2.53.0

