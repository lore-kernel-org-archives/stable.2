Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233586;
	b=uC93paHbizFsSv2LtgJVegF8ddwgMPCMd1WLEK4GCqVuEsv26VExLZmi5zWXJQK81nF3
	 4BoEc9Dtk5B/lg5FvOiz3m+ucQA3jiJJy8m4+7thZf/5HPqXus+oPCaqIwZUNnxB9rnG9
	 qyMawiJL54UAuvTcreSXtQ9eWdIgN1oglBFJuEvanIY5I6qu0uVt2u1RdHhHF2WLo0TT2
	 qOCt+DJ9m+/nFLXflAIci1bXBEzGSIjkGeWHS1qKKmqSfmHQ08X7qYHaPQzJ3JSRhXBRX
	 yAwYztITfrYrf7SSf5T1FTuHm65qNuwK/cFuTDNZ9UxEKPSm6NiU5zn2iT2vZhRuzug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233586;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cb/x4ip/++6YsT3s2y2lTxU7lX2q4C5N0fFXja91YBg=;
	b=J0kWeXtkiza8ZBJTeZ6qMHeviHzxmyzvNXZoU7wcyqUKOeZ2VJFc8VWvXFOrtwzN00no
	 Zl6Gnx4l1QFInMCTBQ0PbUscy2z6IaIbsUgHTFVGMUrGRQ3kPYQeZDbuGwyiJ943HDtmu
	 Od4BZPIAndu+d5vZ3H/UDK83oM0KlybxiE5ORepXPdDbKChoV41wuGyiCXCQpZ2+11DNE
	 IrDFpSAZZJFssqtXFSfB0w/gTtbNPHaLDFXHZKWLqSN+QS5UTJ5G1Hm4EC1sI91JwE5M7
	 +61m4as+yK3i3XCredp06lUniS6Mzs3aJudmNKhlEKuQnpAjTaX6wNSeddc5O/t9yLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qHo8yDgH;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D259A606A31D;
	Mon, 14 Dec 2026 07:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D259A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qHo8yDgH
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797233574; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=cb/x4ip/++6YsT3s2y2lTxU7lX2q4C5N0fFXja91YBg=;
	b=qHo8yDgHeDnQfsYMMilobWH7FoUn0AT5d9IsNGz4ybMMuQ0WwSEuay0ZGyT9tl+Lohxh/XF2l1lKRN0JgI0YHyGSDNfqym18qwjpdAnq23Bo3C9U4BkbksF9Eace0zFxk9DIMrkQtlSV/bjesE81TqJZhfhuWPDtt5UMusLMvxY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XH7D8wJ_1797233572;
Received: from 30.74.144.164(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XH7D8wJ_1797233572 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 15:32:53 +0800
Message-ID: <433348fe-0aa6-4a5b-a3ae-b253bf82be69@linux.alibaba.com>
Date: Mon, 14 Dec 2026 15:32:51 +0800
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
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org,
 kasong@tencent.com, david@kernel.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
 weixugc@google.com, baoquan.he@linux.dev, yuzhao@google.com,
 kaleshsingh@google.com, mason@kernel.org, stable@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261212091933.58467-1-baohua@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261212091933.58467-1-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/12/26 5:19 PM, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
> 
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
> 
>      walker 1                          walker 2
>      ========                          ========
>      iterate_mm_list()
>        spin_lock(&mm_list->lock)
>        first = true
>        spin_unlock(&mm_list->lock)
>        reset_bloom_filter()
>          filters[gen] == NULL
>                                        iterate_mm_list()
>                                          first = true
>                                          reset_bloom_filter()
>                                            filters[gen] == NULL
>                                            filters[gen] = bitmap_zalloc()
>          filters[gen] = bitmap_zalloc()
> 
> Nothing points to walker 2's filter after that, so it is never freed.
> 
> The fix used here is to call reset_bloom_filter() before dropping
> mm_list->lock.
> 
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [Barry: Clarify the patch title to highlight the memory leak]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---

The allocation flags of bitmap_zalloc() don’t allow direct reclaim, so 
this fix looks good to me.

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
