Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032307;
	b=vWnyMRC2DQyFiqQHb7PFcKZHfViS5hkLZdp2HnDoPuWF+PCUE/sWT2YhYQiaL28pJiZw
	 zISaY2gYpBsmHcl3b667QE6IOOtVTr7Y+Ugowe9VpMbLi9413hZxJI+c6E1bJqUHBprZm
	 wzuCQwzwY0BKzEde/kdQNfL5vDXu239f++Rg5FYVkBo0bMwAcCgGEww+yyYhm3RXCUx5I
	 zckSJmk72iIx5ht1fGSZKsPlWp6R7RDjlWL9eH3yqJwvs5LrE0MpI0qStYiN4qIvUeSwX
	 K3Z8cPjkRLU4S7bfKTryAUMLzjhFyVn1wBl1SICQvVy6AKP0W7aQAvp/uvXQAA+hoRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032307;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Iy2kRc1ODFYm7GGFvvW6Rcv0ePTrjj6OX01xDVOYq18=;
	b=dO7c33woLXSrqBNOaXM31CvvezVtaiA94KHXCGOasdzFjAm36irLPRdnxhQikd/7pwbo
	 3SD3+V+aQTjq1DOOt70kARfMKNqxlnrkLJKczWVWc37fVHlyEeYDUMl6CTiQp17sdtrT7
	 xSDsGcm/xF0FKW3hkBmBvbBL9hR4Fm9eQBXhpE87zRvWUlq5DzMQ6HbJqy1weIUXqPdgD
	 V96QsTsWk70ehvKHAGkpVUUdSxIhh3HgOb/ZLjJN3VJ/rK4SPH5X6tyHx467CugY2/o30
	 QwTuz/5QWtfveDWStQOssjK46WKVR2o7igeySAkTmwsJPfimHquj/nGc5wZJQXL9bew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kNxPAZ2/";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67331606A330;
	Fri, 11 Dec 2026 23:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67331606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kNxPAZ2/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797032307; x=1828568307;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Iy2kRc1ODFYm7GGFvvW6Rcv0ePTrjj6OX01xDVOYq18=;
  b=kNxPAZ2/nSZW69NGG5vzv9y7up072vaL7QA77gs2wukZWlLAFAd7dGLy
   ky++uhO42FSH7upc7H0dXTr544uxSP0H6whVqrKQxoQn7VwrjPmz3IDJp
   bmJTp24xVZIuPgqaEPwTsv330navvUjcPGa876+XVgOeg4zCnPIuFVZvR
   hbMu8X1L+TNgsi9LvY9yJWL/BAOgDV6NiJK85aV+C27QNhRTCaKYuGlSG
   HC2ffeKyO0MDM/WVqohRQc9837MnJOutZZS8Lx/fSaHuCwXH8Rap2t9hf
   gwK2+bHzJEpNdgaI3Sb4Zw93UMs6e/4qREZ4PppjLgYD/vALAlCcLtkM9
   Q==;
X-CSE-ConnectionGUID: 8/bCYbgEQrakumb8LouyXg==
X-CSE-MsgGUID: utkPGqjOSZ6iBLOfO3a7jw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6074931"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6074931"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:38:26 -0800
X-CSE-ConnectionGUID: dMnHwDHfSZ6sp4Z9TBGNNA==
X-CSE-MsgGUID: SOIS8RxJQIy5bBBbuCK3hQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17636813"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:38:26 -0800
Message-ID: <68495e21-75bc-48e7-98e8-88559efb80c4@intel.com>
Date: Fri, 11 Dec 2026 16:38:24 -0700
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
Subject: Re: [PATCH v3 07/10] dmaengine: idxd: don't sleep for a descriptor in
 the prep callbacks
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-8-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-8-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> The dmaengine prep callbacks may be called from atomic context, and
> ntb_transport calls idxd's memcpy prep from its receive tasklet and from
> ndo_start_xmit. Both idxd prep callbacks allocate their descriptor with
> IDXD_OP_BLOCK, which sleeps on the sbitmap wait queue while every slot
> of the work queue is in flight, so a queue pair that outruns the work
> queue schedules in atomic context.
> 
> Allocate with IDXD_OP_NONBLOCK and return NULL on an exhausted pool, as
> ioat, plx_dma and mv_xor do when their rings are full. ntb_transport
> falls back to a CPU copy. A polled client needs this as well. Only its
> own query frees a polled descriptor's slot, so a prep that slept for a
> slot while that client held the whole pool would wait on itself.
> 
> Clients that can sleep and do not fall back see the change. dmatest
> reports a prep error, sleeps 100 ms and counts a failure when
> threads_per_chan exceeds the queue's descriptor count, which is the size
> of a dedicated queue and the threshold of a shared one. It can also do
> so with exactly as many threads as descriptors, when a thread that its
> callback woke prepares again before the interrupt thread has freed that
> callback's slot. ntb_perf sleeps 10 ms each time it overruns the pool,
> which caps its reported bandwidth at about the pool size times the chunk
> size per 10 ms. iaa_crypto allocates outside the prep callbacks and
> keeps the blocking allocation.
> 
> Fixes: 8f47d1a5e545 ("dmaengine: idxd: connect idxd to dmaengine subsystem")
> Fixes: 2112b8f4fb5c ("dmaengine: idxd: add missing callback function to support DMA_INTERRUPT")
> Cc: stable@vger.kernel.org # 5.6+
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
> v3: Reviewed-by from Frank Li added. No other change.
> 
> New in v2 (was carried by v1 of the polled-status series).
> 
>  drivers/dma/idxd/dma.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
> index c116416e10e5..2f68fdad3f16 100644
> --- a/drivers/dma/idxd/dma.c
> +++ b/drivers/dma/idxd/dma.c
> @@ -93,7 +93,8 @@ idxd_dma_prep_interrupt(struct dma_chan *c, unsigned long flags)
>  		return NULL;
>  
>  	op_flag_setup(flags, &desc_flags);
> -	desc = idxd_alloc_desc(wq, IDXD_OP_BLOCK);
> +	/* Prep may run in atomic context: fail rather than wait for a slot. */
> +	desc = idxd_alloc_desc(wq, IDXD_OP_NONBLOCK);
>  	if (IS_ERR(desc))
>  		return NULL;
>  
> @@ -120,7 +121,8 @@ idxd_dma_submit_memcpy(struct dma_chan *c, dma_addr_t dma_dest,
>  		return NULL;
>  
>  	op_flag_setup(flags, &desc_flags);
> -	desc = idxd_alloc_desc(wq, IDXD_OP_BLOCK);
> +	/* Prep may run in atomic context: fail rather than wait for a slot. */
> +	desc = idxd_alloc_desc(wq, IDXD_OP_NONBLOCK);
>  	if (IS_ERR(desc))
>  		return NULL;
>  

