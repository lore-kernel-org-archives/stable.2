Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328976;
	b=RVjXRQSBzST6ESCzLTOUaIXniogWx+fV24Qvbg/F6a2rtrhKHXxm/1G4FpJn5opzZPsL
	 F96AkLDFe8fXHCYBkP8HF3brNqOpbb42bR28tKparyhSu5UnM6b86k5Ba7lx70jPkc8/8
	 eMZX17i6bzEWAUcGakm6hNBAxC1w1Hidxt0w6vc4LjBYd8cs0vdH7SZypi3twJMlGDQzJ
	 l5LRC7E8FX55GVirrw+vJ1M+Umh+tTOgQ9zjEiT+5Zndr3dRE3QpoLoM/hSZndyWXeIQS
	 Jwn0kPTGuFkNFpXojeWGHhMgmP5sd5XeEvjaQcKyY9uAWeyKBrxCIfIEGbuMKVvXBhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328976;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sWfBa+sL87oOcJgozKE9R/HZw2TKqWoTaRkwb6p6tOU=;
	b=zz6KyfTBjSrjOCRIuIpUSUSI0SNad0xa9M6wvnWvvyMm7xLTWJS1Hz7OXJcrpBsJiT7r
	 HWnrsCXbXL5E0w19b/T9NFdWS2GlD5n8wDP+afzlCE0ofCuo2uQkZwzubRJ5yPaIaK3vl
	 Jwiskt/CIhOxKAIiOUjugzntVM+joMFc3h/XADK7dfvym0EnE5wnj+1gZ8CqgpzRTum+j
	 SvDNU6iyKNiQfKmuX7fvBLjjV7oMHI+AQVFEtKbzMWuuyvz0ot7xISMmgkZUvg/0/51TW
	 ODPrkXU3ZKrnesUyGjVi0VGvQK4Do7J0jnLcVXPOP6JNJjwSngjLZawSktOP0VhXI+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ye00yAu+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 028F2606A31D;
	Tue, 15 Dec 2026 10:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ye00yAu+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 68B9B143D;
	Tue, 15 Dec 2026 02:02:50 -0800 (PST)
Received: from [10.0.138.98] (unknown [10.0.138.98])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EBCC43F632;
	Tue, 15 Dec 2026 02:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797328973; bh=QrEX9rvhLAoSFNBfWbghyy0lCkSgg02p/no4Te2bIXk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ye00yAu+Q6pJ7wzD5ztjK7+TyKzAwtOUKTZAoMChahBX4BzInyGR9e3Vw6PAFen8d
	 daeJ4soZQi9JXFdStl3UVLthMS/BtYD6e0jnsNUUH88RI5qTVq83YzFfTc1XjNS9IN
	 ontFlkG2XYR4GO0yduyVk1c04CgntInY0kub1nuE=
Message-ID: <f399836d-d4cd-43a9-8330-d34c9806af00@arm.com>
Date: Tue, 15 Dec 2026 10:02:48 +0000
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
To: Linu Cherian <linu.cherian@arm.com>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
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
 <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>
 <lx74omtfb6nrcggackwb5un5csaibyrineibiq7qxn6lunrvzz@2opjno7rjuhz>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <lx74omtfb6nrcggackwb5un5csaibyrineibiq7qxn6lunrvzz@2opjno7rjuhz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15/12/2026 08:57, Linu Cherian wrote:
