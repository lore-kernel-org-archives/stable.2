Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377273;
	b=wIxmCQbClDOAr84a12RJ+NW9SYqY/FXfrUld1cjVbBs0H5ntW7Fw0geiuyWeg+nPAzYP
	 YchqEpvL+2PW6IA2OsXeXAjrpIcSPISYXxxKdFnPea7wOLXW3ror5ViOi4oe81Lv54cKY
	 jLRDkb6ymMimlC6EinpsZaTGnre4MTiogIaUbbtEwoNx4XyAitRWPOGVRXgCFKhl3tXQ9
	 Fhg1WIXNx1Tfr+r4FLZrQyJFE7/d5Sll7LD0hDWFnn+AfV4FbjmznBbpa9GIa8yDlswZ+
	 K1h2m3murU/lWdmqVFztUp8Vwq7lDOkW0mWLqMseh9T3dA2fWFayoGljiUaVcTiLx7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=avUWJGgsbQgNwX2iKiGel8OKXpLqiF3Rlu+T9vJVkio=;
	b=Zte4T7HNTtuLgroeWPeWQWpB5wpJUQzt66T2/gG2UURMiRwRztNLG9hh2fit22Fqt5mi
	 rltkv0xlN++1Iy/qeVrLssBH4E8STZB97jQcefMllAdgGahmm7Nr8zGEk75rb0ArQgPe3
	 rcN9D9rlkiVp3HPYVY3q6jyZmY/0TdOYXTvvFtTw1pd8Ind59h8QZ2Ry4ioSmPNA2RziZ
	 riRICv+sshTiBvYCJ8gWVdGsPd38dZlhoKGCd9k8xE+lStANqGau0jfPRbNzBy3hT3ZYd
	 rnHOxRq5bEIsNF8vVQuPzxMg11U8u5t79ZS68S96kwd7TiFf7ajob1OCZS5s2dSF4xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rk2uFXYE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95187606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rk2uFXYE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 959AA1F00936;
	Tue, 15 Dec 2026 23:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377273;
	bh=avUWJGgsbQgNwX2iKiGel8OKXpLqiF3Rlu+T9vJVkio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rk2uFXYEIij4fKW2+AOo0PlfniOjz53VKt5zn4oxvt13+D2BoPlEXBT0b/n9xXRow
	 6ngZX6cjuyjqIQar6k9htZljNy0GTW1U5e/3aLFRoeIxNn8o6vHHgCDnLcr8akTCgF
	 DYW5f9DaX5/VoHGMoD5rJn0uGjqnNgGqSgI+LlWtgjHc05Sdc6Cq677bXRtxnE7xhY
	 qZhEIUpvD/rfnOHsQ1souq0VgNPn27LXM/PP7qICzGrYAZMAmXAv/sp2IgCGH+cVNq
	 2juaA/QTujqCnGxWFGyqQ7qI1r87HMY1fHYEP8rhsw6Aa/nFIbu2W4soPUdTWPcZN3
	 bUf5lntn3nkDg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kent Russell <kent.russell@amd.com>,
	Mukul Joshi <mukul.joshi@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 3/3] drm/amdgpu: Disable XNACK retry on GFX12.1
Date: Tue, 15 Dec 2026 18:27:49 -0500
Message-ID: <20261215232730.177995-3-sashal@kernel.org>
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

From: Kent Russell <kent.russell@amd.com>

[ Upstream commit f16f5f0ca1d50895de21ac35bf2244e5ae615642 ]

This feature cannot be properly supported, so disable it both on the
amdgpu side and the amdkfd side.

v2: Remove dead code (thanks Sashiko-bot)
v3: Remove unneeded extra check (thanks Mukul/Philip)
v4: Remove dead code (thanks Mukul)

Signed-off-by: Kent Russell <kent.russell@amd.com>
Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit dd28915031f35d264a79fea9abc7b50f98b84d25)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c        |  7 +++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c         | 17 +++++++----------
 .../amdkfd/kfd_device_queue_manager_v12_1.c    | 18 ++++--------------
 3 files changed, 18 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
index cfaba98839d5d..e831ce9d51727 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -1016,6 +1016,13 @@ void amdgpu_gmc_noretry_set(struct amdgpu_device *adev)
 		gmc->noretry = 1;
 	else
 		gmc->noretry = (amdgpu_noretry == -1) ? noretry_default : amdgpu_noretry;
