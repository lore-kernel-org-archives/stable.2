Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303049;
	b=qkYTGna3gvc0k7iqweTiMIDAPTvTW8j/brC/CpyX/9DbUMNCsC1pPoQJKd8IbmpGvQr4
	 YHb3bkKlzM3T8oafaTJVA9H/yH6ivKQncNho2f7njAAyuEct6FawzyhNfp6k2naL6IEg/
	 J14kaOnCuXh/LeX5/TorYc/ZCevMbDs4XEX3MZtYsL24c/HS/th9iMq/12j59ym6Vl8m2
	 xxbvbniFL6UYFLgMwNeGcpDr3aaaVhX3k68E9aD5Z5EIDJZ76txqA3MhpDlwyk1NQATvE
	 2XFu9PHAa+2ABrfG+DDBtmxagLcwjsm6AR4AOV49HQkmGJ28GPE4jbjN+Hk3F1iOOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303049;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5m6QkLTGy1InuTiYAOeFUTzCqW8NppSuFPbWUqBRzJQ=;
	b=lrT/cvh50ZMJnof2Y42pKPVvpjH+isgv0g59Bao+OcTGK6St1T96mQkWIFzp7x0BrYyF
	 zOUzx7aLiVwYgjdMB9tEwiPQWxTpYKF4H6fijqIYnEqhAnqlCOvxeDOK9M1CLHsSXdju+
	 BD9sWc3Xi8fFnq0MstUyRmpNKbyzA1O7ps10SybMYYVeCrTFEKZUqdOlXGz5ZuB5gi6XN
	 LMLpEQOuhm+kKtxfGygNgdOIrhlAorzrIu7Q1GHX5lWAB+V0vXq2M7+HU169B5+l9xK2s
	 /z1rAzFVf2uaqWlQLi8qohcwuQKfooqK9qgFIKW14T497ekb1D7cK0azw1JQNshHr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uDybAR00;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EF9606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35EF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uDybAR00
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZanYCmIyxdr+DHBoUXunXPlmHvj7/QZTkrHq6OeISs8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797303045; v=1; x=1797907845;
 b=uDybAR00jf2pT6HrFFr8i9xcG249n/i8DjerqvR64jUzGkCoCOiMxOq3u4cY95FUDxNkgMxX
 flPC/K2Ne82uxbkTQoPg5JiHy8jCzTNo4okVeVny8XLiQelmi/U3HSG1GtzATm7z6DH4yFsdDPH
 Bs99s1ELI6QnkY7hofBXIFK0=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5559807e4e36ccb4;
	Tue, 15 Dec 2026 02:50:44 +0000
X-Mizu-Trace-ID: 5559807e4e36ccb4
X-Migadu-Flow: FLOW_OUT
Message-ID: <1bf30fd3-831b-41b0-9217-e77dee364c21@linux.dev>
Date: Tue, 15 Dec 2026 10:50:37 +0800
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
Subject: Re: [PATCH v2] mm/mglru: Fix a potential memory leak in
 reset_bloom_filter()
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org,
 david@kernel.org, kasong@tencent.com
Cc: axelrasmussen@google.com, baolin.wang@linux.alibaba.com,
 baoquan.he@linux.dev, hannes@cmpxchg.org, kaleshsingh@google.com,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, mason@kernel.org,
 mhocko@kernel.org, shakeel.butt@linux.dev, stable@vger.kernel.org,
 weixugc@google.com, yuanchu@google.com, yuzhao@google.com,
 Kairui Song <ryncsn@gmail.com>
References: <20261214200839.47372-1-baohua@kernel.org>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261214200839.47372-1-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/15/26 4:08 AM, Barry Song (Xiaomi) wrote:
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
>   fix using cmpxchg() and bitmap_free()]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>   The patch was originally proposed by Chris and passed on to
>   Kairui and Barry by David.
> 
>   v1 -> v2:
>   - Use cmpxchg() and bitmap_free() instead of moving
>     reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
>     This avoids a potential lock ordering inversion on PREEMPT_RT.
>   v1 link:
>   https://lore.kernel.org/all/20261212091933.58467-1-baohua@kernel.org/
> 
>   mm/vmscan.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..e4847142b566 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>   	unsigned long *filter;
>   	int gen = filter_gen_from_seq(seq);
>   
> -	filter = mm_state->filters[gen];
> +	filter = READ_ONCE(mm_state->filters[gen]);
>   	if (filter) {
>   		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>   		return;
> @@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>   
>   	filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>   			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
> -	WRITE_ONCE(mm_state->filters[gen], filter);
> +	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +		bitmap_free(filter);

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

