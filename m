Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700947;
	b=qVnliF1qPcfHsBVaB2x9OCYas4ZIv4AP7vMkNUyB9OobVLbL7MewqwFDQCA1ZphtoOAQ
	 MoTYG60YmZ3mIRoeDa4nRbGFLYHE6flgDLm1G0lkLfGjjeMFS+bLAgWjd0Ryw3y+j5HzN
	 MTI0ew+fE1zRCOfLjMDsX1rQ6w0Q2INqwshVK/8k3U2j4mEONIxllJwtPYlWxqAPH5SUz
	 lJxU0RYvnJ8cSu0WJs2m91cZzV5EGIm0FBeVvxrrbGT6UYMgZo/X5qqfFyaLWIOcNXmwy
	 5S1WTshuWAvz6G8khV6dUZy5zm/kpNO/IZWMCtmOSMflL3RQvh0AVEBY19UatsWItug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700947;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Pe021QohI+hrenM7n5s9KGP1iWdgCoVEDrjPIKVseAE=;
	b=dqV7eduWmtDvxNlJ4VEeNL5jeHGAJwsUuz5vj/baM8s7GwaZrHG9ga/PMU0szQPvZBsJ
	 Ic9N71/cWfEL/jp+RgNv/+jUlXGiPtxKq40bwUb/V1ZAW6ojP0Io4+ZwCMUn0hSeuX01b
	 qqe6uSJbXViH+1eRYGSF4jeIE9D1T+2RbMdac6Lu6hRIXuphcWQ7hwp8KvV1wDgtiwaOB
	 JJyy3cYiDn78IvImVrqo8OoA+60SN9YSCZBUQtmbp9XV0/pu/YIQ3e99uQNEWKTJZGTVS
	 CBdCaBq+OQMolCYRvwqvBGnyoUg5TNBAZJ8mVA+bbGJvIRyZ0Z2Zt9YqBBWgeNjy31g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xGNRII15;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1115606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 03:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1115606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xGNRII15
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796700938; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Pe021QohI+hrenM7n5s9KGP1iWdgCoVEDrjPIKVseAE=;
	b=xGNRII15g7RuqHUC96kJTkkxGiJWlm70NhPnIq/DGiqUoInNbCaBCsqRONgK8VaKaXMoNHRTLi5KR9D8pOdBjGfJuU7rM4T8uF6mEip02XIkjmZCxc3UVIcjCJ5k9z5lCX48iFQPzOmnK2iJuWxRxGPqsmfExB7iu8rUKch0Vhs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R631e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGejJso_1796700936;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGejJso_1796700936 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 11:35:37 +0800
Message-ID: <f28b1f73-c0ed-4f13-a4df-af705ac3535d@linux.alibaba.com>
Date: Tue, 8 Dec 2026 11:35:36 +0800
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
Subject: Re: [PATCH] mm/mincore: use correct swap entry for large swapped out
 shmem folios
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Hugh Dickins
 <hughd@google.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hang Zhengyang <hang.zhengyang1010@gmail.com>,
 stable@vger.kernel.org
References: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 4:16 AM, Lorenzo Stoakes (ARM) wrote:
> A swapped out large shmem folio is stored in the page cache as a single
> multi-index entry, which however contains the swap entry of its first page
> only.
> 
> mincore_page() as a result incorrectly looks up this entry for every page
> in the folio's range and checks the swap cache for the first entry only,
> thus misreporting residency.
> 
> This is an issue as the swap cache may contain only some of the folio's
> pages if it is partially swapped in.
> 
> For instance, madvise(..., MADV_WILLNEED) could read in only the first page
> of a folio, after which mincore() reports the entire range as resident.
> 
> Fix this by introducing shmem_swap_entry() and using it in mincore_page().
> 
> This function looks up the entry and its order under the i_pages lock and
> offsets the swap entry to that of the page at the specified index.
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---

Thanks for taking over this fix. I also think the shmem-related logic 
should be moved into the shmem.c file.

