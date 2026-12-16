Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388493;
	b=zJPH80SYJxl4XCriSMzAfjACzU1p/uvQ4IabLTjLnPb7YHaFirqlRul4uLj5LBXhfVHA
	 oRr8NwQifca3zCX4HeXeQvGPVMxuIVD/gETwA2PDTYEr++v1j6suGsZGoBNGb/DrEAzs1
	 fnr+oFpypCvNjUw4gBIcFkBukxTn4Vtk82fIUogf5B9e+JexhTqosc6shBZrGp1sIJP/S
	 eE0tvU8Xkd2/wGm7Y0VAoaGFtPne5qK8zMzCXO07mTu62/qHgpd9/h567eHjm2O/q6XI8
	 bYOV0oWVHopzSJR2IVGzhFPIV+hCR/DZWptckNi6rHTwaBGAfCMY9rzf0foWxVNHxzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388493;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=F8TnhvByE56brWPcRvpW2Pdx1kfwUqf7ZR66Ao7pa8E=;
	b=HwYMm5bdxZgsqJmoSzxda/KW/fMbysEO/SButGJsGfGCIVABdvI9ReZYyrGJxVSgwmBt
	 Iek9fHJ2SH1pUQCVFODPRqpCcfL8lAqFHtTeCogijMF6uCQ+gkJS007EsKDDBXjPMxr/0
	 pCmSatZIGEsiCCkMHRaJQMsfAS6b2FkRx78AYbfJdEYV7M089Ct7fUvP2R4vbVptyaO3B
	 ZGY3Qo5VgZfy8jt0GexQjUrqUolTZ7y4BuHM5bgOcrq0dpM8BRfCuOz9g8tqe7bh1bCiX
	 NOve4A9HqFsEkiNSiUGOtJL45g3NJNTXeNLZXfGJuepqnK9BSSGp1OzU6ai0sLxqMTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=upIkNUxn;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7F2606A337
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C7F2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=upIkNUxn
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797388489; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=F8TnhvByE56brWPcRvpW2Pdx1kfwUqf7ZR66Ao7pa8E=;
	b=upIkNUxnsxtV3ZjnfhcWMH3ioB0cTEOIyyK4emZXIJwxiogp6skrq+FZ0fw7NdMQtkVAbQUsV6yPUW7Mc/y0hrXbbfELhkyufob8V2MwP6pkUqp+DMko3UTK9a6tjXcVK2Hsybhw4JNDn6KuQWtCKhHS+tTsK+ewMz44BfAs6K8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHW16le_1797388486;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XHW16le_1797388486 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 10:34:47 +0800
Message-ID: <32098079-8c15-4a07-973a-f5fc52d50409@linux.alibaba.com>
Date: Wed, 16 Dec 2026 10:34:46 +0800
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
Subject: Re: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Hugh Dickins
 <hughd@google.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Hang Zhengyang <hang.zhengyang1010@gmail.com>,
 stable@vger.kernel.org, Rik van Riel <riel@surriel.com>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/26 12:46 AM, Lorenzo Stoakes (ARM) wrote:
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
> While here, de-duplicate shmem swap sub-entry lookup with
> shmem_swapin_folio() in shmem_swap_sub_entry().
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> Cc: stable@vger.kernel.org
> Reviewed-by: Rik van Riel <riel@surriel.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

> v2:
> * Factored out a helper for offsetting into a large swap entry and used it in
>    shmem_swapin_folio(), as per Baolin.
> * Collected Rik's Reviewed-by, thanks.
> 
> v1:
> https://lore.kernel.org/r/20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org
> ---
>   include/linux/shmem_fs.h |  1 +
>   mm/mincore.c             |  5 +++-
>   mm/shmem.c               | 66 ++++++++++++++++++++++++++++++++++++++++++++----
>   3 files changed, 66 insertions(+), 6 deletions(-)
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
> index a5713109c843..783e4ac07471 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -1238,6 +1238,66 @@ static bool shmem_free_swap(struct address_space *mapping,
>   	return nr_pages;
>   }
>   
> +/*
> + * A large swap entry is that of the first page in its range, so if index points
> + * to the middle of it, offset it to get the sub entry.
> + */
> +static softleaf_t shmem_swap_sub_entry(softleaf_t swap, pgoff_t index,
> +		int order)
> +{
> +	pgoff_t offset;
> +
> +	if (!order)
> +		return swap;
> +
> +	offset = index - round_down(index, 1 << order);
> +	return swp_entry(swp_type(swap), swp_offset(swap) + offset);
> +}

Thanks. I like this. :)
