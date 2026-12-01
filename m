Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139195;
	b=ZKXLehpKESHlyMlQv9SkAWW6avtsEDCW5KSJT9h2PEiphYqMdjrurzz4aMYfwVV/ClpO
	 kxRWzxZ4JSmZ9RPobk+i/qVxlEnaF+GOLAkahjGo0QlW4kpR3ZZZInaf0emO72X4Xwpqq
	 4jXYnvu3sBDIgnRuI7xFBicrsSTpd9xeixtOZ9DTDGOmlS3VadbbuSVUzVbwuYjpn82Jw
	 A1lMhIc/d33l+oqKdO6RB5DfO0xZd+9EH8wB2el8OgF+0Z0TNZSQsJ8qCEplEmAJOTCkT
	 iVbTcBL2YNTvWP9HTNrgA/jIgaMabieOikSWkaC6KEE0G6g1q3PX+yQpZxa1iNV6dCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139195;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=brs+42kgbgWMC16h2Pgf6Ol98Koe1lF0lbIu8bf6Qvk=;
	b=ola9rCq/1FDH5eYxb/CRsDTn5cJEwt1nlp3p+EF7xf/nXTI0i5rHM9J6pSOHTlNXQ5ZX
	 tFNk7257bXuak/Gv9HLKXQ30DDpjmHc6LWywSjirLyTTwTMwT6v59G1jvrrBqcWxWA3j/
	 mDG0BNXiQAsQUOJbYgZzD8cZ725NT4rj9t9TTxaMLHRSoxegjvhwxJPSoMYWtV3/aV+wb
	 /5RZ7p3R+FKFqaJDAVnnxqYAqHMPef38//rCZzMx23SyzpbZzGfbSKqwSVB9MVM9+lCSf
	 H5QMRKnMIzzA0dm59sZwKKc7AvZb/k7VXBdSDNaWL6IQX4PcTKT4agjxIYaJQDsyhGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icvrc6k0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9B6606A32D;
	Tue,  1 Dec 2026 15:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icvrc6k0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32D351F0182B;
	Tue,  1 Dec 2026 15:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139195;
	bh=brs+42kgbgWMC16h2Pgf6Ol98Koe1lF0lbIu8bf6Qvk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=icvrc6k0GChzGPK8nQ+Or3lyn47+JPucvEumw0Jw43uMvKf/Fh0gGPhNtsbTuKeq+
	 kT52N3jinF+2iuLTZip3aZ8kXXqY6X5eTibQe2jb+33c6orFm7gRAmFKaUP5/MdjsN
	 /y9pSse1sGq/4ZsxXnW2HY4SK2beXujXOcgGfzOedbi8GO9AoyaOA4yXNRm+Mrmkny
	 mY+7YDvVZiQB6btFAFjyZGBP/99w0roX8L824bfjj1Nr7vdrKxPAlA47+lofZE5GLz
	 vQ4ZDGYo+rz/Nx9/9PxgO5tWZBNsz40UHo8U9Yl+D4wFm8qpgwltlvGuoW06ixMxwk
	 P9PfXVo3q0H4g==
Message-ID: <87e84f86-87b8-47e9-ba19-f1ce41d14113@kernel.org>
Date: Tue, 1 Dec 2026 16:33:00 +0100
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
Subject: Re: [PATCH 4/4] RFC: mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
To: Zi Yan <ziy@nvidia.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
 Zhang Peng <zippermonkey@icloud.com>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>,
 Sasha Levin <sasha.levin@oracle.com>, Rik van Riel <riel@redhat.com>,
 Ingo Molnar <mingo@kernel.org>, Peter Xu <peterx@redhat.com>,
 Hugh Dickins <hughd@google.com>, Axel Rasmussen <axelrasmussen@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrea Arcangeli <aarcange@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org>
 <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
 <A4AA8719-376D-4AF9-BD12-0F0CCA49F68E@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <A4AA8719-376D-4AF9-BD12-0F0CCA49F68E@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

