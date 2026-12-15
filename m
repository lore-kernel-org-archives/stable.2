Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329234;
	b=pYprbXEP+iK2eA7euCzGs8UYnr8aU0MZhuJidTNS1UW5iAsWbGIIIqt6ehcTGaEt1ItC
	 RHm4ySiyJc77HPgNz4+OEGoKqjQlcSyz0T0ji9RvaWu8399hfXAaFuyWUIHd0TtlRruu1
	 0Y5xttV4WO9tPcKkMfLgJn22F+YleCggA1N6PM3UhmtFxVbhkejMsTKvjYG7Rz74i9QFn
	 HZ7gBqiiK0d5JF2RpJn4zAt8E1PwlprW+q8KoxnsI3c7ccpMX9e3h36ByYjlRaKjzwtMa
	 6ANHdFjs64ZUMK5lvijoKda/bsR5gIv1Ey7YfElcgMxnIIhhQcCkebS+C/GgSzusJuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329234;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Aieax5A8A3jarI+T7FYdFJuW0LFOKq0Mi3tybWwsgIc=;
	b=yULoiiDRO6RbVw11MVS8V+UWnrulgRY/Vi1fDJz5ligYpiCXoEL5CnOzHTnLelmOvuCF
	 zBTF3Ok/FYcU2fUZ7xyqGxlvThCmENnFvUUIn5AbielYmLjrd93baRTB4k9PJ6ks+rvWh
	 ycTNHfMlM0zcv8281SBbCE1S4GhclaaQIYmY2GEyqq0L4cFCvxD1KyfGml4u3HpPw/Isc
	 rr+7h+5ksWe5H9oXhfR+BcN2XpzsChurZjCjDXnxBad5ccLlxYkaOj4Sv1zwj53TfauGG
	 x7Yj+VAaKlS8j7hqrk5iJMboKlVliPsaSb2/4Id9okAe49wqP2y/ENP1kLMqHDReLfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Skz8GMWh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7CBD606A31F;
	Tue, 15 Dec 2026 10:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Skz8GMWh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4F2001477;
	Tue, 15 Dec 2026 02:07:10 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 24F4B3F86F;
	Tue, 15 Dec 2026 02:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797329233; bh=OTgKF4eI+DRERM6DmlmPAJnjxg3fp4IxP6n1BoorG4U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Skz8GMWho/drA6oFQMwtv9OeCIYt3Nc791vC89wUC2o2pp26zqfYyJhbc1No80q6d
	 vv4L4XOxE3CPMaIw/OugpnBfEdRJWZEEmgzmpHXU8NubCR8uYmM5dpNt3Nb1NKcP0l
	 sRzPUOK8UV0/h8fKgXIAiLc9drhz/FstaYGU7YiY=
Message-ID: <eb7e1ff8-c9e1-44c7-87e3-976ecbe333f1@arm.com>
Date: Tue, 15 Dec 2026 15:37:05 +0530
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
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
To: Ryan Roberts <ryan.roberts@arm.com>, Linu Cherian <linu.cherian@arm.com>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Kevin Brodsky <kevin.brodsky@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 15/12/26 1:42 pm, Ryan Roberts wrote:
> On 15/12/2026 06:56, Linu Cherian wrote:
>> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>> flushes pending TLB invalidations before installing a CoW folio, but
>> uses flush_tlb_page. On arm64, that issues an invalidation with
>> a level 3 TTL hint. This can go wrong if the old entry was at the L2
>> level (block mapped).
>>
>> Use flush_tlb_page_any_level for this fault path, which defaults to
>> flush_tlb_page for other architectures and flush_tlb_range for arm64.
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

A PMD-sized pagecache folio can be mapped with a PMD-leaf when we read from a
private-file mapping. A concurrent zap can come, then we write on this mapping,
CoW will install a PTE mapped page.

So we should use flush_tlb_range().

With that I wonder, do we have the same problem in do_wp_page()?


> 
> Thanks,
> Ryan
> 
>>
>> Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Linu Cherian <linu.cherian@arm.com>
>> ---
>>  arch/arm64/include/asm/tlbflush.h | 3 +++
>>  include/linux/pgtable.h           | 4 ++++
>>  mm/memory.c                       | 2 +-
>>  3 files changed, 8 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
>> index a05520d3a013..d318a1d4cf7b 100644
>> --- a/arch/arm64/include/asm/tlbflush.h
>> +++ b/arch/arm64/include/asm/tlbflush.h
>> @@ -66,6 +66,9 @@
>>  #define TLBI_TTL_TG_16K		2
>>  #define TLBI_TTL_TG_64K		3
>>  
>> +#define flush_tlb_page_any_level(vma, addr)			\
>> +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
>> +
>>  static inline unsigned long get_trans_granule(void)
>>  {
>>  	switch (PAGE_SIZE) {
>> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
>> index b920984c4c4b..727967ce2613 100644
>> --- a/include/linux/pgtable.h
>> +++ b/include/linux/pgtable.h
>> @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
>>  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
>>  #endif
>>  
>> +#ifndef flush_tlb_page_any_level
>> +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
>> +#endif
>> +
>>  /*
>>   * When walking page tables, get the address of the next boundary,
>>   * or the end address of the range if that comes earlier.  Although no
>> diff --git a/mm/memory.c b/mm/memory.c
>> index 7a0ed3a9ed2d..b0d84acd5e22 100644
>> --- a/mm/memory.c
>> +++ b/mm/memory.c
>> @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
>>  		 * the TLB yet. Flush before installing a new folio.
>>  		 */
>>  		if (mm_tlb_flush_pending(vma->vm_mm))
>> -			flush_tlb_page(vma, addr);
>> +			flush_tlb_page_any_level(vma, addr);
>>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>>  		folio_add_lru_vma(folio, vma);
>>  	} else {
> 

