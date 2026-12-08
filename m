Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767184;
	b=xiDRVfKlO3mQsLHnVV1TR1YiqVNihHzhW8vFtKy9kG+5SxR/X/8ZmUIFYs7p5f7ESuVP
	 CO5lo3tyDvQrdwRkWe9hMwfUcrAAEUnw49I9vQH7yXlqPg0RdRJNfqcePf8DlIzz09mw/
	 LpJk8+g7dmV2y2lFCHULrYFRMHQ6hypAEagFSWxuVP8PO7B1nvDpxcnrmq1fCRpSO3oB+
	 5DogNr4wu4f6veVHfrLK9/5aojJ9YsA2U8JTT3u2fAl0PLim6xHxAR/mR8ZWpgp9n2vhk
	 NK6Kx1S1xROE0B3edVcKmzAOuLcccYu7ez/zJWW69wy2XagLp9qiTdpmGsodOgKA/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767184;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DkC9lGW2v/Fm6fuQXVz0qMx512mlh1pLh4YZwyO/3Zg=;
	b=YtClUfivNJPzrv2TYJZxrP0JOkmSa/s+HXE8UpFT9Ky1nykthrlf/UFzxm6z7/3AXtX5
	 eUGGbEA3gng/IUH/mOdHbcaqfoFDkDGhVThRHVQ/eX9Iq6hTW1Vk6gHwZ8vaWrafalYPb
	 4SQ0DJP36Rkbx4ftku8ZiY/XkH/8MI+3AyeHZdk3mI9c/d2ZxtBo9jqXyZuisspKpcfSd
	 FR5p4B4F9rSDBhXuKscUht+anfbyKLR3dv5XuRfABeD8d9UDEARVqp5j6CPnJk1zMxKx+
	 r29x97L62d259jdQtWYxT7pAMTDXt0IvEMflsIvKeMAo+qLQ6S0Ac9iKx4wRCiHTMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKeow5ui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C876606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKeow5ui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423D21F00A07
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767184;
	bh=DkC9lGW2v/Fm6fuQXVz0qMx512mlh1pLh4YZwyO/3Zg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CKeow5uiIoe3CpwjUjisQHLjvsa8pT6HQDPud9RRRK7lPMEwb/0pNPoXI8nZFc1o4
	 69nNdKdmpiFKuNG6DrmiZOsi0mCHypY4L9Cl+MiQPkFnLj20PBztbx8iDindOdDGO3
	 zMbtObHirR4sL9f70xpDmp3gYSa32C277WI7VkaE/rRlgwifP1hIgEdZQ0j9tXkIRw
	 aIGE/nwoYt5TuKWx1aWSZ4emv4rweY9L2Tf5e4ZUc/iQFBR8JU6bAdyGgOyOUpkrFp
	 VcQ5K30XfeHW+UBFrb9dGDPt5OSGhBudJEzY765Mat6Ax4Of8Q4UdyWyxiksyccnaU
	 RK7Yov119T91A==
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55d2d380f6aso2194921cf.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:59:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXJA/CskPC8yphFKNGJxey2g8jX/6ovgHRUjYMjuafgq4syBJ/eK2jxTihcHxWz494V7OElaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuwz/j3npLrBmBp9nuAdePIoNvQN4mDkhq2ACSWiUxMqe6qjt8
	+EsHb6SeIagFNC5izEtcrSjIm4TtOUt+FtR1XLC51+OfnioxXIM9xkHJyV4076iIfAuWRCpfZNe
	C5CZgWjSz3t9RlSbk3oRufFStovhhaBU=
X-Received: by 2002:a05:622a:2282:b0:535:1f7a:e29c with SMTP id
 d75a77b69052e-55e7da5f5bdmr5975711cf.37.1796767183636; Tue, 08 Dec 2026
 13:59:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
In-Reply-To: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 05:59:32 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wnz7fMM7if-5LZzT6gaYV2P3Uq-Mghjqs+x8gpS4_DCA@mail.gmail.com>
X-Gm-Features: Aa3M54ogb6f3dW4pKv14sYB3ITLxgaz7xR_0_b8-4z2wjYZp0i7K0hQUx9TXtWM
Message-ID: <CAGsJ_4wnz7fMM7if-5LZzT6gaYV2P3Uq-Mghjqs+x8gpS4_DCA@mail.gmail.com>
Subject: Re: [PATCH mm-hotfixes v3] mm: memcg: always move nr_pages on
 reparenting for all zones
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, 
	Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:14=E2=80=AFPM Harry Yoo (Meta) <harry@kernel.org> =
wrote:
>
> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> updates after memcg reparenting") made the MGLRU page table walker apply
> its deltas to the first non-dying memcg to make sure they are not lost
> on a child memcg whose memory might have been reparented already.
>
> This implies that the parent of a dying memcg may have inconsistent
> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> to the parent first, and then the child's folios and nr_pages[] are
> moved to the parent at memcg offlining, so the stats become consistent
> again.
>
> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
> offlined while the child memcg waits for offlining with its deltas
> already applied to the parent, nr_pages[] stay inconsistent and will
> never recover. This also leads to inconsistent Active/Inactive LRU stats.
>
> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> child (it triggers even when MGLRU is off) due to a non-zero value
> in lrugen->nr_pages[]:
>
>   WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kwo=
rker/2:0/32
>   Workqueue: cgroup_free css_free_rwork_fn
>   RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>   Call Trace:
>    <TASK>
>    mem_cgroup_css_free+0xc0/0x190
>    css_free_rwork_fn+0x121/0xfa0
>    process_one_work+0x98b/0x18b0
>    worker_thread+0x4e6/0xdb0
>    kthread+0x314/0x3f0
>    ret_from_fork+0x5dc/0x770
>
> Fix this by 1) calling lru_gen_reparent_memcg() even when MGLRU is
> turned off, and by 2) walking all zones as pointed out by Sashiko [1].
>
> When MGLRU is off, its folio lists are already empty and only
> nr_pages[] and the active/inactive LRU stats are affected. This adds
> a slight overhead in the reparenting path when MGLRU is
> disabled at runtime. But let's fix the correctness problem and avoid
> optimizing it prematurely with additional complexity.
>
> Skip gens with zero nr_pages[] but only after splicing the list, as
> it may still hold folios of another generation. Document that as well
> as it is not immediately obvious.
>
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg repa=
renting")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [=
1]
> Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

It seems to me that this patch addresses two distinct issues.
Calling lru_gen_reparent_memcg() in memcontrol.c addresses yet
another issue with the monster that is MGLRU runtime switching,
while walking all zones in lru_gen_reparent_memcg() fixes the
relatively straightforward issue with offlined zones.

Ideally, these could be split into two separate patches, though
I don't feel strongly about it since both fixes address similar
accounting issues.

Also, reading through this code has completely drained me.
These corner cases are real brain-burners.
There goes my energy budget for the day. :-)

Reviewed-by: Barry Song <baohua@kernel.org>
