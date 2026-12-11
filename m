Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031887;
	b=IrLeAcqWzpBgGUKyptiKOJIOYYFaRR/0RpigstXPLNSnOi45EvcOrm5yNcZpdewBBKMU
	 X9qm/q58rC7k1yP+ijufAE66Oi9h2mO5BA6wCcKX6ZHxnlOsYd+RTa8P/saQEo5EozwqI
	 jNnu3P0tX4LJIbaCT3LcWXP+HDNG/1/CFFvWAnvv7krRn0/EbLZcQxeAZ0sz0J8A7/fuk
	 icIPSV6+GlceyY64E1U4GfG07/tDKCc89Yd8YA3od7nsoUSaM0Oncs2XSagdC9zyh2DrG
	 196sPte/7Qt5x6W5uiOEy2xKZlHCwyXu+Cp1uaq15Gnr58V3DBbmXr+y16LcAyCLieg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031887;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OrGmhbCaRdqMEVX374AfATBEKmw+MWshyqwLYggMY80=;
	b=e2g7qhrfF+LTqFwnIVfRHrmwq+eaIaf9GZ4SH2vlZRbVIw4oBzrIy84C+4nLRWrwA46x
	 GCMwjdX0vtqGmyXF2NhugpMzxNklUSCEPCg9ZL0BoYcEYJr4TKLKTPczDTpushy1l0SDd
	 yKWMaOfZxmyHVzzxsKo8q9cEZHik8CRyrh4/QkkwjXSMdNz8aISFpvmBTqt8FQcFoNmfg
	 iAttUsEaiQ4WGTj3H8f6HlpbT5fl+nlr2Sx0j4CMt3dRnYDma/cYd7H2RIvjJv18b1tK+
	 OIGYeEaW2eDRIwdwMTedo5wxpRzTg+letwJOBj5jScv4kDf+0mwAVLRSBValYGUyuig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwiuYzWN;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C13606A31A;
	Fri, 11 Dec 2026 23:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwiuYzWN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797031887; x=1828567887;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=jX9ZZrX+31SbTJM0u9NwQMxePNBDli+MAXcnZhFDLS0=;
  b=mwiuYzWNyaRCszQ1XPnFg4oxnW470Ws626FSuwp7hyCETvzYuIeI6jiY
   pbxjV7QvXMtppTe5AXaOZT/YZwQ/jf10Fw0y/W6dmfPD1wQB4FgCac0np
   o/Wx0d/ftPfbc2G/5yM+T11ct+13ISqNLEBl4IAWC1SSat3ioflREuurr
   BPf6XVsNmjwfCfv5fYyEFVJb2Vkc1gKHAYZ0kSa6i8o51sK4dot9lXal3
   +fMWgZ804fZ97oWeWFRyWv5ZcBpKnOI9/KjFfFdggRWIeE3OxT4Nz+qti
   tKNSIPrNrZFTENqU7sIpMOFHoxjVgzlMo2r2w7b8aCRdyqDFzvDEbMKZv
   w==;
X-CSE-ConnectionGUID: mMSJ6RzBSqCjQ0YMSMlhNA==
X-CSE-MsgGUID: XO9KW0QQR3+IBmraOgt7lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="107502"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="107502"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:31:26 -0800
X-CSE-ConnectionGUID: 9NQ1e+43SeWSEE9BdAUDQQ==
X-CSE-MsgGUID: QHmLNJsCQXSXaCYj9VY0jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16402718"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:31:26 -0800
Message-ID: <6e4e02d5-dafc-4777-b5cd-dbe7ad141ce8@intel.com>
Date: Fri, 11 Dec 2026 16:31:24 -0700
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
Subject: Re: [PATCH v3 03/10] dmaengine: idxd: free the event log fault item
 when no record is copied
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-4-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-4-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> idxd_evl_fault_work() returns without freeing the fault object when a
> batch event log error entry has no completion record to copy, because
> the batch descriptor did not request one and no earlier fault in the
> batch failed its copy. That is the only path where the worker has
> nothing to do, and the only free of the object is at the end of the
> function, so one evl_cache object the size of an event log entry leaks
> per such entry. A user of the work queue drives it at submission rate,
> and kmem_cache_destroy() complains about the live objects when the
> device is unbound.
> 
> Free the object on that path too.
> 
> Fixes: 2442b7473ad0 ("dmaengine: idxd: process batch descriptor completion record faults")
> Cc: stable@vger.kernel.org # 6.4+
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
> v3: Reviewed-by from Frank Li added. No other change.
> 
> New in v2.
> 
>  drivers/dma/idxd/irq.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 319257128d6a..5658840d804d 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -264,7 +264,7 @@ static void idxd_evl_fault_work(struct work_struct *work)
>  	}
>  
>  	if (copy_size == 0)
> -		return;
> +		goto out;
>  
>  	/*
>  	 * Copy completion record to fault_addr in user address space
> @@ -305,6 +305,7 @@ static void idxd_evl_fault_work(struct work_struct *work)
>  		break;
>  	}
>  
> +out:
>  	kmem_cache_free(idxd->evl_cache, fault);
>  }
>  

