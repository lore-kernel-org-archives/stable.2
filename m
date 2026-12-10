Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796895739;
	b=qTkBI+hQ8ryIerO/QUP5ZvNhoP2R2gpTt+WE3xXo6XUpPTfRMPgvwIWkOlAp98BS5EoX
	 c+rukx73Xan1yNdvCvcghwFAfyPf04Lbd+r5P6qKkT8nw1sSwV31i+RlooIe3q5vKi6S9
	 2fE+lqJVTHhlKiN04pEKBGjJwlH+4X0XHKpGmNCZ6AfOXEJGnh5aztnJpe9ahbxphwFIu
	 awEJEZb5DJN14Fy8JP7cmftLiLE1ulB2QiQ1cn7jiS1pB/9J+o7fjWsYrXBipOxGaEFi+
	 J/W25qi9JuDZLABotD8J/Zo0FR1vKHlDV2jdoTY+7c04O/IxBkpubWj+4R+3zS+o68g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=EscCxEJM4PDud6UydtVXiKCn+vI71GoL5fcmltdPzFE=;
	b=5KytULW6KAJuzKUqQVnAKZpWeNIobhTEC1tJ8SEAUoHU3i+EQ1o4hYlIk20WW4JuazuE
	 tMUR1BPSvAhK4Aufcl78OBoFAlGe4P8YlaR+C9Z1/+tRKEq04S9aWJ92wJKA1j4dfgrDh
	 xQ5BMWTGDFpkwwLfFvFaaCYGIylrkhqsLk42zLH2kOgG11xh/5OTq2zqCSJBRNgSeDI49
	 kiBveH5Bm+6NqpPfjczZ3tTwHz8LpkH88EVVP9RkgTV4k/k04MAUeIsVq/XWXrW25MAte
	 gisBxyTCqpcgvYW/nRur3jw4vBiaIcclmPilxV5e4yEoAG9KrlQqr7wEcEidH7/Yt0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=IN6VFGMp;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB28606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=IN6VFGMp
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA46thD3755550
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:42:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=EscCxEJM4PDud6UydtVXiKCn+vI71GoL5fcml
	tdPzFE=; b=IN6VFGMpoVvqHv0ZmjzpdTfsUaJ0SsNnRBQqUgm4E+0Box6RiDO1j
	BXohFiZqbFHmrXX3b6Mj8Aa1X8Z8Qlq9aaOtzP/LyaZkUvHTUyPuJ5APQOamtZPw
	A8OAgjlnzxV0L7z65bsDVthuvu5Idp5QSE+VVk3E1lL5YXhyh111JXz8lrp8JD+p
	Kw5umht67tSgZLTF/yU9nMUoPVjOllIlqr8KowIt522d9GCiBl7lV5Nf9IhdjPau
	J7dpo6cd1b6GAb+Alu33LHGc0pVx77JOp5IvP4atW10nuKR4F9KFlOUYwd4gmKrD
	RSSQV9tIBMS4uEnZhaiY27NdcnoPc2/IA==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jf5nbr2xh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:42:17 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6bb067d094fso899834a12.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:42:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796895736; cv=none;
        d=google.com; s=arc-20260327;
        b=Dh7qvNG16g9MG3unMn3V+amNHK9PkRWFA/lUBVSSKZk5WOKCc+qjiSvhl0b9GuEnDw
         AosR1IErvI+u1x66lQY44/Ac0sx2zELvxx4xzbMfOYkMuXa3xg0tF+cQ8yqNLm6ZXU9+
         hrDDKhHxrxTvIsfzXu2lF7adsh0ZZkUs5HO74bx9n5ydmyAh++NQMlr19poJ7HTKCR5f
         rVQV7mfhyoYeIjgFYwlnU9/VArbOmWo0uLbnrqIvzxAnXfjy4gqN+PrPo7sB2yE6QMhb
         X/DjTGHvorkCuriBg0ZYA2kttewLUOFXUzByGW3LXTKAetqLNrybV0QKx8AuGmWUqHzW
         m3vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=YgWmoMZcKsIuNMA4XQ4wdSx27iArxCoi9xorYWIqrz4=;
        fh=Z0PdFEmA9wOemKpxcqeYYvUMiT0NpGSKHkdcInX4OuA=;
        b=rENxi7jdS+yFT1rmuDSk5x6O9nrGVt30kLR1X4Sb4HLHI6lT166NDzR86w7JnLrSBu
         WaYDipzMm7VEVkLdNTYc/AfzzoO0qjgMMayxyVu1nBbvDjC/JgW94SejxSSsJnGsv4xH
         SyBeRTpjwJjtdfKCg8Z6EE28oIY1TR37xfPa97kk3qWH9F8pJQSLiG77vIqTWLbuQirs
         tTpvC5hI/FC9dm3NjP7t+w4pe5Q1AWVqKmyoM18oI63dCwV4pQKuX0vQN8nabsFnswnf
         I8gpiswvbSVudRDZzpItA4xND0kbSXPknB4tQQWiEUcTi+rbwf7nidvNPfmYGkhb19MK
         erDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895736; x=1797500536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgWmoMZcKsIuNMA4XQ4wdSx27iArxCoi9xorYWIqrz4=;
        b=bN57owpylV5kzN3NDmX2/w1OVewojOQdeWoIRpctBzqjwZwbYPKJzVsuhTQJkN37Ed
         MMD4zQZn1YAGRzsNikHF2DZxz5qJx07VbAJEwA49kVBuhVz6IW5LLxfObAqgOjt29ErB
         i9xcgrR3Exh2gnR/0mg1U7BOj2X+NuzElwDNpYGY+1j4M8jEraHPCyymZSgEB1zkqX/Y
         s4/kFt4z00dlTLjozbApZ/mSzstZ93Rgxp5+BeCK6SehsuljenCRwWWb2UjU+JbKzRrj
         XiIUB+DkqQlMByDEZrqkeBQyyL8JgHbtYmqK1EkPgTrWZl+SUiXRBmMMdMYTxH1fL70p
         8VJA==
