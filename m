Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561283;
	b=Zlk5GCzQ+FsiB/Zn5yAW/dpNU1e+s6E17kJ+e9MbkgZKXi9sxMs19TPbUi3j/H2x5aPn
	 VRXO5C+13MzH4EQdo0Sw/H5QWD6jciU7WggB6x6sK0OM7xdwFr2tYreQGtSzYoltfLc8n
	 y42Yfy9wC6KgjvSPp0+FW6JX8GbuSybShzmZjO/HDyOJgQ8fcSiVoi9jPqKwNvJLAUDnr
	 k9jGGlgNNyP1ZtbwxPNXWbaP7wfvis9iYurgobAzRyG8L/OGn3rwLlwJhA4QWGwC+WD6r
	 Os4oWWAERva3OK70wKLLByvWlK2s//WVryGNdLDUxHNUOnRAPYW0uq37p4h/s/iNJIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561283;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Subject:Date:From:To:Cc:References:In-Reply-To;
	bh=Pc6vzJUX6sdrryx7GW9Y9AHw/ryxuDXTDzQhfZfo8d4=;
	b=3gDpm8oZCGBJlZn2PP8ioDFu6+PZJDpg4/swPLwZ2PQJe11LcoOifYYC49lKvH1tvKVP
	 RiWCNhNju5au++qn8zlmZRVozX9SeEqXRUCtZgMZYYHg3c31P/AYbl82Kl3SLAMsBmjt2
	 QX8a5NxTNmZi4Ui3i0FvzBoRLnfuZznbkf8VFbkfCUjFVnZGhPTu5TyJVMBI8vCfjjFa0
	 P+oj3yFPegmVA/+C4Izs7tfAHHCqEsgHDU9YyjY1HZUp72WpUQQldbjD2g8YlFM5/x7de
	 eMQbQGKdHVT4aTywY656QZ6cI4kbD559IlAwXOgcEJ656yA4KyAPEMV59VvyPvxL2xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=atibJI4A;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44850606A336;
	Fri, 18 Dec 2026 02:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44850606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=atibJI4A
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797561280; h=Message-ID:Subject:Date:From:To;
	bh=Pc6vzJUX6sdrryx7GW9Y9AHw/ryxuDXTDzQhfZfo8d4=;
	b=atibJI4Ai3IDyVXriaD/ylhWaSGeWf7STLHPgxE68gNhORqO6w58wPwCibTQQEHIZSYx0yW5uFfU9fnS+S/olwuzQZuDuY5I9zebuwU7pFVi/vEkjVIKdR1JWws1utEj49HI+Vuc6J3FfIlkBF92tSfJB7nMfd27kRXRnNsoWYU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=xuanzhuo@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XHd0ft5_1797561279;
