Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325027;
	b=WaHgNDuM4QlQhwx51CCciXjyuMPnNJFWiFbAhnLzeEvNAtl4IGPtodPppM7K79R39yqG
	 ceqZCS5KOUdlPILRURXjM8Ds4YOAiuM8wQkUGm3+n2giov3CdAeOcVbBBmlBXH+ZOEsSF
	 wpZM8WoeV24r7RatDEQNiRXeJdGIQAnidDSQAXkxBifIyIdadiCt1nX7tx8Xm3Fe7t91/
	 fEr/G2EIelHhJkKT6icPREC1TIogf6bqKuR03zryA5LfRn65WRyQzRph18+rutk3uY5Yr
	 RjXu3tV0Ikxx7nIz5n6K+BYIriBAiidnkjWtcRuhKbiHbVziqdgpkNs8G+Go0JW0LgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325027;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CE1M+ez85m+Oa6g6MuzfNN8Fjq87gAqlNfJ9thaBn88=;
	b=lMR/JsOeaQYzcP1Y4UXL3mEFFFTM6ZYoKKKqU8rWWQOHvYQ0IvLjCiQP/sIppPwpHwQJ
	 F5+5NKL9Mgm8ZHdZ4tDXzHmBnRCX5GX1wQ34HdThvUKM9zSqe3vNssfEvfL/sXC1sQU9g
	 iyGcvRwBv4bIcWdSBk8rwzejCoRAQOGbe4LJc5AX/OrwdfH3WPDsUwj1sPX6LLsuvCZIm
	 qR8chJPOw8P5/TYIImfX57tYIMCpI/j1actP9qdvsrmuqbTjEf7yusEJLVaQczL8jYW6+
	 B+WRFSRZEDIurZzGnva03vVkyE25Qcxgyx7f9MP53iLZEtCijZLG1dcbWhz3KHHk/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ppcNPl4h;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29F84606A31D;
	Tue, 15 Dec 2026 08:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ppcNPl4h
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9F24B143D;
	Tue, 15 Dec 2026 00:57:03 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 922823F86F;
	Tue, 15 Dec 2026 00:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797325026; bh=WmNMX4fkoaplSwAgxdIU0bzSxz3ARqd1lMkJsmqRbgM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ppcNPl4hpoGulBHQGbrTtBRQfeVxC59xu0SW26QzeEt/TVCTlDQBki3EHD0aXuuZ3
	 LM23/yaNZ1LEa9h5EwbHZc5nqiwP6o15LtsBdc9phlY5MJ1pG3WsU1wQFDZRxtaej7
	 iA9R62gt95GpGsnUwhrp1suRVuBu8R5iABv5VAMI=
Date: Tue, 15 Dec 2026 14:27:02 +0530
From: Linu Cherian <linu.cherian@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
Message-ID: <lx74omtfb6nrcggackwb5un5csaibyrineibiq7qxn6lunrvzz@2opjno7rjuhz>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
 <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>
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
In-Reply-To: <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>

On Tue, Dec 15, 2026 at 02:23:07PM +0530, Linu Cherian wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
> > On 15/12/2026 06:56, Linu Cherian wrote:
> > > Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > > flushes pending TLB invalidations before installing a CoW folio, but
> > > uses flush_tlb_page. On arm64, that issues an invalidation with
> > > a level 3 TTL hint. This can go wrong if the old entry was at the L2
> > > level (block mapped).
> > > 
> > > Use flush_tlb_page_any_level for this fault path, which defaults to
> > > flush_tlb_page for other architectures and flush_tlb_range for arm64.
> > 
> > No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
> > implementation is wrong, or it is incorrectly spec'ed for this job and we must
> > use flush_tlb_range() for all arches.
> > 
> > I was the one who added the optimisation to the arm64 implementation. From the
> > generic docs at Documentation/core-api/cachetlb.rst:
> > 
> >   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
> > 
> >         This time we need to remove the PAGE_SIZE sized translation from the
> >         TLB...
> > 
> > So my interpretation is that we can only use flush_tlb_page() when we know the
> > TLB translation is PAGE_SIZE. In this case we have no idea what might have been
> > there previously because we dropped the PTL before flushing, so we have to use
> > flush_tlb_range().
> > 
> > I vote for changing this to flush_tlb_range(). Alternatively, if others think
> > I've misinterpreted the spec, then we should improve the spec and fix
> > flush_tlb_page() to conform.
> > 
> > Thanks,
> > Ryan
> 
> 
> Would like to add some additional context why its done this way.
> A possible regression on x86 was flagged during LLM review,
> ie. flush_tlb_range is costly compared to flush_tlb_page on x86 for
> single page invalidation and also that flush_tlb_page
> would correctly invalidate the page address even if its part of large page.
> Please correct me if iam wrong here.

But then if this race is considered to be race, probably that doesnt
matter as well.

> 
 > 
> > > 
> > > Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> > > ---
> > >  arch/arm64/include/asm/tlbflush.h | 3 +++
> > >  include/linux/pgtable.h           | 4 ++++
> > >  mm/memory.c                       | 2 +-
> > >  3 files changed, 8 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
> > > index a05520d3a013..d318a1d4cf7b 100644
> > > --- a/arch/arm64/include/asm/tlbflush.h
> > > +++ b/arch/arm64/include/asm/tlbflush.h
> > > @@ -66,6 +66,9 @@
> > >  #define TLBI_TTL_TG_16K		2
> > >  #define TLBI_TTL_TG_64K		3
> > >  
> > > +#define flush_tlb_page_any_level(vma, addr)			\
> > > +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
> > > +
> > >  static inline unsigned long get_trans_granule(void)
> > >  {
> > >  	switch (PAGE_SIZE) {
> > > diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> > > index b920984c4c4b..727967ce2613 100644
> > > --- a/include/linux/pgtable.h
> > > +++ b/include/linux/pgtable.h
> > > @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
> > >  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
> > >  #endif
> > >  
> > > +#ifndef flush_tlb_page_any_level
> > > +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
> > > +#endif
> > > +
> > >  /*
> > >   * When walking page tables, get the address of the next boundary,
> > >   * or the end address of the range if that comes earlier.  Although no
> > > diff --git a/mm/memory.c b/mm/memory.c
> > > index 7a0ed3a9ed2d..b0d84acd5e22 100644
> > > --- a/mm/memory.c
> > > +++ b/mm/memory.c
> > > @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
> > >  		 * the TLB yet. Flush before installing a new folio.
> > >  		 */
> > >  		if (mm_tlb_flush_pending(vma->vm_mm))
> > > -			flush_tlb_page(vma, addr);
> > > +			flush_tlb_page_any_level(vma, addr);
> > >  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
> > >  		folio_add_lru_vma(folio, vma);
> > >  	} else {
> > 
