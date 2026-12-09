Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778513;
	b=sFzFh4KnE8xb7T3n83mnAlQ82RpgsQcFQdkqZp/JGOFDVIoKuJpuRIuV/vb6WC9nrr83
	 jDyItFYp9eDDvj2zE8EX4zc2zSBteeWwEAFvuQtRBtNp2+ueKmUGYIkpwzFcUUJJBhLWH
	 764X0DKPMyIXu/OsyzsniJ/gdX3WjFjB041c2c2zvqD8vFjvthAGIYfLn4D+JI5Sn5y/k
	 Xxyho0kUsKLMff9xSADRAmuF8V7yliixL6IkqvvRnSE/Ms+mmiY10dJfJenlrmb83TQqS
	 j4s3kTPgB8zqHsQjLRZ6HU1FYhr63I/YT2gk8k/zP1+z5TradD2ikja0oqmRY6fpQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778513;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=js9/o81rF9KgRNpOd8DwVGA/1JDZmMFuqj59wP4Kj1o=;
	b=cIe0K//RQns7DnqFGpoJVgOucjICXjFHag2FT3ckA4oCmv3IdIIEHGQ41tHDBjwITbFM
	 bDhjL5pv2baLBDTgwi52P2YpK1+NrpGUKnyEi50Oo1ES+Lgxyw6dzqIXVG62p0A3B7Bkd
	 9zYltWj+lgCjQOXAAWvmK/0xgOEWeWn+Ds1jcFZNnx/8iiIzu4X0U7aVYhrbEsceMZLrU
	 abk+lhX3mdi3Ana22Qj5Ujdw/UB0MyAVRMVdGlhr7V/mABDkU5RDM7fBwc20Rx8qHnrzs
	 +kx2SI/8uS7u9VfMp9bFNiYo8bE1rqo4JOwxRDLc7kH181//piUHriuA5JC2cLPuS8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VrVJDwAd;
	arc=none smtp.remote-ip=95.215.58.181
Received: from mta1.migadu.com (out-181.mta1.migadu.com [95.215.58.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C2B606A320
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 01:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C2B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VrVJDwAd
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2TazF6rCi2dMjDIy484qFbR4otxNpy2PuGensMg5cY0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796778509; v=1; x=1797383309;
 b=VrVJDwAdwmIn6hQcXJ6uGPsYyC61XhqxWZ7npYcFtR/OkAEAkE+QPybs8fXwqiGozm57P0su
 O7r5skUuB8MBGip9hOfqIHZ80p0zLzAeaOcOfOUzBWiNUs8azMq1MmMioNay/QN3JanB28xZOYx
 dD2Xfiw5CL3MXCQ9Czgszpuo=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4b03fc1297020e8c;
	Wed, 09 Dec 2026 01:08:29 +0000
X-Mizu-Trace-ID: 4b03fc1297020e8c
X-Migadu-Flow: FLOW_OUT
Message-ID: <a1328b2d-e5c5-4ce9-9494-87371ac6d547@linux.dev>
Date: Wed, 9 Dec 2026 09:08:24 +0800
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
Cc: hongfu.li@linux.dev, linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
Subject: Re: [PATCH] mm/hugetlb: always wait for free_hpage_work in
 test_pages_isolated()
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Ge Yang <yangge1116@126.com>
References: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
 <2c17745e-e5cd-43ad-b8a8-4e6c81ded7db@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <2c17745e-e5cd-43ad-b8a8-4e6c81ded7db@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 12/8/26 21:27, David Hildenbrand (Arm) 写道:
> On 12/8/26 14:15, Hongfu Li wrote:
>> From: Hongfu Li <lihongfu@kylinos.cn>
>>
>> wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work)
>> when hpage_freelist is empty, but free_hpage_workfn() calls
>> llist_del_all() first, which leaves hpage_freelist empty, and only then
>> walks the detached chain, restoring the vmemmap and freeing each folio
>> with cond_resched() in between. The list gives no indication that the
>> work is still in progress: while the worker is walking the detached
>> chain, hpage_freelist stays empty and the folios are neither in the
>> hugetlb pool nor in the buddy allocator.
>>
>> test_pages_isolated() can therefore run in that window, find
>> PageBuddy(page) == false for the folios that are still being freed,
>> and fail with a spurious -EBUSY. cma_alloc() then returns NULL although
>> the memory is already free.
>>
>> Flush unconditionally; flush_work() returns immediately when the work
>> is not queued or running.
>>
>> Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
>> ---
>>   mm/hugetlb.c | 3 ---
>>   1 file changed, 3 deletions(-)
>>
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index a0f25fbb1a74..6264a0495a0d 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
>> @@ -3058,9 +3058,6 @@ int replace_free_hugepage_folios(unsigned long start_pfn, unsigned long end_pfn)
>>   
>>   void wait_for_freed_hugetlb_folios(void)
>>   {
>> -	if (llist_empty(&hpage_freelist))
>> -		return;
>> -
>>   	flush_work(&free_hpage_work);
>>   }
>>   
>>
>> ---
>> base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
>> change-id: 20261208-for-hugetlb-patch2-531c0845b3e1
>>
>> Best regards,
>> --
>> Hongfu Li <lihongfu@kylinos.cn>
> It's probably best if you send multiple hugetlb fixes in one series. Easier to
> track.

Thanks, will do. I'll group the hugetlb fixes into one series next time.

-- 
Best regards,
Hongfu

