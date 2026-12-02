Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244039;
	b=EDt9jPZGQqss4VoGZPmBmSxxWInJIgYIY7tSGTdPBA/XLw5r2BRgSHZsGGZ1GWUVqAws
	 Ue/Jjdr2Hf4tL2VJKZdWDz1k4wvDiWP3A2YNvX++lrajwgqNsMdVckQWnLC+hXhD14Fh8
	 vrnIbrFEKTQGoEEWrf3OOtYRjGKGWVdu2Cf6rRdrSHO90V7cf8zZs0iH1FMLwoV9WkGml
	 ARuOHFyU2xFqdtKE82aIyF/kew8vStusMkEUac8mnx4/XW6lqvZNg33xX1TXKJj+PhYmC
	 f5lyVwM2sWIKTdAA2vuuAwo6fgBs4jSZHJ812T8bjRwpu8scyCxoHSfjQsgzUThDF2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244039;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ayVylKLWwAyFosB/Px4N4zueQd8GWhoPzubC9Um+wPo=;
	b=jJCP8UD6gR1vKwl7o/Nn2pY8JyeMOjQlL/wTntUATV7oeKtyw0PPS8lzPJG2bRUJsJ3M
	 1N/igtEqYX+To1LsF8Pt7h8+mQR73KxSiJOuh82lHaBcywniM1uu7vv3/uYqj6R2DqHYw
	 R0v1c7Axw+D+EjiRCFc+cdDXYSxB4PpOt3twM9t/YU/eAxIwdjdAQIK4uno9BJj608AqS
	 lyNrhO71wmAyjMLFcxJzh2TXkDgF6aW7ENXJ9s3zIcj+Z3rWtw5mSmzwfDAN9p/3PQjB+
	 WiwuL0pjhzfgyGWDhRGyQMHAfNNst9Anle6rm+PyQA3oH3eBIBRtcJC92knuZaw9m1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F63DH2dy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E583606A322;
	Wed,  2 Dec 2026 20:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F63DH2dy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3DE31F00926;
	Wed,  2 Dec 2026 20:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796244039;
	bh=ayVylKLWwAyFosB/Px4N4zueQd8GWhoPzubC9Um+wPo=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=F63DH2dyaxyMKBB7CpEe2IdgcI/om3u2c1Nn/cEWN4vIVs1GnlDEiEBYu9kB4HJ10
	 EG8chco4W93ScnOA23IGfW/NjHqA2KjCduPtrfPaSR5R70zFsJt/o5LCoL8k0kI89t
	 SkypPRXc6lnv9fRnLgWuiOvdtJWIBi/FuLWCBJvupkQlCWhNy4hJMUecrmN15XRLzv
	 5HrG7Yrmr5B9CggjPVmjEEMI0MUUh+VBz2vBrkvaGA6UGNY+ArBSZQ1sU/TdJNpxyq
	 b0IHWuiJNr79fQsP8MG6U2tqxRvbhAdNrTisFHFGBQEQIsg9/EnMymtXt4upjzFoJz
	 0dGjKvPlgTPhA==
Message-ID: <5f0bc679-13e5-419a-8617-4a9b278ae0f1@kernel.org>
Date: Wed, 2 Dec 2026 21:40:25 +0100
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
Subject: Re: [PATCH v2 1/2] mm/rmap: don't defer TLB flushes when unmapping
 lazyfree folios
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
 Zhang Peng <zippermonkey@icloud.com>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>,
 Sasha Levin <sasha.levin@oracle.com>, Ingo Molnar <mingo@kernel.org>,
 Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
 <20261201-file_folio_flush-v2-1-994d587aec8e@kernel.org>
 <axBw6dh91lciMtgG@gremlin> <5169e528-41fc-4c15-b34a-4ea037f47909@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <5169e528-41fc-4c15-b34a-4ea037f47909@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 21:36, David Hildenbrand (Arm) wrote:
