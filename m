Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977327;
	b=5SHP1PYn0uEHmIrWoAplvtgFYrykflfW4jwsk/1ZlijqKbPguDHzE8GcgKVXYz8t/ywA
	 JYNbNlssEOShvRhsthsXHElVV89v/mBAVBfKRKBxCWDZPkjR64xahJrEdM4ONtnVQtd01
	 USAw0iuwaWyfkyi3EDOwg39dM5v9zVuhVCU5OLMhChMV4WgGXySyRhaYHWDkW102KN72E
	 vtj1RpqgSC/A88GEABvFx1D7GQ+hjYR3WM6x7lKPgpUmwqs74L1Kjd5MdtWDm+ywAOzWa
	 b68g9rdoewdYHbSVx0qDx91mciAhPg04FKbZfURk+9SJABHo5XVybSr1cMCi2ygYDLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977327;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cZgjjtHKM3iOKfIWqhxfjwh+3ezUdQoxSR6bCdnR6GM=;
	b=h0qYrtx0m8rkDQUWtuRmOs/8gA/dVUFFHR432aQsWB85q3xiEsZLxZj40tGgY61ji/AU
	 gNpn5K8oj/muwEcWjO92EanMBi3XZ+F93oWQOBbUjYRnZDGyjjnFq1MMtxeSuUzLSpURT
	 xC14AzjS5HsQ90TEvROgDnirWoMmutdmL4vvdcqLtXBIYzTuT0HSr+P0xh7feVYHi+Qmg
	 rj3ATIXht4f+hcBk/E6r69ZfyG+uA81/xTgj9kfuew9F5rkNf4M+aJZ/37qIzJrKkLJ/f
	 TpRf55fntelNkK+MsS56nZSbtDo9PBGE2hUCzWSbpqkUd01YNTdo/jyijFdw+sK21xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBWDWOjL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47131606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 22:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBWDWOjL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1B41F000D9
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 22:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797977326;
	bh=cZgjjtHKM3iOKfIWqhxfjwh+3ezUdQoxSR6bCdnR6GM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XBWDWOjLGxY2xue3b8EbBUdiLKBXtoQxHaUJsWogw9udG+MTsdoGX2djsQH98I/Vn
	 MFJ3nmJuDXMEAlKknD62p29EVwte1RpJ7burNbgEKJ2OOwR9i1zYZ6Tr8jQXD2+pV9
	 bGcWduu5X0ojOGeQtJFS/wK8gUEzf7Cl8C2EEUoPobWa96weSubEI5Xyi/ktV8foe2
	 9dDKxgYYR2AOQ14QnvwfddUHfnrTkVnKNbPTaOt58fI7NyaxPV+TltG4kKJpq+7E07
	 cnHHHDiY8lZN8E5s1g7IMHAjlSkIG2gZ0XPGuhn4VOQiiT3JO0VQ/0PpilvMue+F4q
	 s5bqdbgGVrcjw==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b0803169eso112169185a.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:08:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGGVrx+W/BuAzVQHTJTx8dYyRXnxcGaWKt42lsfmEPgzCNW1QzoegVVnjodddCQPWbdGNCq89U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo5BkHzb5Op7v+vNP/U2d/iKoSrQnSfLMwOGVijoOmQJhLwxPI
	ZRDRx5+t+uvRlPSbUYORQOlOxcrz+UfJc9FoRstDwiPPbX7wDszsL+Y5kkWLGEUneBi1+lH9w51
	A5EYZFpPE+UlNjmAdnBTZem3Uck4j+2k=
X-Received: by 2002:a05:620a:1721:b0:94a:2be2:3d44 with SMTP id
 af79cd13be357-9562b83dc8fmr675626285a.35.1797977326129; Tue, 22 Dec 2026
 14:08:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222204612.2401034-1-shakeel.butt@linux.dev>
In-Reply-To: <20261222204612.2401034-1-shakeel.butt@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 06:08:34 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xppTVmxUo-0CsAO+1CsP_drhsNWCS9CA+AiaFcwBDA8g@mail.gmail.com>
X-Gm-Features: Aa3M54p3D5px8Oro_tdps2mvlF8BpWdClP5Gk8Nl1OePQPKH7JI3IlQPu3CVp8g
Message-ID: <CAGsJ_4xppTVmxUo-0CsAO+1CsP_drhsNWCS9CA+AiaFcwBDA8g@mail.gmail.com>
Subject: Re: [PATCH] mm/vmscan: skip buffer_heads highmem promotion for
 DMA/DMA32 requests
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Mel Gorman <mgorman@suse.de>, Jan Kara <jack@suse.cz>, 
	Pedro Falcato <pfalcato@suse.de>, Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:49=E2=80=AFAM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
