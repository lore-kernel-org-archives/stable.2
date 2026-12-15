Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323483;
	b=0OlifNkDyw9X+a/pdLflhqrQf1vRW+j6RNaTjhNf3sr6KbVIY6chUTN9iOJgQ7vcQJcf
	 wNvY5QKeCaKOxLuGyrCcNiNv/rReU/1lR4eMzWb9/P0dRC+TRjvDw0BNX2St2BNbHbFCD
	 kkVzncxxFHuQOqXPkPej3MeX8/bDzHVoUx20sPNBQrFKm57Tav7g/Oxd9zr+1KGW5prwc
	 DV0ZvVkS+dCvmyEGOnbwi6V2EkdPgmFNJFyJAjyslDD5+R7vZHu0TkUFPkjip/UeHOQm3
	 7T2e9t08g62hQx9ges5+iVz3H6/Be+0X6c8lgtjcmnZlH+IRBMwfwAhk7UsUhwJw2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323483;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vifPSlP/pXTr4ibsmtgQl2GlXeMPjVBSZSotJJr/1Qg=;
	b=sRivj7vl3tkrPTZPxwDnxME/k0gKzHb7U7ONB5xNiggXQfdxsJrj9yxNJmR3cQGCUSgH
	 NOvtsYSuNK38kXdreccx84jJ51rrI433tVMDF4crted6haAfpwXo/UPnwvq4e8KHRG8jk
	 c3OqaLWD+fMCVSnJo2KiSUqJxQrsApLSaby3SyL1LF7L772WzV/IYDEMY+Sg7/WEtJ0tA
	 P71OvgdO5GxkCxGaMx3NnD6pVDtGmE7pFzzyynXmBq8uKuXOOpwmH7isPpODBJ+QyeYgN
	 eu20uGKomj/rzBWaKIAqervzLJxyGkhH1djFDmObf2Kd42nNPprv/PRp6ANpCl+4Elg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SrUsvV7w;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE327606A31D;
	Tue, 15 Dec 2026 08:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE327606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SrUsvV7w
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4CD061477;
	Tue, 15 Dec 2026 00:31:19 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7BFFB3F86F;
	Tue, 15 Dec 2026 00:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797323482; bh=p6jFi1Cu71dg8s/g+63Lx8hlEdeWypOVfUVIatT2WF8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=SrUsvV7w2L1tJZPV7sTU0ZvjkImsPNUNwf2g0cmFNsYN7aMQTqc089WZeNqxhT5p/
	 UdcyJEhjzxGvj4TgQFg7AeG+cyOqiKZkDt6nVqpEYcfpfvbTi9mdKqDQOck7NA6s4C
	 YVJ8yIrb2TiC+A/Tzh6IapZBvpo4n3kU5b67oc70=
Message-ID: <2b4308e1-f90e-4966-8aa8-bbcdb0822110@arm.com>
Date: Tue, 15 Dec 2026 08:31:16 +0000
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
To: "David Hildenbrand (Arm)" <david@kernel.org>,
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
 <0f86e4c8-4c40-46f8-a161-ff0ec27b813e@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <0f86e4c8-4c40-46f8-a161-ff0ec27b813e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 19:35, David Hildenbrand (Arm) wrote:
