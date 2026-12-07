Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614200;
	b=zoboJRyuRFu+eJN3faFnDwiP0k8DeKdjP6Pm/VKZljeqJlqTdNlEbdvygPgxqXLgPGY/
	 h+X7OWi+ur+79GBSPlhTFzttwH8H429zehQW/5vTayf+sfYivfLn0WW2Zl+UoYpiV4+MP
	 28slM6mOwcW1irVmubjrjzGWi7jPYr2PmfHC25cMyE3ecz0em6n1gOMegNZsdJcGWrxZw
	 9cRxxm1J+lYTVj+nkmAdhgnJkOGZGS0hTWcIX5DkHsR5/6txxT9s1B1hXdNQiQEwESpgz
	 YRzPk9bj1dqCsukEM6TGH7MsU+5p5u0d/Y00EV8XdszPfe8L0qXyhmSMaC6Vw4H6l4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614200;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8C3e3v60Wr8BgLi7AkRHtLIUwvPAEmtZtW9wlzaFyMI=;
	b=Q4EqE33UOMSR5fQFN6kAUp+cUWmCeByeK6JK3q576AGNu6V+ff6afwe1y3hrxV/lZvkX
	 4Mu5SvigDQg3EOcW+cyovrfeKu8NODLgSb89S/oDZ7SQOoPBk0PT9JKBX5bAGW9fRmQoG
	 kzJB0OMHvEibJR+o6oX8IB+MXtr85u7Mn2w4eJ+qAuTagSyL6Pm1AakZ2PzozkLe7+MvO
	 D2q6XKROE4gP74MmwYGmxgZzByFqED+3q5esBvdp5nPLMYvibuLXP4APfuQ2oZpXn8wbR
	 hIHNcFGLfY6LDiqLNF9GbIgXdNuHRt6vJNUYKMP6ETP5XQ/GSZzQS09A8NFRkSMjjOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Z5rZgVYc;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456B1606A31F;
	Mon,  7 Dec 2026 03:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Z5rZgVYc
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796614190; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=8C3e3v60Wr8BgLi7AkRHtLIUwvPAEmtZtW9wlzaFyMI=;
	b=Z5rZgVYcaBPo0kEgK38pLD9Vun7XqaLPlOBkFUOwP9qENS0SSozfp80zj1e6v3FSP9/1lCKNKpiWpSRNi/sZT0viQBPKva14DgV55VsQV/0eRW4CMvRtGHL1KsF7rZ1onEfuswqroAGNVFyzDlK5GGEvZxaqQomPwGjJBYM4E2k=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R971e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=42;SR=0;TI=SMTPD_---0XGN2wXS_1796614185;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XGN2wXS_1796614185 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 11:29:47 +0800
Date: Mon, 7 Dec 2026 11:29:44 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Cenk =?iso-8859-1?Q?Yilmaz?= <cenk@deepfinresearch.com>,
	Zhang Peng <zippermonkey@icloud.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>,
	Sasha Levin <sasha.levin@oracle.com>,
	Ingo Molnar <mingo@kernel.org>, Peter Xu <peterx@redhat.com>,
	Hugh Dickins <hughd@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm/rmap: don't defer TLB flushes when unmapping
 lazyfree folios
Message-ID: <axYoKCwjbuCTFRfP@U-V2QX163P-2032.local>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>

On Tue, Dec 01, 2026 at 05:25:05PM +0100, David Hildenbrand (Arm) wrote:
> When reclaim discards a lazyfree folio, it clears the PTE but delays the
> TLB flush. Until flushed, mapping a new folio into the now-none PTE
> can leave some CPUs still reading from the old folio while others
> already write to the new folio.
> 
> This is hard to trigger in practice and would mostly look like a weird
> use-after-free bug in an allocator that uses MADV_FREE, but it can be
> reproduced reliably with three threads pinned to different CPUs:
> 
> (1) Thread A populates the pages, MADV_FREE's them and then
>     MADV_PAGEOUT's them.
> (2) Thread B reads all pages to keep TLB entries cached and verifies the
>     content of pages published by thread C.
> (3) Thread C waits until mincore() indicates that a page is no longer
>     present, writes a new value to it, and publishes it to thread B.
> 
> Thread B can then read the old value after the new folio was mapped and
> the content updated.
> 
> One way to handle it would be adding conditional flushes to
> do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY and
> UFFDIO_MOVE ... essentially anywhere we install new anonymous folios,
> which would mean that these places flush quite frequently on concurrent
> reclaim.
> 
> To perform targeted flushes, we'd have to keep some PTE markers behind,
> which is also rather nasty and not an easy fix.
> 
> So let's not defer the TLB flush for lazyfree folios, which includes
> folios in VM_DROPPABLE mappings.
> 
> To avoid flushing if the folio was redirtied or has additional
> references, perform all non-deferred TLB flushes only once we know that
> we won't restore the PTEs, right before removing the rmap.
> 
> The downside is that we no longer batch TLB flushes when discarding
> lazyfree folios, which harms performance, but is the right thing to do
> for now.
> 
> Fixes: 854e9ed09ded ("mm: support madvise(MADV_FREE)")
> Cc: stable@vger.kernel.org
> Acked-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/rmap.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/rmap.c b/mm/rmap.c
> index 038435994b99a..7459722d22d9f 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2218,6 +2218,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>  	struct mmu_notifier_range range;
>  	enum ttu_flags flags = (enum ttu_flags)(long)arg;
>  	unsigned long nr_pages = 1, end_addr;
> +	bool flush;
>  	unsigned long pfn;
>  	int ptes = 0;
>  
> @@ -2243,6 +2244,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>  
>  	while (page_vma_mapped_walk(&pvmw)) {
>  		nr_pages = 1;
> +		flush = false;
>  
>  		/*
>  		 * If the folio is in an mlock()d vma, we must not swap it out.
> @@ -2329,11 +2331,17 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>  			 * architecture must guarantee that a clear->dirty
>  			 * transition on a cached TLB entry is written through
>  			 * and traps if the PTE is unmapped.
> +			 *
> +			 * If we don't defer the flush, we flush only once we
> +			 * know that we won't restore the PTEs below. We never
> +			 * defer the flush for lazyfree folios: if we discard
> +			 * them, the PTE will be none, and a page fault could
> +			 * map a new folio while stale TLB entries still exist.
>  			 */
> -			if (should_defer_flush(mm, flags))
> +			if (!folio_test_lazyfree(folio) && should_defer_flush(mm, flags))
>  				set_tlb_ubc_flush_pending(mm, pteval, address, end_addr);
>  			else
> -				flush_tlb_range(vma, address, end_addr);
> +				flush = true;
>  			if (pte_dirty(pteval))
>  				folio_mark_dirty(folio);
Dumb question:
For the arch which doesn't support ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH, coud
we delay tlb flush after the pte_dirty() check?

My understanding is that the ditry state of folio could be lost if other CPU
ditry the clean folio through stale TLB entry after the pte_ditry() check but
before the TLB flush.

Regards
Yin, Fengwei
