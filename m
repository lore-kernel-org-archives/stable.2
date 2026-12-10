Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926475;
	b=oIP/Qh/t8gO8gVjiOoGAj0jAW9yt/GBs12XJxt17ZGKF38iwgd5yB/X/RxUeiz9r5IOO
	 lhUOw28prhU+I+3a+1qhAO7w1dj5virLAOK//9AUWz0y8/hP3L+D0Z6qGybKzeie/+0b6
	 KRlWhC1rPPxlxZSMgrMtcko2wB9B2tWbwwR/67szlT9LGM9+i5PXQh9Eg6CXTXKmlST06
	 uko8xOl22sR68el1VPXOQzsm44hzkklcXjmaPUWDovGns0Wb+/gW1vY/4nQAQPuXURjRA
	 6W1WB7r/W6KiF8+4BPP7j530G7PPA0nqJC5E1AuKJHC8q8O+cdsla7K+0J0srJS7n+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926475;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=N3qHbbe34cxlObSOO+XMYu4g39gh4yxr2czXMYb19f4=;
	b=liRms1XaXsKe/luYqaFQpTpO6YO7H5JQzArwU19WAwR7csa9hfRkzFLDEyKeFXdvRpmn
	 FP0gak04LsZ13brfr6HRp9+KGlwRWO7zpho0v4JP9cyLUErBP4bS79s+RrFndUEVZPbBc
	 GGXuppQU/BwjJHnARsZ6kO+8zkzNItbps85dAqt/q7EkJf9/vyLwOxXZtgwXOlX0GHnab
	 CofpcPj3LEnwIVKAHqRO5H+adVe3deAM5XhzHTNnjpFVkwJhQmPvk3M4mmDuyMVVuhwyl
	 Y1EgJqU86F5eICjhSD9ywJ1fpACPHUOJ07DLsP2PAWrBx0PIIQEcWACnw/3LjJ2mLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVZ2jmPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58028606A339
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVZ2jmPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE18A1F00A07
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926474;
	bh=N3qHbbe34cxlObSOO+XMYu4g39gh4yxr2czXMYb19f4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VVZ2jmPoilw+Ul0DlcG4mMqSvGNaB8mxRMKK3+3xShwa/OvGI+l4Hj1XPJ8PY9juv
	 OmquwRtg5sxtzcqzoVKedmLQXtvPGDAXFlZ0ALR0a79RTgMHBSf+7r3T89Bwmr+ARi
	 Jih4LEH94vLBgnsKXMZmOwPnratLx/feUAUVh0tn8rF5jUE4tmqkQZC4O+L4mTFCOX
	 a1CAlMy0avedh8snykaNhJ+sdbomWX2Zcl8PxT9KDetu2y3++JpDxHG9MlKAf33Nw7
	 YNPuJ8aSS9NORaAgKkswnN0A7PvgVFEuotTITTdiZrGt9LvIx1lbJ12p0PyfckwTn8
	 7izfrIItqWV1A==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so17749666b.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:14:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/gmHgZuR0k/2gyBsIk6z2xyFN8Q7V3CTFOlkwXdSVEXMpHQjJ+AjtlxHhxbFPbMfmod8ajRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2IfShmBSLhyzM4nJUlGErKRIEWqOJHg01CgxKjiRbZfZijGx4
	G7xrjV6C7JaRJ83Si7+V4vJOc5JwCZxliho4V1eDNUXxFI8WO4fQJYb+B0yefFLjhGaRP+uZwk9
	+85pwoTQAnAh2R7+d5LMedmlE0PGexKM=
X-Received: by 2002:a17:906:7314:b0:c55:4874:e8ea with SMTP id
 a640c23a62f3a-c55d119ba2cmr2058966b.46.1796926473856; Thu, 10 Dec 2026
 10:14:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
In-Reply-To: <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 10:14:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
X-Gm-Features: Aa3M54r2DuGtZQrOW6qCnBSsNMmo4IQ68oG86gtfwOut0rRygsixshsGZFOCK0w
Message-ID: <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 811e240d71c8e..75635319314a9 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
> >                 return -ENOENT;
> >
> >         mpol = get_task_policy(current);
> > -       folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
> > -                                        NO_INTERLEAVE_INDEX);
> > +
> > +       /*
> > +        * Avoid OOM kills, reclaim will fall back to other memcgs or using disk
> > +        * swap if possible. Otherwise, an idle cgroup at its limit can be
> > +        * randomly OOM killed from writeback.
> > +        */
>
> This comment could be a bit clearer by explicitly stating that only
> non-reclaim paths can cause an OOM, but since that's already in the
> changelog, it's fine.

Hmm I think the key point here is to avoid "remote" OOM kills. Reclaim
paths happen to avoid OOMs because of PF_MEMALLOC, but if they didn't,
I think we'd still want to use __GFP_NORETRY to avoid them here.
Otherwise, global reclaim can cause the same problem and cause an
unexpected OOM kill in an idle cgroup. Right?

>
> > +       folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN,
> > +                                        BIT(0), NULL, mpol, NO_INTERLEAVE_INDEX);
> >         put_swap_device(si);
> >
> >         /*
