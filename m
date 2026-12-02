Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240991;
	b=o0CwVrHXS0y8JQA+DF/LD2QeZ0OIyTOKD2OKfZOxiqrJh3xUr2Ob23IcbwlsyIql8h++
	 3mQy7S35z4N/niw04XzsNunTnfk2H3eywueIfqHwy8GBv922iZ0KoFlbpZMx/96bRMRSU
	 kV186E+VVXriqHaNwEBRSQzEQtVWE2qKt2Kv8VHwoCj22Nkd0/wX5oDsX6CUmw30mQ/Zu
	 vDfGJhvY59BWMQfuIIvwv9De+Xt6ODFkq2fszXeBKlfXCAjsHQ5ha2n2whLNEs/FORa1k
	 bAfbayJyHLcjPSyHHRn8NxmV5TPe0GButeSHEdqZ2bAL8ELJURrobd3WwzGImgSnpwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240991;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dc9AYZuDwsjfpr9kzqOW6Qi+eVzEabiM8Ygb3/D2K+M=;
	b=IsP0/iwe7X4d+YuCXlnd/S0bOL69tgXCwwTwYr6MypkYbF4JNF4+0mdy7GFMG1DbXjhn
	 gf6lbp6Ben7Ggoi/9xzmPhB4NGkTEVVT4ERdLiEdizLvyayz7zD6C+72icoUpfVl9D7ZP
	 qlybJeDN/PHktqWEit9s7uHPsu5HFffWOzGcCcPVGAOCMyivscPX16Xp67tksBbF01zHD
	 LooO9LyIy3DXQ1nvWx/ZAJi7eDmjNdf/O578TPJgb+mvAKqRk5mB42IrDG/jwjWHrckkZ
	 mdU+NUcyR3nhoiPK/RjPUsqzYpR9E3sXYr1PY9JDOQroCQuW+t0WhArLfiJ3PIJJCOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6L9NeVi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7C5606A32D;
	Wed,  2 Dec 2026 19:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6L9NeVi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8FD11F00893;
	Wed,  2 Dec 2026 19:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796240991;
	bh=dc9AYZuDwsjfpr9kzqOW6Qi+eVzEabiM8Ygb3/D2K+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6L9NeVi8Pmy9jSjt8RpfVnMWD3eNhFhSHfT7ZYeMXHw+E6iGBlo+sYYjQpfUIBrv
	 vUkghEimGM+O2DmHOn+0boivdtNK4MhmYfa7p6ydO3KfhmNe8N6rCuVcFe1KDEJ4/c
	 RZX4rwGIMqDP52d4k+Cd1aorsykx03pFzxVwNh0G0vRdZ01xXKb8CuSTTFGOyJTzdP
	 LIJ3OfdA/ypsRdKzqiTQmKSfpSwzdCRARORgFsTR8DXC7u38asoTmCMkk/jViebfoy
	 Bk8zmP0EUSiTQvFPlDg1RT2T6HpR7l+ZqledQXvrptjdGdRnu5a611OBU16JjH8heE
	 /FWNxg+tdKjvw==
Date: Wed, 2 Dec 2026 19:49:38 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, Zhang Peng <zippermonkey@icloud.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
	Mel Gorman <mgorman@suse.de>, Sasha Levin <sasha.levin@oracle.com>, 
	Ingo Molnar <mingo@kernel.org>, Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm/rmap: don't defer TLB flushes when unmapping
 lazyfree folios
Message-ID: <axBw6dh91lciMtgG@gremlin>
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

Lazyfree seems like yet another silly edge case thing we shouldn't have done (or
maybe should have done better :)

But anyway, LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

But see below, claude came up with a thing about contpte when restoring PTEs.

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

Hmm it's like 'should defer' or 'should defer a little bit' :)

But I can't see how the 'slight' delay does any harm and as the commit msg says
you avoid unnecessary flushes.

Claude mentioned something though it says this exit case the 'not restore PTEs'
one can make contpte_set_ptes() restore a previously non-cont block as cont,
leaving non-cont TLB entries overlapping new cont ones.

So it's a question of whether the hw tolerates that or not.

>  			if (pte_dirty(pteval))
>  				folio_mark_dirty(folio);
>  		} else {
> @@ -2392,6 +2400,8 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>  			add_mm_counter(mm, mm_counter_file(folio), -nr_pages);
>  		}
>  finish_unmap:
> +		if (flush)
> +			flush_tlb_range(vma, address, end_addr);
>  		folio_remove_rmap_ptes(folio, page, nr_pages, vma);
>  		if (vma_test_any_mask(vma, VMA_LOCKED_MASK))
>  			mlock_drain_local();
>
> --
> 2.56.1
>

--
Cheers, Lorenzo
