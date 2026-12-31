Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707246;
	b=YLySo3/dovd+okKajlaym1Hvbxp96sUUe6W2UKTblpLALyu90MfkAzu7gkrLOjbb7zSk
	 ix5F4Iyk37yD4y+zw/9/SOxNsLtoP6/WWsmQakoieBo8YibWjcCgO+gJStbXIDmZjamAt
	 CATzr6JqAq7oO/YznVKsotsUhaermL793oBXcrkweKAwQq7hIRsCgSqeSoFgYZACjfrF9
	 N0qvXeYSOG/fjRvfVPrJdtxAlPPlH6xFJmbZ3CXLLDSdRrhq6mWDSoU5iSWjnq4dbsAZl
	 bsz7L/nJxuK+6KCipQ1jyOrA3QPvw8g03P/U3ZQNdLXLZO8D24LcwqVX++mE6N8gvmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vSSgvyXdrQU13P3S96PyeD6w/xtFi+By8vDd+sS4Abw=;
	b=N4VTW7uV0uu+l+YFcur3+ZSYdwrUQ+Lg4LJM/v2uRiQGfhG0sKylHxfvzEpEJUNO0Ktr
	 oYqlExW21jLLz/+N9TCgTJiIO+ptV22iDIEnOu2eqDVbGaroCSXuj3GSiGCa8VypvHlRw
	 rkza1CH59wqdVvZzLsjJ75ZZo7GZ85uUfI6q26ZIekL6pbnmhqvIrCaEUrotEFH7j2eTy
	 CSZ0hcMO0woTHL/wH7yV8OmuqgMNIvFsbOT3GSaa9/iN/OgRk9F6B2aWo7aymt2XlRYzd
	 ltWagSj4Bv6a8SPgaVKnRvHomv0KcAJ12YzOu+TU6Gpatf5MjgIB8PAab1HQ4KFLCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Dq8X3St3;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9149B606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9149B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Dq8X3St3
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so49150035e9.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798707244; x=1799312044; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vSSgvyXdrQU13P3S96PyeD6w/xtFi+By8vDd+sS4Abw=;
        b=Dq8X3St3shIFJMRNHLDD1sIFmaQ0bWBfn1QUXGADxlOpNwh9Q5xAhhL54MV80N4gPu
         YliOy3Y1+/z1x7I4o3D0SaDQEOmMd+1jZFZJORe9nroMw7U8d3Zf7lMgmXw9SSgGxMrZ
         +p9NoMS1lnE1TZ1nrWfh9YRdLTLMzAo7ZstqSgb7UWV3QCZ/IKJsxKjk42p0IByC/Ntq
         rPILyXwTibUW0QebfVTAIGgMSfLMFQWIP4nsZUDppb2cNp4HM+eljG4WATXVhsSfIqNa
         nQd2c8RZXLciPBjiSkLUIPGMKY+h+cmb4oy2ULJJ3o4sZK1lPSlfVo8BDQEsM+Yw4upu
         vN2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707244; x=1799312044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSSgvyXdrQU13P3S96PyeD6w/xtFi+By8vDd+sS4Abw=;
        b=rr7ccl2D2iVJWJtlLwQ/shSdwd470JG9KjhKseFw1hXFm2QLk4Lp7Bqa5KehXtOKGE
         EcYDurnP2CSJrsYHEs+dj19toCkFI1XqgaPnbyQLcUwZj2KHzF2ECRi/mpeIc/KmWMea
         Vpvcdu41wcbGlYpA0tn41f7J/6IOa6tOGbtvI4oDmxQOraY3eMpRl/mfLHq45UhEiCfv
         VP/resIvPazVs4dF/Ul5rxfc9wdk24MLqeU6sciS656wbU6HwzUkJ43CVrOhcaID/eR9
         Gsu1lnDaEm5ZZGJzSdXKXdWDNFlZnR6j29ZOQMHzC0rWy/4vPZVnkc+fUpyFuENSRA2K
         Di7A==
