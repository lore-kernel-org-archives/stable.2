Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865273;
	b=gSuT8onNP4DV2qumttC94oa7Fwnjx/dfSXeaKLO1LoyLUSCyh8k5SR3n1hil3mDi1rQZ
	 A70mKB49exGfQt6uv4wrfFRQBgtAWDQWpgx/zj6yQAYac3HsNqP5+oxDxm9PiKnNSXOmp
	 dsRJwPnZKJGtFU4hIf14OeSM5VoU9hlrY1BAtkyVotpq0PbEQhB9TCuNUPWvWBwoXQfbC
	 R4mBUuNVvdoeqvPzw407MVt5Ob17ggzYCkZsEnyvpkw0RMH9bDqFoP8B5dcUtytVmJ4S/
	 tUGKCBpjoUlvWQbxmWgdoqc4ZTejsFalG9QkhFNObcn4kHIbI8MxZ4Aq8Bj8lbZpKMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865273;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=siAY2J+lpMWuW7UVIsAWZzWauwItuOEbsqwLB8k21sw=;
	b=dNZb56gvFvH0WvMaYtKzNw6KBiVC4b45betOUphmsoaRnzV7Jmd6B/x5iDz+5LVR9Ub9
	 EIvAGlex0G0JEcVY3XJXQqwbom6EdMPizQYbPc+PVG1YTOQB+cPPsBQBJAomxx6hM7Uzs
	 l521oXkRwdmCi5SplVDN1G10ahHeFqAP/dMbqLwcVV/+eG3kj0r0eBbs1u26AkJrg97jv
	 BiNCgpNe7Lcnr41sX8chpGRMSpAXtclQyr/v1yUlMZGzZnSJHYE673LCFY1rIBKCQMLgA
	 p8W3mvSn80rZ9Fzu23WAUQKuFqDGkTfVbW3nTM29Gl7DZbUF4gVS46epm+Yejmvxl4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzMn4VUm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C6B606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzMn4VUm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00211F00A10
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796865272;
	bh=siAY2J+lpMWuW7UVIsAWZzWauwItuOEbsqwLB8k21sw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TzMn4VUmARU/YF5vc9ViMv3PH5PAdmxGK/kkbr4BXGH2b+PhNq7s8LUf/t/U/3/sL
	 rEYTxPNI5Glxciaajgj6fMQyjNmVbHLvA990IKUD6KnjPZYwOQAm0MxbLQfipUCjlN
	 l7OR3XzSAnFV79qcUhEjSg8Dt60dcouloOezcPj74v6Jg52M/+78xhYK1Ewm431z8O
	 GRDF8MPlHho4PWoRNuu+IS2C6XcqYnTgcs7/NojsyJmjNzhiz/CUH24aa9I7Tao4M2
	 mdKaXxzHhzS/65s0hnzXRMWUjo4OdJVjniCxiN3r5nnll8mhgDovn8ZTqTOGcZqYiu
	 KwBJICUu9HWeQ==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c553fbacdfbso169712566b.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 17:14:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0++qA4yUU7425x6smm7SqTLXUwMc1VM1MB80tDkMfqZc9m+X3eDqgo7LktIfZXlmqNvRrvks=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg1lT0c34EkSNVj0CxlWMgOYnvMhkXNEo0l1f2dqiOwWeIYHN9
	1FemEVZnTQ2zZ71e2ka2gebLmQi9PiCVKxIyql+uMrcHwmNgyOXpNHAj33L63cvfsG96qdeD40a
	7VjTAKU4ri9LPZbJZtyGNxf8ueIWWQvM=
X-Received: by 2002:a17:907:809:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c5595f7ab13mr353687766b.13.1796865271724; Wed, 09 Dec 2026
 17:14:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
 <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
In-Reply-To: <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 17:14:19 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNAbRFTsjX1gtBmD6CAnM1a1i2V8jSSF=E-unbhOt3=MQ@mail.gmail.com>
X-Gm-Features: Aa3M54pNm-fN9VQbIa7TMb-JPujRcIlygrFapww-KD0EsbsChY3-E3TPDsXVGN4
Message-ID: <CAO9r8zNAbRFTsjX1gtBmD6CAnM1a1i2V8jSSF=E-unbhOt3=MQ@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Nhat Pham <nphamcs@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Wed, Dec 9, 2026 at 4:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > On Thu, Dec 10, 2026 at 2:47=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> =
wrote:
> >
> > (+Alex, who did a lot of solid work on zswap shrinker these days).
> >
> > >
> > > Zswap writeback allocates a folio in the swap cache, decompresses the
> > > previously stored page into it, and then writes it out to the backing
> > > swap device. The allocated folio is charged to the memory cgroup that
> > > the page was originally swapped out from.
> > >
> > > As the folio allocation uses GFP_KERNEL, the allocation can trigger t=
he
> > > OOM killer if reclaim fails. This could lead to an idle cgroup gettin=
g
> > > an OOM kill somewhat randomly due to a task in a different cgroup
> > > invoking zswap writeback. This is possible in the limit-based writeba=
ck
> > > worker as well as non-reclaim shrinker paths like drop_caches, which
> > > unlike normal reclaim do not run with PF_MEMALLOC and therefore do no=
t
> > > force the cgroup charge.
> > >
> > > Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> > > writeback path, similar to readahead_gfp_mask(), to avoid invoking th=
e
> > > OOM killer. To avoid the LRU walk hammering on memory cgroups that hi=
t
> > > their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk=
 on
