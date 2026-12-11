Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032428;
	b=ou/Orj7ffGfT1XG0Ryn6rg16hEdNHfGag4dJ2ekcOERpo1h280vluFUSNo3RQKwRFOVq
	 u5n7YJOBKfAOIvDq0OXU2jrmENqO9FYKbFEPPVPh3BUc//ebpUOfqN+E9ShrhgJkLRiHE
	 Wvv2oSAGECGC16JbOwxcw3vyuf1saBKLtWZYJmnsukAJH5Y9FBad4OV0BPi6g0AnAywZt
	 600v0pPjgWOfcAEyi4uJcB3QoC7bRooqEcZEs8vrrL8j80kLx4JEZVqGRKiGsjTvh6jPY
	 PIsJNv+n/aVG/XbMCNjDnbj7iUvJdmLQl/x6E973UmcMxAFkp+xkE7VoSe9ljgl3qIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032428;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qV5nxrnl6W9y8FFSCv8yQzSJX/lx3beRjSZ/zgFbdqY=;
	b=y1OfCkXsMwCnOIKmhpjGBciaFDtnVYRrTnAtyXwJIi+KUsCF2UQ8547WZFuMIToOsVi4
	 hdyXkGkgL9jdwmMHlNwRwjlDnMqGR0UY2VBM4xMkwMGxtYc6DlYKI7WRIC8w9gOPMdv0m
	 JKH6n6lKoBdnmM5oATJBsz5G0JXHFQ0Rf9MLULbykMtlveYXBFQaGHF1eoU7MO8SM7rT6
	 EyABoHKzdQ8Wvs/qapxHriy3wJsGrnh97lg+vncWBn0QRZ1fnswVPZcgtL/dUAW3Ss2ev
	 9JfJ9C7yhdwQoknAAa9Zd21rgkaktV9rnCL1UZyy+AfQYgxYPCsgkFl3a6S3N8LbsnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XGHiFFTK;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7551C606A31A;
	Fri, 11 Dec 2026 23:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7551C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XGHiFFTK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797032427; x=1828568427;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qV5nxrnl6W9y8FFSCv8yQzSJX/lx3beRjSZ/zgFbdqY=;
  b=XGHiFFTKLGMKSqMwTGd/fbvJgv01JHCbCo5yFp1xp69R+jXL975Wznh8
   bJPPp9QDIlbmeouEW9CUo8xAAZfxZmVcDZvN1l1Kpu6NbUJ2Qy1NfLH8T
   405MRnl4K8DOsJlT4gCuhDUAjQ4S66qVQ78MZ1HMPb5qzn0sBgOphL9c1
   Njx7ThMqnzfgMKBBmrfYBAbDXvZdUVepRXRPyXm9ttRvi0NG5H4V0hdSD
   pHv+55FpM3ReJ3DdmwsHrApaokMafJIeo6s+6FU6UVUWNqimXAgn1ScMB
   ln/YtUuAm8V/Biw3sMNiXz4jN+a3m80FmC3BEo4NrEcEmLREvidjqrjEc
   Q==;
X-CSE-ConnectionGUID: BI9DIhoJTYS9jf1Rs3a9RQ==
X-CSE-MsgGUID: eHNg/zzJTMKsJYv22Qx4Vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5971496"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5971496"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:40:27 -0800
X-CSE-ConnectionGUID: kirGuQ8YQ7OC/wXixKzERw==
X-CSE-MsgGUID: rwUotV1ZS/usLTf8ehDHBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7508571"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:40:26 -0800
Message-ID: <63ca81e3-48af-459e-a51a-197331c22a23@intel.com>
Date: Fri, 11 Dec 2026 16:40:25 -0700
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
Subject: Re: [PATCH v3 08/10] dmaengine: idxd: read the event log size under
 its lock in the setup
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-9-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-9-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> idxd_device_evl_setup() allocates the event log and its bitmap by
> evl_size(), which it reads before it takes the event log lock, and then
> gives the device evl->size, read again under the lock. event_log_size
> can be written until the device is enabled, which comes after the
> setup, and the store takes no lock. A write between the two reads gives
> the device a log larger than the memory behind it, which it writes past
> once it has logged more entries than the old size holds. A write after
> the setup changes the size by which the log is walked.
> 
> Take the lock before the size is read and hold it to the end of the
> setup, write the size under the same lock, and refuse the write with
> -EBUSY once there is a log. The log keeps the size it was allocated
> with until idxd_device_evl_free() takes it away.
> 
> The recovery from a function-level reset writes the size too, in
> idxd_device_config_restore() and without the lock. A bind that races
> the recovery could set the log up between the two. Give that write the
> same rule. It takes the lock and leaves the size of a log that exists.
> 
> Fixes: 244da66cda35 ("dmaengine: idxd: setup event log configuration")
> Cc: stable@vger.kernel.org # 6.4+
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

