Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276433;
	b=sMqgi42MzKj8PmPRf+bdX0VG+GA4jaEaLtsy4oF/phNSFvIYJQNeoubaOJrHRlyNGryX
	 rfTw/NDUxr6e85Tr3vQLSrUP/8c22d2J/9l9fTTlayeGlY9MKNKLBSb849oH7bKyYsN9L
	 oLRklOR4DFTsAoyfWQNh2tIhbhTpLl473LWh7xefaoA69RpJEuh2mp0Kbpm9TsSHJ9YQp
	 De5kBLKXjyiwC+C1Xg76SLGji5eRQwm3kzUCaaZcXVzWnBiYgi+pM0moLhzObBZHLKRq+
	 j7jeuhSWRJMg/hWA3oEiM3MVrxNs2i4JP8NgMXizCJnSdP4nU4W3CiWYclfz+B8jcWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
	b=JBDEWPSCFTmGxSyK9seyJhcMnYtRIycNwy7FuJ8XoFPBllSjFszl+Ex7EImeoEzq6hYD
	 8qRwAGLMf1ZQuWgvhSaP3IlGOBkRDGGlSbKKE1lGgpISw0NVpQ3Mz0m6hlqmgw2qxMQ8G
	 2v2sQA8XdLLiP6hJ6hy3Cx+4J+0yjn1MlZB0Y7xbB/+CZ8B/bMGiJruqL2AaTQK2XWEOp
	 WL+InwfMbMyz4s64zEcE87nosjPj722+QeP2hLiiBnC9rnDM2fVCfyDLVGgd0f7ZE+cts
	 JJ5tz3IrHOQVbJfbojgGAI4VO7mU2vnLoMfvkv/RnRNq6if+1aqEYCcTp9ggNwT3USQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+a98MNg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F4C606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+a98MNg
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1881199b3a.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:27:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276432; cv=none;
        d=google.com; s=arc-20260327;
        b=NwA7mCx2Rkjm8sgYj85lqLba9hAIKYasfRj3oxsz+0YIh4VqriFOKxAY28qClTdVou
         fwAwYARK0rrGNTKvhlEOldwdAprA+4emcOC/S1j974Mx/aOCD+ylmzf8i0X7pCun5mAk
         bC3RAyWDoUND79R8pgONygsL/rQLdjDUoMcIoWs4jTDHHws1Oq+5JaNLBFEK5064oWBe
         C0OR8CmljKrMmvMUXnh1aQArewamI+3cW3MOSP2M6RSoUtwHmo9uaoPvxj2Dr+gpSf6W
         PjCofoGf/ELrsIASn78WFdQSk42pqnoarm6z78pcWeBbtV6V4Fz1pWXiUDVfOHa3AdIt
         ouwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
        fh=Tjndl7YzOPAyel7VZnYRTkb1EPNcW4YfM7SgDNNUW5M=;
        b=BTTFeY/esAHxdh/CDab2c5qqGZbn6l41GETG1N9rESUMgfWi1tPCXt0wbS2/8P0UHa
         2RvIwgLWG9L7RiEq8X17+lMPSHnPLWwy05L0tPY/oDeH2J+p8gfyCgM+kudHkm4gZ0i/
         Iz0gwliNHrZZXPZ/qYgVSuz6gXJeAREbnS7hpiCFBVobTa5h3F81z+xK1LybmaPGFv+k
         JGoQ2BTo+t90pYeY0VLS/ka/FKkWYslwUuB+j1XOIwl7NqevMcZsGt8CckxH/mTXHbAa
         qJL7kLlOG1mQ6MBss2cj2Jo/LtQEWzU03XoNhFEYR7TJC78xoKgr99Z0sLfrme9HSuXM
         7kFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276432; x=1797881232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
        b=Z+a98MNgkveiQI0Qvc1o0DxmguB54GeOxSkHyuCBYpoSwzuzvwFmW6U0zjyk69Csbk
         o2FiKTYSIV0EztXdeTGwh/Hr7FBHgDXKdwHZ8irIHNaeEV2g84qsfY0Yp3RPgD62WEgu
         0MMrlafoOHzm9CALVDra5YHeFgZ/KTr1/OrqA0HbC146ImimHa6LYkD9XQtA/zd7ZA+Q
         P8gChxX6aUoHXyIyE/YwbbKCCspBDYoy6W9dceMFiYGzWQ3/zSw+CuWpqYuuVNFXrAxI
         PFSjvLw70p+X3KrwnPLeVsFLdBZ2PQu2kiyXvRRz+xsYKNH7BqNJggXV84mdBHueW9jS
         7IwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276432; x=1797881232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
        b=RMZR2f5hH8Fp0yCjPrwIpu3jud0dhDW9zMbg2jJcgSB9czG6o4Q66o10HUNwGcrrIA
         RrXMDgMgUYoyFJoYCFuebKyBVla9y8G+nL819NgZU5WFO49OQxUCCTe7t8gysAD4Dr0f
         2C7pkI2gOdYy18pZBsgnE7nbs/Xdsh4F4QpAPHp4eX+4NoxkTBmetmJVKZf75AwLZ691
         tRdbwrfH0lLXcX+ujm4+HQJq27STieVgNVbykFQv3sgOZ4g8ymtHqRzQ4lsGjbNInCPn
         bX4c5OTNnZsbxIaWNnP3fx09WQ9qB/N/rJ92MyIjh9VTx0V+5Br9EmFZYi7p+jNx2H5s
         Pp6g==
