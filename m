Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835036;
	b=RqOpd9cg6LcrzD+sRmNsxorSYBO5A9zZl2JYFvWn9mtdLGwoXRyv4ZzU7+yBUpROmXtd
	 S4AyAKHsP8e9w/DqnVB7Cm0H3RqwdQNySg1w6/JxneAyXmx+hoiD86SfMXcwUaRSSP03M
	 +PzbjN3t94Y3AzNa/wtrMp9ooLruGQ2HnSiVg80jNn11MDaymtIhEvx1lIiPYkudIcht3
	 sYd1dll/9xPrSoZcWOPHNwmkpnkQjWYZ5Wis79MD/n6kISeM7TY5UWGsyl4xC3DyxwhyV
	 F0xCziCixqIMvYkssaKffMQLDSmy/3o0F62kHtyMrHvCdrdbejV5QQS02fwGoMPezpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835036;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pP8XejYVfU4xPcSAr7NDR4m21/TReirMJ6McI5nDC5w=;
	b=XNzyezx9JHbnO7BqPGQoP3RbBlOhgkURwoo7YGTlNlTKpG6n6oRIb7I62cIMKI8wl3k2
	 PPXTZu79uXbIjZIF0khIceO2reODijq+JcNon5oSQpDidoX1uHxg+Nbpdw/eEGTPSSeNe
	 8Dq8caVzdengeGAzwrHHLdPZn7RLnUN+u05YvzvARTQudlw09wgUlyHLgkoqxOaBUHe1+
	 viTHItyPTxvdHgOGXukO9Utegpus6ihFvWCHXiZCPjmxkrtIzVxuvDiL5XonhW0JuLzOE
	 BRjs7sz0aQmyl9LjphBVbuUClINgFdUo6t8kk9+Ps/9LgeNTF60Avi0Ugpmj5ZrVWvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5ZHKdga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC69A60A263F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5ZHKdga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F881F00AC9
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835036;
	bh=pP8XejYVfU4xPcSAr7NDR4m21/TReirMJ6McI5nDC5w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=f5ZHKdgarVzbCnherFJRfOaziY0TqWguha5iazdux9ocmfGETr9QTb0dnsYaf1oVG
	 K4IJqo7VXGI4FhI9HLblk5fvwhA/qqaEGKkj/Y0g8wbztrNuSHh+UpAijOlbqIxZeb
	 IdozgH5JvbRMnzQbddRqPi7Dl++TRkOxcY+CaX1bKtYsm/CDw0TfdtH0UwS2T6C6PV
	 Rd/KtcJb0Xjr4KkblVLY7sHQ4t2aLE6WknspGBGMTyEljfnj9YKqXjTkzOcHNy7pfS
	 8GPIwFr7p4kCodz8s+MStspxDJj0XESBp8jOwFpX9RED2PFhOL7xTFf7owuKURuvxQ
	 jAqlSkAmZRoSA==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5545be0390so161396166b.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:50:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFBZmNeISOMJV+BwUfplTT7xqw6OYuKE/5frmnyLKBpJWogVbKAF2YTAlqhSeCG6TOFxdmhD4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBCTCOPSbeAMBCmnM4Y/+Tb0o7LFWgpkgzHF5Z+zLA0bDFnLuN
	fdoCRNktoH9tD4OMK2ON21cHVkriwegfYPAtB/7yrLDbmDcFnK1C9Caw5i9u+WceJ6EoTkpJQZ4
	o8a1JipgC4x5TkHIXMUlB0pt2+jYEG4Q=
X-Received: by 2002:a17:907:658f:b0:c52:51aa:46bf with SMTP id
 a640c23a62f3a-c55966b5797mr259536266b.36.1796835034793; Wed, 09 Dec 2026
 08:50:34 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209081416.1152860-1-alex@ghiti.fr>