> On 12/2/26 20:49, Lorenzo Stoakes (ARM) wrote:
>> On Tue, Dec 01, 2026 at 05:25:05PM +0100, David Hildenbrand (Arm) wrote:
>>> When reclaim discards a lazyfree folio, it clears the PTE but delays the
>>> TLB flush. Until flushed, mapping a new folio into the now-none PTE
>>> can leave some CPUs still reading from the old folio while others
>>> already write to the new folio.
>>>
>>> This is hard to trigger in practice and would mostly look like a weird
>>> use-after-free bug in an allocator that uses MADV_FREE, but it can be
>>> reproduced reliably with three threads pinned to different CPUs:
>>>
>>> (1) Thread A populates the pages, MADV_FREE's them and then
>>>     MADV_PAGEOUT's them.
>>> (2) Thread B reads all pages to keep TLB entries cached and verifies the
>>>     content of pages published by thread C.
>>> (3) Thread C waits until mincore() indicates that a page is no longer
>>>     present, writes a new value to it, and publishes it to thread B.
>>>
>>> Thread B can then read the old value after the new folio was mapped and
>>> the content updated.
>>>
>>> One way to handle it would be adding conditional flushes to
>>> do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY and
>>> UFFDIO_MOVE ... essentially anywhere we install new anonymous folios,
>>> which would mean that these places flush quite frequently on concurrent
>>> reclaim.
>>>
>>> To perform targeted flushes, we'd have to keep some PTE markers behind,
>>> which is also rather nasty and not an easy fix.
>>>
>>> So let's not defer the TLB flush for lazyfree folios, which includes
>>> folios in VM_DROPPABLE mappings.
>>>
>>> To avoid flushing if the folio was redirtied or has additional
>>> references, perform all non-deferred TLB flushes only once we know that
>>> we won't restore the PTEs, right before removing the rmap.
>>>
>>> The downside is that we no longer batch TLB flushes when discarding
>>> lazyfree folios, which harms performance, but is the right thing to do
>>> for now.
>>>
>>> Fixes: 854e9ed09ded ("mm: support madvise(MADV_FREE)")
>>> Cc: stable@vger.kernel.org
>>> Acked-by: Zi Yan <ziy@nvidia.com>
>>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>>
>> Lazyfree seems like yet another silly edge case thing we shouldn't have done (or
>> maybe should have done better :)
>>
>> But anyway, LGTM so:
>>
>> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> 
> Thanks.
> 
>>
>> But see below, claude came up with a thing about contpte when restoring PTEs.
>>
>>> ---
>>>  mm/rmap.c | 14 ++++++++++++--
>>>  1 file changed, 12 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/mm/rmap.c b/mm/rmap.c
>>> index 038435994b99a..7459722d22d9f 100644
>>> --- a/mm/rmap.c
>>> +++ b/mm/rmap.c
>>> @@ -2218,6 +2218,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>>>  	struct mmu_notifier_range range;
>>>  	enum ttu_flags flags = (enum ttu_flags)(long)arg;
>>>  	unsigned long nr_pages = 1, end_addr;
>>> +	bool flush;
>>>  	unsigned long pfn;
>>>  	int ptes = 0;
>>>
>>> @@ -2243,6 +2244,7 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>>>
>>>  	while (page_vma_mapped_walk(&pvmw)) {
>>>  		nr_pages = 1;
>>> +		flush = false;
>>>
>>>  		/*
>>>  		 * If the folio is in an mlock()d vma, we must not swap it out.
>>> @@ -2329,11 +2331,17 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>>>  			 * architecture must guarantee that a clear->dirty
>>>  			 * transition on a cached TLB entry is written through
>>>  			 * and traps if the PTE is unmapped.
>>> +			 *
>>> +			 * If we don't defer the flush, we flush only once we
>>> +			 * know that we won't restore the PTEs below. We never
>>> +			 * defer the flush for lazyfree folios: if we discard
>>> +			 * them, the PTE will be none, and a page fault could
>>> +			 * map a new folio while stale TLB entries still exist.
>>>  			 */
>>> -			if (should_defer_flush(mm, flags))
>>> +			if (!folio_test_lazyfree(folio) && should_defer_flush(mm, flags))
>>>  				set_tlb_ubc_flush_pending(mm, pteval, address, end_addr);
>>>  			else
>>> -				flush_tlb_range(vma, address, end_addr);
>>> +				flush = true;
>>
>> Hmm it's like 'should defer' or 'should defer a little bit' :)
>>
>> But I can't see how the 'slight' delay does any harm and as the commit msg says
>> you avoid unnecessary flushes.
>>
>> Claude mentioned something though it says this exit case the 'not restore PTEs'
>> one can make contpte_set_ptes() restore a previously non-cont block as cont,
>> leaving non-cont TLB entries overlapping new cont ones.
> 
> That's arch code problems, and would be pre-existing. I'll ping some people to
> understand if something in arch code might need fixing.

Ah, now I get it, moving the flush after the set_pte_at restoration. In general,
arch code must properly handle the TLB when shattering/merging cont ptes, that's
not core-mm's responsibility. (we simply restore what was set earlier; if any of
that shattered a cont-pte, the arch code must perform the flushes itself)

-- 
Cheers,

David
