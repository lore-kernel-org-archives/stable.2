Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322859;
	b=wPpBDPhTcqEQK8VCjtCetNK9yoN3p1AubcE0tuX3DRZsyRR7AfXygjyC02Pzu6Qmm334
	 FpkbRYNDtD1K2obD34yDvLF56//zJ6p9rREP+3kahbPIVTtRjwx95HyywWy6L3AeRbaAA
	 UsOULcHRxCUQf0BZKYPpkXom3qy179Ppv3SADb8lWZAYj/VrFPmIBn041gr2SdxYJbeAm
	 glVTWuvXjaDJWDFErterbHDX4TPSOcAZiA86wFJe/uRDqmYmw8uiivKAKyoy4/ZX2Y3sb
	 BqTmmcMOqHdmpetGSt/Bd50lGvpXIoQTL6pksmQSUlKZrwXMXw8HWsjEP+JSxflvnDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322859;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UZpWAbaYvJ5+jye0+Yga3AblYnre9dl07CM5VfXTVOY=;
	b=b97/ZDqJZ5k6aymPkhf9G3kkA4Yh2RH9v0qzzZyjNOjnYqUhogaiqc/IUp7UhH4PEVyS
	 D3N48IRjar4R6TsnuOAxtXttjeAGLwb/HzeI8YHEO2sqVKy0dizDMfmwuZYdHwcnAokZt
	 umpmwN6QHGbAcuWLn6cIThtWJeB1LLGbEigaMGbumEjslGtDUnpTtsCETjCofT9Eu4Cvr
	 XhcDM5N7GBbHG/f2hP5NK9rC4wtwBWhItQzRlp5bxj5pKER3QZUpVrZs9xcWvp8zk4Jw8
	 e8W11AL/zvYwz6whYdKsfs2d6Tcyd4Ib27YCiEMrhn+0LxIJQy0oMzpEBmbHxq6ztgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GD3hYS+8;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6960606A31D;
	Tue, 15 Dec 2026 08:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6960606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GD3hYS+8
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3E5021477;
	Tue, 15 Dec 2026 00:20:55 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 32CC43F86F;
	Tue, 15 Dec 2026 00:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797322857; bh=gB+Bqk8FFA7WbjOxzOdt/GfRJzg71tQrllB0ASwACt0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GD3hYS+8Mfbv9DXnl6kdU3Jw7LXVJhK9Q6mCYQHUYRhpGRb9iZasznIE+u0Ka98rq
	 LjyLF1EMXDkJ0CZLuDqZ/DOSlqWGyVJDLJSHHbwzEdgpxZonlgkEpMywecbtDgObEb
	 qbZX2/3xZ9rKzrtwgbI7Fi00LjqBhnXSoGoK40Ow=
Message-ID: <8a8eeace-e70d-442f-8017-04b6099a7aee@arm.com>
Date: Tue, 15 Dec 2026 08:20:52 +0000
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
Subject: Re: [PATCH v1 01/14] mm/migrate_device: flush the TLB before dropping
 the PTL to split a folio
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
 <20261214164156.176202-2-ryan.roberts@arm.com>
 <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 21:38, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
>> migrate_vma_collect_pmd() replaces present PTEs with migration entries
>> and batches the TLB flush across the PTEs it collects. Normally it
>> flushes before releasing the page-table lock. If the walk encounters a
>> large folio, however, it drops the lock to split that folio while a
>> flush for earlier PTEs can still be outstanding.
>>
>> A concurrent zap can clear one of those migration entries without
>> waiting for the locked source folio. Since the entry is non-present,
>> clearing it does not itself require a TLB flush. A subsequent fault can
>> then map a different page at the same address while another CPU can
>> still read from the old page through its cached translation. This
>> effectively breaks coherency and applies to at least x86 and arm64,
>> (presumably all architectures are affected). Additionally, on arm64,
>> installing the new mapping can also violate the architecture's
>> break-before-make requirements.
>>
>> Flush the collected range under the PTL before dropping it in either
>> split path, as the normal exit already does. This ensures that a zap
>> taking the same lock can remove a migration entry only after the old
>> translation has been invalidated. On retry, start a new batch at the
>> address of the folio that required splitting.
>>
>> CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
>> ========================   ======================   ====================
>>                                                     VA -> A cached
>> migrate_vma_collect_pmd()
>>   Replace PTE for A with
>>   a migration entry.
>>   Drop PTL to split a
>>   later folio. TLB flush
>>   for VA still pending.
>>                            madvise(MADV_DONTNEED)
>>                              zap_nonpresent_ptes()
>>                              Clear migration entry.
>>                            Subsequent access faults:
>>                              do_anonymous_page()
>>                              Map VA -> B.
>>                                                     Load VA using stale
>>                                                     translation VA -> A.
>>   Flush collected range.
>>
>> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
>> Cc: <stable@vger.kernel.org>
>> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
>> ---
>>  mm/migrate_device.c | 28 ++++++++++++----------------
>>  1 file changed, 12 insertions(+), 16 deletions(-)
>>
>> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>> index c2c5dbe603d8..dd03f6a6f667 100644
>> --- a/mm/migrate_device.c
>> +++ b/mm/migrate_device.c
>> @@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>>  
>>  		if (ret == -EAGAIN)
>>  			goto again;
>> -		if (ret == 0) {
>> -			if (unmapped)
>> -				flush_tlb_range(walk->vma, start, end);
>> +		if (ret == 0)
>>  			return 0;
>> -		}
>>  	}
>>  
>> -	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
>> +	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
>>  	if (!ptep)
>>  		goto again;
>>  	lazy_mmu_mode_enable();
>> -	ptep += (addr - start) / PAGE_SIZE;
>> +	start = addr;
>> +	unmapped = 0;
>>  
>>  	for (; addr < end; addr += PAGE_SIZE, ptep++) {
>>  		struct dev_pagemap *pgmap;
>> @@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>>  				if (folio != fault_folio)
>>  					folio_get(folio);
>>  				lazy_mmu_mode_disable();
> 
> I have a very similar fix pending here. I don't have the hung above.

Sorry not sure what you mean by "don't have the hung above"?

> 
> In my variant, I set "unmapped = 0;" whenever we flushed the TLB, so we can skip
> the flush_tlb_range() later.

So does my version; after a tlb flush, we "goto again", which sets unmapped=0.

> 
>> +				/* A zap and refault can replace our entries after unlock. */
> 
> And here (and below) I have:
> 
> +                               /*
> +                                * Once we drop the PTL, the migration entries
> +                                * can get zapped without a TLB flush.
> +                                */
> 
> (I think this is clearer)

Yeah fine by me. I'm happy to drop this if you already have a similar fix.

Thanks,
Ryan

> 

