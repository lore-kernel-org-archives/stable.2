Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032175;
	b=bAWUU3ODSgN+YmcjdYMVeo3jMPbeTCRwHJWo0KOj9aR8+p5zmfEavEMcBR5xGPulJCEN
	 yUm5x8XVfqwcBn/7XGeZIz8WtTI6tb72bdu25F6nWXmt+n6ep+Nc/7cB+zZNd5lOTK81T
	 y4AtFu7/x5xmx47qTuXgA6dZm9BD5Rh/ZKacIJSrg6lPf0HEhTCjA5/LYJ3yCnt3Ul6v6
	 G9LV/ZL3+lr2EW98snVhD+38vn15Bl0KhYPYI4/h4HG2TPWptD7YxChYgrTeO8ZiJTTwS
	 a0lzHOnNv1G9bHI5K5ZWEMlXt4JWLcuIQQcIRUBbBQkM5EJ8VZXot2r+SlctLoun05Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032175;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PETHIdnALeKk2P7zH6AIQKV7BEiJDKbIQzKlszG/iBg=;
	b=TKha053z3OfnI3jK0RmQEVbYtkNO9MVbRUfKWzbgzk6B9sbxvx+nR38jxF6hJOu+15cm
	 e2NtpJYNBq2W6uYbHr0ch6BfyZekTLnrx7vLxadF4RmQ2qoBp9Gs7DxztbYT1CRlWPdBQ
	 z4HJ7XrG4VJDRmuPNVlARPwpsezQ8N4c14WSPdfN/kzwBnklXPfSMUk1j1VPdiSkatoU2
	 8ZTW/ChVBZmQTv9nidOCfOdRLWRtOdy5hW5g/Vc45S6cBift8YlnffyYq4OARCIM0rS8V
	 GTk2UhRIhu5ZMmDGMn/CaQKnhkoei2+FhkAn3LhkjaeqZ9UgNkIKZuUXFKWqg6Cf8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LhyQtXt0;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FA3606A31A;
	Fri, 11 Dec 2026 23:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LhyQtXt0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797032175; x=1828568175;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=PETHIdnALeKk2P7zH6AIQKV7BEiJDKbIQzKlszG/iBg=;
  b=LhyQtXt0br7uvX5gdrZoFTntF9PpEOSMFdtKgOeKP0nT3z5QmkJ3tWV3
   L1H3ViGpvzdSO40AXPYH8teJO0vBV9wkaBzuFyN/uuY9IyC2GxGkGSHRc
   D2Fd0/0nKE7zoG28x2TMogglpBp7aLTbGW5DLkgaCj8mqs1T7fT9mv3hQ
   T/uP2j4OCeJa5HOBF4pkf9aD9D9tF2ZmOXztgNQqUlX8Qs0c7onPjH+sV
   p9WsUTDK3DYV4FSU1+jRFBnU/GO+hKgKhrE9mB+3lV6pa/9hPBSO5QpZn
   YVQBiWpxvixDs78FSXr8ehx8DD1dGW1sZGQpOIP0yRhmGUB+gVilV+HYg
   g==;
