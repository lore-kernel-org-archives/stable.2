Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031289;
	b=mC/LNMgJEzghp7g2NQpiHqtWbp3CE/bUveVXvNgJ2hXEonIuBWY/UB6Ty0x4Tunw1Qmf
	 LmxaUo1rpTnVSstCIzvkQmi8Ptt/JRJzbAglYsbg34mFpz1ePMFbxKmLIpQ0q8D0NoTuc
	 KKbOyQ8doBVCxq1IovyTELXZQ6qbi2qDGNsl8idJ5KkRbnb5R9a+3vaiX8CL2bO4fe0vV
	 GlBbqP6fABKnTiWa56MaryVDHABi5edpFrmHc78EcHVwxmuZNXp9gOgB9Yu7tEFFnrr8D
	 9RI8NJwJpWL7BYbVSSHtw/N1Fytx4ibpmLbOs9nbUlqRvdzWN3B6Eh832PXB5GmyPFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031289;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=T9SO+aEEAYoRUGbikGhQDgpSTYRj2Iq0Oi7hPlIglVE=;
	b=u0DON/bON8isi8toMciPFOHN7djth8FD+hhKMq90DXGyOtKT46I9KTSYKzHp8IF4jVAT
	 YXLl76kceOiD+eltFEpKINAFKJP0Lst8VAVFaCCzXASi4o5HawYZOols0zlzN3EPrz4Gv
	 bBYIN3ncDI80E4sulsvD6uhRN9pcIopPeklIE+gUjUL4lRIILsCBx9h6FPMju5iuBnZt6
	 Pc/i5LmFjYpO8OvKNZPcU006cX0kHo/5ef6igc6V95Tkqwwk/Wdqg6B+N83y2ADsIUjow
	 HhZXaGgiULJBd3JTegHBdWGGq0zjtRx3v9nPDuHsij41g8Hh8lY3+wap+sub/xH5wMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GhA41XGA;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518F4606A31A;
	Fri, 11 Dec 2026 23:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 518F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GhA41XGA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797031290; x=1828567290;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=T9SO+aEEAYoRUGbikGhQDgpSTYRj2Iq0Oi7hPlIglVE=;
  b=GhA41XGAJSJ1hV2KT0iogU/v4QHdR0XSkIM7+f3HVKueF6mTlPK8iBU3
   kfXAo6DT/N9B4Oop2Dzyr9AE6SlIR7UX+LpOF8mkdYIoBNUynJWZv2BjR
   WH2g4b4uv0Gi9UCxnvJB+P9/OERVac+GEmT+GtypLv+ur2Av0ohlqOcNO
   5+rz6C2k+ZCATMFRL88wS6JrenlV1hnYqG9Sgp7aqp4bS/ND1ZI4UXUo0
   3oqrvDeYlHZOM0/0VMtcNkBCqj8oXeV06PlIVSEpAaRzIcXRwzZ/oIIub
   CEXmsNv4l02QFrlhAHQ7cGL74Wfy4M742hhVTL3uKwuNUVDx/3jqIrQnt
   Q==;
X-CSE-ConnectionGUID: mryTlgsaRUCLEi6ajlbYDw==
X-CSE-MsgGUID: n+AHBKy5TBiV40dBJvswlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5976096"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5976096"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:21:29 -0800
X-CSE-ConnectionGUID: jzVEjsUtSLqele+YDJQ9+Q==
X-CSE-MsgGUID: POMQtSO7SymR/o0KWTrfdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16188958"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:21:28 -0800
Message-ID: <19c0baa8-362e-4676-b078-c01482565a57@intel.com>
Date: Fri, 11 Dec 2026 16:21:27 -0700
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
Subject: Re: [PATCH v3 01/10] dmaengine: idxd: don't queue EVL fault work for
 kernel WQs
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-2-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-2-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> The event log fault path queues work on wq->wq, the workqueue that only
> the user (cdev) driver creates for its work queues. A completion record
> fault logged for a kernel work queue, a dmaengine or iaa_crypto queue,
> finds that pointer NULL and queue_work() dereferences it.
> 
> The fault worker only serves user contexts. It copies the completion
> record through the PASID xarray that cdev opens populate. On a kernel
> work queue there is nothing to do, so log the entry rate-limited and
> drop it. Test the queue's type and not the pointer alone, since a user
> probe that failed leaves the pointer dangling. The warning names the
> queue's type, because the same test drops an entry for a queue whose
> user driver was unbound after the entry was logged, and for a queue
> retyped to user while disabled.
> 
> Fixes: c40bd7d9737b ("dmaengine: idxd: process user page faults for completion record")
> Cc: stable@vger.kernel.org # 6.4+
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
> v3: the comment in process_evl_entry() is corrected after a local review
> of v3. It said that a user queue whose driver is not bound has no user
> contexts. Files that are open keep theirs. It now says that such a queue
> has no fault workqueue. The code is unchanged. Frank's Reviewed-by is
> from v2, before this change, and is kept.
> 
> v2: the test is unchanged. The warning no longer says "kernel wq" and
> prints the queue's type, since the same test also drops the record of a
> user queue whose cdev driver is not bound; the comment says so, and the
> message adds a queue retyped to user while disabled. The wq declaration
> moves to the top of the block.
> 
>  drivers/dma/idxd/irq.c | 18 ++++++++++++++++--
>  1 file changed, 16 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 6a25e1fd0e62..7a51b76a6ff0 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -322,6 +322,7 @@ static void process_evl_entry(struct idxd_device *idxd,
>  
>  		if (status == DSA_COMP_CRA_XLAT || status == DSA_COMP_DRAIN_EVL ||
>  		    status == DSA_COMP_BATCH_EVL_ERR) {
> +			struct idxd_wq *wq = idxd->wqs[entry_head->wq_idx];
>  			struct idxd_evl_fault *fault;
>  			int ent_size = evl_ent_size(idxd);
>  
> @@ -331,10 +332,23 @@ static void process_evl_entry(struct idxd_device *idxd,
>  			if (!entry_head->rcr && status == DSA_COMP_DRAIN_EVL)
>  				return;
>  
> +			/*
> +			 * The fault worker only does user-context work,
> +			 * copying the completion record through the wq's
> +			 * PASID xarray, which is populated by cdev opens
> +			 * alone. A kernel WQ, or a user WQ whose cdev driver
> +			 * is not bound, has no fault workqueue to queue the
> +			 * work on. Note it and move on.
> +			 */
> +			if (!is_idxd_wq_user(wq) || !wq->wq) {
> +				dev_warn_ratelimited(dev,
> +						     "EVL fault on wq %d with no user fault workqueue (type %u), status %#x\n",
> +						     wq->id, wq->type, status);
> +				return;
> +			}
> +
>  			fault = kmem_cache_alloc(idxd->evl_cache, GFP_ATOMIC);
>  			if (fault) {
> -				struct idxd_wq *wq = idxd->wqs[entry_head->wq_idx];
> -
>  				fault->wq = wq;
>  				fault->status = status;
>  				memcpy(&fault->entry, entry_head, ent_size);