Received: from localhost(mailfrom:xuanzhuo@linux.alibaba.com fp:SMTPD_---0XHd0ft5_1797561279 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:34:39 +0800
Message-ID: <1797561269.6608288-1-xuanzhuo@linux.alibaba.com>
Subject: Re: [PATCH v3] eea: do not credit TX completions without a matching descriptor
Date: Fri, 18 Dec 2026 10:34:29 +0800
From: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
To: guohongyu <guohongyu@cmss.chinamobile.com>
Cc: guwen@linux.alibaba.com,
 lulie@linux.alibaba.com,
 13057616121@163.com,
 Hongyu Guo <guohongyu@cmss.chinamobile.com>,
 stable@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261216022918.36188-1-guohongyu@cmss.chinamobile.com>
In-Reply-To: <20261216022918.36188-1-guohongyu@cmss.chinamobile.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

On Wed, 16 Dec 2026 10:29:18 +0800, guohongyu <guohongyu@cmss.chinamobile.com> wrote:
> From: Hongyu Guo <guohongyu@cmss.chinamobile.com>
>
> eea_clean_tx() credits num_free for every completion it takes off the
> CQ, even when it maps to no in-flight descriptor: an id outside the
> ring, or a meta whose data is NULL. num_free is the only transmit
> throttle, so a device that emits such completions inflates the credit
> count past the free descriptors: the queue never stops, the free-meta
> list runs dry, and __eea_tx_desc_fill() dereferences the NULL returned
> by eea_tx_meta_get().
>
> Advance the CQ without crediting the ring for such completions.
>
> Fixes: aef5055e9764 ("eea: implement packet transmit logic")
> Cc: stable@vger.kernel.org
> Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
> Cc: Wen Gu <guwen@linux.alibaba.com>
> Cc: Philo Lu <lulie@linux.alibaba.com>
> Signed-off-by: Hongyu Guo <guohongyu@cmss.chinamobile.com>


Acked-by: Xuan Zhuo <xuanzhuo@linux.alibaba.com>


> ---
> Changes since v2 (https://lore.kernel.org/netdev/20261207030832.363137-1-guohongyu@cmss.chinamobile.com/):
>
> - Drop the eea_tx_meta_get() allocation checks and their error
>   paths in the transmit path, as requested by Simon Horman. The
>   skip keeps num_free from growing past the free descriptors,
>   and the CQ-advance logic and the skip in eea_clean_tx() are
>   unchanged.
>
>  drivers/net/ethernet/alibaba/eea/eea_ring.c | 12 ++++++++++--
>  drivers/net/ethernet/alibaba/eea/eea_ring.h |  1 +
>  drivers/net/ethernet/alibaba/eea/eea_tx.c   | 12 ++++++++----
>  3 files changed, 19 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/net/ethernet/alibaba/eea/eea_ring.c b/drivers/net/ethernet/alibaba/eea/eea_ring.c
> index fac7d4647ecb..d5b104df9928 100644
> --- a/drivers/net/ethernet/alibaba/eea/eea_ring.c
> +++ b/drivers/net/ethernet/alibaba/eea/eea_ring.c
> @@ -107,8 +107,10 @@ void eea_ering_sq_cancel(struct eea_ring *ering)
>  	ering->sq.shadow_num = 0;
>  }
>
> -/* cq api */
> -void eea_ering_cq_ack_desc(struct eea_ring *ering, u32 num)
> +/* Advance the CQ for num completions without returning those
> + * descriptor credits.
> + */
> +void eea_ering_cq_skip_desc(struct eea_ring *ering, u32 num)
>  {
>  	struct eea_ring_cq *cq = &ering->cq;
>
> @@ -119,6 +121,12 @@ void eea_ering_cq_ack_desc(struct eea_ring *ering, u32 num)
>  		cq->head -= ering->num;
>  		cq->phase ^= EEA_RING_DESC_F_CQ_PHASE;
>  	}
> +}
> +
> +/* cq api */
> +void eea_ering_cq_ack_desc(struct eea_ring *ering, u32 num)
> +{
> +	eea_ering_cq_skip_desc(ering, num);
>
>  	ering->num_free += num;
>  }
> diff --git a/drivers/net/ethernet/alibaba/eea/eea_ring.h b/drivers/net/ethernet/alibaba/eea/eea_ring.h
> index a7ce465943a5..6e43d0179f6d 100644
> --- a/drivers/net/ethernet/alibaba/eea/eea_ring.h
> +++ b/drivers/net/ethernet/alibaba/eea/eea_ring.h
> @@ -93,6 +93,7 @@ void eea_ering_sq_commit_desc(struct eea_ring *ering);
>  void eea_ering_sq_cancel(struct eea_ring *ering);
>
>  void eea_ering_cq_ack_desc(struct eea_ring *ering, u32 num);
> +void eea_ering_cq_skip_desc(struct eea_ring *ering, u32 num);
>
>  void eea_ering_irq_active(struct eea_ring *ering, struct eea_ring *tx_ering);
>  void *eea_ering_cq_get_desc(const struct eea_ring *ering);
> diff --git a/drivers/net/ethernet/alibaba/eea/eea_tx.c b/drivers/net/ethernet/alibaba/eea/eea_tx.c
> index c9292bca1a8b..0a42760be13b 100644
> --- a/drivers/net/ethernet/alibaba/eea/eea_tx.c
> +++ b/drivers/net/ethernet/alibaba/eea/eea_tx.c
> @@ -117,7 +117,7 @@ static int eea_clean_tx(struct eea_net_tx *tx, int budget)
>  			if (net_ratelimit())
>  				netdev_err(tx->enet->netdev, "tx invalid id %d\n",
>  					   id);
> -			eea_ering_cq_ack_desc(tx->ering, 1);
> +			eea_ering_cq_skip_desc(tx->ering, 1);
>  			continue;
>  		}
>
> @@ -127,15 +127,19 @@ static int eea_clean_tx(struct eea_net_tx *tx, int budget)
>  			eea_tx_meta_put_and_unmap(tx, meta);
>  			eea_meta_free_xmit(tx, meta, budget, desc, &stats);
>  			desc_n = meta->num;
> +			eea_ering_cq_ack_desc(tx->ering, desc_n);
>  		} else {
>  			if (net_ratelimit())
>  				netdev_err(tx->enet->netdev,
>  					   "tx meta->data is null. id %d num: %d\n",
>  					   meta->id, meta->num);
> -			desc_n = 1;
> +			/* Completion without a matching in-flight descriptor.
> +			 * Drop it: do not return descriptor credits to the
> +			 * ring, otherwise num_free grows past the number of
> +			 * free descriptors and the queue never stops.
> +			 */
> +			eea_ering_cq_skip_desc(tx->ering, 1);
>  		}
> -
> -		eea_ering_cq_ack_desc(tx->ering, desc_n);
>  	}
>
>  	if (stats.packets) {
> --
> 2.43.0
>
>
>