X-Forwarded-Encrypted: i=1; AL+hErFcyF6QNEB//E7laqB3IMY+N7iroQF2onXxcn/a1U4+zeQfj4iFjFkrP7gO0MP5cnjLqhJ7aS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtTDeNx8N6niFdg9+/I5U+TPxa2MpPmxWPKtgWrIhSHMtDQ+hT
	2OZk0goBOQVtVBf5ofeJPBUT2XCML/4FOU9OBoLEOadYG4E6oLb98pcdT3n5NsetUmY=
X-Gm-Gg: AZFdTZdZk+3PGpbK1KU8YaFn394fwvNvEY0z37ugVj2DZ9YT+bR9KDSTKQUw00DxKYW
	i2N20ek6loj+l8K6S4YBbLCceI2hlmzQjPQbkZS6K4XcdTgE/OmnVj+Jp+5MKBr/jvVkeUyhCrZ
	S4ugLmwwUIRmoiIZ5wvvaUn+V7iGcfvb9oIkU4lriOM0wYD5rDKXVN4/Q9xLHrZ91HCykOmYHVM
	v+cNoV/XDpg+H0UzXalYvhbHM2jggFgBPF2NdiPmSucBkHCUmMefpH8pzOUXd/ypaIhDfmmefWK
	eiojhoxCzmL3k8pRatZB7RkiUINb1zag9injiC1hMi4HS3bBf5SbIT6AQ73zHjSbbgPRRZYgf56
	QBt3L1uzyVKnaEdtXJ/ZX80VFAvN2c89udMzI+lBnSwt9WMGh9ryb+XREdph4hUt4l5s55kHz/q
	Vpmz/2BoF92Voh5srifMhtfkHkCOxhGYfbp5jmAf8qeoYS8BhNcf3VeYba1bkW3aB20t84QlbAh
	wQwjGYrocgaWmGJnr/zJrlMGqrdZfjW4WFDey1k4Ay9b5dedYEeYcM+ec/Ue+92xwUk8nwRxt7a
	Ag9yE2GZC4g52WLyfy9H5Kg+5dPWz1kcVQ+pE+B7udKRyfNzATKl+9W2RuZqsA==
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr459495305e9.28.1798707243949;
        Thu, 31 Dec 2026 00:54:03 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm76461369f8f.59.2026.12.31.00.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:54:03 -0800 (PST)
Date: Thu, 31 Dec 2026 09:54:02 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Roman Gushchin <roman@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] memcg: make the per-CPU charge stock page size aware
Message-ID: <azYYKnry0tz980Hc@tiehlicka>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
 <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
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
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>

On Wed 30-12-26 17:38:23, Andrew Morton wrote:
> From: Michal Hocko <mhocko@suse.com>

Andrew please send this as your own patch. I am not convinced that we
should be separating MEMCG_CHARGE_BATCH from the actual charing
(MEMCG_STOCK*). This just adds a hidden complexity.

I am not going to nack this approach and will let other memcg
maintainers to decide whether we want this or 
https://lore.kernel.org/all/20261230095927.237372-1-mhocko@kernel.org/T/#u
(with updated changelog sent as a reply) merged.

