Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276910;
	b=xQvnaxz8K/krVEi/Rf/JB2ekAFUMLovGcxKLIE4gjd8cCE3uqFRd5K7p4n+qRQIG89u4
	 locCqU//Lzv/Nc3bPnGNJM8tS0p+y1HXXDaXYlTHlQUniARiEP10KGeLIJ2cPTEoiHjJy
	 2XHLSt3KYvK4EFpMOjUI/4PlcMxekWeHkKRbvlTOSuQuM+30xFlmAifogm3lKsea63Hyh
	 eRaFeiMG6C6ZtmhUXXxUMuDQdXbIQtjB+Z6cvKjCtyCTbFaI/h8rXun+eZLXGtWLya8I1
	 aB2VNIGfUJ8xKsg0TR/1AGHfV5lj2sewDHG45eSJyunASuma/uhrayyUSKW4zCVY++g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276910;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LuRCviUNCrCBd/P5QAdE6L+W2g5CQBhzM57n0vec1Kw=;
	b=E0/JJTpdFcTdQB7Gaq3rEyODTj5/auoPtrCTDwiF/6vrd4/hUOJnYp1XkwI3ws8PZOPf
	 saV/fwrEVigUVPmrdfZOBAq9NCrvQoDlo14BoqIvrdJ6mKbRFUTGYPlEnfljWNoGzyN/T
	 wJhx6nkSk3lr6sGKpD2UtQE3iJl3raY5KBk+a1BzEeruTxDm2SaGt1U5dbyvVqJHHl0kW
	 rd9uExFNyDtujIou27g1z8hQ2u5c3p23Aq0duD2dMYgVkvkOtAQ+rUBnXKsiYlfNUA7lZ
	 ltKtNUSYLxfp27NCpnVbWxtl9oFioMq/Z+VvSjazlvXeK5TA5wyEhgOePSLrXPV2zRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G07XwVA9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CE4606A321;
	Mon, 14 Dec 2026 19:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G07XwVA9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A7B1F01567;
	Mon, 14 Dec 2026 19:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276910;
	bh=LuRCviUNCrCBd/P5QAdE6L+W2g5CQBhzM57n0vec1Kw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=G07XwVA9fDo2n5xgDocgtVvjiBGs24+v97bSwgsFk/4+g52lUxdNjY82fNKQB1+i+
	 T+P2cMJuN2eBgRHUDcx2x0Fe5DS1Vtz5VzFx0Wx15MENlHrvJdhExOvaLIC8UCbGRD
	 paKYYPilL3224XTxW36ied/ZoUcRPC0mZRVg5r2LAz8KrPzyXLXt0Z5En3g1mGxuJu
	 R6RlFGCHQn+ZizT5PWq9gur+kYizckghvpGo7TzQyFQ7YhixC5zD0gBM6OTGEk4Bc4
	 rss/1Op90NFxaXBUHb5U5NeMpfvSQvPnWU+0vrHhmh2d3qmofVu3KDUjLzq9njt/ig
	 hK/ycVnKMZGaw==
Message-ID: <0f86e4c8-4c40-46f8-a161-ff0ec27b813e@kernel.org>
Date: Mon, 14 Dec 2026 20:35:02 +0100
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
Subject: Re: [PATCH v1 03/14] mm: synchronize pending TLB flushes before
 installing page tables
To: Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
 Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-4-ryan.roberts@arm.com>
 <aa672b22-ca2e-433d-a162-f13361217184@kernel.org>
 <abac76c8-958a-45c0-948d-717501933bf7@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <abac76c8-958a-45c0-948d-717501933bf7@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 18:17, Ryan Roberts wrote:
