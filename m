Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694544;
	b=XPSZeLTDy/hdErLXjubNa6bdhcM05TTAaqxXZ5FOUICRHsQqc6mbXL18UHwhZoTVB5ve
	 dcHaamb6DCctsasZ3LuETnKPU/IxRsFOID4jVn4cF2TyG/qONeKSQfOiQ650uo/gcz63t
	 TnXTSaXQxxpDE2XHfg8yZ7TNftdpNiAnRIJYRhYbBgKHF1LC7ru1iDu/UJ1vOlsctWHY9
	 5FNxzh+RhvuyrWEoTfxQwOW8ZFcCUmUqaOo1PwknY3uY2UuOq/2Ap/xc3N14V70M0+0VS
	 WJwkhq5/yxCScOxR1hHkmK8IBLYrh0GypjO14bm6wD2QU/bIt92orqi3/WHhlXipBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694544;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FUrvd67B70NFP8/+7Qb1CIO2G2YfFIq5W8HqUprb1+Y=;
	b=bP/LRj/vVT3RHM9WvgDpFAjrGXf2ZuTQm1XNmbtnrxBcGcwoXxu+PThpHK0YA/fj98gB
	 zDiMQemX58lZ0OGuzTbabRPPVFg0vfzNyO92vQ3sBhtve9Ro6ZYCCihykFJZm1zEWGJgz
	 HJoZe77vkbzkB1rtUCcrEnI/QjK4vq/tTtswX1XHxc9MHWLImI5StoPgozQQzAjPCgaFt
	 laXOhIV6+Qaftuy0dvMJh98P5Rl9eYP8/9xVEPQ4f1xThZD0OY6vsKgFs9S5s/n+sXPe9
	 xltSy/8wEOjXXU7eELkzaZJnIYoSF/nVtWFeQ1zdK/ZysG54qM/Sa+j+REDP0CrRPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k62XiwzY;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E68A606A32F;
	Tue,  8 Dec 2026 01:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E68A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k62XiwzY
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796694540; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=FUrvd67B70NFP8/+7Qb1CIO2G2YfFIq5W8HqUprb1+Y=;
	b=k62XiwzYtRU6ikSWdbujrytomIAeL5HPBsjPdbUQuWIfOHXY5c7/0Yk0ETkYb5gp20cEtG+4fRH3rm/mC4LR3Ts7cE/OqT/Hf5ZDKL1+FG3XkYDkWobNHYKuYfifCzt7xHHDd68TZzShVKu0JhByqpud8Y0thkiZkC48icyuHL4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=42;SR=0;TI=SMTPD_---0XGe-0Kn_1796694535;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XGe-0Kn_1796694535 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 09:48:57 +0800
Date: Tue, 8 Dec 2026 09:48:55 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Cenk Yilmaz <cenk@deepfinresearch.com>,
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
Message-ID: <axdiBzPmIHfhV2bb@U-V2QX163P-2032.local>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>
 <axYoKCwjbuCTFRfP@U-V2QX163P-2032.local>
 <9a405012-8bd5-40b8-9c89-db0d2decaf5f@kernel.org>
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
In-Reply-To: <9a405012-8bd5-40b8-9c89-db0d2decaf5f@kernel.org>