X-CSE-ConnectionGUID: C+g5T3h9TB+DUZ6OqBFIQA==
X-CSE-MsgGUID: eNhonvt8SVOdQAp0AtTcNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6080314"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6080314"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:36:11 -0800
X-CSE-ConnectionGUID: SJiY0OlTRZOIoln4h9PDYA==
X-CSE-MsgGUID: Fv04oKoZTrW+trBAU1H8kQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16192934"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:36:11 -0800
Message-ID: <b6b1f8d1-50b5-4f2b-8394-8868e5967c8a@intel.com>
Date: Fri, 11 Dec 2026 16:36:09 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 05/10] dmaengine: idxd: take an mm_users reference for
 the completion record copy
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-6-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-6-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> The user context records the opener's mm without a users reference. On
> exit, exit_mm() runs before the files are closed, so the context's
> release, which removes it from the work queue's PASID xarray, runs after
> the address space is torn down, and the drain the release issues
> completes the context's in-flight descriptors. A completion record write
> of one of them faults, and the event log fault work finds the context in
> the xarray and calls kthread_use_mm() on an mm whose users count is zero
> to copy the record into it. The mm_struct itself is kept by the SVA
> binding, but an address space in that state must not be used. The copy
> normally fails, and when it races with exit_mmap() it can install page
> table entries that free_pgtables() abandons.
> 
> Take a users reference for the copy with mmget_not_zero(), and skip the
> copy when the address space is gone, which counts as a failed copy.
> Drop the reference with mmput_async(). The copy runs under the queue's
> uc_lock and on its fault workqueue, and the last reference would tear
> the whole address space down there.
> 
> Remove the context from the xarray before unbinding the SVA handle, so
> that the mm_struct is alive whenever the fault work can find the
> context.
> 
> Fixes: b022f59725f0 ("dmaengine: idxd: add idxd_copy_cr() to copy user completion record during page fault handling")
> Cc: stable@vger.kernel.org # 6.4+
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---
> v3: the reference is dropped with mmput_async() and no longer with
> mmput(), after a local sashiko review of v3. With mmput() the last
> reference tore the address space down under uc_lock. Frank's Reviewed-by
> is from v2, before this change, and is kept. Nothing else changed.
> 
> New in v2.
> 
>  drivers/dma/idxd/cdev.c | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/idxd/cdev.c b/drivers/dma/idxd/cdev.c
> index 50cd2e3f342d..6c47dc2c6543 100644
> --- a/drivers/dma/idxd/cdev.c
> +++ b/drivers/dma/idxd/cdev.c
> @@ -6,6 +6,7 @@
>  #include <linux/pci.h>
>  #include <linux/device.h>
>  #include <linux/sched/task.h>
> +#include <linux/sched/mm.h>
>  #include <linux/io-64-nonatomic-lo-hi.h>
>  #include <linux/cdev.h>
>  #include <linux/fs.h>
> @@ -140,8 +141,13 @@ static void idxd_file_dev_release(struct device *dev)
>  
>  	if (ctx->sva) {
>  		idxd_cdev_evl_drain_pasid(wq, ctx->pasid);
> -		iommu_sva_unbind_device(ctx->sva);
> +		/*
> +		 * Once the context is no longer in the xarray no fault work
> +		 * can find it. The SVA binding keeps its mm_struct alive
> +		 * until then.
> +		 */
>  		idxd_xa_pasid_remove(ctx);
> +		iommu_sva_unbind_device(ctx->sva);

This chunk feels like a different fix and should be a different patch?

DJ

>  	}
>  	kfree(ctx);
>  	mutex_lock(&wq->wq_lock);
> @@ -774,7 +780,16 @@ int idxd_copy_cr(struct idxd_wq *wq, ioasid_t pasid, unsigned long addr,
>  		goto out;
>  	}
>  
> +	/*
> +	 * The context records the opener's mm without a users reference of
> +	 * its own. The file's release, which removes the context from the
> +	 * xarray, runs after exit_mm() when the opener exits. Take one for
> +	 * the copy, and skip it if the address space is already gone.
> +	 */
>  	mm = ctx->mm;
> +	if (!mmget_not_zero(mm))
> +		goto out;
> +
>  	/*
>  	 * The completion record fault handling work is running in kernel
>  	 * thread context. It temporarily switches to the mm to copy cr
> @@ -805,6 +820,11 @@ int idxd_copy_cr(struct idxd_wq *wq, ioasid_t pasid, unsigned long addr,
>  		left += status_size;
>  	}
>  	kthread_unuse_mm(mm);
> +	/*
> +	 * Not mmput(). The last reference would tear the address space
> +	 * down here, under uc_lock and on the queue's fault workqueue.
> +	 */
> +	mmput_async(mm);
>  
>  out:
>  	mutex_unlock(&wq->uc_lock);

