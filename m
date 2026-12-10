Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894561;
	b=sZu6Ywj3wJ7TsaTexilMGXrSmYgihmDgYySzK09ysi7GG2WjFK8l5izTVKfF6q9qWRyF
	 +iTWoDvqR1OW+aI6kB9Ydn2yw1TA3sbh+LB/NSj9M36TzgfAfxyIzVw7doTFmJVQnKNQL
	 0HDc/+YngkTceZnsautInb8HW8c677FWVOtYPn8cSOBnSh2SdYpSSH6f+SZZ/NbGdp0+o
	 3MP/taNxrDRHfbvb0bAzqjuyc/fzOgk/QfSUmrwhRi6Lfz7LnrgJx42gs1yKEHBc4XS8R
	 0Z5VH+GbQXk/I6lVMfrqK0qeEywcfeJgMQ6L3dDXqwbbxO7UbMks6nbtE+iyvhMKZnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894561;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=6nCTDV0tLKXZFVp0spXegd01sbLVkNEA9R8mPjmkb5s=;
	b=MGsGIiMK7DV8NBtFB0wz1u7tNHO9ml76LuwmGl7ABTgzrw+IVkPA0NW6pG5l1VquOGvD
	 hR89NmEr7uE6GzLCtF9pl+gs51HWongQJIOX4UMas+aQ0ITvIDhQ2wYpg9PBU5a04nX1L
	 eksNqRhs41hAJcKx6EawabY7X8z2ymp27nT/UYqPl5z0LddlzUtQ5+1VSu57qLZByKPxr
	 C48Aa5NVMgV1akzvQTPIAqfUUrGi7WqtdS6NGmWw8g2ToRj7pU+8g4ASVZUnnU+Im8EzN
	 GAhUxD2fW78bzk57DhVc9xxnoxORabvSdya4n1zs+CHkrhLwUdClGZPbwFe85Xuvahg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=TFVyhJOx;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69A3606A334
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69A3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=TFVyhJOx
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=6nCTDV0tLKXZFVp0spXegd01sbLVkNEA9R8mPjmkb5s=;
	b=TFVyhJOx7BqDvpShXIsMm0MdsG/Lj6WUBUNPZjckbkLfjPGgI1i5UkZ1B6nmA7dinj8hX+d0G
	9kOwBXDEwKfT9arJIitUiDTv+XQzsTygKHqW1Tfso3gHJQytHUisdoQjfqKQGOIjXeEPjAZlsPL
	z8DFN4CnroNqTERSoKUCfm8=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jlRzm2D7pz12LG5;
	Thu, 10 Dec 2026 17:21:56 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B349740577;
	Thu, 10 Dec 2026 17:22:35 +0800 (CST)
Received: from [10.173.98.82] (10.173.98.82) by whupemk100004.china.huawei.com
 (7.152.185.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:22:34 +0800
Message-ID: <f5ca9b40-9f16-48ea-acc4-291ee051dc02@huawei.com>
Date: Thu, 10 Dec 2026 17:22:33 +0800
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
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
To: Muchun Song <songmuchun@bytedance.com>
CC: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Joao Martins
	<joao.m.martins@oracle.com>, <linux-mm@kvack.org>, <stable@vger.kernel.org>,
	Oscar Salvador <osalvador@suse.de>, Andrew Morton
	<akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>
References: <20261205121205.83068-1-songmuchun@bytedance.com>
Content-Language: en-US
From: Miaohe Lin <linmiaohe@huawei.com>
In-Reply-To: <20261205121205.83068-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemk100004.china.huawei.com (7.152.185.74)

On 12/5/2026 8:12 PM, Muchun Song wrote:
> try_memory_failure_hugetlb() does not hold a folio reference when
> get_huge_page_for_hwpoison() returns MF_HUGETLB_FREED, but it still
> locks the folio and may clear its HugeTLB HWPoison state after dropping
> hugetlb_lock.
> 
> A concurrent pool shrink can dissolve and free the folio during this
> window. Locking it can race with the page allocator's free checks and
> cause a bad-page report and a leak, or modify a page that has already
> been freed or reused.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 __update_and_free_hugetlb_folio()
>                                   folio_clear_hugetlb_hwpoison()
>   folio_lock(folio)
>                                   free_frozen_pages()
>                                     __free_pages_prepare()
>                                       free_page_is_bad()
>                                         /* PG_locked is set. */
>                                         bad_page()
> 
> Cleanup can also interpret reused tail-page metadata as raw_hwp_page
> entries. Resolving page_folio() again does not ensure that it identifies
> the folio originally marked HWPoison.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 __update_and_free_hugetlb_folio()
>                                   hugetlb_vmemmap_restore_folio()
>                                   __folio_clear_hugetlb()
>                                   folio_clear_hugetlb_hwpoison()
>                                   free_frozen_pages()
>                                 /* Tail private is reused. */
>   folio_lock(folio)
>   if (hwpoison_filter(p))
>     folio_clear_hugetlb_hwpoison()
>       folio_free_raw_hwp(..., true)
>         __folio_free_raw_hwp()
>           /* Reads and clears reused private. */
>           llist_del_all(raw_hwp_list_head(folio))
> 
> Batched vmemmap restoration exposes another race in the same window:
> HPG_vmemmap_optimized is cleared before the final TLB flush. Cleanup can
> then write HWPoison to a raw tail page through a stale shared mapping,
> corrupting metadata shared by other HugeTLB folios.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     hugetlb_update_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 hugetlb_vmemmap_restore_folios()
>                                   __hugetlb_vmemmap_restore_folio()
>                                     /* Restore without a TLB flush. */
>                                     folio_clear_hugetlb_vmemmap_optimized()
>   folio_lock(folio)
>   if (hwpoison_filter(p))
>     folio_clear_hugetlb_hwpoison()
>       folio_test_hugetlb_vmemmap_optimized() -> false
>       folio_free_raw_hwp(..., true)
>         __folio_free_raw_hwp()
>           /* May use a stale shared TLB mapping. */
>           SetPageHWPoison(raw tail)
>                                   flush_tlb_all()
> 
> Perform free-folio filtering and HWPoison cleanup in the same
> hugetlb_lock critical section that identifies and marks the folio.
> This prevents concurrent dissolution and vmemmap restoration during
> cleanup.
> 
> Only lock in-use folios, whose lifetime is pinned by a reference.
> 
> Fixes: 8c6c2ecb4466 ("HWPOSION, hugetlb: recover from free hugepage error when !MF_COUNT_INCREASED")
> Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
> Fixes: c24f188b2289 ("hugetlb: batch TLB flushes when restoring vmemmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

Thanks for identifying and fixing these races.

Acked-by: Miaohe Lin <linmiaohe@huawei.com>

Thanks.
.

