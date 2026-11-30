Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058927;
	b=f7IPEHIEAwbuA+9ufSr5yHy74jTdeMGHccbCB4ap6LcxR/Wb5gTqebnJub+Ox+Aum+ky
	 IpybvrGMJhKtw8x+PEOT/H4scyKmNOGpe4048o9IPVpFBUFHZpKjMnPhpZn+XEBQthGzl
	 OAHCpkPdyCnNBbuZZE9JIZLcgCZX0rQUKwB+YEPN+dlsSNxIwS+WY2cQZnADEnstI1WvP
	 OgFVa3N847NkSDQCrCj3Khv3Z+lV1VhQRiS1408kOr42UX7mg913EoGsG2/XiTPLfXnzn
	 ibdvnkt2l1XojuR+Bd44Wepas9gxiEiI3xGLnUulyGLR2yMIIFQ3WQGp5zxLpmhUM8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058927;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Z59uJdiWSp3o68sTvrY8/lJwNS165fVBmjuUFRtq1F0=;
	b=Mkq/2LvECPJL6/40gZvA4sHnK8yNQIFZlGJfl9L67VUC37tr1AE+pNyyhRdUUkK/VrdF
	 dhZBKu1zIQmrfl2qUr4aqxLLE8mWVnKtjx0tf2Khgzm+oQ2LImRXej6+PgXnUtBS73fkr
	 7pA26IrfMZk4v4VBqjL3Rxh2L2BwKzoWLg3w7PfaPy6kclnYGDXLOUM5eXiUPoEFRZ2h8
	 EVtq7zQOLwRqp7oje71a84QhsOl/yEpt1u1dXmyIyRvAUDQBfBXgR0KmKaBGS/1Fjied9
	 pH2IASfVhktdhXZ71CspE010JQEy0R2xDbZ4vu6OJHqhSajQ+7JwIu89GjZEPqXU5Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AR6F5WAx;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C4E606A325;
	Mon, 30 Nov 2026 17:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C4E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AR6F5WAx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058928; x=1827594928;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Z59uJdiWSp3o68sTvrY8/lJwNS165fVBmjuUFRtq1F0=;
  b=AR6F5WAxuGzcpPCoGLXku4xL9AInrYUJFEG8YwABQQV42m+XMQFuIb9H
   2Ygl3f1XZmCLDyH7ELNZzP2aKPlUtorpyxliVUR5FQWzk3KnlzkF4HwOG
   Qdr8ZnAqzz0Mh0LH/f5Iqg7gh+yXc2H//XLqXdrnTSusLCgU5weD0CoEl
   zy/wwGm49HDoj+mymEdY35REwwjhRtlMVdUcRWnbZEbZRaSyeVAFtSATf
   79bW3ofraaPOBJMIlDucBIoxkmjO2ZSibxoX6QsOANskvMnIvqS7C9hz5
   0A7mt4k+Kc+Myj60x8Nr+lImmQcMtJg9T13AL7Z5RUrxqwTp1r766JQbm
   w==;
X-CSE-ConnectionGUID: /MzgDGxRTUi00qvhoKY6dA==
X-CSE-MsgGUID: +Xt2hu/kRm+xN/gVIU5CcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4783270"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4783270"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:15:27 -0800
X-CSE-ConnectionGUID: +rUYBEdPQr+MlKM1WuShNg==
X-CSE-MsgGUID: kt+Co71nSX+cXtf6Ljeaow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12791168"
Received: from cooperst-gp92.amr.corp.intel.com (HELO [10.125.110.218]) ([10.125.110.218])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:15:26 -0800
Message-ID: <371ae506-2744-408a-bd5e-796b14f11772@intel.com>
Date: Mon, 30 Nov 2026 10:15:23 -0700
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
Subject: Re: [PATCH v2 7/8] dmaengine: idxd: Do not release interrupt handles
 on terminate_all()
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Fenghua Yu <fenghuay@nvidia.com>, Shuai Xue <xueshuai@linux.alibaba.com>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Zhenzhong Duan <zhenzhong.duan@intel.com>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-7-25a4691dfb9e@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261125-wt-idxd-fixes-v2-7-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/25/26 4:49 PM, Vinicius Costa Gomes wrote:
> idxd_dma_terminate_all() calls idxd_wq_flush_descs(), which also
> releases the WQ's interrupt handle. The WQ stays enabled, but the
> handle is never requested again, so the device fails every later
> descriptor with "Device error 0x19" (invalid interrupt handle).
> dmatest shows it on its second run on a channel.
> 
> Move the release to idxd_wq_release_int_handle(), called only from the
> FLR path, which needs both. Skip a handle that is already invalid, as a
> failed refresh after a revoke leaves it.
> 
> Fixes: 2a93f5747d0e ("dmaengine: idxd: Flush all pending descriptors")
> Cc: stable@vger.kernel.org # 7.0.x
> Reported-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
>  drivers/dma/idxd/device.c | 15 ++++++++++++++-
>  drivers/dma/idxd/idxd.h   |  1 +
>  drivers/dma/idxd/irq.c    |  1 +
>  3 files changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index 131138483b87..21a0c32325ea 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -1349,6 +1349,16 @@ void idxd_wq_free_irq(struct idxd_wq *wq)
>  }
>  
>  void idxd_wq_flush_descs(struct idxd_wq *wq)
> +{
> +	guard(mutex)(&wq->wq_lock);
> +
> +	if (wq->state != IDXD_WQ_ENABLED || wq->type != IDXD_WQT_KERNEL)
> +		return;
> +
> +	idxd_flush_pending_descs(&wq->ie);
> +}
> +
> +void idxd_wq_release_int_handle(struct idxd_wq *wq)
>  {
>  	struct idxd_irq_entry *ie = &wq->ie;
>  	struct idxd_device *idxd = wq->idxd;
> @@ -1358,7 +1368,10 @@ void idxd_wq_flush_descs(struct idxd_wq *wq)
>  	if (wq->state != IDXD_WQ_ENABLED || wq->type != IDXD_WQT_KERNEL)
>  		return;
>  
> -	idxd_flush_pending_descs(ie);
> +	/* Revoked and not re-acquired, or released by an earlier FLR */
> +	if (ie->int_handle == INVALID_INT_HANDLE)
> +		return;
> +
>  	if (idxd->request_int_handles)
>  		idxd_device_release_int_handle(idxd, ie->int_handle, IDXD_IRQ_MSIX);
>  	idxd_device_clear_perm_entry(idxd, ie);
> diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
> index ce78b9a7c641..f4aed90560e0 100644
> --- a/drivers/dma/idxd/idxd.h
> +++ b/drivers/dma/idxd/idxd.h
> @@ -804,6 +804,7 @@ int idxd_wq_init_percpu_ref(struct idxd_wq *wq);
>  void idxd_wq_free_irq(struct idxd_wq *wq);
>  int idxd_wq_request_irq(struct idxd_wq *wq);
>  void idxd_wq_flush_descs(struct idxd_wq *wq);
> +void idxd_wq_release_int_handle(struct idxd_wq *wq);
>  
>  /* submission */
>  int idxd_submit_desc(struct idxd_wq *wq, struct idxd_desc *desc);
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 6a25e1fd0e62..26d75d744797 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -405,6 +405,7 @@ static void idxd_wqs_flush_descs(struct idxd_device *idxd)
>  		struct idxd_wq *wq = idxd->wqs[i];
>  
>  		idxd_wq_flush_descs(wq);
> +		idxd_wq_release_int_handle(wq);
>  	}
>  }
>  
> 

