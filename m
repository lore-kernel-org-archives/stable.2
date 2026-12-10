Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884926;
	b=daVH74IoJ/flVQWmhpZiYC+GsUavmkW92dzalIzyZWe2JDugmZIeT+B989gszys85zff
	 D2V41rz9V9CuXDb5/7WCwXKmqKZagshIISM5wBt5Z65hXUTSNjUriRPULqTxvpclwMS1B
	 05+Q3IxSVtzZo+eDb1sJ4wSo5lpgfRx4b2M/0aNkX65LXhW2w9mxJX36/0s9kiCBWOHrv
	 9ffcoBfNNk1Bxyo5gWayH4ILPtBcIZENLA/3MTPS7w9TSYID4s4TE0FiNVLcAjQIO4m10
	 E1bhUR+lUP0PEq9O6aZikNpqiSLXJ62XmXcePDxT764jhImFQMcpAqQtLlil/9yVQJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884926;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Subject:Date:From:To:Cc:References:In-Reply-To;
	bh=Z1kanaHLW4GJNl8fgoRqbVK9HRWAvTfnqiV8wKADKkM=;
	b=2uc7O2I724o8CrjiVj7eMDw0q5ITpABZbWx3AAbDxeH+qsf8uPP/sVpiminOXzeFcNl0
	 tjs6Lk03v3JSkhAvnvemRzAndNNa3K3+Xs9SHlR70olkxkxZGK6PnAdG3MWnr4VjHh+KU
	 X3xORx2izJdEtOlLutZRImRYZ5g71PR88MvQ4NNP6eZaDlb1tFkC1+lrF+6W4pLFZ4C6d
	 SEUTWksMe1NKt300QyBmeV/1G4wGOuMTiNXjVLR8aFr3lhVzv6ydkXPujUDmpkXUSK/sY
	 +DU9Hb+LcvmQgDnM3Lbz1Lf+g+H2ltC/1Df/tEdRmhOLZa9AmV6hOSroeG/pyzT0oXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="k/FSINU6";
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA09606A31A;
	Thu, 10 Dec 2026 06:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k/FSINU6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796884922; h=Message-ID:Subject:Date:From:To;
	bh=Z1kanaHLW4GJNl8fgoRqbVK9HRWAvTfnqiV8wKADKkM=;
	b=k/FSINU6uXGX7jA0/6VJ4R77WRiBfV0OAu/JzW7FkGMPZf653s6MX5IXSIqgQNl5/wTTNgvhQb1ahvSehsm5siBHSfwUJneaufiMaixyYSd5jNITTdMH6AbeWWGL29wS+OKzLWaPX/KgEqNCpIoMgln/ApCytpYKZvwWwSpG2/k=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R801e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=xuanzhuo@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XGviUQs_1796884921;