... coming back to this.


>> This can be reproduced easily by swapping out an anon memory range with
>> MADV_PAGEOUT, reading it back in, and swapping it out again
>> (MADV_PAGEOUT) while one thread keeps reading the range and another
>> thread writes to pages as soon as reclaim removed the folios from the
>> swap-cache. The first thread will occasionally read the old content.
> 
> Who would have thought about it? I also wonder why we never get a report
> for this issue.
> 

I am asking myself the same question. It's rather obvious how this can happen
once you know about the race.

>>
>> Fix it by reclaiming folios in batches of up to 64 folios:
>>
>>  (a) Lock each folio, check whether we want to reclaim it, and unmap it.
>>      Keep the folio locked if any deferred TLB flush is pending after
>>      unmapping it, otherwise unlock it right away.
>>
>>  (b) Flush the TLB once, and unlock all folios that are still locked.
>>
>>  (c) Lock the folios again, one at a time, to try reclaiming them.
>>      Activate folios that are still or again mapped, and skip folios
>>      that are under writeback or poisoned by now, or that somebody else
>>      holds locked.
>>
>> As others might map or unmap folios while they are unlocked, we might
>> now activate or reclaim some folios that we would previously have kept
>> or activated, which is fine.
>>
>> Keeping folios locked until the TLB flush makes sure that nobody can
>> remove them from the page-cache / swap-cache, copy them or start
>> writeback. Page faults will either wait on the folio lock, or find the
>> old folio and map it again, which is fine.
>>
>> Unlocking folios before trying to reclaim them makes sure that we never
>> hold more than one folio lock while performing I/O or waiting on the
>> filesystem.
>>
>> The idea of unlocking folios and locking them again using a trylock
>> before trying to reclaim them was inspired by [1] from Zhang Peng.
> 
> This solution makes sense to me.
> 

Thanks!

[...]

>> +static struct folio *staged_folios_next(struct staged_folios *staged,
>> +		struct list_head *folio_list)
>> +{
>> +	struct folio *folio;
>> +
>> +	if (staged_folios_empty(staged))
>> +		return NULL;
>> +	/* Collect more folios until we have enough or there are no more. */
>> +	if (staged->nr_folios < MAX_STAGED_FOLIOS && !list_empty(folio_list))
> 
> One thing to note here is that !list_empty(folio_list) can happen
> in the middle of phase (c), when pageout() splits a large shmem folio,
> and the code switches back to phase (a) and folios on ->flushed
> will stay unlocked longer. This is discovered by AI and I verified it.

Ack.

> 
> To make the code strictly follows the comment, you will want to
> add ->draining and set it to true at phase (c) and back to false
> at phase (a) and check it instead of !list_empty(folio_list).

Sounds good. I'll use "reclaiming".

>>  retry:
>> -	while (!list_empty(folio_list)) {
>> +	/*
>> +	 * We take folios from folio_list to pre-process them (lock, check,
>> +	 * unmap). Then, they move to the staged(unflushed) list, from where
>> +	 * they move to the staged(flushed) list after a batched TLB flush
>> +	 * and after unlocking them. If no TLB flush is pending for a folio,
>> +	 * it moves to the staged(flushed) list directly.
>> +	 *
>> +	 * We then take folios from the staged(flushed) list to actually
>> +	 * reclaim them, or to activate them if they are still mapped.
>> +	 *
>> +	 * So we pre-process folios from folio_list until we collected a batch
>> +	 * of staged folios, or until there are no more folios to
>> +	 * pre-process. Then, we perform a single TLB flush and reclaim all
>> +	 * folios of that batch, before we pre-process more folios.
>> +	 *
>> +	 * Once all lists are empty, we are done.
> 
> I wonder if you want to label the above three phases/steps and
> add comments in staged_folios_next() to clarify how phase transition
> happens.

Ack, will do. But this will need proper cleanups on top to cleanly split all of
that.

Thanks!

-- 
Cheers,

David
