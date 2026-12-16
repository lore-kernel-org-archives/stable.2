Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412110;
	b=4c387H90hphKhxyPOwvsU2uG/MOR8yl7Wwe/9z6Xv/bIFCLn/YvBBz2G4UTipxXGpa20
	 q0AFj9dznWI91J/thmQdeqB+XgmjHh9UFyLG55/eneqlSEmGuF/Z23WA0BBQe1H5VHmS5
	 2FvlCMHCMvD3jGawnqzrybAet90eAef4qP7eAoOVezuWgFNn3oJyuhnJ0ICaV4Z15nTx4
	 VcWG5+iNAWQCBm1pmyqg1RBW6kHieJ7+z79/QrxhGwEZMWg7bgonzE2uBYTNZD+HgKlGd
	 OEyNWi0JmjmdR4NBFc4idiQKPUebD/bS4/IKGEfHmN0VWF1LVO/v5jmOlvk9Hn8JIkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412110;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gJKezX9C1uuG612VZGV+cUmdrcWJuZFs4mpuqU7FQM4=;
	b=O6IHot9szvutIBnp0zd9iZMrQog3zZkEAMRh53bgBuz2VuZF28gcSQ6U7kQfFd8kx+5Z
	 DIAGPhGMdrmELnzOWenJkJTUSE4MTaFnOZGKXSHLOCeXhWypisVoSKztTaLrntM1pICyJ
	 Yr8mXKmbnFY+A7QHIaMCWH/6axzt/otpyBsfx8o1f1vwBmqaWJnD3JJxPPP/p/1NYmx2j
	 a3ncp3wu9hno/6ixTGhaMdnH85vkeOu4MMGkWOHCAmFfY15KdJsF87wjr7yCKtjAbf3ch
	 0aif+tfZy3siOHz+iKvZdXlNXm8dWK0EFju1mJPfczWzpf9PFIEs5gCNd4nl0JYe50A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRiYRbW8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7449606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRiYRbW8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904171F00936;
	Wed, 16 Dec 2026 09:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412110;
	bh=gJKezX9C1uuG612VZGV+cUmdrcWJuZFs4mpuqU7FQM4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HRiYRbW8lSvZvsD7xiKjWYsY5hA2BnRlXH2DcW6EIhYjTWNh5nL0UK97HxOj3Kfsx
	 BK9VE3vBY1sEPIiVFet6/4v3Ugizz5n9PBWfWA/ca3Un5Ju7GPY2e7clIiGf34Ybh6
	 /6PKUFI1UivZ8VoSHAC8gzdE0GCDpYnrVHEPhCHUuvpofF978aMGS2BfIGmWSrCFDd
	 M/hpyU6UXjvzAwSmtSD5eqdEOICTnGGg/Xm7+bYLp5PLTy9gWXv+LiCx6ZObGIRTer
	 n996qDEuWEfREq0/Sy8jUDbSh0XjCmSfkK1ezEHNF8020vOiLbijFPRM6Amzd3soRJ
	 KcBfEbt+BIogw==
Date: Wed, 16 Dec 2026 09:08:26 +0000
From: Lee Jones <lee@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: Re: [PATCH 6.1.y] thermal: intel: hfi: Guard against uninitialised
 hfi_instance on allocation failure
Message-ID: <20261216090826.GG87716@kernel.org>
References: <2026121502-elephant-greedy-fe6c@gregkh>
 <20261216010149.1252511-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216010149.1252511-1-sashal@kernel.org>

On Tue, 15 Dec 2026, Sasha Levin wrote:

> From: Lee Jones <lee@kernel.org>
> 
> [ Upstream commit 8a578fc474fc74d3934a67ecbaaf81e22b2554f4 ]
> 
> intel_hfi_online() links per-CPU hfi_cpu_info to the package's
> hfi_instance before allocating hw_table and local_table, and fails to
> clear hfi_instance->hw_table after free_pages_exact() when local_table
> allocation fails.  Because the thermal LVT is still unmasked,
> intel_hfi_process_event() and hfi_syscore_resume() can then dereference
> NULL or freed pointers or operate on uninitialised locks.
> 
> Keep info->hfi_instance linked so a DPTI handler CPU can still service
> events if a sibling CPU later succeeds in initialising the package
> instance, initialise the work item and spinlocks before publishing
> hfi_instance->hdr with smp_store_release(), clear hfi_instance->hw_table
> after freeing it on error, and check hfi_instance->hdr in
> intel_hfi_process_event() and hfi_syscore_resume().
> 
> Fixes: 2d74e6319abe ("thermal: intel: hfi: Handle CPU hotplug events")
> Closes: https://sashiko.dev/#/bug/linux-02550489-11c2-419c-9a5f-9dfad590b556
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> Link: https://patch.msgid.link/20261208134006.225299-2-lee@kernel.org
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> [ sashal: Adapted the guard in hfi_syscore_resume() to cover separate hfi_set_hw_table() and hfi_enable() calls in hfi_do_enable(). ]

