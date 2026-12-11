Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031730;
	b=49xrxItOQT9RNsJoKlLRT15lqwzk7iftagsDFijltfb2Gt3e+1pQyBG2AJ/5daUHva/D
	 Q7TPdWm3Mb0Q7XBa0LUJZWwNgn7GdLaMgRzRRDLxUsAfCPsMEIRH/jggi034JqPPZLMfd
	 kBsGrDX2graQi1pM+AdFOblE5Pjm9zCgchR7hTU7+034coxDT/2hweTwv7bsXhxyeb5H6
	 LExdPiHbHp1OSjxY8LnGJ81BCGxnQJvJZeRZcBScNBLWVKHBl8/IJwiNIsUbZ+MWshTlr
	 2d6D/qMZ/SvozfZAJitdvQsSfXK8XqCtcwgdlBiVDx9WTPHXAXEqEyqXec/LSwVwGrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031730;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7OzC/Xa5H1HdAqJdiTc6jQ4OEmVrrCV6xrNIfXNNm6w=;
	b=hj7aiKq5VA5Nix2rJU+9MiMsCcwxaI1fmZVQ/XGTShJuFD3h0qaOrUGYxkhDkfC3157g
	 q0xUdxuEobz8IxsWwXHZbGmjTIHPuP5bs+Y4Wy8orrpbr2CXfNAnHFmQ2v3gLyEMsQd8c
	 1Hzi+E+++2IzrZ1dUUxxOQQck7wNJ7YPCVcDZCWjyJ/Ozb9qszzSoU78WIa2lvHZzdIS9
	 bk3FruxkGCDyWt0lA8g5AJD2UEGYvr0cf376klRX7KZucstTEQilQl+oMDK93zXh8dnry
	 bCjQ6Wp2EemBOK9SroV9nP4FI4uM5aJUYVpqD5jeC8VQl6+M/RolDKAZIpC6BXtNITA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lDhjWeA+;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CAF606A31A;
	Fri, 11 Dec 2026 23:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lDhjWeA+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797031729; x=1828567729;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=7OzC/Xa5H1HdAqJdiTc6jQ4OEmVrrCV6xrNIfXNNm6w=;
  b=lDhjWeA+bAB2t5Wr29VGPhfOex4HlEcW1QSUcDVaso6JJKGRZg3A0bME
   QOnigKOESy+sOzaYRrU2rnzE9e88akSqExhwgnpWSG4wgCBHPCPW74apE
   B8aOfc68hqeRBZpKx/57yZchd6P3gyC963AC8jMHyD6uSk6QkRfdbtS5C
   EGgW+PN/v0NO4r/U09ThCmruT3BJ5P4nJQSMdfpULRJyhUXecYbVqoKN1
   eiJePRNURqMuuqJkYhzDDe07E8oBosl7BwsMT2FCkYsM2ifC6qvpav1be
   C5vYaYVaQPFIq5kSgemyfEGlVkZQqEtf6Rx66qZIzBNyGHw05NQg5YDG5
   g==;