> On 12/14/26 18:17, Ryan Roberts wrote:
>> On 14/12/2026 16:57, David Hildenbrand (Arm) wrote:
>>> On 12/14/26 17:41, Ryan Roberts wrote:
>>>> A PMD may be none while translations through its previous entry are
>>>> still cached. Zapping a huge PMD can leave its invalidation in an
>>>> mmu_gather after dropping the PMD lock. Reclaiming an empty PTE table
>>>> can similarly clear the PMD and defer the invalidation. Either way,
>>>> pmd_install() can acquire the lock and link a new PTE table before the
>>>> old translations have been invalidated.
>>>>
>>>> For most architectures, this is not a problem (actually in general it
>>>> could lead to loss of coherency if different CPUs transiently translate
>>>> the same VA to different PAs, but I think the only way this particular
>>>> race can be triggered is via a syscall (e.g. MADV_DONTNEED) which
>>>> doesn't guarantee coherency if user space concurrently accesses the
>>>> memory the syscall is operating on).
>>>>
>>>> But arm64 requires break-before-make (BBM) here (see R_WHZWS, Arm ARM
>>>> DDI 0487 M.c, D8.17.1).
>>>>
>>>> Introduce ARCH_NEEDS_TLB_FLUSH_FOR_BBM and sync_tlb_flush_for_bbm(). If
>>>> the arch opts in, flush the mm if it has any pending tlb flushes when we
>>>> install the table. Apply the same check when linking a PMD table on
>>>> architectures that can zap a transparent huge PUD.
>>>>
>>>> This could have been done more optimally if pmd_install() had the VMA
>>>> and VA, but it's a lot of churn to add those, so let's live with
>>>> flushing the whole mm here, on the assumption that installing a PTE
>>>> table is fairly rare, and racing a concurrent flush is even rarer.
>>>>
>>>> Fixes: af07484863e0 ("ARM64: mm: THP support.")
>>>> Cc: <stable@vger.kernel.org>
>>>> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
>>>> ---
>>>>  arch/Kconfig              |  8 ++++++++
>>>>  include/linux/mm_inline.h | 24 ++++++++++++++++++++++++
>>>>  mm/memory.c               |  3 +++
>>>>  3 files changed, 35 insertions(+)
>>>>
>>>> diff --git a/arch/Kconfig b/arch/Kconfig
>>>> index 1163736de1f9..d06e2e264a05 100644
>>>> --- a/arch/Kconfig
>>>> +++ b/arch/Kconfig
>>>> @@ -1110,6 +1110,14 @@ config HAVE_ARCH_HUGE_VMALLOC
>>>>  	depends on HAVE_ARCH_HUGE_VMAP
>>>>  	bool
>>>>  
>>>> +config ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>>> +	bool
>>>> +	help
>>>> +	  For architectures like arm64, which require break-before-make
>>>> +	  semantics when changing a page-table entry. This ensures any pending
>>>> +	  TLB invalidation is completed before installing a replacement present
>>>> +	  page-table entry.
>>>> +
>>>>  config ARCH_WANT_HUGE_PMD_SHARE
>>>>  	bool
>>>>  
>>>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>>>> index 034575d7c5ea..7009d24f7e1b 100644
>>>> --- a/include/linux/mm_inline.h
>>>> +++ b/include/linux/mm_inline.h
>>>> @@ -11,6 +11,10 @@
>>>>  #include <linux/leafops.h>
>>>>  #include <linux/page_idle.h>
>>>>  
>>>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>>> +#include <asm/tlbflush.h>
>>>> +#endif
>>>> +
>>>>  /**
>>>>   * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
>>>>   * @folio: The folio to test.
>>>> @@ -821,6 +825,26 @@ static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
>>>>  	return atomic_read(&mm->tlb_flush_pending) > 1;
>>>>  }
>>>>  
>>>> +/**
>>>> + * sync_tlb_flush_for_bbm() - Synchronize an address space for break-before-make
>>>> + * @mm: Address space.
>>>> + *
>>>> + * A non-present page-table entry can still have a cached translation if the
>>>> + * thread that cleared it dropped the page-table lock before flushing. On
>>>> + * architectures requiring break-before-make, flush the whole mm before setting
>>>> + * replacement ptes if the mm has a pending invalidation.
>>>> + *
>>>> + * Context: The caller must hold the page-table lock protecting the entries
>>>> + * until the replacement is installed.
>>>> + */
>>>> +static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
>>>> +{
>>>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>>> +	if (unlikely(mm_tlb_flush_pending(mm)))
>>>> +		flush_tlb_mm(mm);
>>>> +#endif
>>>> +}
>>>> +
>>>>  #ifdef CONFIG_MMU
>>>>  /*
>>>>   * Computes the pte marker to copy from the given source entry into dst_vma.
>>>> diff --git a/mm/memory.c b/mm/memory.c
>>>> index bf132a3bef2e..20a4b10a374e 100644
>>>> --- a/mm/memory.c
>>>> +++ b/mm/memory.c
>>>> @@ -427,6 +427,7 @@ void pmd_install(struct mm_struct *mm, pmd_t *pmd, pgtable_t *pte)
>>>>  	spinlock_t *ptl = pmd_lock(mm, pmd);
>>>>  
>>>>  	if (likely(pmd_none(*pmd))) {	/* Has another populated it ? */
>>>> +		sync_tlb_flush_for_bbm(mm);
>>>>  		mm_inc_nr_ptes(mm);
>>>>  		/*
>>>>  		 * Ensure all pte setup (eg. pte page lock and page clearing) are
>>>> @@ -7181,6 +7182,8 @@ int __pmd_alloc(struct mm_struct *mm, pud_t *pud, unsigned long address)
>>>>  
>>>>  	ptl = pud_lock(mm, pud);
>>>>  	if (!pud_present(*pud)) {
>>>> +		if (IS_ENABLED(CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD))
>>>> +			sync_tlb_flush_for_bbm(mm);
>>>>  		mm_inc_nr_pmds(mm);
>>>>  		smp_wmb(); /* See comment in pmd_install() */
>>>>  		pud_populate(mm, pud, new);
>>>
>>> I don't enjoy us having to throw that in at magical places. Can't we somehow
>>> have that closer to where the magic happens? (pud_populate etc)
>>
>> pud_populate() is called from lots of places where the race can't happen and
>> given this path has to do a full mm flush (there is no VA), I thought that was
>> best avoided.
> 
> Hm. Maybe we need a new set of helpers that wrap this and clearly document why
> it is required, maybe?
> 
> Right now it's really magic where we have to use it. And people will easily get
> this wrong.
> 
>>
>>>
>>> Same applies to the other patches: Isn't set_pte_at etc the right place for that?
>>
>> I don't love it either, but set_pte_at is defined as set_ptes(..., 1), and as
>> per my cover letter, putting it in set_ptes() has a number of drawbacks - the
>> main one being that it is circular; mprotect, mremap and split huge page, all
>> call set_ptes() while in an mmu_gather section which guarantees that we always
>> flush.
>>
>> I tried special casing those call sites with set_ptes_bbm_safe() but that's
>> pretty ugly too, and still doesn't cover some cases in mremap.
> 
> Its all pretty ugly.
> 
>>
>> I can share that alternative implementation if you want to take a look?
>>
>> From cover letter:
>>   I initially tried burying this in arm64's set_ptes(), but it introduces
>>   circular dependencies since there are a number of cases where set_ptes() is
>>   called while inside a mmu_gather section. I tried working around that but
>>   didn't manage to resolve all the performance regressions.
>>
>>   So I ended up introducing sync_tlb_flush_for_bbm[_range](). The upside is that
>>   it removes the circular dependencies, we only do the check (and conditional
>>   flush) on paths where it really is needed, and since it takes a vma, we can
>>   optimize by tracking pending flushes per-vma. The downside is that the calls
>>   need to be sprinkled through the core-mm.
>>
>> If you have any better ideas, I'm all ears!
> 
> Maybe also for the setting part we need some proper helper functions that wrap
> both operations, and clearly document when/how/why they are used?

If we want to make this less magical, I think we should try the approach of a
special helper for an *opt-out* case; that makes it safe by default, and
performant where it really matters. That's the approach I tried (and so far
failed at) with burying it in set_ptes(). Let me have another go.

If I can't make progress there, I'll try to formulate a clear spec for an opt-in
helper. But it's hard to be clear about "if some completely unrelated previous
operation could be racing with this one"...