X-Forwarded-Encrypted: i=1; AL+hErHiqgrntlu+J2CqJLyRldNoYE03uYp5f4//kTXT541YJbrXFaWM/6it7GWkEQoG50F9C05+C68=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq41C96JY/3m9HH+6Tn+I7X8T57RypnktmysLo4b4/3wP1r6pc
	IYaoswiliCRgHowOxEYY56OcVeKQhBtO2Si7tIBJvumCWHkAJGDfQ4wUcyJlnz4zMGA/txAVnrI
	pyxXgerYvQwJBM7WBuNGtXZrvaIErWt2m4SgO7c5yQQdAb2MtxVDr9bh2fzkkzfQEo7trIhrSzP
	hwRxmMLrwiAw1jjm/mtVp952DSWNfPcRc=
X-Gm-Gg: AZFdTZe2u11yTsnGGH9pX35ciQRAQY2dqcOukcF1QdCLWgXxW+BuvjF7Lr98kK2Lr4s
	kNwo6OeSfTDmZhcGuSoiKv/ejVhJTlUkizaCphSyQqESm8sHlzOoxMwGtk1zOdoAZvpjoFdk1jE
	yVWWim1EerX5L0hdcHzwXMFgRuWo8xzsJDatVYAKLzFPxbH2udaUIXw1id6s+UZnI3fdVe4VGHW
	EZiXzfUMJ0NyTuMMg==
X-Received: by 2002:aa7:d8d6:0:b0:6ba:a799:d9bb with SMTP id 4fb4d7f45d1cf-6bfd90bc9fdmr831246a12.9.1796895736178;
        Thu, 10 Dec 2026 01:42:16 -0800 (PST)
X-Received: by 2002:aa7:d8d6:0:b0:6ba:a799:d9bb with SMTP id
 4fb4d7f45d1cf-6bfd90bc9fdmr831236a12.9.1796895735772; Thu, 10 Dec 2026
 01:42:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org>
In-Reply-To: <20261209194716.661271-1-yosry@kernel.org>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 10 Dec 2026 10:42:04 +0100
X-Gm-Features: Aa3M54oEBrXr4l5Tk-CoY_C-vveGuqlbw7r28FKNPbKyYsvUivODhxer-cWqvKQ
Message-ID: <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>,
        David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX7aJJCWUGFRI3
 PE1WM3DNQlzzIAmUPl2RabV5R0f6oKHXfdWPHE/QNKOUFZQ38DKEq8JByMk+xzm0flLmgGSozyn
 JFDiX02iKSz4iJopsrCFv9i7bm1VegI=
X-Proofpoint-GUID: lLfkyeHRLmj2PGv3JGtukvxc6YFzFV3d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX74+NAjZ2+Z+H
 /YRzl+Jd1ZIBIXMQYV6SJlgru4PuQFq8nP0yKhvlZhHO+CgTLkBxxG0gRE9GzkDZzhNtie4zGjV
 zbfh7BvjbFQ9Ocmsc8PUQlXym2A3YLcLthAdot6BYnFNaWr+M9u3KMMYuVHWXyjvaijB8pJFyQJ
 H0lHKas7CIfTZ359mUoPPP3bEXZvPupRr9YZtuitAvM9qwbGc+KcIld9MBJQ6dthrBGgTZlHx2C
 YJ+d9OlBFmK0zTG95apRYp4wNA7JVKHA1Z96G2V4RtA9h+CCY+JxlHuOPWmSavoiq2yst5/DrKS
 9fKOysWmAXa1iJZ7wOETzj/CBSpAyWeugHHaHKckRjYtnjo1f7Z3tdk5sAzUQcpNDG85xTOdFqW
 /i4Mv1v7cQAIRYGrUep9OVPHxlzabvgHBhjWGF4vt6tEgwZ2D6WpK8j9Ym6xVI2R6x6I/6eubGD
 1dh4uPLCHN5Q8pybg+Q==
