Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836049;
	b=qDfS1/gpZJHwIm8ub4cArbDRv0WI0MT/ifVPkn/hRxQ4pLI2Z4HCFk9M/8AuSSAvf6MX
	 L3Ez6MVIlQ2sY6NP6NeknIapj6GvfF+Nc9QS24oCHT+gVnTfO2aB3ceHZju3u3Xete/xa
	 wP3JSuuF0TyXm5hBHJm7jV/hVEwsDixLNs/raeIXaf6EmZEuhw9ZibwCkkWXwWXNSheAG
	 PEBuTRwHUyeEw2bU7qHJbhUlrULWZEu1q4eHPA4xLA32yLFRhkH/wtHscskZKzAj3H4lo
	 QX0+YtncTe3Z4Bkke+c4ia05dJR3HfzYiA5k1uLt+ZtgDm3KuP6wBtr/3YhcBeiwK8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836049;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=bDrH/FxIwMVf4J+9kkw/e9j81LHN9KFZRtQ9eqdkxFA=;
	b=yTtGDpWHQB/CGWYQq80TlyhU/9WoMOdYJHcpQDTDCe4zfmyuc5PchPThfOViZ7mmQeox
	 s2fX1SvUmJLhahjUMhzW3fuSwGS9A6turI28aVCkGcwiOd3T0GdqMHL92VmG9fE6vyA2v
	 +L2M+X5caZYBwSo/2+BH2p2On6w4/Wq/MQWsdNLv5qDYJD21HJV/x2sXt2zCQ2VFtIbl2
	 jRH89DrrgB5yqtL0KMgRCw4oitZM7s6aXLdC79Zq3to9DQ6b6dVYjw0YQMQOaoYpA1ZUv
	 k29TgCgiCOraDVy/6GH7C1+6UbpoNMl3fd/Ji7poVjlAlDrF5Sf+y7qXJUjhUGRHWag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPZY2Mf4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A120606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 17:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPZY2Mf4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EFC21F00A24
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 17:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836049;
	bh=bDrH/FxIwMVf4J+9kkw/e9j81LHN9KFZRtQ9eqdkxFA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bPZY2Mf416rl5ptLhU7Dx9mCG/DqAcYi9swzjocAuaXDrfzw/7hals8coZ48IWqrz
	 KA5UYa0ZX2VVW6FkyBm04N4uJgmvGcf/5lgcn0/35cCeJZAqAuGKpOUax6eqx1j0H0
	 j4zf+0ohh1SPKFmc9LzIKtknyARbT3l4fcSqmUFzka8L1njh3QnT5Fk+WLReybXhPx
	 8IdU58RNT2+6TG8gSEHSjqwsH/f/iLUBhleoBKTAqxRfnyWlP7kxPaUDbTKc56gYqe
	 099152YHd7YoAvvW1+AyVgCb/IkyQ0dVRbRyXLSOUqpvcm/7T6fu3VsVPq1eefHC7s
	 xioBeIDUQUGIg==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a574bffso177440566b.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 09:07:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH4mwgbbkrh+e9GTdPPGwmRMuVLIIqUKiHWFYjMK8Az2wszua/gl+I9lQkL9Q37r9TZTBFykjw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZkoP+3Zej+tsfRbJjrV3YoTt5aerTF4lZG24e11k4zOC5QJ4j
	CqwhS4MPiAIRy+Z2W6KWX6N699UgpluqHOyXXdZNOrXQF96hR0wcb6g9zRKr0G+plKv6F0gKdEj
	j59THz1Y3K2sBNJFK+JEb3TOmYFsE96Y=
X-Received: by 2002:a17:907:c387:b0:c52:4f3a:bb15 with SMTP id
 a640c23a62f3a-c55965f20a6mr268617366b.19.1796836047925; Wed, 09 Dec 2026
 09:07:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209081416.1152860-1-alex@ghiti.fr> <CAO9r8zN6T3U+tV8TStCf24_8Wge5aD8V3GtcW0Xc55SP3Ah2iw@mail.gmail.com>
In-Reply-To: <CAO9r8zN6T3U+tV8TStCf24_8Wge5aD8V3GtcW0Xc55SP3Ah2iw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 09:07:14 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPCC36BSWSC0e5Pf7LYF33DO=QGo8PuFsnyc9BKiCCPPQ@mail.gmail.com>
X-Gm-Features: Aa3M54riNPoG_z4gAQnP3U3oj8SLNhegBmWuOnJwtuCuH_KUeho2noy9g66-tvY
Message-ID: <CAO9r8zPCC36BSWSC0e5Pf7LYF33DO=QGo8PuFsnyc9BKiCCPPQ@mail.gmail.com>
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

> > diff --git a/mm/swap.h b/mm/swap.h
> > index d488a69c2809..778c0b2c10bf 100644
> > --- a/mm/swap.h
> > +++ b/mm/swap.h
> > @@ -316,6 +316,9 @@ void swap_cache_del_folio(struct folio *folio);
> >  struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t gfp_mask,
> >                                        unsigned long orders, struct vm_fault *vmf,
> >                                        struct mempolicy *mpol, pgoff_t ilx);
> > +struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
> > +                                                struct mempolicy *mpol,
> > +                                                pgoff_t ilx);
> >  /* Below helpers require the caller to lock and pass in the swap cluster. */
> >  void __swap_cache_add_folio(struct swap_cluster_info *ci,
> >                             struct folio *folio, swp_entry_t entry);
> > diff --git a/mm/swap_state.c b/mm/swap_state.c
> > index da65d75ceead..5ccd93946132 100644
> > --- a/mm/swap_state.c
> > +++ b/mm/swap_state.c
> > @@ -432,7 +432,8 @@ void __swap_cache_replace_folio(struct swap_cluster_info *ci,
> >  static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
> >                                         swp_entry_t targ_entry, gfp_t gfp,
> >                                         unsigned int order, struct vm_fault *vmf,
> > -                                       struct mempolicy *mpol, pgoff_t ilx)
> > +                                       struct mempolicy *mpol, pgoff_t ilx,
> > +                                       void **shadowp)
>
> I was going to suggest keying off vmf not being NULL instead of adding
> a new *_norefault variant, but I realized vmf is not always passed
> through in the swapin path. swap_cache_read_folio() always passes in
> NULL. Is that intentional? Seems like only the sync swapin path passes
> in a vmf.
>
> I honestly didn't look too closely to figure out if it's the right thing to do.

Never mind this, I don't think we can key off vmf anyway.