> > > -ENOMEM.
> > >
> > > zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zsw=
ap
> > > entry was already invalidated, which would unnecessarily halt the LRU
> > > walk. Return -ENOENT instead.
> > >
> > > Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instanti=
ation")
> > > Cc: stable@vger.kernel.org
> > > Reported-by: Chris Mason <mason@kernel.org>
> > > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> >
> > Mostly LGTM. I wonder though, if we should only change this kernel
> > flag for the background shrinker. The other zswap writeback mechanisms
> > already happen in PF_MEMALLOC context and would not get OOMs here?
>
> I don't think it matters much. For memcg charging, PF_MEMALLOC is
> checked before __GFP_NORETRY anyway.
>
> In the page allocator, the only difference I can spot is this:
>
>           /* Caller is not willing to reclaim, we can't balance anything =
*/
>           if (!can_direct_reclaim) {
>                   /*
>                    * Reclaim/compaction cannot run, so defrag_mode's stra=
tegy
>                    * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. A=
llow
>                    * fallbacks rather than failing the allocation outrigh=
t.
>                    * Not for __GFP_NORETRY: those have a cheap lower orde=
r
>                    * fallback, so failing beats fragmenting.
>                    */
>                   if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
>                       !(gfp_mask & __GFP_NORETRY) &&
>                       (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
>                           alloc_flags &=3D ~ALLOC_NOFRAGMENT;
>                           goto retry;
>                   }
>                   goto nopage;
>           }
>
> Here, the difference would be that writeback allocations will no
> longer clear ALLOC_NOFRAGMENT in some cases and won't allow fallbacks.
> So if the memory is fragmented we'll prefer failing the zswap shrinker
> than fragmenting memory further (e.g. by falling back to a movable
> block). Practically, since the allocation has access to reserves, I
> don't think a fallback would actually be needed.

Actually, can_direct_reclaim should be true here, so even that won't happen=
.

On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Wed, Dec 9, 2026 at 4:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > On Thu, Dec 10, 2026 at 2:47=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> =
wrote:
> >
> > (+Alex, who did a lot of solid work on zswap shrinker these days).
> >
> > >
> > > Zswap writeback allocates a folio in the swap cache, decompresses the
> > > previously stored page into it, and then writes it out to the backing
> > > swap device. The allocated folio is charged to the memory cgroup that
> > > the page was originally swapped out from.
> > >
> > > As the folio allocation uses GFP_KERNEL, the allocation can trigger t=
he
> > > OOM killer if reclaim fails. This could lead to an idle cgroup gettin=
g
> > > an OOM kill somewhat randomly due to a task in a different cgroup
> > > invoking zswap writeback. This is possible in the limit-based writeba=
ck
> > > worker as well as non-reclaim shrinker paths like drop_caches, which
> > > unlike normal reclaim do not run with PF_MEMALLOC and therefore do no=
t
> > > force the cgroup charge.
> > >
> > > Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> > > writeback path, similar to readahead_gfp_mask(), to avoid invoking th=
e
> > > OOM killer. To avoid the LRU walk hammering on memory cgroups that hi=
t
> > > their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk=
 on
> > > -ENOMEM.
> > >
> > > zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zsw=
ap
> > > entry was already invalidated, which would unnecessarily halt the LRU
> > > walk. Return -ENOENT instead.
> > >
> > > Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instanti=
ation")
> > > Cc: stable@vger.kernel.org
> > > Reported-by: Chris Mason <mason@kernel.org>
> > > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> >
> > Mostly LGTM. I wonder though, if we should only change this kernel
> > flag for the background shrinker. The other zswap writeback mechanisms
> > already happen in PF_MEMALLOC context and would not get OOMs here?
>
> I don't think it matters much. For memcg charging, PF_MEMALLOC is
> checked before __GFP_NORETRY anyway.
>
> In the page allocator, the only difference I can spot is this:
>
>           /* Caller is not willing to reclaim, we can't balance anything =
*/
>           if (!can_direct_reclaim) {
>                   /*
>                    * Reclaim/compaction cannot run, so defrag_mode's stra=
tegy
>                    * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. A=
llow
>                    * fallbacks rather than failing the allocation outrigh=
t.
>                    * Not for __GFP_NORETRY: those have a cheap lower orde=
r
>                    * fallback, so failing beats fragmenting.
>                    */
>                   if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
>                       !(gfp_mask & __GFP_NORETRY) &&
>                       (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
>                           alloc_flags &=3D ~ALLOC_NOFRAGMENT;
>                           goto retry;
>                   }
>                   goto nopage;
>           }
>
> Here, the difference would be that writeback allocations will no
> longer clear ALLOC_NOFRAGMENT in some cases and won't allow fallbacks.
> So if the memory is fragmented we'll prefer failing the zswap shrinker
> than fragmenting memory further (e.g. by falling back to a movable
> block). Practically, since the allocation has access to reserves, I
> don't think a fallback would actually be needed.
>
> >
> > (Might actually ended up being positive for performance, who knows -
> > just trying to reduce blast radius for safety's sake).