X-Authority-Analysis: v=2.4 cv=LoEHWXdc c=1 sm=1 tr=0 ts=6b1a73f9 cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=xdHMd2p6yPdt_hyJj54A:9 a=QEXdDO2ut3YA:10
 a=22KAYETGZJnyhCxlFjxL:22
X-Proofpoint-ORIG-GUID: lLfkyeHRLmj2PGv3JGtukvxc6YFzFV3d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Hi Yosry,

(thanks Nhat for ccing me!)

On Wed, Dec 9, 2026 at 8:47=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote:
>
> >
> Zswap writeback allocates a folio in the swap cache, decompresses the
> previously stored page into it, and then writes it out to the backing
> swap device. The allocated folio is charged to the memory cgroup that
> the page was originally swapped out from.
>
> As the folio allocation uses GFP_KERNEL, the allocation can trigger the
> OOM killer if reclaim fails. This could lead to an idle cgroup getting
> an OOM kill somewhat randomly due to a task in a different cgroup
> invoking zswap writeback. This is possible in the limit-based writeback
> worker as well as non-reclaim shrinker paths like drop_caches, which
> unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
> force the cgroup charge.
>
> Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> writeback path, similar to readahead_gfp_mask(), to avoid invoking the
> OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
> their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk on
> -ENOMEM.
>
> zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
> entry was already invalidated, which would unnecessarily halt the LRU
> walk. Return -ENOENT instead.
>
> Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiatio=
n")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---
>  mm/zswap.c | 23 +++++++++++++++++------
>  1 file changed, 17 insertions(+), 6 deletions(-)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 811e240d71c8e..75635319314a9 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_io_ct=
x *ctx,
>                 return -ENOENT;
>
>         mpol =3D get_task_policy(current);
> -       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), =
NULL, mpol,
> -                                        NO_INTERLEAVE_INDEX);
> +
> +       /*
> +        * Avoid OOM kills, reclaim will fall back to other memcgs or usi=
ng disk
> +        * swap if possible. Otherwise, an idle cgroup at its limit can be
> +        * randomly OOM killed from writeback.
> +        */

This comment could be a bit clearer by explicitly stating that only
non-reclaim paths can cause an OOM, but since that's already in the
changelog, it's fine.

> +       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_N=
ORETRY | __GFP_NOWARN,
> +                                        BIT(0), NULL, mpol, NO_INTERLEAV=
E_INDEX);
>         put_swap_device(si);
>
>         /*
> @@ -1121,7 +1127,7 @@ static int zswap_writeback_entry(struct swap_io_ctx=
 *ctx,
>          */
>         tree =3D swap_zswap_tree(swpentry);
>         if (entry !=3D xa_load(tree, offset)) {
> -               ret =3D -ENOMEM;
> +               ret =3D -ENOENT;
>                 goto err;
>         }
>
> @@ -1233,9 +1239,9 @@ static enum lru_status shrink_memcg_cb(struct list_=
head *item, struct list_lru_o
>          *
>          *    Temporary failures, where the same entry should be tried
>          *    again immediately, almost never happen for this shrinker.
> -        *    We don't do any trylocking; -ENOMEM comes closest,
> -        *    but that's extremely rare and doesn't happen spuriously
> -        *    either. Don't bother distinguishing this case.
> +        *    We don't do any trylocking; -ENOMEM comes closest (e.g. whe=
n a
> +        *    memcg is at its limit), in which case retrying immediately =
is
> +        *    unlikely to help and the walk is stopped.
>          */
>         list_move_tail(item, &l->list);
>
> @@ -1262,10 +1268,15 @@ static enum lru_status shrink_memcg_cb(struct lis=
t_head *item, struct list_lru_o
>                  * Encountering a page already in swap cache is a sign th=
at we are shrinking
>                  * into the warmer region. We should terminate shrinking =
(if we're in the dynamic
>                  * shrinker context).
> +                *
> +                * Also stop hammering if the allocation is failing (e.g.=
 hit
> +                * memcg limit).
>                  */
>                 if (writeback_result =3D=3D -EEXIST && ctl->encountered_p=
age_in_swapcache) {
>                         ret =3D LRU_STOP;
>                         *ctl->encountered_page_in_swapcache =3D true;
> +               } else if (writeback_result =3D=3D -ENOMEM) {
> +                       ret =3D LRU_STOP;
>                 }
>         } else {
>                 zswap_written_back_pages++;
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>

I agree with this change, so you can add:

Reviewed-by: Alexandre Ghiti <alex@ghiti.fr>

Thanks,

Alex
