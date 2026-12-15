Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377272;
	b=JeiKwkMHAl7LU1oOyk7kxsruRzJth2wmsAde9T5rfTZ3Pb22mcDJDw3jBXAVYyBsg3+l
	 g9eJ3jWufRmw0f8Yae0J92Spmfm7U+6ee1QxLrf9UruOm0GRR+5uu38DL4B+XgFmulD1F
	 P1AIrOfp/PIijca3FafRto/LpzU3cIgUXP2BofxSwde3R9QxarRKfqs1lFjDDM+toDMTJ
	 4ajL+xR8A0CJpquDnkHelzqIJ/ZboidKP14cY1JoVqVAsbfZWbvOx53CrcYu9icOmi/iM
	 QMPJbs2PCQgeQ3BGspsC/yJdTOrQO2qWtQmSfw4RMhv7moSmIYOVG6fmsT6Z+8npE/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2oQsCrLgiW5Sx3JLBPpN74EhnBx+XGQrCVmWz5qtybo=;
	b=K+jnRxpOs4QZ8oGxFIMBfqAHQdEUMtqJMrXX8urX7ItxjdMfKdI2pxu+vf1rloiODl/L
	 V/QYhLAiQjgGVDjwCtFbbSjssggfeefZRJIlc/Tdb+xlaE+x8oaze9aCIKNHKMXlA0l0G
	 DecKjT73fe2aP2cNBZnaXXdgOvsheI5GE0PIqW2epihkQhoWeoKizKO8q39nVcWFEKWs+
	 AEAKrm6+UC1PayES2LqyiFHj3MlwffKgiJUkuUGLSImAg2/MPxLNnTQWm+b9+Wgs56w9C
	 VDQFZTWwcyBeHG6ZaaLF5YXE0SmUmggwulEtfY7eL4yga78zD0erTGDDjvqjWynfShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Az0F1B5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4B7606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Az0F1B5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D271F01564;
	Tue, 15 Dec 2026 23:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377272;
	bh=2oQsCrLgiW5Sx3JLBPpN74EhnBx+XGQrCVmWz5qtybo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Az0F1B5kbuQv80m9eZ4upvL22itdymAwpiG5p6RvIrGQ7eo42245hiMzc9xrhQtQX
	 A9kUYk3dCMVCUXynduL91JS4LbyZYDaJs06TmjpYhtdBFXBpEcRCvijIKZ4oVvHzj9
	 elf2tvNovwEfS4mOflNM4m+Q7yzBnWhN37/kBPDF+UBH4UIUtTu1WRyszkWpSul2+U
	 emeEPs2WiIPhcAFE5feAGPoTYVX42P6sl/VAG08DDubEhz/YrjkJntpmDWpqemPAhG
	 80Ue9uRxBiQJYCeP9k/DIVqcxsjDWZgu37EH+op1M+YI2NpPxnO7vOTjrkqvMxNTO5
	 ZaUWqH36QaPiw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alex Sierra <alex.sierra@amd.com>,
	Mukul Joshi <mukul.joshi@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/3] drm/amdgpu: disable XNACK replay for all VMIDs on GC 12.1.0 A0
Date: Tue, 15 Dec 2026 18:27:48 -0500
Message-ID: <20261215232730.177995-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215232730.177995-1-sashal@kernel.org>
References: <2026121544-cape-much-7364@gregkh>
 <20261215232730.177995-1-sashal@kernel.org>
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

From: Alex Sierra <alex.sierra@amd.com>

[ Upstream commit acef787228d7e8fd57cb6a2e8681e5be97b033b9 ]

XNACK is not supported on A0. Updating RETRY_DISABLE only for the VMID
in use gives unreliable control, so all VMIDs must be programmed
identically.

Set SH_MEM_CONFIG.RETRY_DISABLE = 1 on rev_id 0 for every VMID in both
constants init and compute VMID init, so XNACK replay is off from device
boot up.

Signed-off-by: Alex Sierra <alex.sierra@amd.com>
Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: f16f5f0ca1d5 ("drm/amdgpu: Disable XNACK retry on GFX12.1")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 20 ++++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/soc_v1_0.h  | 22 ++++++++++++++++++++++
 2 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 39bbbe00e9688..9a7441b94e966 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -1649,11 +1649,23 @@ static u32 gfx_v12_1_get_sa_active_bitmap(struct amdgpu_device *adev,
 	return sa_mask & (~(gc_disabled_sa_mask | gc_user_disabled_sa_mask));
 }
 
