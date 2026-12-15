Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346106;
	b=bNaLPaoB8QzRe1CQbqg5IkTbbqnPqKf50kYevfYqWNNsDXs0aX4+FBKV9DXVBITHWb7n
	 RKGLZWECdD/DhSUMMJUjZfJdmLt0F0gB0HWorzg2rAW9z7saMn6zqhxPyNxaQQueRJbhM
	 Dm69JfTRZdomxSKJ2/tB9K0w8p1d0+DnAZAE0TdX74RCOcmDHSPsAz8fo7nud1K9ouS/P
	 G/1fHvGQ/3NEPY5U/V6dqmaJ4zVBHMlt6OwvvZk0IVDttEO9Tpgam+06CJTptvk/CDogt
	 YSNNGJhCk6g/CH6H4hYkA39Eioj64Tzs0ZTF4L8gpAf45E4XkY4CrQV6+fpeymsUwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346106;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Yq3hbrSAd9/LpmyOYGKVLeM+y6GAArZSRfUeQgNeuYg=;
	b=qUQArLI49PQShylhOaqt7yztVZEE+t59KafQb2OfXO+IOcsR51RHguszSXS83Y3DM0+R
	 CNJiA6LyUqECKS8barRm69wR8po6lk9SuuHSLfFEeNC3JK28EIQYAVimrdgbHdoSbxYez
	 VNMvYIgcj/Uk7IpycxTFanW2+/g7eKVxX28mTW+74esQTCxGtpP/2Y/F+dmtcE5MehUCz
	 04ztABzTvUs4i0usRGButsZhLR8XoS/quJqZH6+D721FS2xbUz/BkuvesF2u9E4MrVrgC
	 iksO/fPK+r1Z9dnZwkfPKSOE31g7sZwIuauNHEbuIt4uPABG8oAkZp5K00urCKF1vPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HXclRTBe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05C9606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HXclRTBe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB8C1F01564;
	Tue, 15 Dec 2026 14:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797346105;
	bh=Yq3hbrSAd9/LpmyOYGKVLeM+y6GAArZSRfUeQgNeuYg=;
	h=Subject:To:Cc:From:Date;
	b=HXclRTBeAVpDXgaBXeFICWRIlOePbadihkz+Ck9ENPr5cDbTSbHAYYqCfYXL+igTR
	 cAFeQWs14k5TG6k5tcDkI+9UVDU8j0zOB5oPvXLJ/S4lVkc3VaansVMTiSVvIh43ex
	 g19pSMH8WIyUfsfFqOkwvbuRhK/OeRspd5hGR9as=
Subject: FAILED: patch "[PATCH] drm/amdgpu: pass job id as part of amdgpu_vm_update_params" failed to apply to 7.3-stable tree
To: cascardo@igalia.com,alexander.deucher@amd.com,christian.koenig@amd.com,zmu@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:46:50 +0100
Message-ID: <2026121550-frequency-chug-7199@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 1dbcc74d522dbd1aaf1b57dbf3b8d95cd4f96e77
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121550-frequency-chug-7199@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 1dbcc74d522dbd1aaf1b57dbf3b8d95cd4f96e77 Mon Sep 17 00:00:00 2001
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Date: Thu, 3 Dec 2026 18:41:52 -0300
Subject: [PATCH] drm/amdgpu: pass job id as part of amdgpu_vm_update_params
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 3a3c101d32f3..74bd54d94390 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -1028,9 +1028,9 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
 	params.adev = adev;
 	params.vm = vm;
 	params.immediate = immediate;
+	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES;
 
-	r = vm->update_funcs->prepare(&params, NULL,
-				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES);
+	r = vm->update_funcs->prepare(&params, NULL);
 	if (r)
 		goto error;
 
@@ -1180,6 +1180,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	params.unlocked = unlocked;
 	params.needs_flush = flush_tlb;
 	params.override_pte = allow_override && adev->gmc.override_pte;
+	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE;
 	INIT_LIST_HEAD(&params.tlb_flush_waitlist);
 
 	r = amdgpu_vm_begin_critical(&params);
@@ -1194,8 +1195,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 		dma_fence_put(tmp);
 	}
 
-	r = vm->update_funcs->prepare(&params, sync,
-				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE);
+	r = vm->update_funcs->prepare(&params, sync);
 	if (r)
 		goto error_free;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
index d03b9bbe20c7..dd62fef0ca16 100644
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
index 8ebb0b033291..36d2e3186b17 100644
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
@@ -107,7 +112,7 @@ struct amdgpu_vm_update_params {
 struct amdgpu_vm_update_funcs {
 	int (*map_table)(struct amdgpu_bo_vm *bo);
 	int (*prepare)(struct amdgpu_vm_update_params *p,
-		       struct amdgpu_sync *sync, u64 k_job_id);
+		       struct amdgpu_sync *sync);
 	int (*update)(struct amdgpu_vm_update_params *p,
 		      struct amdgpu_bo_vm *bo, uint64_t pe, uint64_t addr,
 		      unsigned count, uint32_t incr, uint64_t flags);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
index 8f1e0bc7d65a..e94aab5ba456 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
@@ -419,9 +419,9 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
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
index d3a5e8487419..398e7a1157ad 100644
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
 

