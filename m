Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297826;
	b=sdOENrGp8jOSqn8qf8UXwMJEu8ikaQwacJHZo0FfVpWTLvOdb7XVxoLksMZZqvVMJJwy
	 oAE8SZSOcBaLzRVgQFX6e0ILyLLEDwHpmgZgqQ+iaplcQ7KT+7zZmPKLCZKY2YOQdQxWE
	 KAoZsz9+94gr9r7zmg7hst0rhOYSGU8O1ahRVBv7PFowXXbjH2rMiiKmCeL/WXTqH743F
	 PLIbRxKVH7tywbI7m2cFfgIS8SehxNQniXibo7GU/jfPONPOfO/PRJplHYFATrPPr22I7
	 WG/YqWJJHxxUcYwpln1AQE2fkREEopA4y8Vvz8dRtw2U2NH0sqj7gWwgSqxG/mpa0kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297826;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FqwA86o8S+aeP8RhfEUVnzTxfoPmwWNiQqqYaTyUbAM=;
	b=U8K5OyvpgSgHNHJgSLwBZCpqVYeGBOyg+biQueUF+A1rTdlc+u0oqilJKJGZMhhZJ/FO
	 EpC/MMnGqEtJlwOhZpX8izI25EQl7H7NYWO55alwZ3Bbn06PLq1wQ3JDKvMv7Mr4asdXq
	 O3agwYrjlmgOpxV1xc6Ti974cXG/ObANg26iKq45gUX77r7q5J3gKTwcgT3WewPPGix3p
	 zV1xClwTlc2LBK/z6RUfONL01LldTsUN0vrgBRT/TJijz/YetsQYFAWmsLBUH6OD9zokE
	 fNWaTSmhe1gLB/k93J8+xZ0FGf28DNdQqO1+OxXXe2AvdKM22ru88sn+k9A16rBQyMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tC0HD43q;
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A651606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A651606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tC0HD43q
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XWKOx+OABBYfyKx+/TTfznELQq8zUbSbE4DEuJ7Xr5Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797297823; v=1; x=1797902623;
 b=tC0HD43q4WbVltlDq5fdtPxtrA6kcY52tjZ3Zytkenp4S5Vmy4S8qe4mHkDKuFNBOgKNPcNH
 5AB0c1Brte76Bg+KUwxMGsQjg+8lScj8KETC3feh480H99EczQpy8DHwyvSyQLeXowL+rH0NjER
 0W2EXX/C356RUOuDpzYkkWNU=
X-Envelope-To: stable@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 0090a181a53d767f;
	Tue, 15 Dec 2026 01:23:43 +0000
X-Mizu-Trace-ID: 0090a181a53d767f
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:23:38 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, kasong@tencent.com,
	axelrasmussen@google.com, baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org, kaleshsingh@google.com,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, mason@kernel.org,
	mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev,
	stable@vger.kernel.org, weixugc@google.com, yuanchu@google.com,
	yuzhao@google.com, Kairui Song <ryncsn@gmail.com>
Subject: Re: [PATCH v2] mm/mglru: Fix a potential memory leak in
 reset_bloom_filter()
Message-ID: <ayCWmjCDllHxyzl4@fedora>
References: <20261214200839.47372-1-baohua@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214200839.47372-1-baohua@kernel.org>

On 12/15/26 at 04:08am, Barry Song (Xiaomi) wrote:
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
>     walker 1                          walker 2
>     ========                          ========
>     iterate_mm_list()
>       spin_lock(&mm_list->lock)
>       first = true
>       spin_unlock(&mm_list->lock)
>       reset_bloom_filter()
>         filters[gen] == NULL
>                                       iterate_mm_list()
>                                         first = true
>                                         reset_bloom_filter()
>                                           filters[gen] == NULL
>                                           filters[gen] = bitmap_zalloc()
>         filters[gen] = bitmap_zalloc()
> 
> Nothing points to walker 2's filter after that, so it is never freed.
> 
> Fix the race by using cmpxchg() to install the newly allocated Bloom
> filter and bitmap_free() to free it if another walker has already
> installed one.
> 
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> [baohua@kernel.org: Changed the title and implemented Kairui's suggested
>  fix using cmpxchg() and bitmap_free()]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
> 
>  v1 -> v2:
>  - Use cmpxchg() and bitmap_free() instead of moving
>    reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
>    This avoids a potential lock ordering inversion on PREEMPT_RT.
>  v1 link:
>  https://lore.kernel.org/all/20261212091933.58467-1-baohua@kernel.org/ 
> 
>  mm/vmscan.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..e4847142b566 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>  	unsigned long *filter;
>  	int gen = filter_gen_from_seq(seq);
>  
> -	filter = mm_state->filters[gen];
> +	filter = READ_ONCE(mm_state->filters[gen]);
>  	if (filter) {
>  		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>  		return;
> @@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>  
>  	filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>  			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
> -	WRITE_ONCE(mm_state->filters[gen], filter);
> +	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +		bitmap_free(filter);

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  }
>  
>  /******************************************************************************
> -- 
> 2.39.3 (Apple Git-146)
> 