X-CSE-ConnectionGUID: AAsg0zQoTQy6kpExt3GSWQ==
X-CSE-MsgGUID: oO5rrAGyT2ikTspoesSp0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6079821"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6079821"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:28:44 -0800
X-CSE-ConnectionGUID: 5u9pitVrTBWb2s5u9YQdWQ==
X-CSE-MsgGUID: h2m/BMNbTWWyZ4nsBPKohA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16190823"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:28:44 -0800
Message-ID: <49ec1605-d564-413c-8402-121084ccb2ca@intel.com>
Date: Fri, 11 Dec 2026 16:28:43 -0700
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
Subject: Re: [PATCH v3 02/10] dmaengine: idxd: detach the user fault workqueue
 under the event log lock
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-3-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-3-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> The event log walk tests wq->wq and queues fault work on it, and the
> drain of a closing context's PASID tests it and drains it, both under
> evl->lock. The user driver's remove destroyed the workqueue without that
> lock, so a walk could queue on a workqueue being destroyed. The probe's
> error path destroyed it without clearing the pointer, so a later drain
> found a dangling one. That happens when a context's file stays open
> across an unbind, a rebind's probe fails after it created the workqueue,
> and the file then closes.
> 
> Detach and destroy the workqueue under evl->lock, in one helper that the
> remove and the probe error path share, and clear the pointer in both. A
> walk or a drain that finds it gone knows that the fault work it would
> have waited for has run.
> 
> The probe attaches the workqueue and sets the type under the same lock,
> so that a walk sees them together.
> 
> Fixes: c40bd7d9737b ("dmaengine: idxd: process user page faults for completion record")
> Cc: stable@vger.kernel.org # 6.4+
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---
> v3: Reviewed-by from Frank Li added. The comment that this patch extends
> is the corrected one of patch 1. No other change.
> 
> v2: idxd_user_drv_probe() creates the workqueue into a local and stores
> wq->wq and the IDXD_WQT_USER type together under evl->lock, the lock
> they are detached under, so that a walk sees the two together; the
> message gives the sequence that leaves a drain with the dangling pointer
> (a file kept open across an unbind, a rebind whose probe fails after it
> created the workqueue, then the close) and no longer says that a walk
> finds it; Fixes and Cc: stable tags added.
> 
>  drivers/dma/idxd/cdev.c | 42 ++++++++++++++++++++++++++++++++++-------
>  drivers/dma/idxd/irq.c  |  5 ++++-
>  2 files changed, 39 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/dma/idxd/cdev.c b/drivers/dma/idxd/cdev.c
> index 82b07cf942ef..50cd2e3f342d 100644
> --- a/drivers/dma/idxd/cdev.c
> +++ b/drivers/dma/idxd/cdev.c
> @@ -592,11 +592,33 @@ void idxd_wq_del_cdev(struct idxd_wq *wq)
>  	put_device(cdev_dev(idxd_cdev));
>  }
>  
> +/*
> + * The event log walk tests the fault workqueue and queues on it, and the
> + * drain of a closing context's PASID tests it and drains it, both under
> + * the log's lock, which neither the probe nor the remove otherwise takes.
> + * The workqueue is therefore detached and destroyed under that lock. A
> + * walk or a drain that finds it gone knows that its work has run.
> + */
> +static void idxd_user_wq_destroy_fault_wq(struct idxd_wq *wq)
> +{
> +	struct idxd_evl *evl = wq->idxd->evl;
> +
> +	if (evl)
> +		mutex_lock(&evl->lock);

why not just do
	if (!evl)
		return;

	guard(mutex)(&evl->lock);

> +	wq->type = IDXD_WQT_NONE;
> +	destroy_workqueue(wq->wq);
> +	wq->wq = NULL;
> +	if (evl)
> +		mutex_unlock(&evl->lock);
> +}
> +
>  static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
>  {
>  	struct device *dev = &idxd_dev->conf_dev;
>  	struct idxd_wq *wq = idxd_dev_to_wq(idxd_dev);
>  	struct idxd_device *idxd = wq->idxd;
> +	struct idxd_evl *evl = idxd->evl;
> +	struct workqueue_struct *fwq;
>  	int rc;
>  
>  	if (idxd->state != IDXD_DEV_ENABLED)
> @@ -629,13 +651,22 @@ static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
>  		goto wq_err;
>  	}
>  
> -	wq->wq = create_workqueue(dev_name(wq_confdev(wq)));
> -	if (!wq->wq) {
> +	fwq = create_workqueue(dev_name(wq_confdev(wq)));
> +	if (!fwq) {
>  		rc = -ENOMEM;
>  		goto wq_err;
>  	}
>  
> +	/*
> +	 * Attached under the lock it is detached under, so that a walk sees
> +	 * the workqueue and the type together.
> +	 */
> +	if (evl)
> +		mutex_lock(&evl->lock);

This is kinda awkward. Maybe just use a helper function. the wq->type doesn't need to be under evl lock right? Suggest to avoid conditional locking pattern if you can help it.

DJ

> +	wq->wq = fwq;
>  	wq->type = IDXD_WQT_USER;
> +	if (evl)
> +		mutex_unlock(&evl->lock);
>  	rc = idxd_drv_enable_wq(wq);
>  	if (rc < 0)
>  		goto err;
> @@ -653,8 +684,7 @@ static int idxd_user_drv_probe(struct idxd_dev *idxd_dev)
>  err_cdev:
>  	idxd_drv_disable_wq(wq);
>  err:
> -	destroy_workqueue(wq->wq);
> -	wq->type = IDXD_WQT_NONE;
> +	idxd_user_wq_destroy_fault_wq(wq);
>  wq_err:
>  	mutex_unlock(&wq->wq_lock);
>  	return rc;
> @@ -667,9 +697,7 @@ static void idxd_user_drv_remove(struct idxd_dev *idxd_dev)
>  	mutex_lock(&wq->wq_lock);
>  	idxd_wq_del_cdev(wq);
>  	idxd_drv_disable_wq(wq);
> -	wq->type = IDXD_WQT_NONE;
> -	destroy_workqueue(wq->wq);
> -	wq->wq = NULL;
> +	idxd_user_wq_destroy_fault_wq(wq);
>  	mutex_unlock(&wq->wq_lock);
>  }
>  
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 7a51b76a6ff0..319257128d6a 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -338,7 +338,10 @@ static void process_evl_entry(struct idxd_device *idxd,
>  			 * PASID xarray, which is populated by cdev opens
>  			 * alone. A kernel WQ, or a user WQ whose cdev driver
>  			 * is not bound, has no fault workqueue to queue the
> -			 * work on. Note it and move on.
> +			 * work on. Note it and move on. The user driver
> +			 * detaches the workqueue under evl->lock, which this
> +			 * walk holds, so the one tested here is the one
> +			 * queued on.
>  			 */
>  			if (!is_idxd_wq_user(wq) || !wq->wq) {
>  				dev_warn_ratelimited(dev,

