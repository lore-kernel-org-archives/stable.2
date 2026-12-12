Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038131;
	b=Dk+VrBIwvaNUPcqCtSE6oxS4mV06zHOPbl5emLKtpLzDO1acgbj1YXWhF5q/Znd/RHYa
	 nqVn2bBCDZwewkubMMQ0BV9h+SXRY9pUmmzZTKUAXNPxyAehAGnkzbsF/IaKZW5l4GrFj
	 RCqFMA5DxKjqFmwNO4mpnX14VQ2bX6vOM3I0B/8EE2bqaE/DapdEjq1q0KMNZy4lXTCHy
	 Z0l51LcV/ZJ9uw/l9qCqOHaKOITe7Wo1ulQnj53BLHbTdBIXChlRTL+Rca5ZmEFjIkN10
	 /4bmaSSgXQAJ/rYZpju00i0m8ATjkgmOF0xGfiZdOWm8epQEjEXaKuLhovCfsicXHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038131;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=IlzTRQVwiMagM5ZK7RLi7DW7BtviWOgaA3CqH5B1/Ww=;
	b=NWzWSO4MX/9++D5K9Hnqef8QFULcJ8LtqNxGMqcMUy6hDQIMwGrclikofTr2Go1bfU+b
	 5cyFmbqfihEO4jjywLqRg7arBLFJRO9bd5F+XBELFBShVCEZGC1Zu/NuvxAbQNMoJuXvf
	 ZgFcft8Ay8c3HfgqOErRjkJSvBsmWx1uPS/1UsLIuv3phMiTwb+0FspjeBNvhhxtBcbSG
	 o/dM9i12D8HPKBgQYzuBA61RQ892aATGK3eWR41/Z5dxqm4PXjTHPwEvl31FB7QSF6m9H
	 WB9FuqFqJxF3D85+hZrp0sRjiW/OlknB8zI0YhF2fOMVZfL8EqoQdUi5ScpORdmvZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaXPqszt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7318E606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaXPqszt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BCC41F01566
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038131;
	bh=IlzTRQVwiMagM5ZK7RLi7DW7BtviWOgaA3CqH5B1/Ww=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WaXPqsztIskyknNNGmFTivGf3DH8sr1jBk0DDVVEaWvycXI3R3trsBjSEkie4jIkt
	 5YWEmYUxFEMssr221qQCHyGhycqngR8L3mKQdiP7fc5HuP3Zuq7Q8JWdnWYaflCI1K
	 343CrGVAI5cCVLDGfXzcXnbzl4sXetr2PcsNFACfoJpKwZNOJBSWto9p5eL/jwyprW
	 vFJsrZgpeMdjmuSNkrb3+O/ZXeQAJlLFC9TbVdgABmVt2UcTvoUImU+HFphSNsS9Z6
	 6qs/OlDf0fDcByO2kaRwC/rw30tHPEHu6xBf8KGQgd5ptykcORIl5HwpHReZxAQy3Y
	 sp95Ev9lDglcA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50aaad19fbso147046066b.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:15:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFYVDpE7bA3EyOT+aRiZSV74/pwvNz88ORP4GkgXkz3QSLrDSn52MrgMQRg6znjTHwC+uz62yE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjoOAeh1bSElErVmVnAwdhdggv4688dACVqtegkKmAx2b3nGv5
	vFlm3bx3mFELWwSyO+0+tX8uQYMA0Av+aziwXe/7f9bJq4ld9NX3vj63dfJxk8TbuxKoXV70xMr
	BqiRSAQoUmleApXZfp9gaiRqzoJEfXjk=
X-Received: by 2002:a17:907:d94:b0:c54:1824:8ee9 with SMTP id
 a640c23a62f3a-c55edb1aa34mr24329366b.14.1797038129997; Fri, 11 Dec 2026
 17:15:29 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210083855.482119-1-hui.zhu@linux.dev> <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
 <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev> <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
In-Reply-To: <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 17:15:17 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com>
X-Gm-Features: Aa3M54pLf0VkCN7oRONkW7-ZvCTAxpnWc54VpxoBgudvnHJJnj7YPhKCAMpivzM
Message-ID: <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com>
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, Hui Zhu <hui.zhu@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Here's what I queued:
>
> From: Hui Zhu <zhuhui@kylinos.cn>
> Subject: Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
> Date: Thu, 10 Dec 2026 16:38:55 +0800
>
> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
>
> Commit 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is
> not dying") assumed that the RCU read lock is only needed for the walk
> from a dying memcg up to a non-dying ancestor, and skipped the RCU read
> lock when the memcg is not dying.
>
> The commit overlooked that the RCU read lock is required to guarantee
> that non-hierarchical stats are reparented and do not get lost. As a
> result, it broke the ordering between stat updates and reparenting.
>
> The sequence of memcg offlining is as follows:
>
>   1. Set CSS_DYING
>   2. Wait for RCU grace period
>   3. Do reparenting via mem_cgroup_css_offline()
>
> Paired with rcu_read_lock()/rcu_read_unlock() in the stat update path,
> this guarantees that either:
>
>   1) the updater sees CSS_DYING flag and redirects it to the first
>      non-dying ancestor, or
>
>   2) the update is applied to a memcg that may be dying, but if the
>      memcg dies in the meantime, RCU guarantees that the update
>      completes before reparenting, so it is reparented correctly.
>
> Without RCU, reparenting can complete between the dying check and the
> stat update, and the update is then lost in the dying memcg because its
> stats have already been moved to the parent.
>
> Revert the commit to ensure non-hierarchical stats do not get lost.
>
> [harry@kernel.org: redo changelog]
> Link: https://patch.msgid.link/20261210083855.482119-1-hui.zhu@linux.dev
> Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Muchun Song <muchun.song@linux.dev>
> Closes: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: <stable@vger.kernel.org>
>
>  mm/memcontrol.c |   14 --------------
>  1 file changed, 14 deletions(-)
>
> --- a/mm/memcontrol.c~revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying
> +++ a/mm/memcontrol.c
> @@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
>  static inline struct mem_cgroup *
>  get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
>  {
> -       /*
> -        * Fast path: the caller holds a reference to @memcg, so reading
> -        * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
> -        * is only needed to walk up to a non-dying ancestor, which
> -        * happens only while a memcg is actually being offlined.
> -        */
> -       if (!memcg_is_dying(memcg)) {
> -               *rcu_locked = false;
> -               return memcg;
> -       }
> -
>         rcu_read_lock();
>         *rcu_locked = true;

Do we still need to keep rcu_locked around?

>
> @@ -937,9 +926,6 @@ get_non_dying_memcg_start(struct mem_cgr
>
>  static inline void get_non_dying_memcg_end(bool rcu_locked)
>  {
> -       if (!rcu_locked)
> -               return;
> -
>         rcu_read_unlock();
>  }
>
> _
>
>
