Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414824;
	b=VcJ67Q7v/lMlTy4j3XklBOHCC9q4KOWLSEkGauaO0lMrtL26YiWPL2VxR1+JZjb94XH3
	 gZnl+Aor2NlQfTo1duEnOnKUAzGcnX1NxjyBBkkZuoNNf8MTlBX/AIVLVnjnNXywH7l4S
	 8iOUhIFvgn/eIlGKgr3nPeqt5aOKKDI7NzgNQAznQ/SrLzZffybzBlH4xS2U2opFtZ1bY
	 WttuCtyl/TWO2cgSrPVHFPkEgN2ID8vjCGd3jfC3Xq71YkE7viiwi2TapGGssmoXH65b9
	 Ae9PYJbbQlpPWMNXsNzigIlulsIZCeYVmOKIPckVgI1Wjg1pTsgWDL8z74RA5YMgZJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414824;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LXkGJQM20O8z3w6xPs6LGgWvpu30dVxNmD5Yx4uyR0Q=;
	b=R9UsXnAVz8CRZ8uYiD7qGXnqtbpq0bQaPtVQHAvfcNfFI6T6CC28WThfsWqNdlgW9AHd
	 E1+6JvNvB65bEiwhtS3m5sqcmITNiOSB47aCrC9qwab2bLe4k+CmrbbT6x5Lm0H6BvXMI
	 Ah2MGyoqsRAwaKJaeOmztf7CRJKf5oqcOQ7TXJ288wWXjh5B3cnort2lk1eCviRwq5iB5
	 W0ov5Umva684vu5tdhA0K5vW3Broj9kzlODDYmB2cyWmp5r4ce+eMzpbBAif6ON8fwCv8
	 3xWrjBWV8hQiC98XbkVGUWtRE0wtZB/M9MGYuB7wCFx9VsKAeaoiGb/GsVCJ0bYgv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=W2jw77dh;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B300606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B300606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=W2jw77dh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:From:Reply-To;
	bh=LXkGJQM20O8z3w6xPs6LGgWvpu30dVxNmD5Yx4uyR0Q=; t=1797414822; x=2112774822; 
	b=W2jw77dhbrWFtr+H9a/I/oiPCar3Z55/gGHafsTrL7SOh8sn5oVx0fHEnLRA6vp42lbHfBf+XVS
	7X+wZa2jgHWisf590qr3ns0mFEzDHjTfuQxRlD9HCi5vEiyug2iuywLW5/vupDiaYb4oe6a0GZlsN
	O7cjPrEz2fan2VSxkoPBFa/kE9c6YeQoF0zf5Vo4MlFvVRTvYMYCqf5zY0G5hj8EYePXCpCzP6ONI
	ReyNAFMPlepilxYRCra0/NuzhBx1+op4uzQoBT1QLZ4wwLP7h6IPFz8YD9b46eoqzWZi+J37A2dM+
	4zDw+P6dER87BND7fZI6UGtVabyW8Jm0ebdw==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=quatroqueijos.cascardo.eti.br)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xdlhV-00000006llD-1kzS;
	Wed, 16 Dec 2026 10:53:34 +0100
Date: Wed, 16 Dec 2026 06:53:27 -0300
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
To: Sasha Levin <sashal@kernel.org>, g@quatroqueijos.cascardo.eti.br
Cc: stable@vger.kernel.org, Zihao Mu <zmu@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: Re: [PATCH 7.3.y 2/2] drm/amdgpu: pass job id as part of
 amdgpu_vm_update_params
Message-ID: <ayJflwtpqylZ4HX2@quatroqueijos.cascardo.eti.br>
References: <2026121550-frequency-chug-7199@gregkh>
 <20261215233833.221042-1-sashal@kernel.org>
 <20261215233833.221042-2-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215233833.221042-2-sashal@kernel.org>

On Tue, Dec 15, 2026 at 09:56:40PM -0500, Sasha Levin wrote:
> From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> 
> [ Upstream commit 1dbcc74d522dbd1aaf1b57dbf3b8d95cd4f96e77 ]
> 
> Keep the original identifier in the update context so replacement jobs
> and phases restarted around allocation use the same tracing identity.
> 
> Initialize the ID for range, PDE and table-clear contexts. Use it in
> SDMA's initial and rollover allocations, and remove prepare's separate
> job-ID argument from both backends and the callback type.
> 
> v2:
> Setting params.k_job_id is group with setting other params fields.
> 
> [zmu: Complete the SDMA prepare/alloc_job/rollover changes omitted from
> the inline proposal, and adapt to the current context layout.]
> Link: https://lore.kernel.org/amd-gfx/avRl4ajLaCSa8AeG@quatroqueijos.cascardo.eti.br/
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> Signed-off-by: Zihao Mu <zmu@amd.com>
> Reviewed-by: Christian König <christian.koenig@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> (cherry picked from commit a345ca0a8ab5f962e5758d82e0ea28616d1da724)
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Hi, Sasha.

This commit was originally prepared as a part of a series that fixes a bug
that would be important to get fixed in stable trees. However, the complete
series has not been merged yet, and only this prep commit.

So, though this patch by itself is not important for stable (sorry about
the Cc to stable there), it might be a prereq in the future.

You can drop it from stable queue for now.

