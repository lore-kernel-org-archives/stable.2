Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389803;
	b=bm8sHsRwluwvGfJaMfBshVIg9cJj09j0EUSmsLQA2diRMqKxwSCKlG/WT+j2/IBHjlIf
	 8z8Fq5gSkE1Ue0NgD3AlLavjU31fv7V2oCrqUB4Cekt+AS5xQcfsnvtl/lfXCGnfJpnf8
	 TWi7xB3rnOc83A+PrOa89b5JjkvS+zIqA7QR96Z1MWl9jEnNItZTuEa9glI3WiLTgBscx
	 eWoWWB4YfaAyIF9NiDwx7WKItwu9yxGu76T/rzwXUHMAu207YI+j4FFUyUNt6xr91WjII
	 cszbmle5H/f+cC1sjnXc8ejOOpZ/ALI8VIhghu/g+V/ztvABd8Bpb8/2KFotcu5zs5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389803;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6DIKVhAGx9dQLZGAjXXUOIj5y7Gd52KiZNKFaEUxrLk=;
	b=KCYnpfb06JT+/Tf5h6ttAmR0bp91KDYxIGuIKUIc7FNRve+gLbuRda6YiOcwBfB7oRBc
	 Xx9q2RqvBjeuPlLT6HgjZImWwhQcTzq0GHs00CXjwJ/obJFq3TVbkicmvsfUlzgAST0ws
	 e5kSmN9gH1V1icw5xx0goePkhm2GIjAbpsO24rbFAp6GpYYp/PjcQAnJnJsbaI7F6yGuq
	 7F4tj+0UW/6u5P26PoWL1WTO+uBBcVNog3uIV7Afr5MLDRc8PhDhAHZaJYMdpYyrmKK4E
	 pZs75Q8Hm7Z9dY+s7JJMzWXUKUurVmASKn/A2gg2qN4v+6t4E9/xGbUn9G92uYc9eTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlQY4j2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904FA606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlQY4j2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC971F01562;
	Wed, 16 Dec 2026 02:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389803;
	bh=6DIKVhAGx9dQLZGAjXXUOIj5y7Gd52KiZNKFaEUxrLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YlQY4j2bCBcPQM5e95pGnGLR6k8pam4IFO0Hj5aZTCOkYitF0+I0ErlxKBw9wZVGB
	 545s3LYMqcCj3302LIMoSPeRxVV+R9eqE2ugVoVdxnK1xmitspdDb+/CF50zRAg7Fw
	 c/q5DNZrg3MCbKtwEztSaX4KV5lhFASl7ARfTxmMm+ioyUt/A24Biq6CuYA/hbx2MM
	 VhPcMCQ0aZvtRoCo1s0sV2YxzjppkU1a8jsO42msYWwawyWuBxczqcFlf+3qVNQvUO
	 LaRWRDjyhIAcPHzDqeSr53YGOZNMOVkdtH7PYhWPsQOEzonjLzosNxeQJHHTfnfAo9
	 wQarUOod7WDeQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
	Zihao Mu <zmu@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] drm/amdgpu: pass job id as part of amdgpu_vm_update_params
Date: Tue, 15 Dec 2026 21:56:40 -0500
Message-ID: <20261215233833.221042-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215233833.221042-1-sashal@kernel.org>
References: <2026121550-frequency-chug-7199@gregkh>
 <20261215233833.221042-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>

[ Upstream commit 1dbcc74d522dbd1aaf1b57dbf3b8d95cd4f96e77 ]

Keep the original identifier in the update context so replacement jobs
and phases restarted around allocation use the same tracing identity.

Initialize the ID for range, PDE and table-clear contexts. Use it in
SDMA's initial and rollover allocations, and remove prepare's separate
job-ID argument from both backends and the callback type.

v2:
Setting params.k_job_id is group with setting other params fields.

[zmu: Complete the SDMA prepare/alloc_job/rollover changes omitted from
the inline proposal, and adapt to the current context layout.]
Link: https://lore.kernel.org/amd-gfx/avRl4ajLaCSa8AeG@quatroqueijos.cascardo.eti.br/
Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Signed-off-by: Zihao Mu <zmu@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit a345ca0a8ab5f962e5758d82e0ea28616d1da724)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c          |  8 ++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c      |  4 +---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h |  7 ++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c       |  4 ++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c     | 12 +++++-------
 5 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index c9beafa8e7686..f3afd1702cfbb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -1029,9 +1029,9 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
 	params.adev = adev;
 	params.vm = vm;
 	params.immediate = immediate;
+	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES;
 
-	r = vm->update_funcs->prepare(&params, NULL,
-				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES);
+	r = vm->update_funcs->prepare(&params, NULL);
 	if (r)
 		goto error;
 
@@ -1181,6 +1181,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	params.unlocked = unlocked;
 	params.needs_flush = flush_tlb;
 	params.override_pte = allow_override && adev->gmc.override_pte;
