Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031958;
	b=IyLIgLrxTYHMxlxhWyPwQKKIjzxKi728C7j4UTrWa2PZhLdXcwfa8ChyShgsEJ29nHlE
	 iRcr0ZuFl3ydQ9+JD56ihGW46DRMp1Vl99XUogWGMqki6HWIyfpNapLQoMo3uj6C5e0eT
	 CUp+C5MrKkcXDaXt1R8FSCJ4+jVOjbFQ0Ou6LHh/BputQGPxgLOxqqFdeWxge+ebZJpau
	 /m9nRWCp6SqSmPZYKWhufnzbh3PADbkxYLwzi6esT6qKTKmGcgtp12BRPH9LpOJLvgSx4
	 +RSo6TiKUkzrrM3KbRk2ewveQJsCMS/LNKy/Fyu88X1jMXjqD2nroXW8snbc/D+kEvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031958;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xbquj6hgQ1q/RhgYSx7T6TQirZxToakKCJ+zJfuOkWI=;
	b=475cnt+NiDSP/l5mAs2Zd80834526t1tY6NLmIxal88afswIXraff66N4tSRl1j0mz8E
	 6GswLBNsXomQptmRLq1eaqHdEH3DZtYHO9NBiHShu/AFi+u5lgthjkZrhi1F4OZEqllbf
	 IffwZ9qnPtOI+ypjJIv7KgE8Y96RDmA7B1o36PVHCj0hu5XW65cs67BNBta45nwdH3kWn
	 WxnEWKq/SFDlp6EGJlKYr0klgkDzkPoZKu7DUnrXYFQZN7mDbm1RN+gTqC6UekaqaEStM
	 YAt3SJAEj+4m5n5olzVrpn9cvjGB6R+5FAQzYdk7GkgUBbtj1Ag1MlY6s7KfQUQR4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPxsBwKI;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE8C606A31A;
	Fri, 11 Dec 2026 23:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPxsBwKI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797031958; x=1828567958;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=iw0enayhVoqCrMaHiJDJ4mIT+x9MIjTp1FRmWgZi+PE=;
  b=cPxsBwKIkjllI61xIYboY5wQ2L55khyuiG5tBmjbAItGa5V7WrMtB/8z
   gE5skWwzufzNI5axaR3dUZxJLDm+bfAxBhG0Fe7CRhAUZhRSJ48Zd81+q
   Lrw8gBz3+b+o8baNeMfL0hUxX5UsOQgYT2/jqE8bnbHPJYa9bUNHcc7Vq
   FcGDPqekp5ueulUn2lm7hPH0bgfweZ4u/lkgOAhV222j9Yd37BgFM8Sbv
   cVs4dTnbW/adnLhfs9zOFdAfA/9z7WvVy1iT4jtblVXY3+OHNetZ/QNwG
   t5e1RN4nZniBx9OXuj2lIDHEPVcFLBoryI7akEWuPckpXTEctAwa/Ut3f
   g==;
X-CSE-ConnectionGUID: AmOXITIuQf6ueclnjURuUQ==
X-CSE-MsgGUID: DOojxBILTVuNPQUSk3v4Eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="820856"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="820856"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:32:38 -0800
X-CSE-ConnectionGUID: vj2g1dacQoOt4sJYjMQfeg==
X-CSE-MsgGUID: JJEFI8xxSz+9+Zm0mp9dug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16065130"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:32:37 -0800
Message-ID: <a1e36b36-0e58-4a0e-9672-525d0fc497b7@intel.com>
Date: Fri, 11 Dec 2026 16:32:35 -0700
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
Subject: Re: [PATCH v3 04/10] dmaengine: idxd: refuse a memcpy longer than the
 WQ max transfer size
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-5-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-5-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> idxd_dma_submit_memcpy() checks the length only against the device limit
> from GENCAP. Since commit d7aad5550eca ("dmaengine: idxd: add support
> for configurable max wq xfer size"), WQCFG is programmed with the work
> queue's own max_transfer_size instead, and that is the limit the
> hardware enforces. Since commit 92452a72ebdf ("dmaengine: idxd: set
> defaults for wq configs"), that limit defaults to 2 MiB.
> 
> A copy longer than the work queue's limit is therefore accepted at prep
> time and then fails in hardware with DSA_COMP_XFER_ERANGE. A client that
> sets only tx->callback cannot see that error, so the copy looks
> complete. Also check the work queue's limit, so that prep returns NULL
> and the caller can fall back.
> 
> On Granite Rapids DSA 2.0 with the default 2 MiB work queue limit and a
> device limit of 2 GiB, dmatest with norandom=1 and test_buf_size=4194304
> reports a data error for every copy on v7.2. The destination is never
> written, yet each copy completes. With this change the same test fails
> at prep, and copies of 1 MiB and 2 MiB pass as before.
> 
> Fixes: d7aad5550eca ("dmaengine: idxd: add support for configurable max wq xfer size")
> Cc: stable@vger.kernel.org # 5.10+
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
> v3: my Signed-off-by is the last tag (Frank Li). No other change.
> 
> v2: code unchanged; Reviewed-by from Frank Li added; the message names
> the test device as Granite Rapids DSA 2.0.
> 
>  drivers/dma/idxd/dma.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
> index 9937b671f637..c116416e10e5 100644
> --- a/drivers/dma/idxd/dma.c
> +++ b/drivers/dma/idxd/dma.c
> @@ -115,7 +115,8 @@ idxd_dma_submit_memcpy(struct dma_chan *c, dma_addr_t dma_dest,
>  	if (wq->state != IDXD_WQ_ENABLED)
>  		return NULL;
>  
> -	if (len > idxd->max_xfer_bytes)
> +	/* The work queue's configured limit is what the hardware enforces. */
> +	if (len > idxd->max_xfer_bytes || len > wq->max_xfer_bytes)
>  		return NULL;
>  
>  	op_flag_setup(flags, &desc_flags);

