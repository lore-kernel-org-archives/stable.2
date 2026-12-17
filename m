Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471574;
	b=CXRmImnhBojmqjrXXyLxrCxxEX/lW39a/p12x7llWa8xumvAVMlDMkdFMIBUFHpMow1o
	 RYknVWNNL5iu+v5bUZ7WNjJQlsl6UE5IddO5Qc/EX5KezDMikkVwQ6CDX2zT4JhN4CYvp
	 cOBzfS9ZPlfNaXG/VDhFaWwhnYNuCQAbFXbblr0yhhzJ7FeCNDoLLwgi2hVj3k7RlGA0U
	 muwi43bQGC5ioAqHdc3Ap/YliSj0AIGohyfJZACk4Ia9B4J0mC1pU5aMJ1xfJWRqljY8b
	 H3iUsWveHIwgQau/Vod/9WM5pQBoV4HqbHDKnRiXvvQCtA4x99alQOTrJ6Wd4Eb8H1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471574;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OTXvuOvkMfmcUzhYy4s3AYyylP00Iij+w5q7q29eDwI=;
	b=uBgssHD0sTtTUDraFjLm+IuxCQ+cqkQwIHZbfWNLPcyShp1+c/Ni2tisCVLzAZiI9zlu
	 jAXLjyhiRSh80eMgdXSu/TvsZqhQQY9JRw3ejGKdHvreXcrw31mK72ylRmdJbrWMvYvuf
	 u7UjHKiA9QvvB0xVcQiS5wXIAfE7HYLb79/TsYVFCDXDGvYOnC2vEoSptqYEqKf1icdfU
	 MEAg0+ar1Gyb/z6hU/GKCIUhsF4srmdSnUslEF1UDyvX9I3NS44TXed/iSIoe/b17cay2
	 r1CtmuKFzsat+Xx+uYSQmM5xido5Ksqstdb1t1Z/ZbYC7RN49PPo4N+FCAYObvErgdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iehhbD22;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF59D606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF59D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iehhbD22
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=OTXvuOvkMfmcUzhYy4s3AYyylP00Iij+w5q7q29eDwI=;
	b=iehhbD22W4MKIZzIY9rR0usw7qwY2AYDnxJMv0FhkUdfQamgx715chsiGfl8Vu
	g7cY8/uFH7+ibBBGoNz2CH4ugM/VzZ9dpRDTcocSwmzMqtV4BFYLF8GvNJ15HT0O
	xVFx9Zf86rTBto9J4BSIkDv2EIzWRnPTuuZhlKJaYFM7M=
Message-ID: <f80d1086-5186-46bb-a9b5-6185143c5568@163.com>
Date: Thu, 17 Dec 2026 09:38:52 +0800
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
Subject: Re: [PATCH] mm/hugetlb: keep max_huge_pages when dissolving surplus
 folios
To: Muchun Song <muchun.song@linux.dev>
Cc: mawupeng1@huawei.com, sunnanyong@huawei.com, wangkefeng.wang@huawei.com,
 Longlong Xia <xialonglong@kylinos.cn>, David Hildenbrand <david@kernel.org>,
 Jinjiang Tu <tujinjiang@huawei.com>, Oscar Salvador <osalvador@suse.de>,
 stable@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>
References: <20261216083436.3532978-2-love_goo@163.com>
 <71614A1B-6D3D-484A-BE34-EBE4800B63E5@linux.dev>
From: john <love_goo@163.com>
In-Reply-To: <71614A1B-6D3D-484A-BE34-EBE4800B63E5@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v+kuPSNrxS7vOg--.42682S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXryxuF4kWr1ktFy7Kr4kJFb_yoW5CFWDpF
	y3G3ZxurWUXrykC3WIqF4qk3WUK3yUW3y8Zryxtw4fZrnIyry7KF9xXr1rWa4vvrW8GrWI
	gr4qqFyqgFn0v3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UYAp5UUUUU=
X-CM-SenderInfo: 5oryvsxjrrqiywtou0bp/xtbC7A-9NmsjPS+6VAAA3c


在 2026/12/16 17:56, Muchun Song 写道:
>
>> On Dec 16, 2026, at 16:35, john <love_goo@163.com> wrote:
>>
>> ﻿From: Longlong Xia <xialonglong@kylinos.cn>
>>
>> mainline inclusion
>> from mainline-v7.3-rc2
>> commit 267bede12d3b108ca29997ce280e927a570ec97f
>> category: bugfix
>> bugzilla: https://atomgit.com/src-openeuler/kernel/issues/TBD
>>
>> Reference: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=267bede12d3b108ca29997ce280e927a570ec97f
> I don’t know what you are doing here?
Sorry all — I accidentally CC’d the wrong people on a patch-related 
thread. Please ignore this email; no action is required. Apologies for 
the noise.
>> --------------------------------
>>
>> dissolve_free_hugetlb_folio() can remove a free folio as surplus when its
>> node has surplus pages.  In that case remove_hugetlb_folio() decrements
>> both nr_huge_pages and surplus_huge_pages, leaving the persistent pool
>> size unchanged.
>>
>> Updating max_huge_pages as if a persistent folio had been removed can
>> therefore corrupt the persistent pool target and underflow it when
>> max_huge_pages is zero.  Keep max_huge_pages unchanged for surplus folios,
>> including the vmemmap restoration rollback path.
>>
>> Link: https://lore.kernel.org/20260814083027.1419487-1-xialonglong2025@163.com
>> Fixes: cb402bbdabca ("mm/hugetlb: fix surplus pages in dissolve_free_huge_page()")
>> Assisted-by: Codex:gpt-5.6-sol
>> Signed-off-by: Longlong Xia <xialonglong@kylinos.cn>
>> Reviewed-by: Muchun Song <muchun.song@linux.dev>
>> Cc: David Hildenbrand <david@kernel.org>
>> Cc: Jinjiang Tu <tujinjiang@huawei.com>
>> Cc: Longlong Xia <xialonglong@kylinos.cn>
>> Cc: Oscar Salvador <osalvador@suse.de>
>> Cc: <stable@vger.kernel.org>
>> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>>
>> Conflicts:
>>     mm/hugetlb.c
>> [ OLK-6.6 still has dissolve_free_huge_page(struct page *page)
>>   instead of mainline dissolve_free_hugetlb_folio(struct folio *folio);
>>   the same adjust_surplus guards are applied to the 6.6 function. ]
>> Signed-off-by: Wupeng Ma <mawupeng1@huawei.com>
>> ---
>> mm/hugetlb.c | 6 ++++--
>> 1 file changed, 4 insertions(+), 2 deletions(-)
>>
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index 16e828e1c792..5e98980d7fb9 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
>> @@ -2448,7 +2448,8 @@ int dissolve_free_huge_page(struct page *page)
>>         if (h->surplus_huge_pages_node[folio_nid(folio)])
>>             adjust_surplus = true;
>>         remove_hugetlb_folio(h, folio, adjust_surplus);
>> -        h->max_huge_pages--;
>> +        if (!adjust_surplus)
>> +            h->max_huge_pages--;
>>         spin_unlock_irq(&hugetlb_lock);
>>
>>         /*
>> @@ -2468,7 +2469,8 @@ int dissolve_free_huge_page(struct page *page)
>>             if (rc) {
>>                 spin_lock_irq(&hugetlb_lock);
>>                 add_hugetlb_folio(h, folio, adjust_surplus);
>> -                h->max_huge_pages++;
>> +                if (!adjust_surplus)
>> +                    h->max_huge_pages++;
>>                 goto out;
>>             }
>>         } else
>> --
>> 2.53.0
>>