Maybe teach your helper-dude about line wraps? =;-D

> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  drivers/thermal/intel/intel_hfi.c | 26 +++++++++++++++++---------
>  1 file changed, 17 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/intel_hfi.c
> index bc09d0bb1e5d8..3f15dba02ddc8 100644
> --- a/drivers/thermal/intel/intel_hfi.c
> +++ b/drivers/thermal/intel/intel_hfi.c
> @@ -270,8 +270,9 @@ void intel_hfi_process_event(__u64 pkg_therm_status_msr_val)
>  	 * when receiving an HFI event.
>  	 */
>  	hfi_instance = info->hfi_instance;
> -	if (unlikely(!hfi_instance)) {
> -		pr_debug("Received event on CPU %d but instance was null", cpu);
> +	/* Pairs with smp_store_release() in init_hfi_instance(). */
> +	if (unlikely(!hfi_instance || !smp_load_acquire(&hfi_instance->hdr))) {
> +		pr_debug("Received event on CPU %d but instance was not ready", cpu);
>  		return;
>  	}
>  
> @@ -333,12 +334,16 @@ static void init_hfi_cpu_index(struct hfi_cpu_info *info)
>   */
>  static void init_hfi_instance(struct hfi_instance *hfi_instance)
>  {
> +	void *hdr;
> +
>  	/* The HFI header is below the time-stamp. */
> -	hfi_instance->hdr = hfi_instance->local_table +
> -			    sizeof(*hfi_instance->timestamp);
> +	hdr = hfi_instance->local_table + sizeof(*hfi_instance->timestamp);
>  
>  	/* The HFI data starts below the header. */
> -	hfi_instance->data = hfi_instance->hdr + hfi_features.hdr_size;
> +	hfi_instance->data = hdr + hfi_features.hdr_size;
> +
> +	/* Publish hdr last; pairs with smp_load_acquire() in intel_hfi_process_event(). */
> +	smp_store_release(&hfi_instance->hdr, hdr);
>  }
>  
>  /* Caller must hold hfi_instance_lock. */
> @@ -460,12 +465,12 @@ void intel_hfi_online(unsigned int cpu)
>  	if (!hfi_instance->local_table)
>  		goto free_hw_table;
>  
> -	init_hfi_instance(hfi_instance);
> -
>  	INIT_DELAYED_WORK(&hfi_instance->update_work, hfi_update_work_fn);
>  	raw_spin_lock_init(&hfi_instance->table_lock);
>  	raw_spin_lock_init(&hfi_instance->event_lock);
>  
> +	init_hfi_instance(hfi_instance);
> +
>  	cpumask_set_cpu(cpu, hfi_instance->cpus);
>  
>  	hfi_set_hw_table(hfi_instance);
> @@ -478,6 +483,7 @@ void intel_hfi_online(unsigned int cpu)
>  free_hw_table:
>  	free_pages_exact(hfi_instance->hw_table,
>  			 hfi_features.nr_table_pages << PAGE_SHIFT);
> +	hfi_instance->hw_table = NULL;
>  	goto unlock;
>  }
>  
> @@ -569,8 +575,10 @@ static void hfi_do_enable(void)
>  	struct hfi_instance *hfi_instance = info->hfi_instance;
>  
>  	/* No locking needed. There is no concurrency with CPU online. */
> -	hfi_set_hw_table(hfi_instance);
> -	hfi_enable();
> +	if (hfi_instance && hfi_instance->hdr) {
> +		hfi_set_hw_table(hfi_instance);
> +		hfi_enable();
> +	}
>  }
>  
>  static int hfi_do_disable(void)
> -- 
> 2.53.0
> 

-- 
Lee Jones
