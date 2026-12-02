Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244756;
	b=ByvpTa84aOQAh8YzrGoOoFHopzuKjgmzlvQ/J7qhbT/6hHcPjzZ2jgpiHnXRTbzJhYn5
	 GXtWKtXgXGr3iPMDJmYHe+Mczcme5AI1TB7uQjxS+AMruzzcooGOU6XuQU01MxAWG2ptc
	 jILSByobP9KOK1uMoq/dD9ClT+hAZO8edGp1V6JvyLq8ZUlMLr2MHzWrICIIox7PmFHsa
	 KaxqiC7Qd2Jy0IrlynQGN6NN8xrOnKS9budP+pGV2ZsE4ID9/a6bsiYU6wbJCuBchi7ar
	 JQQRECTvX7aOlYet2BkkepnB/iGzLY4OieRCRTMZ7dJafxlrQiJvTjk9EUMpG3NUqGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244756;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LFqRXBBh6j+vhgTKHfAi2X3sMrS1gYVUTs3qVOutEy8=;
	b=fh7tg9UarIRceXHayRij241D8QEUmJ2kK3RZuVIMZDS+O2XVetMsqyKikdU4rfvixrRi
	 O613Gkl74mwJE2zJXPBY3wztG5nGHxgfJqFm93P7coyZ8YjL1lWp5hJQAmKRb46qMXMKL
	 dF2SU0GMFHO+cwpSO3q+ZTnCXbGhrBPf9hjXUQdkmIo9p7s/7cESsC1H2Hd80SweIn0AV
	 SAkbh30cr0Wje+f+ON3bvH6fsH5+IHQW+1Rj1sfBGyjlboovDuYshXK/c56MOuA9gcDMz
	 PDKltk1QR5oW76WZMvK/w2OgpGnRhlEVvZ4SEa9tJeOPqBOCtl0gEhjsYKRtA/d8h/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1uBG3ZX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF30606A322;
	Wed,  2 Dec 2026 20:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1uBG3ZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89B81F00899;
	Wed,  2 Dec 2026 20:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796244755;
	bh=LFqRXBBh6j+vhgTKHfAi2X3sMrS1gYVUTs3qVOutEy8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T1uBG3ZX2WjP8tvAoG9cunKms9KaIfaJZKTd/w09EeEmhUUhwlrxic79JwVC19nYo
	 tbup6r9M1Pa2I64zrGlbhwfqri8N6UIpyMr/hsJs5y9lyRWIQCvLBXxop8qlrogp2Z
	 eV3PszHX5PZvG2NFrPoIYFNi0Hv20DUd9nwl9oGmtju7WsRLaTtH2fbW44TaW2IGHe
	 wKT/6mnQ+yylQ0vuLLX5QD12D3qGxzsHBvoN90IxVY68+vAXnoS8zNCL9BDFMNXhOU
	 E2NUYqIZZfqv+D4/7pyx/b2rknrdvgR6u/yAIGjd4Kd1x2lK2SCVP+bSA8uW3UqTek
	 CHMSK6lpFhQXQ==
Date: Wed, 2 Dec 2026 20:52:23 +0000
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
Message-ID: <axCE1x_8nVF8dvmp@gremlin>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>
 <axBw6dh91lciMtgG@gremlin>
 <5169e528-41fc-4c15-b34a-4ea037f47909@kernel.org>
 <5f0bc679-13e5-419a-8617-4a9b278ae0f1@kernel.org>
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
In-Reply-To: <5f0bc679-13e5-419a-8617-4a9b278ae0f1@kernel.org>

