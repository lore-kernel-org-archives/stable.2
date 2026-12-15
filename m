Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302204;
	b=ANQBKksA7PItOa2hMKnuM2t9EdBXSUkQBjNlitIp3ZDx9e6on0jw5xIDwUG6vAwRaOzW
	 yllb+8xaiF2BkBZ0O2UhrzmmqtPHIZkfu/eH7tjJLZb493FhsoJjQ4tjE2FCnwjA+/XMk
	 zU4b4B+xbrrhkIEBWgYzwDwKVfzOssV2sOcDdfHZBDXi9/GSrYpxwwcm/2ZZyynheIF1/
	 e08bdk+OsMbIz6dmPjwThuhM+aeneEN3+GqScrVhVtlUd63FrxzVzSBLQAYwysA5NQ1DQ
	 VGWoxMePsBLRVfYfc/QjU17N/5v9OHyMNtsrl9zVgk0f4MCpzenXOBZYWjF+7mUofHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302204;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lRfxu0D8sGu34Us5twKQh4kXPVMiQMbgdqTxzBIqkFU=;
	b=DkcKw6qDns+p4jUw4F5353T+xFowcCwuXkf72byLu+o82u4j3Xq9/EtCDgkOW5QP5QEn
	 4DNmrB1dwSAMpo2/OUlTaJ7eZxNcDSWDJHX91V7en0foupolnmngFbgAwmsSAVa0yh8gJ
	 CFtb8FIc073yT+IpAp0hEkZgOZxwQMASBh179f4wmOPmbcHhRxZytqXNucJz0ayz5EVgN
	 F9E5EMnsLiGleDD/hrvmF7ZCCdIA/DCBktpcofZ+VHrjV0qGgwIjXnZdENplOBL0jQHjb
	 ipAd/I6SsWVZ3PwQEd4uODEc1RlYzzovZm43k2tHFLJnEuazSHxKtVfdYoUrGCRnaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bA2CYA9W;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45820606A31F;
	Tue, 15 Dec 2026 02:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45820606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bA2CYA9W
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797302192; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=lRfxu0D8sGu34Us5twKQh4kXPVMiQMbgdqTxzBIqkFU=;
	b=bA2CYA9W/aXrmzjH1yUSGuGeDfp8i0H3gDtxqcjBQP3PJ0GNT4fjXEbPsCRwELNPLUzT7rcanrWhqGFp5UY39BJMV4yV675ZooLF0cEk5RkBS95F/nZLcFMQiNGgT8wCC5w0NgJjpOzzRjab+MViL4TVZGZXSmGzRq7iUxcJ/dk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XHMVQOt_1797302190;
Received: from 30.74.144.150(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XHMVQOt_1797302190 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:36:32 +0800
Message-ID: <21030850-9cf1-492e-b8a7-6bf84ae463f2@linux.alibaba.com>
Date: Tue, 15 Dec 2026 10:36:30 +0800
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
Cc: axelrasmussen@google.com, baoquan.he@linux.dev, hannes@cmpxchg.org,
 kaleshsingh@google.com, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org, mhocko@kernel.org, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, stable@vger.kernel.org, weixugc@google.com,
 yuanchu@google.com, yuzhao@google.com, Kairui Song <ryncsn@gmail.com>
References: <20261214200839.47372-1-baohua@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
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

Thanks. I did consider possible deadlock issues, but clearly I missed 
the RT one. Good to know.

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
