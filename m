Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377272;
	b=xM9v2HvmBwDoBzVRKupNtLnAG2TYnMHNSJZmfelRzkEscGaxSemEfu5tbjV7ar2T5G6r
	 aosIISVh503lYkUOWLyZ8n4a7b345he8FkdEF2Zrrd4xZdf/hVCx2XiLJ7q2jC78/u4hQ
	 HVVqsdW/uYGHYt4Df1OWclBCQJaaI5tivHnHVHB2s31gleefEqTXOHiCHYq7vK1Pznmku
	 37wBnvZPN/ooHQLpfGl40B+XC9kCfce9gBglyNwk8B0QTAXw2coU3H9IZEPfCkutjt2p9
	 VDi6Dq0FJ4kLBDv3vUCQMFXBjzkxAK4LBRjrqwcYWZSpmjD1ebVbTag+mG2ptLEs86w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HBBebMm9a9X4lOvZ8mUHDj5dcbgIEjRktOKLrfaZ0LQ=;
	b=Ai01SjvjMu/1e59UwRhys4aESX2oUANyTl15ztQOZ1pRLBmZTyLIdqUirhNBjCdFXG05
	 vhOzPaYeb7mFBIyuJ/JRPU8AWTVtAMiJuKK6qbqCpOmLK5lnEAW4aZemhjM3osmWJCKln
	 fB76SCrmtvCyQTbrmUuupwTVFIKb0mHqh5uMepigToC/imPp6jmrD+uBd+NXEUcUFSFJ+
	 IYA71r3luU6IiaixrWLmD0FwXHW44HA+YRSTU3+C8jbGdJSb6wIQZ1o9GzJCd0RjbTk5D
	 hXFuYJkBdDv3NvXWT+zmLKjH9F5YSA/cS/q/xx9r0qs6wFASGFNPsmAN4E9I5zAoe3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+zSOTHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC811606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+zSOTHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3AF1F0156C;
	Tue, 15 Dec 2026 23:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377271;
	bh=HBBebMm9a9X4lOvZ8mUHDj5dcbgIEjRktOKLrfaZ0LQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W+zSOTHwpW20WwUGAZhjm96WMWFRg7CzLVohDTrvbGzcj5UI52g/tW0REvv5jjWOp
	 1Nxpx2S7v8Ox6tq9KGIhlajoA2E+pkzPmX1HQ63Iaw6of8ThxTUxLGnpUFwOjHGOJm
	 s0PLV6QaKQFCmtXMnnRogQIbJn9Gjms91V/91EPKpo9xKv50NdZjy+PXD4Hs0gnn0+
	 iDB4eA9eJeUbjjC/ttsiaueoQOtTmI4/CZRuligpyduo+wn6K8aiJvCr46uWTHAbtV
	 hqnsaSuBQrpG1Ul+3ghvnWJRR8ThMCc8ptTEqysEcRSB6t/D8/TKQWegb0/aQXZ5Go
	 +oyw+L+Nia4cQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shiwu Zhang <shiwu.zhang@amd.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/3] drm/amdgpu: retire rb settings from gfx v12.1.0
Date: Tue, 15 Dec 2026 18:27:47 -0500
Message-ID: <20261215232730.177995-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121544-cape-much-7364@gregkh>
References: <2026121544-cape-much-7364@gregkh>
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

From: Shiwu Zhang <shiwu.zhang@amd.com>

[ Upstream commit 188edb8a6243f47fbdd4caae7fb80b0457ebaaa1 ]

Use the default all zero settings.

Signed-off-by: Shiwu Zhang <shiwu.zhang@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: f16f5f0ca1d5 ("drm/amdgpu: Disable XNACK retry on GFX12.1")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 56 --------------------------
 1 file changed, 56 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 254bb40db5dc2..39bbbe00e9688 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -1649,61 +1649,6 @@ static u32 gfx_v12_1_get_sa_active_bitmap(struct amdgpu_device *adev,
 	return sa_mask & (~(gc_disabled_sa_mask | gc_user_disabled_sa_mask));
 }
 
-static u32 gfx_v12_1_get_rb_active_bitmap(struct amdgpu_device *adev,
-					  int xcc_id)
-{
-	u32 gc_disabled_rb_mask, gc_user_disabled_rb_mask;
-	u32 rb_mask;
-
-	gc_disabled_rb_mask = RREG32_SOC15(GC, GET_INST(GC, xcc_id),
-					   regCC_RB_BACKEND_DISABLE);
-	gc_disabled_rb_mask = REG_GET_FIELD(gc_disabled_rb_mask,
-					    CC_RB_BACKEND_DISABLE,
-					    BACKEND_DISABLE);
-	gc_user_disabled_rb_mask = RREG32_SOC15(GC, GET_INST(GC, xcc_id),
-						regGC_USER_RB_BACKEND_DISABLE);
-	gc_user_disabled_rb_mask = REG_GET_FIELD(gc_user_disabled_rb_mask,
-						 GC_USER_RB_BACKEND_DISABLE,
-						 BACKEND_DISABLE);
-	rb_mask = amdgpu_gfx_create_bitmask(adev->gfx.config.max_backends_per_se *
-					    adev->gfx.config.max_shader_engines);
-
-	return rb_mask & (~(gc_disabled_rb_mask | gc_user_disabled_rb_mask));
-}
-
-static void gfx_v12_1_setup_rb(struct amdgpu_device *adev)
-{
-	u32 rb_bitmap_width_per_sa;
-	u32 max_sa;
-	u32 active_sa_bitmap;
-	u32 global_active_rb_bitmap;
-	u32 active_rb_bitmap = 0;
-	u32 i;
-	int xcc_id;
-
-	for (xcc_id = 0; xcc_id < NUM_XCC(adev->gfx.xcc_mask); xcc_id++) {
-		/* query sa bitmap from SA_UNIT_DISABLE registers */
-		active_sa_bitmap = gfx_v12_1_get_sa_active_bitmap(adev, xcc_id);
-		/* query rb bitmap from RB_BACKEND_DISABLE registers */
-		global_active_rb_bitmap = gfx_v12_1_get_rb_active_bitmap(adev, xcc_id);
-
-		/* generate active rb bitmap according to active sa bitmap */
-		max_sa = adev->gfx.config.max_shader_engines *
-			 adev->gfx.config.max_sh_per_se;
-		rb_bitmap_width_per_sa = adev->gfx.config.max_backends_per_se /
-					 adev->gfx.config.max_sh_per_se;
-		for (i = 0; i < max_sa; i++) {
-			if (active_sa_bitmap & (1 << i))
-				active_rb_bitmap |= (0x3 << (i * rb_bitmap_width_per_sa));
-		}
-
-		active_rb_bitmap |= global_active_rb_bitmap;
-	}
-
-	adev->gfx.config.backend_enable_mask = active_rb_bitmap;
-	adev->gfx.config.num_rbs = hweight32(active_rb_bitmap);
-}
-
 static void gfx_v12_1_xcc_init_compute_vmid(struct amdgpu_device *adev,
 					    int xcc_id)
 {
@@ -1801,7 +1746,6 @@ static void gfx_v12_1_constants_init(struct amdgpu_device *adev)
 
 	num_xcc = NUM_XCC(adev->gfx.xcc_mask);
 
-	gfx_v12_1_setup_rb(adev);
 	gfx_v12_1_get_cu_info(adev, &adev->gfx.cu_info);
 	gfx_v12_1_get_tcc_info(adev);
 	adev->gfx.config.pa_sc_tile_steering_override = 0;
-- 
2.53.0

