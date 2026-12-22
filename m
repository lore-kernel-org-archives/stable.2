Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979552;
	b=YxYCt0LtTIzAFQ1KLCut2SPGYdZH98lwx3DQhMCIfkmNuNiy3dBrpZN+M73rK7BIFtzI
	 v+N7kePu0xmGa7Q+5GAhUbJP8HT42zDsz8LdHqv3Vd+Ly9Xkw6chcR4LtfgcaRP2wPWpu
	 0oKzXWGal0WH+fq3NtJ5c7id1s9bySB7l4krNzWI0i4Gs0A//qQmf4loV8NNMYmpJjEJA
	 KvE7N9VVBoWMxwtKzvz91jlK4PZtnxTveIm+sYnmHRxKt3D7AeqxjNukgM0JNCrsUqZ0U
	 SiHmAQ790UkwaQSTfEsIgXR0XdaGf234Kv7GI2KaWDzB538YIkNI9OV7GJwTxIoPUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979552;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ALMANNXvrrszYoJkFq/ZL1XzfBKzkcGNcicnTTr+eSw=;
	b=gaaFTkZ4mlRktg4fNT+U5cbaTpSr/HGRYZKFzOz5DPY8jFtcToqSwy2qVdzEJXbnYzpd
	 EZ7BXBsDJdYYzo1HiYYRGAxC65aJe7iCMcv2kmZ8IAKvCKxUWj1I3hAZ5KHYq+5LsqAFM
	 XbzVXanxUVhTwBKL44ldiGhxrO7lAzPlg49MZljJgo/c/qtiWf+lqTwHuug/iSDy4TSU5
	 t1ZUjffjxXCDZBjDZbfhXPIYfAgWSmvRkDibK1GoL/VDiTBfMhQM2g6Gss91iWzfu+oST
	 58h3tm/omg2wgW+pDZzSWIPMLnFDs4/SQUE4oboapLT6pX0Nd/Yzd7CTAvmXlrdhHCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LwQuTkMu;
	arc=none smtp.remote-ip=95.215.58.229
