Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336672;
	b=hiRXpyT0prZb8cz7xZ1SbRiwIGB2BAZrJ792JfhS6Jm8r4hr+L7QeE4S+2UoC2ZhV2VC
	 ooBjSbw+C/1MZ5meerhg5oput7BfOm5DNbC1rzLBSU8tsrPqk92o2A57taUECl7vVeLbx
	 tjNDHqyTuWzADk84v5s1/xWHpDQl0opGg6OjHoYBXA/nG/gQMF4XBKzuAFKnNQtwvqaTb
	 19tim/kODOU+zbeKmSzNFc/RiuBURwfQY0f6pyiWkH68tng0LvFkw0JozBUBvvcSeGnqp
	 Vit9rM14COtDcLRZBKl7ChkRNIHvdrfeYjLDjFj2GTuwWRQDGgplOD1sDRqd13JdmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336672;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WmCmJwQzYIng0WNvun60ISQDyeDMTXWH5nq+Vm/bed0=;
	b=d4uOYeAL1ERaUJ0tBfCUheSIG+ZPg/KelTLNh+YsuCAb1I03YD9r05mFjrtfQdwhWckJ
	 dBkk0Xrmy7+CGpYOQpjOfNHvVth2Hjajv0hDg6WcfKI6sk5OBRFzwjsuimjRGSoLU4vqK
	 giOI0Ry1TL3bA/xoj8+sJ1tX/+50X77I8qcqEyd6lBBzknCxTQWYKq0EGEWSQJvtpUcQ7
	 /WxyvAPCdA4wUdD3MeEckb3Itb69ZY/oLwFl21g9GhxJuZCJko/buYdf4K01sGlztny9D
	 BVMHcFZj5kTdl3fwrowZCdY38O9XBkM6ZKuaJ2JYy6hkcFpozO58Tj3wAOmSvbN/0/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xca+j4ws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C6C606A31D;
	Tue, 15 Dec 2026 12:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xca+j4ws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A251F00936;
	Tue, 15 Dec 2026 12:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336672;
	bh=WmCmJwQzYIng0WNvun60ISQDyeDMTXWH5nq+Vm/bed0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Xca+j4wssWfWAdNDvuXkLc7MrwwNet2Eo+pPiJtoirCwdg7mkxYjyvBOUbkykBOFw
	 /+plrIcU1mjYsnC0l8MIV+/Rp/QZwqUUWtJ4L+007VJqWLYL5A9XcnyPPCmYGtcHIU
	 pszPEY1iEMvr77/IHWZBjN6VOrns5LYd0y2+0fcCpHd0ZQG1O1m00xaABgN2Pm5gDB
	 NqROZVByCt5xrzpvU64LlNQpcLqE0DEYtQTPmuVMGxClsgBbEwLim7KDWM4HCG1cqd
	 ZJd/IWm2A6QGzd++jugwRDWec+Q21lDzIbmPCbDpmxuJp3OazRMbCw+xFPadBZvdHC
	 vMv44CAYdDtqw==
Message-ID: <0e35f308-31e0-47fc-b2d2-45601d46209f@kernel.org>
Date: Tue, 15 Dec 2026 13:11:05 +0100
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
To: Dev Jain <dev.jain@arm.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Linu Cherian <linu.cherian@arm.com>,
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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <eb7e1ff8-c9e1-44c7-87e3-976ecbe333f1@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 11:07, Dev Jain wrote:
> 
> 
> On 15/12/26 1:42 pm, Ryan Roberts wrote:
>> On 15/12/2026 06:56, Linu Cherian wrote:
>>> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
>>> flushes pending TLB invalidations before installing a CoW folio, but
>>> uses flush_tlb_page. On arm64, that issues an invalidation with
>>> a level 3 TTL hint. This can go wrong if the old entry was at the L2
>>> level (block mapped).
>>>
>>> Use flush_tlb_page_any_level for this fault path, which defaults to
>>> flush_tlb_page for other architectures and flush_tlb_range for arm64.
>>
>> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
>> implementation is wrong, or it is incorrectly spec'ed for this job and we must
>> use flush_tlb_range() for all arches.
>>
>> I was the one who added the optimisation to the arm64 implementation. From the
>> generic docs at Documentation/core-api/cachetlb.rst:
>>
>>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
>>
>>         This time we need to remove the PAGE_SIZE sized translation from the
>>         TLB...
>>
>> So my interpretation is that we can only use flush_tlb_page() when we know the
>> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
>> there previously because we dropped the PTL before flushing, so we have to use
>> flush_tlb_range().
>>
>> I vote for changing this to flush_tlb_range(). Alternatively, if others think
>> I've misinterpreted the spec, then we should improve the spec and fix
>> flush_tlb_page() to conform.
> 
> A PMD-sized pagecache folio can be mapped with a PMD-leaf when we read from a
> private-file mapping. A concurrent zap can come, then we write on this mapping,
> CoW will install a PTE mapped page.
> 
> So we should use flush_tlb_range().

That's not a scalable approach. What if we had PUD-sized folios, should we zap a
PUD range?

Simply because of a corner case scenario?

There must be a better way ;)

-- 
Cheers,

David
