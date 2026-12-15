Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324787;
	b=YYIHZTvm1xd42gtyWL2VRxoapH03fNR/ajbKIyhks4LFE4UNPv1LAFYqgR0W8d3PI+bz
	 ADJnSBjydxGFUHfi7yxbq6ytnF8rIiiQY6ywaZqaETnSC98IhZCotXmNweu+kbITMDNvS
	 idIS56a6hfS+4mGAwFmBiIzHW45AKWY6dezfKYsGZehL8U8AmOSEE3rgceJnolKHOlouU
	 vuReELO+pc1cPHReRekICZ6preLGzIdcvkAA8YbVfGPajJsn7SZ/xfxtMKrvEcDagXwDU
	 ipDxiIzKbpDm2Pe1S43U7r8M0Hk/VMEgThsFKfWD9iMyltrKuyCIUJVeuslg0LgN1aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324787;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+yyKTcK09oQqLZLWeJQXh95XceR14iO+2RVpBDvCL7g=;
	b=W7TMU8Hts8Z50TSsQSCw43nSWsn28Vdf8eAnCZd0E6IqFfwaxl3yYYaLz/htr4EJQWQA
	 u8/d+XB27y4oBU+WU2ITCI2N059mwcfjGtoS7zFVNSEpTaSdL6SM+TDIEbyG59tGHk8Yo
	 H50ZYhgZUTYhIyRusPNn/ChYvM1pNQBvJR6olEYDGMaunPMQVPBDQtNQK9b/j5pNBkpKs
	 Z0XXkNA9bDsVwyNhWu2EFDWZLcYbvgNK4anntPYBHDgas3IR7D4+FOWLUezjid7g2it6Y
	 esIyfKyVNAOn7GlQ6QzZN8S9fPXUegiBLWidNDt9OUIngzx/kcF9OtzrfwL7NF/PPgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WPdJyWqv;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC471606A31D;
	Tue, 15 Dec 2026 08:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC471606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WPdJyWqv
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 81C43143D;
	Tue, 15 Dec 2026 00:53:03 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 70EEF3F86F;
	Tue, 15 Dec 2026 00:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797324786; bh=apWNmnBzQUrRab9Yyt0y6gJ3RefHfauIUrjytf0C5e4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WPdJyWqvV0fG2+JROzZmrQQjAUfv0JFLhrkQbx6/GFilWEuDLj8Gvt/XB3jMd330d
	 VWkszDxwwS4D68EyCZgpPsajtAqAzJu6AYdGWZ6JFYOZ7lyoxjj/s4w4Jc98yn0Oug
	 a1GINILdTmTUwfpAevWapDxJfvjLc90biH1b0jVE=
Date: Tue, 15 Dec 2026 14:23:02 +0530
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
Message-ID: <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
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
In-Reply-To: <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>

Hi,

On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
> On 15/12/2026 06:56, Linu Cherian wrote:
> > Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > flushes pending TLB invalidations before installing a CoW folio, but
> > uses flush_tlb_page. On arm64, that issues an invalidation with
> > a level 3 TTL hint. This can go wrong if the old entry was at the L2
> > level (block mapped).
> > 
> > Use flush_tlb_page_any_level for this fault path, which defaults to
> > flush_tlb_page for other architectures and flush_tlb_range for arm64.
> 
> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
> implementation is wrong, or it is incorrectly spec'ed for this job and we must
> use flush_tlb_range() for all arches.
> 
> I was the one who added the optimisation to the arm64 implementation. From the
> generic docs at Documentation/core-api/cachetlb.rst:
> 
>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
> 
>         This time we need to remove the PAGE_SIZE sized translation from the
>         TLB...
> 
> So my interpretation is that we can only use flush_tlb_page() when we know the
> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
> there previously because we dropped the PTL before flushing, so we have to use
> flush_tlb_range().
> 
> I vote for changing this to flush_tlb_range(). Alternatively, if others think
> I've misinterpreted the spec, then we should improve the spec and fix
> flush_tlb_page() to conform.
> 
> Thanks,
> Ryan


Would like to add some additional context why its done this way.
A possible regression on x86 was flagged during LLM review,
ie. flush_tlb_range is costly compared to flush_tlb_page on x86 for
single page invalidation and also that flush_tlb_page
would correctly invalidate the page address even if its part of large page.
Please correct me if iam wrong here.

Thanks,
Linu Cherian.

> 
> > 
> > Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> > ---
> >  arch/arm64/include/asm/tlbflush.h | 3 +++
> >  include/linux/pgtable.h           | 4 ++++
> >  mm/memory.c                       | 2 +-
> >  3 files changed, 8 insertions(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
> > index a05520d3a013..d318a1d4cf7b 100644
> > --- a/arch/arm64/include/asm/tlbflush.h
> > +++ b/arch/arm64/include/asm/tlbflush.h
> > @@ -66,6 +66,9 @@
> >  #define TLBI_TTL_TG_16K		2
> >  #define TLBI_TTL_TG_64K		3
> >  
> > +#define flush_tlb_page_any_level(vma, addr)			\
> > +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
> > +
> >  static inline unsigned long get_trans_granule(void)
> >  {
> >  	switch (PAGE_SIZE) {
> > diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> > index b920984c4c4b..727967ce2613 100644
> > --- a/include/linux/pgtable.h
> > +++ b/include/linux/pgtable.h
> > @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
> >  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
> >  #endif
> >  
> > +#ifndef flush_tlb_page_any_level
> > +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
> > +#endif
> > +
> >  /*
> >   * When walking page tables, get the address of the next boundary,
> >   * or the end address of the range if that comes earlier.  Although no
> > diff --git a/mm/memory.c b/mm/memory.c
> > index 7a0ed3a9ed2d..b0d84acd5e22 100644
> > --- a/mm/memory.c
> > +++ b/mm/memory.c
> > @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
> >  		 * the TLB yet. Flush before installing a new folio.
> >  		 */
> >  		if (mm_tlb_flush_pending(vma->vm_mm))
> > -			flush_tlb_page(vma, addr);
> > +			flush_tlb_page_any_level(vma, addr);
> >  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
> >  		folio_add_lru_vma(folio, vma);
> >  	} else {
> 