Thanks.
Cascardo.

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c          |  8 ++++----
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c      |  4 +---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h |  7 ++++++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c       |  4 ++--
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c     | 12 +++++-------
>  5 files changed, 18 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index c9beafa8e7686..f3afd1702cfbb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1029,9 +1029,9 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
>  	params.adev = adev;
>  	params.vm = vm;
>  	params.immediate = immediate;
> +	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES;
>  
> -	r = vm->update_funcs->prepare(&params, NULL,
> -				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES);
> +	r = vm->update_funcs->prepare(&params, NULL);
>  	if (r)
>  		goto error;
>  
> @@ -1181,6 +1181,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  	params.unlocked = unlocked;
>  	params.needs_flush = flush_tlb;
>  	params.override_pte = allow_override && adev->gmc.override_pte;
> +	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE;
>  	INIT_LIST_HEAD(&params.tlb_flush_waitlist);
>  
>  	amdgpu_vm_eviction_lock(vm);
> @@ -1197,8 +1198,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  		dma_fence_put(tmp);
>  	}
>  
> -	r = vm->update_funcs->prepare(&params, sync,
> -				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE);
> +	r = vm->update_funcs->prepare(&params, sync);
>  	if (r)
>  		goto error_free;
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> index d03b9bbe20c7c..dd62fef0ca164 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> @@ -43,14 +43,12 @@ static int amdgpu_vm_cpu_map_table(struct amdgpu_bo_vm *table)
>   *
>   * @p: see amdgpu_vm_update_params definition
>   * @sync: sync obj with fences to wait on
> - * @k_job_id: the id for tracing/debug purposes
>   *
>   * Returns:
>   * Negativ errno, 0 for success.
>   */
>  static int amdgpu_vm_cpu_prepare(struct amdgpu_vm_update_params *p,
> -				 struct amdgpu_sync *sync,
> -				 u64 k_job_id)
> +				 struct amdgpu_sync *sync)
>  {
>  	if (!sync)
>  		return 0;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> index 447195cc45932..e92a865ed1f0e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> @@ -77,6 +77,11 @@ struct amdgpu_vm_update_params {
>  	 */
>  	struct amdgpu_job *job;
>  
> +	/**
> +	 * @k_job_id: original job identifier for every submission in this context
> +	 */
> +	u64 k_job_id;
> +
>  	/**
>  	 * @num_dw_left: number of dw left for the IB
>  	 */
> @@ -102,7 +107,7 @@ struct amdgpu_vm_update_params {
>  struct amdgpu_vm_update_funcs {
>  	int (*map_table)(struct amdgpu_bo_vm *bo);
>  	int (*prepare)(struct amdgpu_vm_update_params *p,
> -		       struct amdgpu_sync *sync, u64 k_job_id);
> +		       struct amdgpu_sync *sync);
>  	int (*update)(struct amdgpu_vm_update_params *p,
>  		      struct amdgpu_bo_vm *bo, uint64_t pe, uint64_t addr,
>  		      unsigned count, uint32_t incr, uint64_t flags);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index 974e3f5809198..e47b41c49ff70 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -398,9 +398,9 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  	params.adev = adev;
>  	params.vm = vm;
>  	params.immediate = immediate;
> +	params.k_job_id = AMDGPU_KERNEL_JOB_ID_VM_PT_CLEAR;
>  
> -	r = vm->update_funcs->prepare(&params, NULL,
> -				      AMDGPU_KERNEL_JOB_ID_VM_PT_CLEAR);
> +	r = vm->update_funcs->prepare(&params, NULL);
>  	if (r)
>  		goto exit;
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> index d3a5e8487419e..398e7a1157ade 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> @@ -41,7 +41,7 @@ static int amdgpu_vm_sdma_map_table(struct amdgpu_bo_vm *table)
>  
>  /* Allocate a new job for @count PTE updates */
>  static int amdgpu_vm_sdma_alloc_job(struct amdgpu_vm_update_params *p,
> -				    unsigned int count, u64 k_job_id)
> +				    unsigned int count)
>  {
>  	enum amdgpu_ib_pool_type pool = p->immediate ? AMDGPU_IB_POOL_IMMEDIATE
>  		: AMDGPU_IB_POOL_DELAYED;
> @@ -57,7 +57,7 @@ static int amdgpu_vm_sdma_alloc_job(struct amdgpu_vm_update_params *p,
>  	ndw = min(ndw, AMDGPU_VM_SDMA_MAX_NUM_DW);
>  
>  	r = amdgpu_job_alloc_with_ib(p->adev, entity, AMDGPU_FENCE_OWNER_VM,
> -				     ndw * 4, pool, k_job_id, &p->job);
> +				     ndw * 4, pool, p->k_job_id, &p->job);
>  	if (r)
>  		return r;
>  
> @@ -70,17 +70,16 @@ static int amdgpu_vm_sdma_alloc_job(struct amdgpu_vm_update_params *p,
>   *
>   * @p: see amdgpu_vm_update_params definition
>   * @sync: amdgpu_sync object with fences to wait for
> - * @k_job_id: identifier of the job, for tracing purpose
>   *
>   * Returns:
>   * Negativ errno, 0 for success.
>   */
>  static int amdgpu_vm_sdma_prepare(struct amdgpu_vm_update_params *p,
> -				  struct amdgpu_sync *sync, u64 k_job_id)
> +				  struct amdgpu_sync *sync)
>  {
>  	int r;
>  
> -	r = amdgpu_vm_sdma_alloc_job(p, 0, k_job_id);
> +	r = amdgpu_vm_sdma_alloc_job(p, 0);
>  	if (r)
>  		return r;
>  
> @@ -250,8 +249,7 @@ static int amdgpu_vm_sdma_update(struct amdgpu_vm_update_params *p,
>  			if (r)
>  				return r;
>  
> -			r = amdgpu_vm_sdma_alloc_job(p, count,
> -						     AMDGPU_KERNEL_JOB_ID_VM_UPDATE);
> +			r = amdgpu_vm_sdma_alloc_job(p, count);
>  			if (r)
>  				return r;
>  
> -- 
> 2.53.0
> 