Received: from mta1.migadu.com (out-229.mta1.migadu.com [95.215.58.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B4A606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 22:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LwQuTkMu
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=s9PDJbPF+5vxM6nKmDAR3KCYOyaggprtM6YPxapHtNM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797979548; v=1; x=1798584348;
 b=LwQuTkMu9Ab77mf7Kl99hYwN7Upc0SbJ4ozOZSTzjWXxt6stcZ7V/dExmM7cobsPy0appbeb
 ZdDSvxUdzoMilsUonHpEtCC0nDStsFtSpqjeGnhYcjtk6WgcGaUbv+UKr7vMGN69jyvrzMWgeCC
 plrQ15d0hnSzm/DT+VPjbvrI=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 29aa1532de5f653e;
	Tue, 22 Dec 2026 22:45:39 +0000
X-Mizu-Trace-ID: 29aa1532de5f653e
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 14:45:34 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Mel Gorman <mgorman@suse.de>, 
	Jan Kara <jack@suse.cz>, Pedro Falcato <pfalcato@suse.de>, 
	Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com, stable@vger.kernel.org
Subject: Re: [PATCH] mm/vmscan: skip buffer_heads highmem promotion for
 DMA/DMA32 requests
Message-ID: <ayr9LwPl7UTWHBwa@linux.dev>
References: <20261222204612.2401034-1-shakeel.butt@linux.dev>
 <CAGsJ_4xppTVmxUo-0CsAO+1CsP_drhsNWCS9CA+AiaFcwBDA8g@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4xppTVmxUo-0CsAO+1CsP_drhsNWCS9CA+AiaFcwBDA8g@mail.gmail.com>

On Wed, Dec 23, 2026 at 06:08:34AM +0800, Barry Song wrote:
> On Wed, Dec 23, 2026 at 4:49 AM Shakeel Butt <shakeel.butt@linux.dev> wrote:
> >
> > syzbot reported a VM_BUG_ON() in gfp_zone(), called from shrink_zones():
> >
> >   kernel BUG at ./include/linux/gfp.h:137!
> >   RIP: 0010:shrink_zones mm/vmscan.c:6665 [inline]
> >   RIP: 0010:do_try_to_free_pages+0xf31/0x1500 mm/vmscan.c:6770
> >   Call Trace:
> >    try_to_free_pages+0x2a0/0x740
> >    __alloc_frozen_pages_noprof+0x1057/0x31e0
> >    alloc_pages_exact_nid_noprof+0x32/0xe0
> >    __dma_direct_alloc_pages.isra.0+0x34e/0x510
> >    dma_alloc_attrs+0x1b9/0x3e0
> >    comedi_isadma_alloc+0x331/0x620
> >    pcl816_attach+0x909/0xb30
> >
> > When buffer_heads_over_limit is set, shrink_zones() adds __GFP_HIGHMEM
> > to sc->gfp_mask and recomputes sc->reclaim_idx with gfp_zone(). This
> > is for 32-bit HIGHMEM systems, where highmem page cache can pin
> > buffer_heads in lowmem. But direct reclaim keeps the zone bits of the
> > allocation, and __GFP_HIGHMEM cannot be combined with __GFP_DMA or
> > __GFP_DMA32. Both combinations are in GFP_ZONE_BAD. So on
> > CONFIG_DEBUG_VM kernels, any GFP_DMA or GFP_DMA32 allocation that
> > enters direct reclaim while the flag is set hits the VM_BUG_ON(). Here
> > the caller is comedi_isadma_alloc(), which sets a 24-bit DMA mask, so
> > dma-direct allocates with GFP_DMA. The mask passed to the page
> > allocator is valid: prepare_alloc_pages() and try_to_free_pages() pass
> > it to gfp_zone() earlier without a problem.
> >
> > Without CONFIG_DEBUG_VM there is no crash, but gfp_zone() returns zone
> > 0 for a bad combination, which is ZONE_DMA on x86_64 and arm64. So
> > while buffer_heads_over_limit is set, direct reclaim for GFP_DMA32
> > requests skips ZONE_DMA32 and only scans ZONE_DMA. The allocator skips
> > the OOM killer for such requests, so they rely on kswapd and may fail.
> >
> > Skip the promotion when the request has __GFP_DMA or __GFP_DMA32. Such
> > requests cannot use highmem anyway. Other lowmem requests are still
> > promoted. kswapd is not affected, because balance_pgdat() raises
> > reclaim_idx directly.
> >
> > The bug dates back to v3.4. Commit 6b4f7799c6a5 ("mm: vmscan: invoke
> > slab shrinkers from shrink_zone()") hid it in v3.19, and
> > commit 7bf52fb891b6 ("mm: vmscan: reclaim highmem zone if buffer_heads
> > is over limit") brought it back in v4.6. All maintained stable trees
> > have it.
> >
> > Tested in a VM on next-20261221 (x86_64, ZONE_DMA and ZONE_DMA32). A
> > test module filled ZONE_DMA (or ZONE_DMA32), set buffer_heads_over_limit
> > to 1, and called dma_alloc_coherent() for 4 pages on a platform device
> > with a 24-bit (or 32-bit) mask:
> >
> >  - CONFIG_DEBUG_VM=y: without this patch both cases hit the same BUG,
> >    with zone index 0x3 (DMA) or 0x6 (DMA32). With it, neither does.
> >
> >  - CONFIG_DEBUG_VM=n, 32-bit mask, 1.3 GB of inactive file cache in
> >    ZONE_DMA32: without this patch direct reclaim ran with
> >    reclaim_idx=0 and scanned no LRU pages. With it, reclaim_idx was 1
> >    and 82 pages were scanned.
> >
> > The module set the flag directly instead of creating buffer_heads, and
> > comedi was not used.
> >
> > Reported-by: syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com
> > Closes: https://lore.kernel.org/all/6b2aaf04.730ae3bf.1c51ce.0029.GAE@google.com/
> > Fixes: cc715d99e529 ("mm: vmscan: forcibly scan highmem if there are too many buffer_heads pinning highmem")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> > ---
> >  mm/vmscan.c | 8 ++++++--
> >  1 file changed, 6 insertions(+), 2 deletions(-)
> >
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index bd966d911f04..9db6f2fb93fd 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -7112,10 +7112,14 @@ static void shrink_zones(struct zonelist *zonelist, struct scan_control *sc)
> >         /*
> >          * If the number of buffer_heads in the machine exceeds the maximum
> >          * allowed level, force direct reclaim to scan the highmem zone as
> > -        * highmem pages could be pinning lowmem pages storing buffer_heads
> > +        * highmem pages could be pinning lowmem pages storing buffer_heads.
> > +        * Leave requests for ZONE_DMA or ZONE_DMA32 alone: they cannot use
> > +        * highmem, and __GFP_HIGHMEM combined with __GFP_DMA or __GFP_DMA32
> > +        * is not a valid zone modifier combination for gfp_zone().
> >          */
> >         orig_mask = sc->gfp_mask;
> > -       if (buffer_heads_over_limit) {
> > +       if (buffer_heads_over_limit &&
> > +           !(sc->gfp_mask & (__GFP_DMA | __GFP_DMA32))) {
> >                 sc->gfp_mask |= __GFP_HIGHMEM;
> >                 sc->reclaim_idx = gfp_zone(sc->gfp_mask);
> >         }
> 
> 
> Hi Shakeel,
> 
> The intention of the original commit is to reclaim page cache in
> highmem to free buffer heads in lowmem, right?
> 
> I'm wondering whether we should preserve that behavior, rather
> than skipping the promotion.
> 
> How about the following?
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 300d822c407f..2edbb304e330 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -6921,6 +6921,7 @@ static void shrink_zones(struct zonelist
> *zonelist, struct scan_control *sc)
>          */
>         orig_mask = sc->gfp_mask;
>         if (buffer_heads_over_limit) {
> +               sc->gfp_mask &= ~(__GFP_DMA32 | __GFP_DMA);
>                 sc->gfp_mask |= __GFP_HIGHMEM;
>                 sc->reclaim_idx = gfp_zone(sc->gfp_mask);
>         }

This is fine too. I know Jan & Pedro were discussing of removing
buffer_heads_over_limit altogether, so I will wait for them. Maybe they already
have something removing it, so then this patch will not be needed at all.
