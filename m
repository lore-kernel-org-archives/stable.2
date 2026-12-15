Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337046;
	b=mfTu9EO1ZqbSTs/+tDZbtwrXIWrPjTj5Xz1VWtDWobA0ChoziXaOINKAqeaJjrJxVSF9
	 2qaVcgY92CKRFqFvScqrU9beKWt7CeS7vjlQu2BcNgne7BPtjXR+aogUx4eO8Ers29cuS
	 u7SOB2+8mtuW78X4ooT1Up9EHCRMPwLa3KK2gTp2ygrDDvPn8o4rvYZpX5gv5hjdUlXXE
	 sV85U2hsy5SvquXfh/EwugioKZv7MArg7bLPGu/0m3cyw6p5dhq4I4BT6SHU+/JANxxv0
	 S4OqHtqVjMmZ7c7t9Pz6uBpQFqK3lNsijtj1b+DZTKIzr7pqKY5rlkVK0utaBrxyqBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337046;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kDYqX0grEwV+mzaJHybJxWtd1zmrzb5+zR7GeEC6ryg=;
	b=YUqTrVqJTPB1mr3h4ZKhyRrbCiUsUrpvLYDsbK5cZ+PJOuJZZ46bXB8JOioq2wuv4P/g
	 70kq3ow/e6IAOybJJZsvDnreQOG8DcioGjH0E81IpB3aoWkyx8DtuRlltxH1fcXfip471
	 d238C9q7KMvF6xTBPok/NNk3/yRu1JSC/SA69XoQYrzQw3pPlaWzu7YLLqKL+jSwt0cGG
	 XnNIBruLT4jXzKDZbk8uxZsMkjo55o+lXPUb4J2WQZB8ioA0jLgtZonhZi0Le8e5MCsfN
	 4Jxgc04+Lmy8vsek+3NsM7oL7L27BlO22jcYWRPRQXkZin1WKGxh4g+/resthfZTuuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QmahzzLU;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21010606A32F;
	Tue, 15 Dec 2026 12:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21010606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QmahzzLU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AE550497;
	Tue, 15 Dec 2026 04:17:22 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 83F0D3F86F;
	Tue, 15 Dec 2026 04:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797337045; bh=RhVbq/AH2vIsTV7mkhy1Qu9OSVztljBBEt8ky5w0a7g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QmahzzLUnSGInfFFPOdcvIm6A30QVVtKWPfINM6bFuniFm316XhY3u1EPeX0YlIey
	 b1TKvEII0bFWKlv2xyaHko8gawDx+igALf1ocrt7A9R6UZxhrDisWEa9L7+904idcc
	 AGvimoVNJNu+RbQMDzHgUuaiUBJC9wMMzWEC/4lQ=
Message-ID: <1a52cbcb-38db-4776-aa15-2ed8db3c61d3@arm.com>
Date: Tue, 15 Dec 2026 17:47:17 +0530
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
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>, Linu Cherian <linu.cherian@arm.com>,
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
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 15/12/26 5:41 pm, David Hildenbrand (Arm) wrote:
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

We will still flush on a single page range. But without a TTL hint. I am not
sure what is the overhead of that.


> 