Just a nit below

> ---
> v3: idxd_device_config_restore() writes the size under the event log
> lock too, and only while there is no log, after a local sashiko review
> of v3. The comment in idxd_device_evl_setup() names that second writer.
> Frank's Reviewed-by is from v2, before this change, and is kept. Nothing
> else changed.
> 
> New in v2.
> 
>  drivers/dma/idxd/device.c |  9 ++++++++-
>  drivers/dma/idxd/init.c   | 13 +++++++++++--
>  drivers/dma/idxd/sysfs.c  | 10 ++++++++++
>  3 files changed, 29 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index 83665f7d8d6f..c187ef12a5e9 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -773,6 +773,13 @@ static int idxd_device_evl_setup(struct idxd_device *idxd)
>  	if (!evl)
>  		return 0;
>  
> +	/*
> +	 * event_log_size_store() and the restore after a function-level
> +	 * reset write the size under this lock, and only while there is no
> +	 * log. So the size read here is the one the log is allocated by
> +	 * and the one the device is given.
> +	 */
> +	mutex_lock(&evl->lock);
>  	size = evl_size(idxd);
>  
>  	bmap = bitmap_zalloc(size, GFP_KERNEL);
> @@ -791,7 +798,6 @@ static int idxd_device_evl_setup(struct idxd_device *idxd)
>  		goto err_alloc;
>  	}
>  
> -	mutex_lock(&evl->lock);
>  	evl->log = addr;
>  	evl->dma = dma_addr;
>  	evl->log_size = size;
> @@ -818,6 +824,7 @@ static int idxd_device_evl_setup(struct idxd_device *idxd)
>  err_alloc:
>  	bitmap_free(bmap);
>  err_bmap:
> +	mutex_unlock(&evl->lock);
>  	return rc;
>  }
>  
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 4b827a329756..592651a96515 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -947,8 +947,17 @@ static void idxd_device_config_restore(struct idxd_device *idxd,
>  
>  	idxd->rdbuf_limit = idxd_saved->saved_idxd.rdbuf_limit;
>  
> -	if (idxd->evl)
> -		idxd->evl->size = saved_evl->size;
> +	if (idxd->evl) {
> +		/*
> +		 * Write the size as event_log_size_store() does, under the
> +		 * lock and only while there is no log. A log that a bind has
> +		 * set up meanwhile keeps the size it was allocated by.
> +		 */
> +		mutex_lock(&idxd->evl->lock);
> +		if (!idxd->evl->log)
> +			idxd->evl->size = saved_evl->size;
> +		mutex_unlock(&idxd->evl->lock);
> +	}
>  
>  	for (i = 0; i < idxd->max_groups; i++) {
>  		struct idxd_group *saved_group, *group;
> diff --git a/drivers/dma/idxd/sysfs.c b/drivers/dma/idxd/sysfs.c
> index 6d251095c350..bcd74b1d948e 100644
> --- a/drivers/dma/idxd/sysfs.c
> +++ b/drivers/dma/idxd/sysfs.c
> @@ -1708,7 +1708,17 @@ static ssize_t event_log_size_store(struct device *dev,
>  	    (val * evl_ent_size(idxd) > ULONG_MAX - idxd->evl->dma))
>  		return -EINVAL;
>  
> +	/*
> +	 * idxd_device_evl_setup() reads the size under this lock. Once a
> +	 * log is set up it keeps the size it was allocated with.
> +	 */
> +	mutex_lock(&idxd->evl->lock);

scoped_guard()?

> +	if (idxd->evl->log) {
> +		mutex_unlock(&idxd->evl->lock);
> +		return -EBUSY;
> +	}
>  	idxd->evl->size = val;
> +	mutex_unlock(&idxd->evl->lock);
>  	return count;
>  }
>  static DEVICE_ATTR_RW(event_log_size);