+	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE;
 	INIT_LIST_HEAD(&params.tlb_flush_waitlist);
 
 	amdgpu_vm_eviction_lock(vm);
@@ -1197,8 +1198,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 		dma_fence_put(tmp);
 	}
 
-	r = vm->update_funcs->prepare(&params, sync,
-				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE);
+	r = vm->update_funcs->prepare(&params, sync);
 	if (r)
 		goto error_free;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
index d03b9bbe20c7c..dd62fef0ca164 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
@@ -43,14 +43,12 @@ static int amdgpu_vm_cpu_map_table(struct amdgpu_bo_vm *table)
  *
  * @p: see amdgpu_vm_update_params definition
  * @sync: sync obj with fences to wait on
- * @k_job_id: the id for tracing/debug purposes
  *
  * Returns:
  * Negativ errno, 0 for success.
  */
 static int amdgpu_vm_cpu_prepare(struct amdgpu_vm_update_params *p,
-				 struct amdgpu_sync *sync,
-				 u64 k_job_id)
+				 struct amdgpu_sync *sync)
 {
 	if (!sync)
 		return 0;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
index 447195cc45932..e92a865ed1f0e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
@@ -77,6 +77,11 @@ struct amdgpu_vm_update_params {
 	 */
 	struct amdgpu_job *job;
 
+	/**
+	 * @k_job_id: original job identifier for every submission in this context
+	 */
+	u64 k_job_id;
+
 	/**
 	 * @num_dw_left: number of dw left for the IB
 	 */
@@ -102,7 +107,7 @@ struct amdgpu_vm_update_params {
 struct amdgpu_vm_update_funcs {
 	int (*map_table)(struct amdgpu_bo_vm *bo);
 	int (*prepare)(struct amdgpu_vm_update_params *p,
-		       struct amdgpu_sync *sync, u64 k_job_id);
+		       struct amdgpu_sync *sync);
 	int (*update)(struct amdgpu_vm_update_params *p,
 		      struct amdgpu_bo_vm *bo, uint64_t pe, uint64_t addr,
 		      unsigned count, uint32_t incr, uint64_t flags);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
index 974e3f5809198..e47b41c49ff70 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
@@ -398,9 +398,9 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	params.adev = adev;
 	params.vm = vm;
 	params.immediate = immediate;
+	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_PT_CLEAR;
 
-	r = vm->update_funcs->prepare(&params, NULL,
-				      AMDGPU_KERNEL_JOB_ID_VM_PT_CLEAR);
+	r = vm->update_funcs->prepare(&params, NULL);
 	if (r)
 		goto exit;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
index d3a5e8487419e..398e7a1157ade 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
@@ -41,7 +41,7 @@ static int amdgpu_vm_sdma_map_table(struct amdgpu_bo_vm *table)
 
 /* Allocate a new job for @count PTE updates */
 static int amdgpu_vm_sdma_alloc_job(struct amdgpu_vm_update_params *p,
-				    unsigned int count, u64 k_job_id)
+				    unsigned int count)
 {
 	enum amdgpu_ib_pool_type pool = p->immediate ? AMDGPU_IB_POOL_IMMEDIATE
 		: AMDGPU_IB_POOL_DELAYED;
@@ -57,7 +57,7 @@ static int amdgpu_vm_sdma_alloc_job(struct amdgpu_vm_update_params *p,
 	ndw = min(ndw, AMDGPU_VM_SDMA_MAX_NUM_DW);
 
 	r = amdgpu_job_alloc_with_ib(p->adev, entity, AMDGPU_FENCE_OWNER_VM,
-				     ndw * 4, pool, k_job_id, &p->job);
+				     ndw * 4, pool, p->k_job_id, &p->job);
 	if (r)
 		return r;
 
@@ -70,17 +70,16 @@ static int amdgpu_vm_sdma_alloc_job(struct amdgpu_vm_update_params *p,
  *
  * @p: see amdgpu_vm_update_params definition
  * @sync: amdgpu_sync object with fences to wait for
- * @k_job_id: identifier of the job, for tracing purpose
  *
  * Returns:
  * Negativ errno, 0 for success.
  */
 static int amdgpu_vm_sdma_prepare(struct amdgpu_vm_update_params *p,
-				  struct amdgpu_sync *sync, u64 k_job_id)
+				  struct amdgpu_sync *sync)
 {
 	int r;
 
-	r = amdgpu_vm_sdma_alloc_job(p, 0, k_job_id);
+	r = amdgpu_vm_sdma_alloc_job(p, 0);
 	if (r)
 		return r;
 
@@ -250,8 +249,7 @@ static int amdgpu_vm_sdma_update(struct amdgpu_vm_update_params *p,
 			if (r)
 				return r;
 
-			r = amdgpu_vm_sdma_alloc_job(p, count,
-						     AMDGPU_KERNEL_JOB_ID_VM_UPDATE);
+			r = amdgpu_vm_sdma_alloc_job(p, count);
 			if (r)
 				return r;
 
-- 
2.53.0