X-Forwarded-Encrypted: i=1; AL+hErEU+G3CJRhXfE/lvHPtqoygkGm989ryYiTvOv1TSked/wikzEMFjVYQuZcr/JRNB+OJpWgMzrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Q+pJcVM/K2nLQ4jIHmD25m+e96M72LUWRpm9o4oP3CS+NL2P
	1s14BaSZTGasgTsGKBKFcrnUe4+eN8xebXR4OiTpPDrKSs0Tdo81sXD5B5q6weuboTEKbmyBBrm
	iiujtvslmB5pK9vQ9srJXAoqBU4bpiYU=
X-Gm-Gg: AZFdTZdwWHDSv3fEpMzBsQnlNqtBYiQU5IWCHeVq1LQbLy4MCFFvpQl+k3JfRysFp96
	6wJHUCN5a/KOGgXh+6twcqVMpTGUboFtXzJ4IPiOQEtIan3reTJoRjKlSteK82mDj0YZ9DDzGaq
	fT+HZtY7JVmgFUuDtx2a4SmJjFAn7XufLIAHEI0iNT8zXGcxtSFOWdCd20VoxZOi3eZ3cZNvqjT
	4lt41HVVE0HkauPaTVFrZ4DbhFdsqyFH5U1AQdy9Ty/wGf/8aBnckAcWskDqyy+yRX40WtUnwAd
	Zt/u9rGAmqPOgLZQumhNT4lmSJBA7Fi0w09X3IbwrZbFStlJXis7PkIoI1n7kTtBbBE6GqHAJ3Q
	EJNhLRAgRmzkkI11l5TqU4D21LpITdM9aqlJ6wplDV83ieXMAZI6HtbwSpAWhPv6OTZn/hA==
X-Received: by 2002:a05:6a00:b43:b0:8e2:9858:6e88 with SMTP id
 d2e1a72fcca58-8e9ea9bb277mr5334440b3a.43.1797276431720; Mon, 14 Dec 2026
 11:27:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
 <20261214095956.75498-1-baohua@kernel.org>
In-Reply-To: <20261214095956.75498-1-baohua@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 15 Dec 2026 03:26:33 +0800
X-Gm-Features: Aa3M54pAIdGUFgOKPLXHKUvj_sIqlb32x1H9P5YpyV4YznXRgRbwg3OB79gZzao
Message-ID: <CAMgjq7AyLEiq6AZZzA0WUG6ypEupBcgVjnrrSAQNQ3FFK0OafA@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, axelrasmussen@google.com, 
	baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, david@kernel.org, 
	hannes@cmpxchg.org, kaleshsingh@google.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mason@kernel.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, stable@vger.kernel.org, weixugc@google.com, 
	yuanchu@google.com, yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:00=E2=80=AFPM Barry Song (Xiaomi) <baohua@kernel.=
