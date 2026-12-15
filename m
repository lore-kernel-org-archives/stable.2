Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343566;
	b=Y4Th2PVR1buzs+0yIzOM23SXdx/LHnXck5CDr/JdOOB5oYfXbyKCuHtZAajKFDdGzswK
	 np7EWkc4wKeLS/VdwqiVL9ZRFCNfgv9PZm+LKo68b3T6rs5ZPmRur+lrSQ1/pk5YM694a
	 Jjg8yC5AfN1z5gr03/yg8VmSw/Qt31VrCsYhpAkrPXIfQ71ol6o8hQ1Uv8z4Lab5SLFtE
	 Jlfvw0vWh+IKm6VSGnV/OW4sXk6YVdKKANEB+gr7K4LFKle0uYGzsEhye3/Bwrs2mxsIy
	 /u72NeTJ9X4EdaP7FlTlnEoRQPkM7Z7Klnfrd4ok/SWKaX2p/lxsks9fRx+2kTijcAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343566;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uDlnPfSzFlFZk8NtQ7t1drnD0s/j0qp+G9vq3ELQR2w=;
	b=IzHijG7tLPFHH5PiHkgVl+jsbhKam2uqesydj65E5nWlg1KtBQiB6Mr0E/KCoQwrdi+I
	 s73HfTosc3KQEfCI3Qroj8aDc1VbVRFn07I0xTUEgknbSWmQxU6jvNjm1W5qHIcFKfJI7
	 AO0PIfMMmVLuUWrSdEnZq6TdEpsWsfGZhn10+VWmNw9GfdurdwY1Ns2a4CnDqTCitPD8w
	 z/8Hpgk1kWA5dAa4SPiec1yoGhshYs7C/36huop7xnfBzbpX7pBXkrvVIPLgSagrnoXKV
	 3dBJJtDeAYLjM1QklGYJbOiVnAeCeAYkHsh++pp3uwV9GE/ELiOTe5YI3KuqC0tmeig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f4t244YR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A0E5606A31D;
	Tue, 15 Dec 2026 14:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f4t244YR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CB64A497;
	Tue, 15 Dec 2026 06:06:02 -0800 (PST)
Received: from [10.0.138.98] (LRYFGMQP07.cambridge.arm.com [10.0.138.98])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A1B8A3F628;
	Tue, 15 Dec 2026 06:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797343565; bh=vsJLYauaUJT6JdeZgSwTgrLEmzkHXlIIJXs8mBt6gfI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=f4t244YRAThZzvpsou01EbuzscV4m/bAQipJlZHZ8EEFnC9UdZ9k7Z8Oowxm6AvOQ
	 W6MILNUVbBcDzMITT3qyvYRyI+nmoeyvriTrRsj8/29/nSj3OkemO/U2goGhDlGH89
	 p1btQ4lc4f6W6/eRhIR9qAtxeoNkqDHNt/UKeyho=
Message-ID: <93e2a779-e525-4b67-ab3c-265ee3069a89@arm.com>
Date: Tue, 15 Dec 2026 14:06:01 +0000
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
To: "David Hildenbrand (Arm)" <david@kernel.org>, Dev Jain
 <dev.jain@arm.com>, Linu Cherian <linu.cherian@arm.com>,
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
 <eb7e1ff8-c9e1-44c7-87e3-976ecbe333f1@arm.com>
 <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15/12/2026 12:11, David Hildenbrand (Arm) wrote:
> On 12/15/26 11:07, Dev Jain wrote:
>>
>>
>> On 15/12/26 1:42 pm, Ryan Roberts wrote:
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
>>
>> A PMD-sized pagecache folio can be mapped with a PMD-leaf when we read from a
>> private-file mapping. A concurrent zap can come, then we write on this mapping,
>> CoW will install a PTE mapped page.
>>
>> So we should use flush_tlb_range().
> 
> That's not a scalable approach. What if we had PUD-sized folios, should we zap a
> PUD range?
> 
> Simply because of a corner case scenario?
> 
> There must be a better way ;)

I'm not suggesting the range has to cover the entire PMD/PUD. You only need to
specify the PAGE_SIZE range, because that's the only bit you need to guarantee
to clear:

flush_tlb_range() spec:
  ...after running, there will be no entries in the TLB for 'mm' for virtual
  addresses in the range 'start' to 'end-1'...

flush_tlb_page() spec:
  This time we need to remove the PAGE_SIZE sized translation from the TLB.

I've optimised the arm64 implementation of flush_tlb_page() on the basis that it
only needs to target PAGE_SIZE translations, and is therefore different from
flush_tlb_range(addr, PAGE_SIZE), which invalidates translations of any size
that intersect the page sized region.