On Mon, Dec 07, 2026 at 10:11:45AM +0100, David Hildenbrand (Arm) wrote:
> On 12/7/26 04:29, YinFengwei wrote:
> > On Tue, Dec 01, 2026 at 05:25:05PM +0100, David Hildenbrand (Arm) wrote:
> >> When reclaim discards a lazyfree folio, it clears the PTE but delays the
> >> TLB flush. Until flushed, mapping a new folio into the now-none PTE
> >> can leave some CPUs still reading from the old folio while others
> >> already write to the new folio.
> >>
> >> This is hard to trigger in practice and would mostly look like a weird
> >> use-after-free bug in an allocator that uses MADV_FREE, but it can be
> >> reproduced reliably with three threads pinned to different CPUs:
> >>
> >> (1) Thread A populates the pages, MADV_FREE's them and then
> >>     MADV_PAGEOUT's them.
> >> (2) Thread B reads all pages to keep TLB entries cached and verifies the
> >>     content of pages published by thread C.
> >> (3) Thread C waits until mincore() indicates that a page is no longer
> >>     present, writes a new value to it, and publishes it to thread B.
> >>
> >> Thread B can then read the old value after the new folio was mapped and
> >> the content updated.
> >>
> >> One way to handle it would be adding conditional flushes to
> >> do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY and
> >> UFFDIO_MOVE ... essentially anywhere we install new anonymous folios,
> >> which would mean that these places flush quite frequently on concurrent
> >> reclaim.
> >>
> >> To perform targeted flushes, we'd have to keep some PTE markers behind,
> >> which is also rather nasty and not an easy fix.
> >>
> >> So let's not defer the TLB flush for lazyfree folios, which includes
> >> folios in VM_DROPPABLE mappings.
> >>
> >> To avoid flushing if the folio was redirtied or has additional
> >> references, perform all non-deferred TLB flushes only once we know that
> >> we won't restore the PTEs, right before removing the rmap.
> >>
> >> The downside is that we no longer batch TLB flushes when discarding
> >> lazyfree folios, which harms performance, but is the right thing to do
> >> for now.
> >>
> >> Fixes: 854e9ed09ded ("mm: support madvise(MADV_FREE)")
> >> Cc: stable@vger.kernel.org
> >> Acked-by: Zi Yan <ziy@nvidia.com>
> >> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> >> ---
> >>  mm/rmap.c | 14 ++++++++++++--
> >>  1 file changed, 12 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/mm/rmap.c b/mm/rmap.c
> >> index 038435994b99a..7459722d22d9f 100644
> >> --- a/mm/rmap.c
> >> +++ b/mm/rmap.c
> >> @@ -2218,6 +2218,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>  	struct mmu_notifier_range range;
> >>  	enum ttu_flags flags = (enum ttu_flags)(long)arg;
> >>  	unsigned long nr_pages = 1, end_addr;
> >> +	bool flush;
> >>  	unsigned long pfn;
> >>  	int ptes = 0;
> >>  
> >> @@ -2243,6 +2244,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>  
> >>  	while (page_vma_mapped_walk(&pvmw)) {
> >>  		nr_pages = 1;
> >> +		flush = false;
> >>  
> >>  		/*
> >>  		 * If the folio is in an mlock()d vma, we must not swap it out.
> >> @@ -2329,11 +2331,17 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>  			 * architecture must guarantee that a clear->dirty
> >>  			 * transition on a cached TLB entry is written through
> >>  			 * and traps if the PTE is unmapped.
> >> +			 *
> >> +			 * If we don't defer the flush, we flush only once we
> >> +			 * know that we won't restore the PTEs below. We never
> >> +			 * defer the flush for lazyfree folios: if we discard
> >> +			 * them, the PTE will be none, and a page fault could
> >> +			 * map a new folio while stale TLB entries still exist.
> >>  			 */
> >> -			if (should_defer_flush(mm, flags))
> >> +			if (!folio_test_lazyfree(folio) && should_defer_flush(mm, flags))
> >>  				set_tlb_ubc_flush_pending(mm, pteval, address, end_addr);
> >>  			else
> >> -				flush_tlb_range(vma, address, end_addr);
> >> +				flush = true;
> >>  			if (pte_dirty(pteval))
> >>  				folio_mark_dirty(folio);
> > Dumb question:
> > For the arch which doesn't support ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH, coud
> > we delay tlb flush after the pte_dirty() check?
> > 
> > My understanding is that the ditry state of folio could be lost if other CPU
> > ditry the clean folio through stale TLB entry after the pte_ditry() check but
> > before the TLB flush.
> 
> Note that pte_dirty() operates on the pteval we already obtained through
> get_and_clear_ptes().
> 
> So the order doesn't matter.
> 
> The important part is that get_and_clear_ptes() makes sure that that dirty bit
> cannot get lost and that we flush before folio_remove_rmap_ptes() while holding
> the PTL.
Yes. Before folio_remove_rmap_ptes with PTL is key. Thanks a lot for
detail explaination.

Regards
Yin, Fengwei

> 
> As long as we flush before the folio_remove_rmap_ptes() under page table lock,
> writeback code will spot the folio is mapped and try walking the page tables to
> rw-protect.
> 
> -- 
> Cheers,
> 
> David