In-Reply-To: <20261209081416.1152860-1-alex@ghiti.fr>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 08:50:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN6T3U+tV8TStCf24_8Wge5aD8V3GtcW0Xc55SP3Ah2iw@mail.gmail.com>
X-Gm-Features: Aa3M54rVTv5Wr9AnjnvHY22ZNK1pkFFNr87_vX_cMfR8hq4lu1KiBq4R4-i5xN4
Message-ID: <CAO9r8zN6T3U+tV8TStCf24_8Wge5aD8V3GtcW0Xc55SP3Ah2iw@mail.gmail.com>
Subject: Re: [PATCH v6] mm: zswap: don't evaluate a refault for the writeback folio
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:14=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wro=
te:
>
> The swap cache allocator evaluates the refault of every folio it
> allocates. zswap writeback also allocates through it: the shrinker puts
> a buffer folio in the swap cache to write the compressed data out, and
> that allocation is then counted as an anon refault (and, if the eviction
> looks recent, as an activation) even though nothing faulted the page
> back in. On a workload that writes back continuously this inflates
> workingset_refault_anon and workingset_activate_anon substantially.
>
> Add __swap_cache_alloc_folio_norefault() for zswap writeback, which
> allocates the folio without evaluating its refault, and keep the
> evaluation in __swap_cache_alloc_folio() for swap-ins.
>
> zswap writeback has cleared PG_active on its folio since commit
> 4fce3f3c696d ("mm: zswap: drop cold writeback folios via swap dropbehind"=
).
> The refault evaluation could set it, and since the folio never reaches
> the LRU, which would otherwise consume the flag, it was then freed with
> PG_active still set, which bad_page() catches. Without the refault
> evaluation nothing sets it anymore, so drop the clear.
>
> MariaDB sysbench oltp_read_write (10 tables of 1M rows, 8 threads, 512M
> buffer pool) in a 256M memcg, zswap with writeback to an NVMe swap
> partition, classic LRU, 6 runs per kernel:
>
>                             base               patched
> workingset_refault_anon     19.51M +- 0.19M    13.12M +- 0.08M   -32.8%
> workingset_activate_anon     4.06M +- 0.11M     1.17M +- 0.02M   -71.1%
> workingset_restore_anon      0.88M +- 0.06M     0.09M +- 0.01M   -89.8%
> zswpwb                       6.41M +- 0.05M     6.42M +- 0.05M    +0.1%
> transactions/s              868 +- 33          878 +- 18          +1.2%
>
> Without the refault evaluation, the buffer no longer picks up the
> workingset state of the slot's shadow, so the shadow minted when the
> buffer is freed does not carry it anymore. Patch 3 of the previous
> version [1] keeps the slot's original shadow across writeback, which
> restores that state, so it is not fixed here.
>
> Link: https://lore.kernel.org/linux-mm/20261201175729.790028-4-alex@ghiti=
.fr/ [1]
> Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymo=
us LRU")
> Cc: stable@vger.kernel.org
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Co-developed-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
> ---
> v5 -> v6:
> - Send this fix alone. Instead of moving the refault evaluation out of
>   the swap cache allocator into every swap-in caller, add a separate
>   allocation function for zswap writeback and leave the swap-in paths
>   untouched.
> - Drop the folio_clear_active() this makes unnecessary (see changelog).
> - Rebase on mm-new.
>
> v5 also kept the slot's original shadow across writeback. That part is
> postponed: today the shadow is replaced by a new one when the writeback
> folio is freed, so the slot looks recently evicted and loses the
> workingset bit of the original eviction.
>
> v5: https://lore.kernel.org/linux-mm/20261201175729.790028-1-alex@ghiti.f=
r/
>
>  mm/swap.h       |  3 +++
>  mm/swap_state.c | 43 ++++++++++++++++++++++++++++++++++++-------
>  mm/zswap.c      |  6 ++----
>  3 files changed, 41 insertions(+), 11 deletions(-)
>
> diff --git a/mm/swap.h b/mm/swap.h
> index d488a69c2809..778c0b2c10bf 100644
> --- a/mm/swap.h
> +++ b/mm/swap.h
> @@ -316,6 +316,9 @@ void swap_cache_del_folio(struct folio *folio);
>  struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t g=
fp_mask,
>                                        unsigned long orders, struct vm_fa=
ult *vmf,
>                                        struct mempolicy *mpol, pgoff_t il=
x);
> +struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_=
t gfp,
> +                                                struct mempolicy *mpol,
> +                                                pgoff_t ilx);
>  /* Below helpers require the caller to lock and pass in the swap cluster=
. */
>  void __swap_cache_add_folio(struct swap_cluster_info *ci,
>                             struct folio *folio, swp_entry_t entry);
> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index da65d75ceead..5ccd93946132 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -432,7 +432,8 @@ void __swap_cache_replace_folio(struct swap_cluster_i=
nfo *ci,
>  static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
>                                         swp_entry_t targ_entry, gfp_t gfp=
,
>                                         unsigned int order, struct vm_fau=
lt *vmf,
> -                                       struct mempolicy *mpol, pgoff_t i=
lx)
> +                                       struct mempolicy *mpol, pgoff_t i=
lx,
> +                                       void **shadowp)

I was going to suggest keying off vmf not being NULL instead of adding
a new *_norefault variant, but I realized vmf is not always passed
through in the swapin path. swap_cache_read_folio() always passes in
NULL. Is that intentional? Seems like only the sync swapin path passes
in a vmf.

I honestly didn't look too closely to figure out if it's the right thing to=
 do.
