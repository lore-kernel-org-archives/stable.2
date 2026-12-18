Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591200;
	b=SsFltfrkHW/YfZbK2BdiIQJNyC42Sr8v3JmZTZswdL5RARrVtTOB0urVds3S0N9Qgmok
	 fG7oNk74fEZmPeE4G4mLaSFUFeIeGVq8/Nu0BnCkayALkq2I7zm1FNhjVwUJnoi2JooEq
	 TIRNzt4CQbWuznIw0XIEe0i/WiyBpLc5a6a1O9bmikU/Pto6QI8D/V0UOCvQaDsDhWpMl
	 HOTg4eQ7n8Po667LeF0CSE5op5EPO5Hr+iVbMyMSRHZhUnVQI2KwVrFlZtA1dd6wAm+bE
	 IPLepaBNo8zZWBcUc6qYvTKvqtC1queIXWWuBax3hJpsERGQS3XdYA5rT/DEtoWY2fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591200;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+hnt4uoFsnjemnK3y3meFxjHpofS1ggg/LCc3gZnRyo=;
	b=NhCW6zH/j4GuNA257tfuiEnJzNaStKbac7f3dJ9YnXb1C0n5puHTj6i38+zscThVDDpE
	 13LXzx7A9Jcrvi/1sOhetVxKyI8Zik/C1GeoymPtS/B/RrO1iyXSIgxSkhq/U370QFh04
	 ILc6Cy/5DKMvdaHchCTf4VQ8Q/f+cVpEOKRCTWI2SYw6XoXDs14bW/6YhoAZbfiTyDJy9
	 4z/Si+1RhdB7eIJIvALAYFfKs/ZOsnprJRjuhoCM8F7uwU4IKw2adUemv52UKcHmyiI3Z
	 1AoPvtzBYzX3LVWwCiXTFc5cKrF5oZyspYZOH0WABdTdD78NPMJNrIMY5X/ve0Q0Ozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIWIihC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C790F606A334;
	Fri, 18 Dec 2026 10:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIWIihC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1661F000DA;
	Fri, 18 Dec 2026 10:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591200;
	bh=+hnt4uoFsnjemnK3y3meFxjHpofS1ggg/LCc3gZnRyo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NIWIihC6plV693RzYlo4H15+SFCdnysNurHcNo3EO40bW218nb9IsigZVR3Gl1tMs
	 fXsREaVU83zyaLsDQfm10PXyk6RBaGEXwHidErlq1/PvKhgG90uK1jZDOQqdLqvjZK
	 2FGR4SZ/8i1cjVZPIKQrqgphRx+hE9MyeC7zNZDOYoHR+SU4T3t++nWsmvVGvINwGi
	 kFhCDP+TU1iOjFjg9W5omAPquQRo+cl3+3unY06syrTh0PffJBVCdOSmcnGTVkkCyl
	 NmFgxcC4I0Q32j4X841edzUtaWEwSroVBAK4ZOBz+RuZKHV9Gnm9/KKGI4Gyh9JICR
	 OlW2a1gH81XLA==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] optee: avoid phys_addr_t truncation in dynamic
 protected memory pool
From: Sumit Garg <sumit.garg@kernel.org>
To: Jingyi Sun <1045704958@qq.com>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <tencent_503B7C2FDA544BCD29B3FBB7AE5E059C9006@qq.com>
References: <20261206113813.9768-1-1045704958@qq.com>
 <tencent_503B7C2FDA544BCD29B3FBB7AE5E059C9006@qq.com>
Date: Fri, 18 Dec 2026 16:23:06 +0530
Message-Id: <179759118652.13118.3549383462564913693.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2950; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=EQYVwEvNWuD7NbU92i8aKo9AhC9o2HOSsV8fiPDWH6s=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVBWZPeG371Sp765QtzgskLlrbTy062m86x7Jw445Cw
 cYc0fqtHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRE1oMf7hDctnXHpqmFvZa
 V7PpuE/1zt6KtYH3tfbvvanJdXhyWjMjww67Rq/6/+EsLTvfpPVlPb8n9OPTtJVrDFKf5BYue5P
 bwwoA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> init_dyn_protmem() allocates DMA pages via tee_shm_alloc_dma_mem(), which
> sets rp->protmem->paddr from page_to_phys(page) (a 64-bit phys_addr_t on
> 32-bit kernels with LPAE, where optee_set_dma_mask() explicitly enables
> pa_width > 32). It then passes rp->protmem->paddr directly to
> gen_pool_add(), and protmem_pool_op_dyn_alloc() /
> protmem_pool_op_dyn_free() pass physical addresses directly through
> gen_pool_alloc() and gen_pool_free().
> 
> Because gen_pool stores addresses as unsigned long and treats 0 as an
> allocation failure, a dynamic protected memory pool above 4 GiB on a
> 32-bit LPAE kernel has its upper 32 bits truncated: allocations either
> fail with -ENOMEM when the low 32 bits are zero, or return a bogus low
> physical address that corrupts phys_to_page(pa) and underflows
> *offs = pa - rp->protmem->paddr.
> 
> Use gen_pool_add_virt() with PAGE_SIZE as a non-zero synthetic virtual
> base, obtain the full phys_addr_t via gen_pool_virt_to_phys(), and map
> sg_phys(sg) back to the synthetic address on free. Also pass the aligned
> size sz on the allocation error path to match gen_pool_alloc().
> 
> Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
>
> diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
> index bf2c678108df..716e2b257ec0 100644
> --- a/drivers/tee/optee/protmem.c
> +++ b/drivers/tee/optee/protmem.c
> @@ -57,14 +57,19 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  		goto err_put_shm;
>  	rp->protmem->flags |= TEE_SHM_DYNAMIC;
>  
> +	if (!rp->protmem->size || rp->protmem->size > ULONG_MAX - PAGE_SIZE) {
> +		rc = -EINVAL;
> +		goto err_reclaim;
> +	}
> +
>  	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
>  	if (!rp->gen_pool) {
>  		rc = -ENOMEM;
>  		goto err_reclaim;
>  	}
>  
> -	rc = gen_pool_add(rp->gen_pool, rp->protmem->paddr,
> -			  rp->protmem->size, -1);
> +	rc = gen_pool_add_virt(rp->gen_pool, PAGE_SIZE, rp->protmem->paddr,
> +			       rp->protmem->size, -1);
>  	if (rc)
>  		goto err_free_pool;
>  
> @@ -135,6 +140,7 @@ static int protmem_pool_op_dyn_alloc(struct tee_protmem_pool *pool,
>  {
>  	struct optee_protmem_dyn_pool *rp = to_protmem_dyn_pool(pool);
>  	size_t sz = ALIGN(size, PAGE_SIZE);
> +	unsigned long va;

FF-A is ARM64 only (ARM_FFA_TRANSPORT depends on ARM64) where unsigned long is 64
bits wide, so the commit below can't hit this. The dynamic pool became reachable on
32-bit with the SMC ABI support, so the Fixes tag should rather be:

Fixes: dbc2868b7b57 ("optee: smc abi: dynamic protected memory allocation")

Also, tee_shm_alloc_dma_mem() uses dma_alloc_pages() which only returns lowmem pages.
Please share exactly what is the platform configuration where this problem is seen.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
