Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107066;
	b=5Dia96Ps6tKQ8W/e+H/Utu2xPA+fo7EW2oEShVKhDTXKUiJ/2te/KtdVMhLDdQ+I37Uu
	 pamUIQoK7ttemVgkals5A3ouPom7t0j72jynDjifvRA3PRdE201EA//aZ+RWY0JQt5IBi
	 qC+lkLy6GkbV+Dlhf2r1p2s9ux9gEe67MuplzT74O5pezLy9UF9QzHd/qVN4I6N48Jbrk
	 DhNsLYbwqP25uCiN8x+OBTegcDBwuHoLDJq8iIbnSO8LUTd0gEfTwFzDMrGfBZ8LYhJf1
	 ropXmKg2be9gVrYuM8pApYVk8MIzVdDmRUr7xxhETWWuy9u1GMXObhRW4Th3OF4Vr7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wzpPLUuUe3Lf8B9b777e+hNBMRoYpGB2zqv05ALgSx0=;
	b=ys/oY8p+dwA/HVrnNN9fkh5oqCmNYQvEWlGYosYVmIQJxKLnGlrIT/WQolreaAePbPgL
	 r2WVVh6RJJMr2dKtvqcj1H6ClUSqadQZss1w0BFuhdS/gNZIBSesScBePfl4EO5jpKhjq
	 NTiNp/GjoS3lqWxwz7SsTM612dZS6bRwvKPqNwMeAGc5+kLyXiZzkZyC5XHmpyL9t43Zm
	 g1H4nmehbGZu5OXhct6iVHsL7gv+XIIeIYwhbtbsNeflll7P6yaXKxPQX2ayVoU+EbUjm
	 Yb3KHp320+5LaOgCw832OXm65j6XMu0tbqomy4NpyLW7uLZCHG0jqDAO1X9onQ+6Mcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR1gvhI6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C866606A31A;
	Sat, 12 Dec 2026 20:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR1gvhI6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50DB81F00936;
	Sat, 12 Dec 2026 20:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797107065;
	bh=wzpPLUuUe3Lf8B9b777e+hNBMRoYpGB2zqv05ALgSx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HR1gvhI6IuBvFm6IZjxvNpqMu6h1VyzcF7T/Jvg0qFT8/5ZcuF/lQtprFPhT2m2By
	 j3PZsii4yU75npM03+9teYEYUq61pxWszO2zbsE8EnWJjFcjR2xIHC9Y9q5j126Exz
	 oRaniuQC8fNBjsIZOg4oM4j8OdNqfAJAkhzSTutdf8JGUk24uyXhPhJrPbLNa8dsUX
	 MbywTPQ2k2BP9sj8h0Kr/jTCt9PN5dqL5mSRhdhw7FU/pxuofGMoc6t626ZbkiyY8z
	 Huc5uhkvUODUm5nGEjpmTmy9t7cve5NZo1KN6d5vXWvhYx3AlraACF7fTVS8SWQboC
	 Z8lRO5c1t3Xng==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 6.18.y] mm/internal: implement mmdrop_async() for !CONFIG_MMU
Date: Sat, 12 Dec 2026 12:24:18 -0800
Message-ID: <20261212202418.664587-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212202140.664425-1-sj@kernel.org>
References: 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 12 Dec 2026 12:21:47 -0800 SJ Park <sj@kernel.org> wrote:

> On Sat, 12 Dec 2026 15:02:06 -0500 Sasha Levin <sashal@kernel.org> wrote:
> 
> > > +#ifdef CONFIG_MMU
> > >  /* mmap_lock.c */
> > >  void mmdrop_async(struct mm_struct *mm);
> > > +#else	/* CONFIG_MMU */
> > > +static inline void mmdrop_async(struct mm_struct *mm)
> > > +{
> > > +}
> > > +#endif	/* CONFIG_MMU */
> > 
> > The empty stub leaks an mm_struct on !MMU. mark_oom_victim() takes a reference
> > with mmgrab(tsk->signal->oom_mm), and free_signal_struct() -> mmdrop_async() is
> > the only place that drops it. Before this backport kernel/fork.c had its own
> > mmdrop_async() that really dropped it on every config, so with the stub every
> > OOM victim's mm_struct stays allocated on !MMU.
> 
> You're right.  I provided the diff as only a proof of the root cause.  But I
> forgot my own intention and unnecessarily rushed posting it as a patch without
> properly taking care and wait other's opinions.  Sorry about that, and thank
> you for catching this.
> 
> > 
> > How about moving the mmdrop_async_fn()/mmdrop_async() definitions in
> > mm/mmap_lock.c out of the #ifdef CONFIG_MMU block instead? The file is obj-y
> > and already includes internal.h, and mainline has had no such block there since
> > 47e725702b0b ("mm: make per-VMA locks available universally").  I haven't
> > compiled that here.
> > 
> > 7.3 has the same layout and the same link failure (7.3.9-rc1) with its queued
> > copy of 44926897b6c2 ("mm/vma: drop mm asynchronously in vma_start_read()"), so
> > it needs the same fix; nothing has been posted for it yet.
> 
> I agree this is the right fix.  I was trying to find a clean dependency patch
> that would do that, but failed in time.  I quickly confirmed below attaching
> patch fixes the build at least.
> 
> I will wait for others opinions and post the patch as a fix that would make
> sense be squashed into the original patch, tomorrow, if nobody stops me.
> 
> === >8 ===
> From 255241d66236189e8e32e49301ef005ed0375e25 Mon Sep 17 00:00:00 2001
> From: SJ Park <sj@kernel.org>
> Date: Sat, 12 Dec 2026 12:17:51 -0800
> Subject: [PATCH] mm/internal: define mmdrop_async() out of CONFIG_MMU guard
> 
> Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()") fails build for !CONFIG_MMU, like below:
> 
>     kernel/fork.o: In function `__put_task_struct':
>     fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'
> 
> Fix by adding a definition of mmdrop_async() for !CONFIG_MMU.

I copy-pasted this without proper wordsmithing.  Maybe a better wording is,

    Fix by putting the definition out of the CONFIG_MMU ifdef scope.


Thanks,
SJ

> 
> Signed-off-by: SJ Park <sj@kernel.org>
> ---
>  mm/mmap_lock.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 2b2ea9507a63e..347380a2f835e 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -454,6 +454,7 @@ void __mm_reset_vma_seqcounts(struct mm_struct *mm)
>  EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
>  #endif /* CONFIG_PER_VMA_LOCK */
> 
> +#endif /* CONFIG_MMU */
>  static void mmdrop_async_fn(struct work_struct *work)
>  {
>         struct mm_struct *mm;
> @@ -469,6 +470,7 @@ void mmdrop_async(struct mm_struct *mm)
>                 schedule_work(&mm->async_put_work);
>         }
>  }
> +#ifdef CONFIG_MMU
> 
>  #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
>  #include <linux/extable.h>
> --
> 2.47.3
> 
> 


Thanks,
SJ
