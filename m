Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699222;
	b=a0IbVNKIsJ/ZSAz57Vu28Dh2+n1KZVjnabcJxUB+krM2xrno+vNU7j/Ina00Z3nPDqwd
	 Y1VXbLwtvVWkxaCvjq5awTcb8DF+8vtfWVx1XmPMOm6HdetLlUZ47OkvM1d7jFUXnlfnp
	 P5xAMOcHzNnb4CTJmclmkmR0EXSIDMiokZ8VytIDn+HvWEnRQQp/onDeKRGqNwuwcZDyn
	 /tCG3+NSmzjlZb9vhXd0hjtjYSNfBgSqmFs2TGFDuuk2W+k7RM7Dyq0Th9dtlvjTnjuMt
	 vQu5vumePUpWY+kQu2TvdCApt9dTsH4TgpVF6Dns+Z7EmzjhzcYjwlhp8wbrfZy+qSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699222;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vHv2ZXAxDvXeOe2q2hO9SOaKqi63pe5fZs74mTbLQ3I=;
	b=MZQsLaGpvxYPPspxUZolVZAaySssWqz68Esi2fakEuNnvzJHIZoQZ2Pr9EbqFHg6jnv+
	 M6efWtQ83pyqFmk/bFOy/4MLgrWQEjBrrdhLMJU+qApsrkLGZLaYIAeLeaRll7iS6hyjs
	 jCbhAW1Ico7BvR9pZl/u8byjDeqYol14hyxNP24fwbA8tksVNEjuElACtdPStiuW8ahmX
	 FHjR0/hb0brlJxmEeMWaqy3OSoZwGaRioQc/VMquKXAC+2RovnfH3xaYzNvu8dAiHgb1q
	 t+4EWZpN6ZWp1hS3m5jBCQFguPJ218w17WHDdigs46UvUHG7IRn7SAXvQIxh3ey5t4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="M7W/GiMl";
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BECD606A31D;
	Tue,  8 Dec 2026 03:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BECD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=M7W/GiMl
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796699218; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=vHv2ZXAxDvXeOe2q2hO9SOaKqi63pe5fZs74mTbLQ3I=;
	b=M7W/GiMlwLDkj89HtD3H9yhx7Uu6pE8GMa+fVcSfvdVRdJHB1q7W8qyu+HymB7W3aFz/6SGQTyIU/95Jb68taSJgN9z6ZIduuIswaBVEPFXsyqLNKpSGUgUbJhoCUxHER+S+HVjtotUuopHnQnkzkuINgyoTt7pfkMLoT7CqjuM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGex78S_1796699217;
Received: from 30.221.120.113(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XGex78S_1796699217 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 11:06:58 +0800
Message-ID: <52fd1bf1-4f2e-bdf6-ee70-a4a3f0c13def@linux.alibaba.com>
Date: Tue, 8 Dec 2026 11:06:57 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:102.0)
 Gecko/20100101 Thunderbird/102.15.1
Subject: Re: [PATCH 06/10] RDMA/erdma: Reserve QP XArray slot before
 publishing QP
Content-Language: en-US
To: Lee Jones <lee@kernel.org>, Kai Shen <kaishen@linux.alibaba.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Yang Li <yang.lee@linux.alibaba.com>, Wei Yongjun <weiyongjun1@huawei.com>
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-7-lee@kernel.org>
From: Cheng Xu <chengyou@linux.alibaba.com>
In-Reply-To: <20261207115153.2995616-7-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/7/26 7:51 PM, Lee Jones wrote:
> erdma_create_qp() publishes the QP pointer in dev->qp_xa before
> initialising the queue resources, delayed work, spinlock, and hardware
> QP.  Concurrent callers of erdma_qp_get_by_qpn() can obtain a reference
> to the half-initialised QP and trigger a use-after-free if a later step
> fails and erases the XArray slot without waiting for active references.
> 
> Reserve the QPN slot with a NULL (XA_ZERO_ENTRY) placeholder, initialise
> qp->lock before create_qp_cmd(), and publish qp into dev->qp_xa only
> after creation succeeds.
> 
> Fixes: 155055771704 ("RDMA/erdma: Add verbs implementation")
> Closes: https://sashiko.dev/#/bug/linux-83e9972d-bce3-4d00-8044-acebffa7e8cc
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/infiniband/hw/erdma/erdma_verbs.c | 12 +++++-------
>  1 file changed, 5 insertions(+), 7 deletions(-)
> 

Hi Lee,

create_qp() is synchronous, so a normal caller cannot use the QP before
the call completes. The proposed race seems to require another thread
to use its QPN while creation is still in progress. Could you clarify
the expected path that does this, and how it races with the create
error path?

Thanks,
Cheng Xu

> diff --git a/drivers/infiniband/hw/erdma/erdma_verbs.c b/drivers/infiniband/hw/erdma/erdma_verbs.c
> index 8f2d28422a37..04e44d031c56 100644
> --- a/drivers/infiniband/hw/erdma/erdma_verbs.c
> +++ b/drivers/infiniband/hw/erdma/erdma_verbs.c
> @@ -1067,7 +1067,6 @@ int erdma_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attrs,
>  		udata, struct erdma_ucontext, ibucontext);
>  	struct erdma_ureq_create_qp ureq;
>  	struct erdma_uresp_create_qp uresp = {};
> -	void *old_entry;
>  	int ret = 0;
>  
>  	ret = erdma_qp_validate_cap(dev, attrs);
> @@ -1088,13 +1087,11 @@ int erdma_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attrs,
>  	init_completion(&qp->safe_free);
>  
>  	if (qp->ibqp.qp_type == IB_QPT_GSI) {
> -		old_entry = xa_store_irq(&dev->qp_xa, 1, qp, GFP_KERNEL);
> -		if (xa_is_err(old_entry))
> -			ret = xa_err(old_entry);
> -		else
> +		ret = xa_insert_irq(&dev->qp_xa, 1, NULL, GFP_KERNEL);
> +		if (!ret)
>  			qp->ibqp.qp_num = 1;
>  	} else {
> -		ret = xa_alloc_cyclic_irq(&dev->qp_xa, &qp->ibqp.qp_num, qp,
> +		ret = xa_alloc_cyclic_irq(&dev->qp_xa, &qp->ibqp.qp_num, NULL,
>  					  XA_LIMIT(1, dev->attrs.max_qp - 1),
>  					  &dev->next_alloc_qpn, GFP_KERNEL);
>  	}
> @@ -1141,12 +1138,13 @@ int erdma_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attrs,
>  		qp->attrs.rocev2.state = ERDMA_QPS_ROCEV2_RESET;
>  
>  	INIT_DELAYED_WORK(&qp->reflush_dwork, erdma_flush_worker);
> +	spin_lock_init(&qp->lock);
>  
>  	ret = create_qp_cmd(uctx, qp);
>  	if (ret)
>  		goto err_out_cmd;
>  
> -	spin_lock_init(&qp->lock);
> +	xa_store_irq(&dev->qp_xa, QP_ID(qp), qp, GFP_KERNEL);
>  
>  	return 0;
>  