On Wed, Dec 02, 2026 at 09:40:25PM +0100, David Hildenbrand (Arm) wrote:
> On 12/2/26 21:36, David Hildenbrand (Arm) wrote:
> > On 12/2/26 20:49, Lorenzo Stoakes (ARM) wrote:
> >> On Tue, Dec 01, 2026 at 05:25:05PM +0100, David Hildenbrand (Arm) wrote:
> >>> When reclaim discards a lazyfree folio, it clears the PTE but delays the
> >>> TLB flush. Until flushed, mapping a new folio into the now-none PTE
> >>> can leave some CPUs still reading from the old folio while others
> >>> already write to the new folio.
> >>>
> >>> This is hard to trigger in practice and would mostly look like a weird
> >>> use-after-free bug in an allocator that uses MADV_FREE, but it can be
> >>> reproduced reliably with three threads pinned to different CPUs:
> >>>
> >>> (1) Thread A populates the pages, MADV_FREE's them and then
> >>>     MADV_PAGEOUT's them.
> >>> (2) Thread B reads all pages to keep TLB entries cached and verifies the
> >>>     content of pages published by thread C.
> >>> (3) Thread C waits until mincore() indicates that a page is no longer
> >>>     present, writes a new value to it, and publishes it to thread B.
> >>>
> >>> Thread B can then read the old value after the new folio was mapped and
> >>> the content updated.
> >>>
> >>> One way to handle it would be adding conditional flushes to
> >>> do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY and
> >>> UFFDIO_MOVE ... essentially anywhere we install new anonymous folios,
> >>> which would mean that these places flush quite frequently on concurrent
> >>> reclaim.
> >>>
> >>> To perform targeted flushes, we'd have to keep some PTE markers behind,
> >>> which is also rather nasty and not an easy fix.
> >>>
> >>> So let's not defer the TLB flush for lazyfree folios, which includes
> >>> folios in VM_DROPPABLE mappings.
> >>>
> >>> To avoid flushing if the folio was redirtied or has additional
> >>> references, perform all non-deferred TLB flushes only once we know that
> >>> we won't restore the PTEs, right before removing the rmap.
> >>>
> >>> The downside is that we no longer batch TLB flushes when discarding
> >>> lazyfree folios, which harms performance, but is the right thing to do
> >>> for now.
> >>>
> >>> Fixes: 854e9ed09ded ("mm: support madvise(MADV_FREE)")
> >>> Cc: stable@vger.kernel.org
> >>> Acked-by: Zi Yan <ziy@nvidia.com>
> >>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> >>
> >> Lazyfree seems like yet another silly edge case thing we shouldn't have done (or
> >> maybe should have done better :)
> >>
> >> But anyway, LGTM so:
> >>
> >> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> >
> > Thanks.
> >
> >>
> >> But see below, claude came up with a thing about contpte when restoring PTEs.
> >>
> >>> ---
> >>>  mm/rmap.c | 14 ++++++++++++--
> >>>  1 file changed, 12 insertions(+), 2 deletions(-)
> >>>
> >>> diff --git a/mm/rmap.c b/mm/rmap.c
> >>> index 038435994b99a..7459722d22d9f 100644
> >>> --- a/mm/rmap.c
> >>> +++ b/mm/rmap.c
> >>> @@ -2218,6 +2218,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>>  	struct mmu_notifier_range range;
> >>>  	enum ttu_flags flags = (enum ttu_flags)(long)arg;
> >>>  	unsigned long nr_pages = 1, end_addr;
> >>> +	bool flush;
> >>>  	unsigned long pfn;
> >>>  	int ptes = 0;
> >>>
> >>> @@ -2243,6 +2244,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>>
> >>>  	while (page_vma_mapped_walk(&pvmw)) {
> >>>  		nr_pages = 1;
> >>> +		flush = false;
> >>>
> >>>  		/*
> >>>  		 * If the folio is in an mlock()d vma, we must not swap it out.
> >>> @@ -2329,11 +2331,17 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
> >>>  			 * architecture must guarantee that a clear->dirty
> >>>  			 * transition on a cached TLB entry is written through
> >>>  			 * and traps if the PTE is unmapped.
> >>> +			 *
> >>> +			 * If we don't defer the flush, we flush only once we
> >>> +			 * know that we won't restore the PTEs below. We never
> >>> +			 * defer the flush for lazyfree folios: if we discard
> >>> +			 * them, the PTE will be none, and a page fault could
> >>> +			 * map a new folio while stale TLB entries still exist.
> >>>  			 */
> >>> -			if (should_defer_flush(mm, flags))
> >>> +			if (!folio_test_lazyfree(folio) && should_defer_flush(mm, flags))
> >>>  				set_tlb_ubc_flush_pending(mm, pteval, address, end_addr);
> >>>  			else
> >>> -				flush_tlb_range(vma, address, end_addr);
> >>> +				flush = true;
> >>
> >> Hmm it's like 'should defer' or 'should defer a little bit' :)
> >>
> >> But I can't see how the 'slight' delay does any harm and as the commit msg says
> >> you avoid unnecessary flushes.
> >>
> >> Claude mentioned something though it says this exit case the 'not restore PTEs'
> >> one can make contpte_set_ptes() restore a previously non-cont block as cont,
> >> leaving non-cont TLB entries overlapping new cont ones.
> >
> > That's arch code problems, and would be pre-existing. I'll ping some people to
> > understand if something in arch code might need fixing.
>
> Ah, now I get it, moving the flush after the set_pte_at restoration. In general,
> arch code must properly handle the TLB when shattering/merging cont ptes, that's
> not core-mm's responsibility. (we simply restore what was set earlier; if any of
> that shattered a cont-pte, the arch code must perform the flushes itself)

Ack. Yeah struck me that the expectation would be, if the original PTE entries
are restored, that the TLB would remain valid, and any other change that might
happen is indeed arch's responsibility.

>
> --
> Cheers,
>
> David

--
Cheers, Lorenzo