> On 14/12/2026 16:57, David Hildenbrand (Arm) wrote:
>> On 12/14/26 17:41, Ryan Roberts wrote:
>>> A PMD may be none while translations through its previous entry are
>>> still cached. Zapping a huge PMD can leave its invalidation in an
>>> mmu_gather after dropping the PMD lock. Reclaiming an empty PTE table
>>> can similarly clear the PMD and defer the invalidation. Either way,
>>> pmd_install() can acquire the lock and link a new PTE table before the
>>> old translations have been invalidated.
>>>
>>> For most architectures, this is not a problem (actually in general it
>>> could lead to loss of coherency if different CPUs transiently translate
>>> the same VA to different PAs, but I think the only way this particular
>>> race can be triggered is via a syscall (e.g. MADV_DONTNEED) which
>>> doesn't guarantee coherency if user space concurrently accesses the
>>> memory the syscall is operating on).
>>>
>>> But arm64 requires break-before-make (BBM) here (see R_WHZWS, Arm ARM
>>> DDI 0487 M.c, D8.17.1).
>>>
>>> Introduce ARCH_NEEDS_TLB_FLUSH_FOR_BBM and sync_tlb_flush_for_bbm(). If
>>> the arch opts in, flush the mm if it has any pending tlb flushes when we
>>> install the table. Apply the same check when linking a PMD table on
>>> architectures that can zap a transparent huge PUD.
>>>
>>> This could have been done more optimally if pmd_install() had the VMA
>>> and VA, but it's a lot of churn to add those, so let's live with
>>> flushing the whole mm here, on the assumption that installing a PTE
>>> table is fairly rare, and racing a concurrent flush is even rarer.
>>>
>>> Fixes: af07484863e0 ("ARM64: mm: THP support.")
>>> Cc: <stable@vger.kernel.org>
>>> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
>>> ---
>>>  arch/Kconfig              |  8 ++++++++
>>>  include/linux/mm_inline.h | 24 ++++++++++++++++++++++++
>>>  mm/memory.c               |  3 +++
>>>  3 files changed, 35 insertions(+)
>>>
>>> diff --git a/arch/Kconfig b/arch/Kconfig
>>> index 1163736de1f9..d06e2e264a05 100644
>>> --- a/arch/Kconfig
>>> +++ b/arch/Kconfig
>>> @@ -1110,6 +1110,14 @@ config HAVE_ARCH_HUGE_VMALLOC
>>>  	depends on HAVE_ARCH_HUGE_VMAP
>>>  	bool
>>>  
>>> +config ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>> +	bool
>>> +	help
>>> +	  For architectures like arm64, which require break-before-make
>>> +	  semantics when changing a page-table entry. This ensures any pending
>>> +	  TLB invalidation is completed before installing a replacement present
>>> +	  page-table entry.
>>> +
>>>  config ARCH_WANT_HUGE_PMD_SHARE
>>>  	bool
>>>  
>>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>>> index 034575d7c5ea..7009d24f7e1b 100644
>>> --- a/include/linux/mm_inline.h
>>> +++ b/include/linux/mm_inline.h
>>> @@ -11,6 +11,10 @@
>>>  #include <linux/leafops.h>
>>>  #include <linux/page_idle.h>
>>>  
>>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>> +#include <asm/tlbflush.h>
>>> +#endif
>>> +
>>>  /**
>>>   * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
>>>   * @folio: The folio to test.
>>> @@ -821,6 +825,26 @@ static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
>>>  	return atomic_read(&mm->tlb_flush_pending) > 1;
>>>  }
>>>  
>>> +/**
>>> + * sync_tlb_flush_for_bbm() - Synchronize an address space for break-before-make
>>> + * @mm: Address space.
>>> + *
>>> + * A non-present page-table entry can still have a cached translation if the
>>> + * thread that cleared it dropped the page-table lock before flushing. On
>>> + * architectures requiring break-before-make, flush the whole mm before setting
>>> + * replacement ptes if the mm has a pending invalidation.
>>> + *
>>> + * Context: The caller must hold the page-table lock protecting the entries
>>> + * until the replacement is installed.
>>> + */
>>> +static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
>>> +{
>>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>> +	if (unlikely(mm_tlb_flush_pending(mm)))
>>> +		flush_tlb_mm(mm);
>>> +#endif
>>> +}
>>> +
>>>  #ifdef CONFIG_MMU
>>>  /*
>>>   * Computes the pte marker to copy from the given source entry into dst_vma.
>>> diff --git a/mm/memory.c b/mm/memory.c
>>> index bf132a3bef2e..20a4b10a374e 100644
>>> --- a/mm/memory.c
>>> +++ b/mm/memory.c
>>> @@ -427,6 +427,7 @@ void pmd_install(struct mm_struct *mm, pmd_t *pmd, pgtable_t *pte)
>>>  	spinlock_t *ptl = pmd_lock(mm, pmd);
>>>  
>>>  	if (likely(pmd_none(*pmd))) {	/* Has another populated it ? */
>>> +		sync_tlb_flush_for_bbm(mm);
>>>  		mm_inc_nr_ptes(mm);
>>>  		/*
>>>  		 * Ensure all pte setup (eg. pte page lock and page clearing) are
>>> @@ -7181,6 +7182,8 @@ int __pmd_alloc(struct mm_struct *mm, pud_t *pud, unsigned long address)
>>>  
>>>  	ptl = pud_lock(mm, pud);
>>>  	if (!pud_present(*pud)) {
>>> +		if (IS_ENABLED(CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD))
>>> +			sync_tlb_flush_for_bbm(mm);
>>>  		mm_inc_nr_pmds(mm);
>>>  		smp_wmb(); /* See comment in pmd_install() */
>>>  		pud_populate(mm, pud, new);
>>
>> I don't enjoy us having to throw that in at magical places. Can't we somehow
>> have that closer to where the magic happens? (pud_populate etc)
> 
> pud_populate() is called from lots of places where the race can't happen and
> given this path has to do a full mm flush (there is no VA), I thought that was
> best avoided.

Hm. Maybe we need a new set of helpers that wrap this and clearly document why
it is required, maybe?

Right now it's really magic where we have to use it. And people will easily get
this wrong.

> 
>>
>> Same applies to the other patches: Isn't set_pte_at etc the right place for that?
> 
> I don't love it either, but set_pte_at is defined as set_ptes(..., 1), and as
> per my cover letter, putting it in set_ptes() has a number of drawbacks - the
> main one being that it is circular; mprotect, mremap and split huge page, all
> call set_ptes() while in an mmu_gather section which guarantees that we always
> flush.
> 
> I tried special casing those call sites with set_ptes_bbm_safe() but that's
> pretty ugly too, and still doesn't cover some cases in mremap.

Its all pretty ugly.

> 
> I can share that alternative implementation if you want to take a look?
> 
> From cover letter:
>   I initially tried burying this in arm64's set_ptes(), but it introduces
>   circular dependencies since there are a number of cases where set_ptes() is
>   called while inside a mmu_gather section. I tried working around that but
>   didn't manage to resolve all the performance regressions.
> 
>   So I ended up introducing sync_tlb_flush_for_bbm[_range](). The upside is that
>   it removes the circular dependencies, we only do the check (and conditional
>   flush) on paths where it really is needed, and since it takes a vma, we can
>   optimize by tracking pending flushes per-vma. The downside is that the calls
>   need to be sprinkled through the core-mm.
> 
> If you have any better ideas, I'm all ears!

Maybe also for the setting part we need some proper helper functions that wrap
both operations, and clearly document when/how/why they are used?

-- 
Cheers,

David