org> wrote:
>
> On Mon, Dec 14, 2026 at 4:34=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wr=
ote:
> >
> [...]
> > Hmm, the problem is, we will be allocating under mm_list->lock.
> >
> > We will have:
> > mm_list->lock -> bitmap_zalloc() -> kmalloc_array() ->
> > __alloc_pages_slowpath() -> read_mems_allowed_begin() ->
> > __read_seqcount_begin() -> seqprop_sequence()
> >
> > Here mems_allowed_seq is inited as:
> > seqcount_spinlock_init(&p->mems_allowed_seq, &p->alloc_lock)
> >
> > And we have: SEQCOUNT_LOCKNAME(spinlock,     spinlock_t,      __SEQ_RT,=
 spin).
> >
> > So it may grab alloc_lock, on RT I think.
> >
> > However, we have alloc_lock -> mm_list->lock in:
> > mem_cgroup_lru_gen_attach() -> task_lock(task) -> lru_gen_migrate_mm()
> > -> lru_gen_del_mm() -> spin_lock(&mm_list->lock)
> >
> > Or in kernel_clone().
> >
> > So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
> > use cmpxchg() + bitmap_free() for the race instead?
>
> I actually went back and forth for a while before sending the patch,
> wondering whether to stick with the original code (allocation under
> the lock) or use cmpxchg(). I eventually concluded that `mm && first`
> is rarely true, so the additional spinlock contention should be
> negligible in practice.
>
> However, the PREEMPT_RT case does seem to be a valid concern.
>
> So this?
>
> From 8a03c2d733abc95a8e9dec2f89506c31b9c260af Mon Sep 17 00:00:00 2001
> From: Chris Mason <mason@kernel.org>
> Date: Wed, 9 Dec 2026 12:35:13 +0100
> Subject: [PATCH v2] mm/mglru: Fix a potential memory leak in
>  reset_bloom_filter()
>
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
>
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
>
>     walker 1                          walker 2
>     =3D=3D=3D=3D=3D=3D=3D=3D                          =3D=3D=3D=3D=3D=3D=
=3D=3D
>     iterate_mm_list()
>       spin_lock(&mm_list->lock)
>       first =3D true
>       spin_unlock(&mm_list->lock)
>       reset_bloom_filter()
>         filters[gen] =3D=3D NULL
>                                       iterate_mm_list()
>                                         first =3D true
>                                         reset_bloom_filter()
>                                           filters[gen] =3D=3D NULL
>                                           filters[gen] =3D bitmap_zalloc(=
)
>         filters[gen] =3D bitmap_zalloc()
>
> Nothing points to walker 2's filter after that, so it is never freed.
>
> Fix the race by using cmpxchg() to install the newly allocated Bloom
> filter and bitmap_free() to free it if another walker has already
> installed one.
>
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> [baohua@kernel.org: Changed the title and implemented Kairui's suggested
>  fix using cmpxchg() and bitmap_free()]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
>
>  v1 -> v2:
>  - Use cmpxchg() and bitmap_free() instead of moving
>    reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
>    This avoids a potential lock ordering inversion on PREEMPT_RT.
>
>  mm/vmscan.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..e4847142b566 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
>         unsigned long *filter;
>         int gen =3D filter_gen_from_seq(seq);
>
> -       filter =3D mm_state->filters[gen];
> +       filter =3D READ_ONCE(mm_state->filters[gen]);
>         if (filter) {
>                 bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>                 return;
> @@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
>
>         filter =3D bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>                                __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWA=
RN);
> -       WRITE_ONCE(mm_state->filters[gen], filter);
> +       if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +               bitmap_free(filter);
>  }
>
>  /***********************************************************************=
*******
> --
> 2.39.3 (Apple Git-146)

THnaks, this seems good.