+static u32 gfx_v12_1_get_sh_mem_config(struct amdgpu_device *adev)
+{
+	u32 sh_mem_config = DEFAULT_SH_MEM_CONFIG;
+
+	/* GC 12.1.0 A0 requires RETRY_DISABLE in SH_MEM_CONFIG. */
+	if (SOC_V1_0_DIE_REV_XCD(adev->rev_id) == 0)
+		sh_mem_config |= 1 << SH_MEM_CONFIG__RETRY_DISABLE__SHIFT;
+
+	return sh_mem_config;
+}
+
 static void gfx_v12_1_xcc_init_compute_vmid(struct amdgpu_device *adev,
 					    int xcc_id)
 {
 	int i;
 	uint32_t sh_mem_bases;
+	uint32_t sh_mem_config;
 	uint32_t data;
 
 	/*
@@ -1665,12 +1677,13 @@ static void gfx_v12_1_xcc_init_compute_vmid(struct amdgpu_device *adev,
 				     (adev->gmc.private_aperture_start >> 58));
 	sh_mem_bases = REG_SET_FIELD(sh_mem_bases, SH_MEM_BASES, SHARED_BASE,
 				     (adev->gmc.shared_aperture_start >> 48));
+	sh_mem_config = gfx_v12_1_get_sh_mem_config(adev);
 
 	mutex_lock(&adev->srbm_mutex);
 	for (i = adev->vm_manager.first_kfd_vmid; i < AMDGPU_NUM_VMID; i++) {
 		soc_v1_0_grbm_select(adev, 0, 0, 0, i, GET_INST(GC, xcc_id));
 		/* CP and shaders */
-		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regSH_MEM_CONFIG, DEFAULT_SH_MEM_CONFIG);
+		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regSH_MEM_CONFIG, sh_mem_config);
 		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regSH_MEM_BASES, sh_mem_bases);
 
 		/* Enable trap for each kfd vmid. */
@@ -1713,8 +1726,11 @@ static void gfx_v12_1_xcc_constants_init(struct amdgpu_device *adev,
 					 int xcc_id)
 {
 	u32 tmp;
+	u32 sh_mem_config;
 	int i;
 
+	sh_mem_config = gfx_v12_1_get_sh_mem_config(adev);
+
 	/* XXX SH_MEM regs */
 	/* where to put LDS, scratch, GPUVM in FSA64 space */
 	mutex_lock(&adev->srbm_mutex);
@@ -1722,7 +1738,7 @@ static void gfx_v12_1_xcc_constants_init(struct amdgpu_device *adev,
 		soc_v1_0_grbm_select(adev, 0, 0, 0, i, GET_INST(GC, xcc_id));
 		/* CP and shaders */
 		WREG32_SOC15(GC, GET_INST(GC, xcc_id),
-			     regSH_MEM_CONFIG, DEFAULT_SH_MEM_CONFIG);
+			     regSH_MEM_CONFIG, sh_mem_config);
 		if (i != 0) {
 			tmp = REG_SET_FIELD(0, SH_MEM_BASES, PRIVATE_BASE,
 				(adev->gmc.private_aperture_start >> 58));
diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h
index 16c220fcc4e92..ea05bd05d9717 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h
@@ -25,6 +25,28 @@
 
 extern const struct amdgpu_ip_block_version soc_v1_0_common_ip_block;
 
+/*
+ * die_info[0].die_id from IP discovery encodes the silicon revision:
+ *   bit[15:12] Reserved
+ *   bit[11:8] MID revision
+ *   bit[7:4]  AID revision
+ *   bit[3:0]  XCD revision
+ * The value is copied into adev->rev_id[15:0] (rev_id[31:16] are 0) and mapped
+ * to adev->external_rev_id in soc_v1_0_set_rev_id().
+ */
+#define SOC_V1_0_DIE_REV_XCD__SHIFT 0
+#define SOC_V1_0_DIE_REV_XCD__MASK  0x00f
+#define SOC_V1_0_DIE_REV_AID__SHIFT 4
+#define SOC_V1_0_DIE_REV_AID__MASK  0x0f0
+#define SOC_V1_0_DIE_REV_MID__SHIFT 8
+#define SOC_V1_0_DIE_REV_MID__MASK  0xf00
+#define SOC_V1_0_DIE_REV(mid, aid, xcd)           \
+	(((mid) << SOC_V1_0_DIE_REV_MID__SHIFT) | \
+	 ((aid) << SOC_V1_0_DIE_REV_AID__SHIFT) | \
+	 ((xcd) << SOC_V1_0_DIE_REV_XCD__SHIFT))
+#define SOC_V1_0_DIE_REV_XCD(rev_id)          \
+	(((rev_id) & SOC_V1_0_DIE_REV_XCD__MASK) >> SOC_V1_0_DIE_REV_XCD__SHIFT)
+
 void soc_v1_0_grbm_select(struct amdgpu_device *adev,
 			  u32 me, u32 pipe,
 			  u32 queue, u32 vmid,
-- 
2.53.0

