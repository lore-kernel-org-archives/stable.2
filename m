Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359935;
	b=3+vyW5a6ts/r6XpjylyHgKFSAkcApsRkFXt7koe6AoStz3gwCn+QH5wrxAQwWkxTtFT4
	 dFk899p9EQXO9q7d/RkTtGlWN/EaIM0sjtrqBCzlKyiAYyWF7/tV0HYmpmAPy7VEIPnhq
	 CYjmzD/epqhwcptWwPFQB44UkPPHjZ2nANnWdSEpTxVLpNlKdSoJRcsYEzlaELSitNQXR
	 USgTkIkVGt3IY7Vf8Zm8rjmb0NL0VTOFVnJaVwTOdIUz4U3N65O8owBf9ormlSKnk7CyJ
	 S+EYf/JMHTCiRYey16/ql9d8HVCFh4uA4Nuo0m8xgsHeX8THuZsjtBi6DH1ZfYYPQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359935;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6UrzbndPOXNwFLlOaxVVsxhQPQF+PRGfe1v5pVGpqhE=;
	b=aCZ92MKethg+GZP8PMhXzXJKBEy3i97F3+LMSK01bFeM4+6TFKu0yTPkHN2AdaXvYNtd
	 rjpP22I4iU8tag0z9j9tkyA7ovEAcjtcPs8J7pbYVGug7hqBJDm2qsGyZUkWcLtCNcbJA
	 DAf4izeOVsfOpJ53Qi2iJzMCfz90APvumwft1NARf7uo6asOqDOYSoGw+UI1F7pc6KrBx
	 yfzyQqSjXUETHmUQ9njI3a9BWkgAgOTweNt0MNnYJkkTIwyfolhBcyN0emNqFF5OyqsHk
	 IEvrzpXSHtag3TkMoT8+g8qOpYRbidLn/Fa4cJaWEDIuYBvaHmaxL+vcQcoIQnDpoMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.51
Received: from lgeamrelo11.lge.com (lgeamrelo11.lge.com [156.147.23.51])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFFA606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFFA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgeamrelo01.lge.com) (156.147.1.125)
	by 156.147.23.51 with ESMTP; 4 Dec 2026 13:52:06 +0900
X-Original-SENDERIP: 156.147.1.125
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.125 with ESMTP; 4 Dec 2026 13:52:06 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Fri, 4 Dec 2026 13:52:06 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com,
	nphamcs@gmail.com, baoquan.he@linux.dev, baohua@kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	albinwyang@tencent.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] mm/swap: skip devices without SWP_PAGE_DISCARD in
 swap_sync_discard()
Message-ID: <axJG9m93sTXfrYmU@yjaykim-PowerEdge-T330>
References: <20261204024446.3612318-1-albin_yang@163.com>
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
In-Reply-To: <20261204024446.3612318-1-albin_yang@163.com>

On Fri, Dec 04, 2026 at 10:44:46AM +0800, albin_yang@163.com wrote:
> From: Wei Yang <albinwyang@tencent.com>

Hi Wei

> Measured on v7.4-rc4, strictly paired on the same machine (26 x 256MB
> swap devices, 16 concurrent workers, 512MB MADV_PAGEOUT chunks, swap
> 100% full), unpatched vs patched:
> 
>   folio_alloc_swap avg      32.745 us  ->  1.505 us   (21.8x)
>   allocations in 30s         916,734   ->  6,216,609  (6.8x)
>   per-page                   30.2 us   ->  4.0 us     (7.6x)
>   spinlock slowpath/alloc     27.1     ->  1.87       (14.5x lower)
> 
> The per-allocation cost used to grow linearly with the device count
> and is now independent of it.
> 
> Semantics are unchanged: swap stayed 100% full in both runs, so
> allocation outcomes were identical, and swap_do_scheduled_discard()
> had 0 hits.  A separate test with 25 no-flag devices plus one enabled
> with --discard=pages confirmed that flag-bearing devices still take
> the original path: swap_do_scheduled_discard() was called once per
> folio_alloc_swap() call, with no hung tasks or regression.

Looking at your use case, there seems to be no discard device at all.

What about counting SWP_PAGE_DISCARD devices like nr_rotate_swap, so we
can skip the walk (and swap_lock) entirely when it's zero? Might be a
bit local, but swap on discard devices isn't that common.
It is just opinion for curios about your thought. no serious consideration plz :)

> Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is removed during discard")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei Yang <albinwyang@tencent.com>
> ---
> Changes in v2:
>   - Point Fixes at f9e82f99b377 (Kairui Song)
>   - Add Cc: stable (Kairui Song)
> 
> v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com
> 
>  mm/swapfile.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..e553bd2c20a7 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1509,6 +1509,8 @@ static bool swap_sync_discard(void)
>  	spin_lock(&swap_lock);
>  start_over:
>  	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> +		if (!(si->flags & SWP_PAGE_DISCARD))
> +			continue;
>  		spin_unlock(&swap_lock);
>  		if (get_swap_device_info(si)) {
>  			if (si->flags & SWP_PAGE_DISCARD)

This inner check should be redundant now, right? Can we drop it?

Thanks,
Youngjun
