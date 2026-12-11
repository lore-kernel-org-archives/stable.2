Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032485;
	b=moCEx1N1MH2linIfoC0Ci0KePIvmFHiJ7x6qPWCo8Nou/D5tszl0TcRWpsmiezH1fkJm
	 qaj8OQXS9l2UF1QZ3A5kM3wv/GejEHNwU0sPhMMfh/vyq+oM5p9JuIAq3iqJMqWk/aZWq
	 sEHLJZHZtt7ENEjDpJb7HnKR02XW2B3m+PJC5NwGvU/SgrWKY/t9rUqQSRG7zS/U4QL28
	 rTP9gICWs/QCZKCR9HRa7X1Rwa/jjMRww5mdZyQJ9Kv80EOHhMQLBVtgcHUDtPPZpa21u
	 XEkD3/Xp8SNV4KJ27BfmyFq1pnGm7rv1L7MYgVxo/AhbExDI32huAoAxJ8zxXYVX1DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032485;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=k6e0DfFiX/j0vzJK+VJDj+FwQ0nnVOkczvEDZkQ5wKY=;
	b=UtQqd0n6bWeJ0ckXNME8TPJI0z1rK47LcgoDc77sfjF2pX5GL4iKxAPleNKXY1yABu5w
	 M7vrEuNCKfSXURuGx8Kc9/iJXzilSVjVcIHMK/gAxT9ZNX90VpUX4O8XP4BOk3FYRVBJV
	 FC/iUEwNSClnvif+SXbwS1ehGgSQyy1AdRG8Q61eUfxUeRD2wN5iglWQPX5crx8IP+Nki
	 YuvP3dyxe6hPfGkvwd1hmF4tJqy6PIBUDXgkwiPirsYRTrXhYxC9xqR4VHdGaEEoeknv4
	 MdBdiRAlE0UD+Nxikvn9BzC2Cu7AFp+BgPYj3m19fI3X3vY7gl/3r9+5115X6r6AJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IohQfE+K;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA339606A31A;
	Fri, 11 Dec 2026 23:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA339606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IohQfE+K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797032485; x=1828568485;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=k6e0DfFiX/j0vzJK+VJDj+FwQ0nnVOkczvEDZkQ5wKY=;
  b=IohQfE+KSLANM3O+Tp3YYVoVOvSH1RyqbUa+G6b+CQyJlUQiblfBmWyW
   8DQ8iw+dz/fNr1P8p0pFsYUfZMH8gVX3wKXcoNDZUQKPThmCL5p87tTRB
   hGuuYKAZ19hFrq9qAwxOVJN5FstQCxZu+rI/BMpm9kaMhaQa0clDtRErd
   V5j8vS1bj5Q2AHGXyGgpeuNfNyknBgSI2lzfcxVGFbv15DF/i9FEL8jvO
   QCu1CIq3c+IXBv32m6uEnXO0bV0XJ0MtfnoY2flDP5fpOoVbclazVrpS+
   lJJw/RTFoQ4L6ccLym55OFOXbfbahH0QLd1p4EbbSc7DjqJ+cZL8+FneT
   A==;
X-CSE-ConnectionGUID: hxgIOeq6Qy+w6unJ7YBiWA==
X-CSE-MsgGUID: xSntRvDtQQCvPKRBLBR5zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6042774"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6042774"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:41:24 -0800
X-CSE-ConnectionGUID: ErSvBIH0RyGoysHYz5rAmw==
X-CSE-MsgGUID: mKtQjT1VSy+sHm3E0if7jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17706067"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:41:22 -0800
Message-ID: <885ae879-2539-4f8b-8ab1-da0f3d1a4fa5@intel.com>
Date: Fri, 11 Dec 2026 16:41:21 -0700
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
Subject: Re: [PATCH v3 09/10] dmaengine: idxd: free the queue interrupt when
 the percpu_ref setup fails
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-10-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-10-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> When idxd_wq_init_percpu_ref() fails, idxd_drv_enable_wq() unwinds
> through idxd_wq_free_resources() and then idxd_wq_free_irq(). Since
> commit d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is
> reset") the first clears the queue's type, and the second returns at
> once for a queue whose type is not kernel. The interrupt stays
> requested with the queue's interrupt entry as its cookie, and on a
> device that uses interrupt handles the handle is not released. The next
> enable of the queue fails to request the vector.
> 
> Allocate the resources before the interrupt is requested. The unwind
> then frees the interrupt first and the resources after it, in the order
> of idxd_drv_disable_wq(), and runs straight through its labels. The two
> steps do not depend on each other. A failed interrupt request now goes
> through idxd_wq_free_resources() as well, which clears the queue's
> type. The dmaengine and iaa_crypto probes clear it themselves after
> any failed enable, so nothing changes for them.
> 
> Fixes: d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is reset")
> Cc: stable@vger.kernel.org # 7.0+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
> v3: no goto between the error labels (Frank Li). The resources are
> allocated before the interrupt is requested, and the unwind runs
> straight through. The error path was run with fail_function at each of
> its three steps, see the cover letter.
> 
> New in v2.
> 
>  drivers/dma/idxd/device.c | 22 +++++++++++++---------
>  1 file changed, 13 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index c187ef12a5e9..d56a4671635b 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -1508,13 +1508,6 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>  
>  	wq->client_count = 0;
>  
> -	rc = idxd_wq_request_irq(wq);
> -	if (rc < 0) {
> -		idxd->cmd_status = IDXD_SCMD_WQ_IRQ_ERR;
> -		dev_dbg(dev, "WQ %d irq setup failed: %d\n", wq->id, rc);
> -		goto err_irq;
> -	}
> -
>  	rc = idxd_wq_alloc_resources(wq);
>  	if (rc < 0) {
>  		idxd->cmd_status = IDXD_SCMD_WQ_RES_ALLOC_ERR;
> @@ -1522,6 +1515,13 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>  		goto err_res_alloc;
>  	}
>  
> +	rc = idxd_wq_request_irq(wq);
> +	if (rc < 0) {
> +		idxd->cmd_status = IDXD_SCMD_WQ_IRQ_ERR;
> +		dev_dbg(dev, "WQ %d irq setup failed: %d\n", wq->id, rc);
> +		goto err_irq;
> +	}
> +
>  	rc = idxd_wq_init_percpu_ref(wq);
>  	if (rc < 0) {
>  		idxd->cmd_status = IDXD_SCMD_PERCPU_ERR;
> @@ -1532,10 +1532,14 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>  	return 0;
>  
>  err_ref:
> -	idxd_wq_free_resources(wq);
> -err_res_alloc:
> +	/*
> +	 * Free the interrupt before the resources. idxd_wq_free_irq() returns
> +	 * at once for a queue whose type idxd_wq_free_resources() has cleared.
> +	 */
>  	idxd_wq_free_irq(wq);
>  err_irq:
> +	idxd_wq_free_resources(wq);
> +err_res_alloc:
>  	idxd_wq_unmap_portal(wq);
>  err_map_portal:
>  	if (idxd_wq_disable(wq, false))

