Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894628;
	b=BSI1tJtDMK1JSQSU69mmtIJYs2Xzac/psZjVrWhnkdG5cWAdtFHOd56o4xvUshn4pzCw
	 J8omJeuJVEYTjegyhKs7aiFaNQWUsiV7sTEfNRFHWVlx6X4rKtDWMUiifEhXQsZ3Jpc2p
	 MEtLs5IO43tLhPYqzF/6e3MTiKAufO9bfv7/p8N5EH0PLNC5UCiWsH7i3wjg7+VVVeYG4
	 BM50Lf3ILCq1+dqTAkE5CK1E9qS0JWIbHOj5IVF2pIJN4RdlTWYVkHNZIoi5CKvPkRYpt
	 C0p7L5yj9Bcg3IVVC6y1WoqpveA9iEtZQgIMs9xYSacwTedokkgH+QfqOj8CcZxPwDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894628;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=piAVvcqAs8cQa1f7kMApsKk+mrUT7UDFpiINbReZIJ0=;
	b=xplo9ilcqHaqm3hxyX1Ov3NSp6iIkmLK+R7IIa/PghPCMrn/8JgoGiuQDRiXRt0Z0un+
	 NSMfrdF8M7xf9C7qDz732jjzqOw82cU03OqtOwTCa5AOohbtn4/MNbinJGod2/S7NNs0E
	 lBPXbYqXbiw9UAD9CTlGrnFxYv3M3hofjyFl9HlMZ+oeQvp1X1IN8dqJWWd3IQGFAJXe9
	 hvdxVlaMHxsfAdKl/z6mt4l7cvz4pYl9wStyHBqBN0Ypkhsn6P/6Cs4Xqdjls36KAO1+S
	 nHdbo+DJs10vbs+lU2y+kSSKVywG0Q9Z/E4Dt2aVQmqWbR2utl2BSRb01kURFdORpoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=MChXE6cL;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73507606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73507606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=MChXE6cL
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=piAVvcqAs8cQa1f7kMApsKk+mrUT7UDFpiINbReZIJ0=;
	b=MChXE6cLlo0MT4DFazOt3YXqSBYg2j0EJiPbRNwMd4kZNUt0C6FOQS64qE71A8vP7ov9z1JAk
	S++SVLW4SqJenFa7n5iVfkvDE1ej7rdgu1dByTgoL4UqSP1uBOIrwDXwK04jLOvwOA7u4f+9Il4
	Np0vD+2yO0mJREEow+pFYaI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jlS071Fzvz1prLr;
	Thu, 10 Dec 2026 17:22:15 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id EB58F20333;
	Thu, 10 Dec 2026 17:23:43 +0800 (CST)
Received: from [10.173.98.82] (10.173.98.82) by whupemk100004.china.huawei.com
 (7.152.185.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:23:42 +0800
Message-ID: <050187b4-7115-4014-91c9-9a2587b2f146@huawei.com>
Date: Thu, 10 Dec 2026 17:23:41 +0800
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
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
To: Andrew Morton <akpm@linux-foundation.org>, Muchun Song
	<muchun.song@linux.dev>
CC: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
	<osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>, David Hildenbrand
	<david@kernel.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>, Joao Martins
	<joao.m.martins@oracle.com>, <linux-mm@kvack.org>, <stable@vger.kernel.org>
References: <20261205121205.83068-1-songmuchun@bytedance.com>
 <20261205173355.b23201f43437ce8a182a7d27@linux-foundation.org>
 <E5A4AC14-C85D-4FF6-8C1B-878AF16F5E16@linux.dev>
 <20261205191252.7d9d0b3b2d15b00cef8aefe0@linux-foundation.org>
Content-Language: en-US
From: Miaohe Lin <linmiaohe@huawei.com>
In-Reply-To: <20261205191252.7d9d0b3b2d15b00cef8aefe0@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemk100004.china.huawei.com (7.152.185.74)

On 12/6/2026 11:12 AM, Andrew Morton wrote:
> On Sun, 6 Dec 2026 10:26:05 +0800 Muchun Song <muchun.song@linux.dev> wrote:
> 
>>
>>
>> LGTM. But some nits bellow.
>>
>> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> 
> Thanks.
> 
>>
>> I think these comments were generated by AI, so they're not very concise. I feel
>> we should rewrite them.
>>
>> This information is suitable for commit message, but it seems a bit too clunky
>> to put directly in the code.
> 
> ok.
> 
>>> + * Context: The caller holds mf_mutex, and either a reference on @folio or
>>> + * hugetlb_lock.
>>
>> We usually use lock-assert. We only use comments when the code can't express it.
> 
> yup.
> 
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mm/memory-failure: don't leave a filtered HugeTLB page poisoned
> Date: Sat, 05 Dec 2026 14:50:00 -0800
> 
> When hwpoison_filter() rejects an error in a HugeTLB page,
> memory_failure() returns -EOPNOTSUPP but leaves the page marked as
> poisoned.
> 
> The filter rejects a page when a tester has used the hwpoison-inject
> module's corrupt-filter-* debugfs files to limit a memory failure test to
> one filesystem, one memcg or pages with certain flags, and the page is not
> one of those.  Nothing else registers a filter, so only such tests are
> affected.  Found by reading the code.
> 
> Depending on where the error was, the folio stays poisoned, or a tail page
> still has PG_hwpoison set when the folio is later freed to the page
> allocator.  free_pages_prepare() only refuses a PG_hwpoison page at order
> 0, so that page goes onto the free lists.  When it is later allocated, a
> kernel with page checking enabled (CONFIG_DEBUG_VM, init_on_alloc,
> init_on_free) quietly discards the allocated block and retries, so the
> memory is lost.  Other kernels hand the page out with PG_hwpoison set.
> 
> The filter paths undo hugetlb_update_hwpoison() with
> folio_clear_hugetlb_hwpoison().  That function is for a folio which is
> being freed to the page allocator: it moves PG_hwpoison to the raw error
> pages, and it does nothing if the folio's vmemmap is optimized or
> HPG_raw_hwp_unreliable is set.  Add hugetlb_undo_hwpoison(), which removes
> what hugetlb_update_hwpoison() added, and use it at both places.
> 
> A/B testing result: the same hwpoison filter rejected injections into four
> distinct HugeTLB folios on adjacent A and B kernels.  On A, injections
> into the head of both a free and a mapped folio left KPF_HWPOISON set.  On
> B, the head flag was clear after those injections.  Tail injections did
> not leave the head flag set on A, so the observed A failure concerns the
> head cases.
> 
> Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Cc: Miaohe Lin <linmiaohe@huawei.com>
> Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
> Cc: Oscar Salvador <osalvador@suse.de>
> Cc: David Hildenbrand <david@kernel.org>

LGTM. Thanks both.

Acked-by: Miaohe Lin <linmiaohe@huawei.com>

Thanks.
.