> On Tue, Dec 15, 2026 at 02:23:07PM +0530, Linu Cherian wrote:
>> Hi,
>>
>> On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
>>> On 15/12/2026 06:56, Linu Cherian wrote:
>>>> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>>>> flushes pending TLB invalidations before installing a CoW folio, but
>>>> uses flush_tlb_page. On arm64, that issues an invalidation with
>>>> a level 3 TTL hint. This can go wrong if the old entry was at the L2
>>>> level (block mapped).
>>>>
>>>> Use flush_tlb_page_any_level for this fault path, which defaults to
>>>> flush_tlb_page for other architectures and flush_tlb_range for arm64.
>>>
>>> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
>>> implementation is wrong, or it is incorrectly spec'ed for this job and we must
>>> use flush_tlb_range() for all arches.
>>>
>>> I was the one who added the optimisation to the arm64 implementation. From the
>>> generic docs at Documentation/core-api/cachetlb.rst:
>>>
>>>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
>>>
>>>         This time we need to remove the PAGE_SIZE sized translation from the
>>>         TLB...
>>>
>>> So my interpretation is that we can only use flush_tlb_page() when we know the
>>> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
>>> there previously because we dropped the PTL before flushing, so we have to use
>>> flush_tlb_range().
>>>
>>> I vote for changing this to flush_tlb_range(). Alternatively, if others think
>>> I've misinterpreted the spec, then we should improve the spec and fix
>>> flush_tlb_page() to conform.
>>>
>>> Thanks,
>>> Ryan
>>
>>
>> Would like to add some additional context why its done this way.
>> A possible regression on x86 was flagged during LLM review,
>> ie. flush_tlb_range is costly compared to flush_tlb_page on x86 for
>> single page invalidation and also that flush_tlb_page
>> would correctly invalidate the page address even if its part of large page.
>> Please correct me if iam wrong here.

I think x86 has freed_tables=false, which is equivalent to arm64's
TLBF_NOWALKCACHE? So we also have that optimization for flush_tlb_page(), which
we lose for flush_tlb_range().

> 
> But then if this race is considered to be race, probably that doesnt
> matter as well.

Yes this is a race that should be extremely rare in practice I think. Personally
I'd go with flush_tlb_range(). But if others disagree, then suggest clarifying
the flush_tlb_page() spec and removing the level 3 hint from the arm64 impl.

Thanks,
Ryan

> 
>>
>  > 
>>>>
>>>> Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>>>> Cc: stable@vger.kernel.org
>>>> Signed-off-by: Linu Cherian <linu.cherian@arm.com>
>>>> ---
>>>>  arch/arm64/include/asm/tlbflush.h | 3 +++
>>>>  include/linux/pgtable.h           | 4 ++++
>>>>  mm/memory.c                       | 2 +-
>>>>  3 files changed, 8 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
>>>> index a05520d3a013..d318a1d4cf7b 100644
>>>> --- a/arch/arm64/include/asm/tlbflush.h
>>>> +++ b/arch/arm64/include/asm/tlbflush.h
>>>> @@ -66,6 +66,9 @@
>>>>  #define TLBI_TTL_TG_16K		2
>>>>  #define TLBI_TTL_TG_64K		3
>>>>  
>>>> +#define flush_tlb_page_any_level(vma, addr)			\
>>>> +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
>>>> +
>>>>  static inline unsigned long get_trans_granule(void)
>>>>  {
>>>>  	switch (PAGE_SIZE) {
>>>> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
>>>> index b920984c4c4b..727967ce2613 100644
>>>> --- a/include/linux/pgtable.h
>>>> +++ b/include/linux/pgtable.h
>>>> @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
>>>>  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
>>>>  #endif
>>>>  
>>>> +#ifndef flush_tlb_page_any_level
>>>> +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
>>>> +#endif
>>>> +
>>>>  /*
>>>>   * When walking page tables, get the address of the next boundary,
>>>>   * or the end address of the range if that comes earlier.  Although no
>>>> diff --git a/mm/memory.c b/mm/memory.c
>>>> index 7a0ed3a9ed2d..b0d84acd5e22 100644
>>>> --- a/mm/memory.c
>>>> +++ b/mm/memory.c
>>>> @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
>>>>  		 * the TLB yet. Flush before installing a new folio.
>>>>  		 */
>>>>  		if (mm_tlb_flush_pending(vma->vm_mm))
>>>> -			flush_tlb_page(vma, addr);
>>>> +			flush_tlb_page_any_level(vma, addr);
>>>>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>>>>  		folio_add_lru_vma(folio, vma);
>>>>  	} else {
>>>