+
+	/* XNACK cannot be enabled on GFX12.1, so keep noretry=1 */
+	if (gc_ver == IP_VERSION(12, 1, 0)) {
+		if (amdgpu_noretry == 0)
+			dev_warn(adev->dev, "Unable to set noretry = 0 on GFX12.1. Keeping noretry = 1");
+		gmc->noretry = 1;
+	}
 }
 
 void amdgpu_gmc_set_vm_fault_masks(struct amdgpu_device *adev, int hub_type,
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 9a7441b94e966..8aa189631ff9c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -1653,9 +1653,8 @@ static u32 gfx_v12_1_get_sh_mem_config(struct amdgpu_device *adev)
 {
 	u32 sh_mem_config = DEFAULT_SH_MEM_CONFIG;
 
-	/* GC 12.1.0 A0 requires RETRY_DISABLE in SH_MEM_CONFIG. */
-	if (SOC_V1_0_DIE_REV_XCD(adev->rev_id) == 0)
-		sh_mem_config |= 1 << SH_MEM_CONFIG__RETRY_DISABLE__SHIFT;
+	/* XNACK cannot be enabled for GFX12.1 */
+	sh_mem_config |= 1 << SH_MEM_CONFIG__RETRY_DISABLE__SHIFT;
 
 	return sh_mem_config;
 }
@@ -1711,14 +1710,12 @@ static void gfx_v12_1_get_tcc_info(struct amdgpu_device *adev)
 
 static void gfx_v12_1_xcc_xnack_set_chicken_bits(struct amdgpu_device *adev, int xcc_id)
 {
-	/* NOTE: COMPRESSION_ENABLE is used a chicken bit to enable/disable xcc xnack */
+	/* NOTE: COMPRESSION_ENABLE is used as a chicken bit to enable/disable xcc xnack
+	 * Since xnack retry is disabled for GFX12.1, set it to 0 unconditionally
+	 */
 	mutex_lock(&adev->srbm_mutex);
-	if (!adev->gmc.noretry) {
-		WREG32_FIELD15_PREREG(GC, GET_INST(GC, xcc_id),
-				      TCP_PERFCOUNTER_FILTER, COMPRESSION_ENABLE, 0x1);
-	} else
-		WREG32_FIELD15_PREREG(GC, GET_INST(GC, xcc_id),
-				      TCP_PERFCOUNTER_FILTER, COMPRESSION_ENABLE, 0x0);
+	WREG32_FIELD15_PREREG(GC, GET_INST(GC, xcc_id),
+			      TCP_PERFCOUNTER_FILTER, COMPRESSION_ENABLE, 0x0);
 	mutex_unlock(&adev->srbm_mutex);
 }
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager_v12_1.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager_v12_1.c
index 5259893713782..63ba13a60b982 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager_v12_1.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager_v12_1.c
@@ -54,7 +54,6 @@ static int update_qpd_v12_1(struct device_queue_manager *dqm,
 	struct kfd_process_device *pdd;
 	struct amdgpu_device *adev = dqm->dev->adev;
 	struct amdgpu_vmhub *hub = &adev->vmhub[AMDGPU_GFXHUB(0)];
-	bool xnack_enabled;
 
 	pdd = qpd_to_pdd(qpd);
 	qpd->vm_cntx_cntl = hub->vm_cntx_cntl;
@@ -72,19 +71,10 @@ static int update_qpd_v12_1(struct device_queue_manager *dqm,
 		qpd->sh_mem_ape1_base = 0;
 	}
 
-	xnack_enabled = KFD_SUPPORT_XNACK_PER_PROCESS(dqm->dev) ?
-			pdd->process->xnack_enabled :
-			!pdd->dev->kfd->noretry;
-
-	if (!xnack_enabled) {
-		qpd->sh_mem_config |= 1 << SH_MEM_CONFIG__RETRY_DISABLE__SHIFT;
-		qpd->vm_cntx_cntl &=
-			~(1 << GCVM_CONTEXT0_CNTL__RETRY_PERMISSION_OR_INVALID_PAGE_FAULT__SHIFT);
-	} else {
-		qpd->sh_mem_config &= ~(1 << SH_MEM_CONFIG__RETRY_DISABLE__SHIFT);
-		qpd->vm_cntx_cntl |=
-			(1 << GCVM_CONTEXT0_CNTL__RETRY_PERMISSION_OR_INVALID_PAGE_FAULT__SHIFT);
-	}
+	/* XNACK cannot be enabled for gfx12.1 */
+	qpd->sh_mem_config |= 1 << SH_MEM_CONFIG__RETRY_DISABLE__SHIFT;
+	qpd->vm_cntx_cntl &=
+		~(1 << GCVM_CONTEXT0_CNTL__RETRY_PERMISSION_OR_INVALID_PAGE_FAULT__SHIFT);
 
 	qpd->sh_mem_bases = compute_sh_mem_bases_64bit(pdd);
 
-- 
2.53.0