>
> syzbot reported a VM_BUG_ON() in gfp_zone(), called from shrink_zones():
>
>   kernel BUG at ./include/linux/gfp.h:137!
>   RIP: 0010:shrink_zones mm/vmscan.c:6665 [inline]
>   RIP: 0010:do_try_to_free_pages+0xf31/0x1500 mm/vmscan.c:6770
>   Call Trace:
>    try_to_free_pages+0x2a0/0x740
>    __alloc_frozen_pages_noprof+0x1057/0x31e0
>    alloc_pages_exact_nid_noprof+0x32/0xe0
>    __dma_direct_alloc_pages.isra.0+0x34e/0x510
>    dma_alloc_attrs+0x1b9/0x3e0
>    comedi_isadma_alloc+0x331/0x620
>    pcl816_attach+0x909/0xb30
>
> When buffer_heads_over_limit is set, shrink_zones() adds __GFP_HIGHMEM
> to sc->gfp_mask and recomputes sc->reclaim_idx with gfp_zone(). This
> is for 32-bit HIGHMEM systems, where highmem page cache can pin
> buffer_heads in lowmem. But direct reclaim keeps the zone bits of the
> allocation, and __GFP_HIGHMEM cannot be combined with __GFP_DMA or
> __GFP_DMA32. Both combinations are in GFP_ZONE_BAD. So on
> CONFIG_DEBUG_VM kernels, any GFP_DMA or GFP_DMA32 allocation that
> enters direct reclaim while the flag is set hits the VM_BUG_ON(). Here
> the caller is comedi_isadma_alloc(), which sets a 24-bit DMA mask, so
> dma-direct allocates with GFP_DMA. The mask passed to the page
> allocator is valid: prepare_alloc_pages() and try_to_free_pages() pass
> it to gfp_zone() earlier without a problem.
>
> Without CONFIG_DEBUG_VM there is no crash, but gfp_zone() returns zone
> 0 for a bad combination, which is ZONE_DMA on x86_64 and arm64. So
> while buffer_heads_over_limit is set, direct reclaim for GFP_DMA32
> requests skips ZONE_DMA32 and only scans ZONE_DMA. The allocator skips
> the OOM killer for such requests, so they rely on kswapd and may fail.
>
> Skip the promotion when the request has __GFP_DMA or __GFP_DMA32. Such
> requests cannot use highmem anyway. Other lowmem requests are still
> promoted. kswapd is not affected, because balance_pgdat() raises
> reclaim_idx directly.
>
> The bug dates back to v3.4. Commit 6b4f7799c6a5 ("mm: vmscan: invoke
> slab shrinkers from shrink_zone()") hid it in v3.19, and
> commit 7bf52fb891b6 ("mm: vmscan: reclaim highmem zone if buffer_heads
> is over limit") brought it back in v4.6. All maintained stable trees
> have it.
>
> Tested in a VM on next-20261221 (x86_64, ZONE_DMA and ZONE_DMA32). A
> test module filled ZONE_DMA (or ZONE_DMA32), set buffer_heads_over_limit
> to 1, and called dma_alloc_coherent() for 4 pages on a platform device
> with a 24-bit (or 32-bit) mask:
>
>  - CONFIG_DEBUG_VM=3Dy: without this patch both cases hit the same BUG,
>    with zone index 0x3 (DMA) or 0x6 (DMA32). With it, neither does.
>
>  - CONFIG_DEBUG_VM=3Dn, 32-bit mask, 1.3 GB of inactive file cache in
>    ZONE_DMA32: without this patch direct reclaim ran with
>    reclaim_idx=3D0 and scanned no LRU pages. With it, reclaim_idx was 1
>    and 82 pages were scanned.
>
> The module set the flag directly instead of creating buffer_heads, and
> comedi was not used.
>
> Reported-by: syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/6b2aaf04.730ae3bf.1c51ce.0029.GAE@goo=
gle.com/
> Fixes: cc715d99e529 ("mm: vmscan: forcibly scan highmem if there are too =
many buffer_heads pinning highmem")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> ---
>  mm/vmscan.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index bd966d911f04..9db6f2fb93fd 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -7112,10 +7112,14 @@ static void shrink_zones(struct zonelist *zonelis=
t, struct scan_control *sc)
>         /*
>          * If the number of buffer_heads in the machine exceeds the maxim=
um
>          * allowed level, force direct reclaim to scan the highmem zone a=
s
> -        * highmem pages could be pinning lowmem pages storing buffer_hea=
ds
> +        * highmem pages could be pinning lowmem pages storing buffer_hea=
ds.
> +        * Leave requests for ZONE_DMA or ZONE_DMA32 alone: they cannot u=
se
> +        * highmem, and __GFP_HIGHMEM combined with __GFP_DMA or __GFP_DM=
A32
> +        * is not a valid zone modifier combination for gfp_zone().
>          */
>         orig_mask =3D sc->gfp_mask;
> -       if (buffer_heads_over_limit) {
> +       if (buffer_heads_over_limit &&
> +           !(sc->gfp_mask & (__GFP_DMA | __GFP_DMA32))) {
>                 sc->gfp_mask |=3D __GFP_HIGHMEM;
>                 sc->reclaim_idx =3D gfp_zone(sc->gfp_mask);
>         }


Hi Shakeel,

The intention of the original commit is to reclaim page cache in
highmem to free buffer heads in lowmem, right?

I'm wondering whether we should preserve that behavior, rather
than skipping the promotion.

How about the following?

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 300d822c407f..2edbb304e330 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -6921,6 +6921,7 @@ static void shrink_zones(struct zonelist
*zonelist, struct scan_control *sc)
         */
        orig_mask =3D sc->gfp_mask;
        if (buffer_heads_over_limit) {
+               sc->gfp_mask &=3D ~(__GFP_DMA32 | __GFP_DMA);
                sc->gfp_mask |=3D __GFP_HIGHMEM;
                sc->reclaim_idx =3D gfp_zone(sc->gfp_mask);
        }

Thanks,
Barry
