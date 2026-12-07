Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636956;
	b=OJ2JsPSvj6Hfb7hqvAbc5Q+4JmsKNDiKVBPYrNcT2I5pSAX+NDXKwbrHsyLwUQxUxVkU
	 qLKvpiSrhFxZ6k7brPKOQjzue+xOs648LfZuzE47NU41nMORgxFjZOuFfHZHgVnnkKPKR
	 vnwKdVFc2tOcefjVuRE15wiXdbPmhGLyKh/8yo591oNeq7uf59RfNRNRXSevJbjvqRR3q
	 OEHcVNyu0pDBDvQmeEcvJoZFDAI7F5ngTQf97g1zGWtVI7MgtzntECIXpG9PBa535cDsD
	 q8QQwwvEA1HUM6VUULm7MKlqI099EVhpjdVkIyruBY7ZIsWuIdVEV39G2/1NEUEMk8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636956;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rmZCzTudq+2BD2x4tiG/ZpLVpnP1Ao3wUf5D1EuFL6g=;
	b=EkIDHhZ0yiOU4+2S+19Q6O0CcIlK3Cg8AwfMH4M76rz5LYH9UgOMnVp4R4MM7uljc/uU
	 MgqgtEVsDss3PeMBCt2+i8Z2yIZz5Kemab0o/mpfs+4PqmjBNMD/72rGM1vjMCuRkryTk
	 f6mGEEs1K48YhiZNoGKONtlHRrgkefTF6di2ag5ekuqn3295VEYO0++xnuh1F3GHnV6zp
	 XYA7wWsymDAOUpN91r5PsBdXiWlyA/JOYAuPeyA+z6YQ77ocQgqLt2EqgF6We3QfHkX2V
	 zow1JpgwdXycXevX9tDlfAhsAJKSSyhUyHPmSCcF5/r3M2NoGy766ALk4LAkdXV2Ksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=quZfMIcv;
	arc=none smtp.remote-ip=91.218.175.102
Received: from mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF5C606A33F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 09:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF5C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=quZfMIcv
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o7AEi6Cd8WuCBJ3CiTDAA9RTbccXEv3RKnavDEprqig=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636948; v=1; x=1797241748;
 b=quZfMIcv3Hv9dW+AV6uoHWVRF/GDSMw7wI5drvTCMuemUsJd5JGnKquatvWe/M/UAQmJ59KC
 tgQT4uE/ytPMhQsyhA7IVJakH6go3WQMpATrg6QP+6hvNL4Z+2cmPrbZ8wJNtGBA8loXEzttXXz
 zyJYN6R+w31W46fsj7N499j4=
X-Envelope-To: stable@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id bad14448baef1107;
	Mon, 07 Dec 2026 09:49:08 +0000
X-Mizu-Trace-ID: bad14448baef1107
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 17:49:00 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com,
	nphamcs@gmail.com, baohua@kernel.org, youngjun.park@lge.com,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	albinwyang@tencent.com, stable@vger.kernel.org
Subject: Re: [PATCH v3] mm/swap: skip devices without SWP_PAGE_DISCARD in
 swap_sync_discard()
Message-ID: <axaBDLDp1wgbaNW_@fedora>
References: <20261205031449.319131-1-albin_yang@163.com>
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
In-Reply-To: <20261205031449.319131-1-albin_yang@163.com>

On 12/05/26 at 11:14am, albin_yang@163.com wrote:
> From: Wei Yang <albinwyang@tencent.com>
> 
> swap_sync_discard() walks swap_active_head and, for every device, drops
> and re-takes the global swap_lock and does a get/put_swap_device()
> round trip.  A device without SWP_PAGE_DISCARD can never make this
> function return true, because swap_do_scheduled_discard() is only
> reached under that flag.  For such devices all of that work is pure
> overhead.
> 
> Skip them without dropping swap_lock.  A skipped device cannot affect
> ret or any global state, so folio_alloc_swap() behaves identically.
> Holding the lock keeps 'next' on the list (plist_del() takes the same
> lock), so the plist_node_empty() re-check below is unnecessary here;
> visited devices still unlock/relock and re-validate as before.
> The inner check after spin_unlock() is redundant, so drop it as well.
> 
> We backported the upstream swap sync-discard changes into our 6.6-based
> kernel.  LTP/stress-ng swap stress testing then drove swap 100% full
> and triggered a hung_task panic: the vmcore showed 17 of 256 CPUs
> spinning on swap_lock here, with 25 active devices and none carrying
> SWP_PAGE_DISCARD, while the mmap_read_lock holder starved on block
> tags.
> 
> With swap full, each failed folio_alloc_swap() on an order-0,
> non-swapcache folio walks all N devices, costing 1+N+N+1 global
> swap_lock operations plus N get/put round trips.  The walk is over
> swap_active_head, so an empty avail list no longer lets it exit early.
> The same code is present in current mainline.
> 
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
> 
> Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is removed during discard")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei Yang <albinwyang@tencent.com>
> ---
> Changes in v3:
>   - Drop the now-redundant inner SWP_PAGE_DISCARD check (Youngjun Park)
> 
> v2: https://lore.kernel.org/r/20261204024446.3612318-1-albin_yang@163.com
> v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com
> 
>  mm/swapfile.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)

LGTM,

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..89abc9e09b27 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1509,10 +1509,11 @@ static bool swap_sync_discard(void)
>  	spin_lock(&swap_lock);
>  start_over:
>  	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> +		if (!(si->flags & SWP_PAGE_DISCARD))
> +			continue;
>  		spin_unlock(&swap_lock);
>  		if (get_swap_device_info(si)) {
> -			if (si->flags & SWP_PAGE_DISCARD)
> -				ret = swap_do_scheduled_discard(si);
> +			ret = swap_do_scheduled_discard(si);
>  			put_swap_device(si);
>  		}
>  		if (ret)
> -- 
> 2.43.7
> 