> Size the per-CPU charge stock at 256 KiB rather than 64 pages, as
> proposed by Michal Hocko [1].  On 64K-page kernels, this reduces
> the stock high watermark from four MiB to four pages.  Keep at
> least two pages per slot so the low watermark cannot be zero.
> 
> Leave MEMCG_CHARGE_BATCH at 64 pages.  Reducing it globally caused a
> busy memory.stat reader to flush statistics more frequently.  It also
> reduced the amount of work done by one BPF proactive reclaim call.
> The stock-only change preserves those other uses of
> MEMCG_CHARGE_BATCH.  Measurements are below the cut.
> 
> Link: https://lore.kernel.org/20261230095927.237372-1-mhocko@kernel.org [1]
> Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman@kernel.org>
> Cc: <stable@vger.kernel.org>
> ---
> Testing on 72-CPU emulated arm64 with 64K pages:
> In an earlier three-way test, an unpatched kernel and this stock-only
> change had 113 reclaimed pages in the same focused BPF test, while
> Michal's global batch change had 57.  A separate powerpc64 test
> measured about 10 versus 160 statistics flushes per second with the
> global change; stock-only retained about ten.  On the four-change
> stack, 72 sparse page faults succeeded; peak memory.current fell
> from 52,428,800 to 18,219,008 bytes compared with the unpatched
> kernel.  Neither endpoint OOM-killed the workers, so avoidance of
> Robert's production OOM was not established.
> 
> The tested source is identical after folding the two diffs.  The
> effects of "memcg: make MEMCG_CHARGE_BATCH page size aware" and
> "mm/memcontrol: limit page size scaling to the per-CPU charge stock"
> were not separately isolated in the latest run.
> 
>  mm/memcontrol.c |   17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> --- a/mm/memcontrol.c~memcg-make-memcg_charge_batch-page-size-aware
> +++ a/mm/memcontrol.c
> @@ -2104,9 +2104,14 @@ void mem_cgroup_print_oom_group(struct m
>   * Watermarks for a charge stock slot, in the spirit of pcp->high and
>   * pcp->batch: MEMCG_STOCK_HIGH is the high watermark at which a slot is
>   * trimmed, and it is trimmed down to MEMCG_STOCK_LOW rather than emptied.
> + *
> + * A slot's charge is in memory.current but is not in use, and every CPU can
> + * hold one for the same memcg. So size the slot in bytes: 256KB, which is
> + * MEMCG_CHARGE_BATCH pages when pages are 4K. MEMCG_STOCK_LOW must not be
> + * zero.
>   */
> -#define MEMCG_STOCK_LOW		(MEMCG_CHARGE_BATCH / 2)
> -#define MEMCG_STOCK_HIGH	(MEMCG_CHARGE_BATCH)
> +#define MEMCG_STOCK_HIGH	MAX(SZ_256K >> PAGE_SHIFT, 2U)
> +#define MEMCG_STOCK_LOW		(MEMCG_STOCK_HIGH / 2)
>  
>  #define FLUSHING_CACHED_CHARGE	0
>  struct memcg_stock_pcp {
> @@ -2177,7 +2182,7 @@ static bool obj_stock_flush_required(str
>   *
>   * Consume the cached charge if enough nr_pages are present otherwise return
>   * failure. Also return failure for charge request larger than
> - * MEMCG_CHARGE_BATCH or if the local lock is already taken.
> + * MEMCG_STOCK_HIGH or if the local lock is already taken.
>   *
>   * returns true if successful, false otherwise.
>   */
> @@ -2188,7 +2193,7 @@ static bool consume_stock(struct mem_cgr
>  	bool ret = false;
>  	int i;
>  
> -	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
> +	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
>  		     !local_trylock(&memcg_stock.lock)))
>  		return ret;
>  
> @@ -2304,7 +2309,7 @@ static void refill_stock(struct mem_cgro
>  
>  	VM_WARN_ON_ONCE(mem_cgroup_is_root(memcg));
>  
> -	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
> +	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
>  		     !local_trylock(&memcg_stock.lock))) {
>  		/*
>  		 * In case of larger than batch refill or unlikely failure to
> @@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct me
>  static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  			    unsigned int nr_pages)
>  {
> -	unsigned int batch = max(MEMCG_CHARGE_BATCH, nr_pages);
> +	unsigned int batch = max(MEMCG_STOCK_HIGH, nr_pages);
>  	int nr_retries = MAX_RECLAIM_RETRIES;
>  	struct mem_cgroup *mem_over_limit;
>  	struct page_counter *counter;
> _

-- 
Michal Hocko
SUSE Labs