Received: from localhost(mailfrom:xuanzhuo@linux.alibaba.com fp:SMTPD_---0XGviUQs_1796884921 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:42:01 +0800
Message-ID: <1796884904.186545-2-xuanzhuo@linux.alibaba.com>
Subject: Re: [PATCH v2] eea: do not credit TX completions without a matching descriptor
Date: Thu, 10 Dec 2026 14:41:44 +0800
From: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
To: guohongyu <guohongyu@cmss.chinamobile.com>
Cc: guwen@linux.alibaba.com,
 lulie@linux.alibaba.com,
 13057616121@163.com,
 Hongyu Guo <guohongyu@cmss.chinamobile.com>,
 stable@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261207030832.363137-1-guohongyu@cmss.chinamobile.com>
In-Reply-To: <20261207030832.363137-1-guohongyu@cmss.chinamobile.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

On Mon,  7 Dec 2026 11:08:32 +0800, guohongyu <guohongyu@cmss.chinamobile.com> wrote:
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
> Advance the CQ without crediting the ring for such completions, and
> fail eea_tx_desc_fill() when no free meta is available, unmapping a
> fragment whose descriptor was never taken.
>
> Fixes: aef5055e9764 ("eea: implement packet transmit logic")
> Cc: stable@vger.kernel.org
> Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
> Cc: Wen Gu <guwen@linux.alibaba.com>
> Cc: Philo Lu <lulie@linux.alibaba.com>
> Signed-off-by: Hongyu Guo <guohongyu@cmss.chinamobile.com>

Thanks for your attention. This issue is on the hardware error path, and the
scenario you described could indeed occur. However, after skipping it, do we
still need to check for the case where meta allocation fails?

Thanks.


> ---
> Changes since v1 (https://lore.kernel.org/netdev/20261204062855.344139-1-guohongyu@cmss.chinamobile.com/):
>
> - eea_tx_desc_fill() now unmaps a fragment when it fails to take a
>   descriptor for it. In v1 that mapping was leaked.
> - The commit message no longer claims protection against replayed
>   completions whose id was reused by a newer packet. The CQE carries
>   no generation number, so eea_clean_tx() cannot distinguish such a
>   replay from the new packet's own completion.
> - eea_ering_cq_ack_desc() now calls eea_ering_cq_skip_desc() instead
>   of duplicating the CQ advance.
>
>  drivers/net/ethernet/alibaba/eea/eea_ring.c | 12 ++++-
>  drivers/net/ethernet/alibaba/eea/eea_ring.h |  1 +
>  drivers/net/ethernet/alibaba/eea/eea_tx.c   | 59 ++++++++++++++++++---
>  3 files changed, 63 insertions(+), 9 deletions(-)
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
> index c9292bca1a8b..e00c53457649 100644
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
> @@ -214,6 +218,8 @@ static struct eea_tx_meta *__eea_tx_desc_fill(struct eea_net_tx *tx,
>  	struct eea_tx_desc *desc;
>
>  	meta = eea_tx_meta_get(tx);
> +	if (!meta)
> +		return NULL;
>
>  	desc = eea_ering_sq_alloc_desc(tx->ering, meta->id, last, flags);
>  	desc->addr = cpu_to_le64(addr);
> @@ -261,6 +267,16 @@ static struct eea_tx_meta *eea_tx_desc_fill(struct eea_net_tx *tx,
>
>  	meta = __eea_tx_desc_fill(tx, head_meta, addr, len, length,
>  				  last, data, flags, true);
> +	if (!meta) {
> +		/* The head buffer is unmapped by the caller's error path.
> +		 * A fragment was mapped by eea_tx_add_skb_frag() and no
> +		 * meta is linked for it, so unmap it before failing.
> +		 */
> +		if (head_meta)
> +			dma_unmap_page(tx->dma_dev, addr, length,
> +				       DMA_TO_DEVICE);
> +		return NULL;
> +	}
>
>  	if (length > USHRT_MAX) {
>  		if (!head_meta)
> @@ -269,8 +285,24 @@ static struct eea_tx_meta *eea_tx_desc_fill(struct eea_net_tx *tx,
>  		addr += USHRT_MAX;
>  		len = length - USHRT_MAX;
>
> -		__eea_tx_desc_fill(tx, head_meta, addr, len, 0, is_last,
> -				   NULL, 0, false);
> +		if (!__eea_tx_desc_fill(tx, head_meta, addr, len, 0, is_last,
> +					NULL, 0, false)) {
> +			/* Drop the descriptor taken for the first half of
> +			 * the buffer. For a chained fragment unmap its
> +			 * mapping here; for a head buffer the caller
> +			 * unmaps addr on its error path.
> +			 */
> +			if (head_meta != meta) {
> +				head_meta->next = meta->next;
> +				--head_meta->num;
> +				dma_unmap_page(tx->dma_dev, meta->dma_addr,
> +					       meta->dma_len, DMA_TO_DEVICE);
> +			}
> +			meta->data = NULL;
> +			meta->next = tx->free;
> +			tx->free = meta;
> +			return NULL;
> +		}
>  	}
>
>  	return meta;
> @@ -287,7 +319,8 @@ static int eea_tx_add_skb_frag(struct eea_net_tx *tx,
>  	if (unlikely(dma_mapping_error(tx->dma_dev, addr)))
>  		return -ENOMEM;
>
> -	eea_tx_desc_fill(tx, head_meta, addr, len, is_last, NULL, 0);
> +	if (!eea_tx_desc_fill(tx, head_meta, addr, len, is_last, NULL, 0))
> +		return -ENOMEM;
>
>  	return 0;
>  }
> @@ -332,6 +365,10 @@ static int eea_tx_post_skb(struct eea_net_tx *tx, struct sk_buff *skb)
>  	flags = skb->ip_summed == CHECKSUM_PARTIAL ? EEA_DESC_F_DO_CSUM : 0;
>
>  	meta = eea_tx_desc_fill(tx, NULL, addr, len, last, skb, flags);
> +	if (!meta) {
> +		err = -ENOMEM;
> +		goto err_unmap;
> +	}
>  	meta->unmap_single = !!hlen;
>
>  	err = eea_fill_desc_from_skb(skb, meta->desc);
> @@ -360,6 +397,14 @@ static int eea_tx_post_skb(struct eea_net_tx *tx, struct sk_buff *skb)
>  	eea_tx_meta_put_and_unmap(tx, meta);
>  	meta->data = NULL;
>  	return err;
> +
> +err_unmap:
> +	eea_ering_sq_cancel(tx->ering);
> +	if (hlen)
> +		dma_unmap_single(tx->dma_dev, addr, len, DMA_TO_DEVICE);
> +	else
> +		dma_unmap_page(tx->dma_dev, addr, len, DMA_TO_DEVICE);
> +	return err;
>  }
>
>  static void eea_tx_kick(struct eea_net_tx *tx)
> --
> 2.43.0
>
>
>