>   include/linux/shmem_fs.h |  1 +
>   mm/mincore.c             |  5 ++++-
>   mm/shmem.c               | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
>   3 files changed, 53 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
> index f89b4b151133..fecdc466a614 100644
> --- a/include/linux/shmem_fs.h
> +++ b/include/linux/shmem_fs.h
> @@ -171,6 +171,7 @@ static inline void shmem_uncharge(struct inode *inode, long pages)
>   #endif
>   extern unsigned long shmem_partial_swap_usage(struct address_space *mapping,
>   						pgoff_t start, pgoff_t end);
> +softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index);
>   
>   /* Flag allocation requirements to shmem_get_folio */
>   enum sgp_type {
> diff --git a/mm/mincore.c b/mm/mincore.c
> index 0fe50f8a7e62..1e4e8ab3bc57 100644
> --- a/mm/mincore.c
> +++ b/mm/mincore.c
> @@ -107,9 +107,12 @@ static unsigned char mincore_page(struct address_space *mapping, pgoff_t index)
>   		return 0;
>   
>   	if (xa_is_value(folio)) {
> +		softleaf_t entry;
> +
>   		if (!shmem_mapping(mapping))
>   			return 0;
> -		return mincore_swap(radix_to_swp_entry(folio), true);
> +		entry = shmem_swap_entry(mapping, index);
> +		return mincore_swap(entry, true);
>   	}
>   	present = folio_test_uptodate(folio);
>   	folio_put(folio);
> diff --git a/mm/shmem.c b/mm/shmem.c
> index a5713109c843..cf2ac194df49 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -1238,6 +1238,54 @@ static bool shmem_free_swap(struct address_space *mapping,
>   	return nr_pages;
>   }
>   
> +/* Get raw softleaf entry at specified index, and the order of the entry. */
> +static softleaf_t __shmem_softleaf_entry(struct address_space *mapping,
> +		pgoff_t index, int *order)
> +{
> +	softleaf_t softleaf = softleaf_mk_none();
> +	XA_STATE(xas, &mapping->i_pages, index);
> +	void *entry;
> +
> +	*order = 0;
> +
> +	xas_lock_irq(&xas);
> +	entry = xas_load(&xas);
> +	if (xa_is_value(entry)) {
> +		softleaf = radix_to_swp_entry(entry);
> +		*order = xas_get_order(&xas);
> +	}
> +	xas_unlock_irq(&xas);
> +
> +	return softleaf;
> +}

shmem already has a similar function: shmem_confirm_swap(). Could we 
reuse it?

> +/**
> + * shmem_swap_entry() - Look up the softleaf entry backing a page of a
> + * swapped out shmem mapping.
> + * @mapping: The shmem mapping.
> + * @index: The page offset within @mapping.
> + *
> + * Large swapped-out folios comprise single entries in the mapping spanning the
> + * folio's range, so account for this by offsetting into the entry as necessary.
> + *
> + * Return: The swap entry of the page at @index, a swapin-error marker if one is
> + * present there, or an empty entry if it is not swapped out.
> + */
> +softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index)
> +{
> +	int order;
> +	const softleaf_t entry = __shmem_softleaf_entry(mapping, index, &order);
> +	const unsigned long nr_pages = 1UL << order;
> +	pgoff_t offset;
> +
> +	if (!softleaf_is_swap(entry))
> +		return entry;
> +
> +	/* The entry is that of the first page in the range, so offset it. */
> +	offset = swp_offset(entry) + index - ALIGN_DOWN(index, nr_pages);
> +	return swp_entry(swp_type(entry), offset);

Logic is correct. But shmem_swapin_folio() has similar logic. Seems we 
can factor out a small helper.

/* index may point to the middle of a large entry, get the sub entry */
if (order) {
	offset = index - round_down(index, 1 << order);
	swap = swp_entry(swp_type(swap), swp_offset(swap) + offset);
}
