Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420166;
	b=BVvyKSaq9GXnOBrNTjY40Sn+qzR0spy+rPcL91yq6G960OKXuZPbD7WvRmVN+X710WC7
	 DZJfnFw2SUlLktqfI2ysBJth9etsmpiW21HxombUpT4pV7dliwv2GR/s7gKCLgz1yUMdj
	 nSlO94FLvHb+CsjaYeXZSRWwFOgJPw1vS3botRbDJSfQeOG0TeTlKdG3SkBNp2atY1uKW
	 ISCcDetEbmbnatMh4EBjmj+Ix9iz9SHafSZs4Twv5eJ4i3oH/hN1Yu446Qv44gpoe5JL9
	 KdPdWZVjrO6wR85c4d0mZL9ANSVTUfaM4yuPK198aq2h7VVbnGYFlWi69sfkSk9m8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420166;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZTO+bn/CeFl9j1ZjzZ5N+ieWKSOqbHDGZXXxwtUOQHQ=;
	b=EySPxApHD7dUDILVZNYkcUx27tF7oOoTzVKoaSlk2bOXJQMUtn1yUQT3G6cQvCh1JDDa
	 cvHlAGoM9+16OATVx6WwliHBRKx+XrnNTEDSCZH5ahHWy8Goae4FCX+2Dj3jmVjP8+9jh
	 tE0RJy67sIC3D1zBjZXTYSqycRS+QeMXWVJUDJ3GZO7YHxxanGbBF6Mj4405Tr2+BVhit
	 k6vFpewhBgd6KWjumCsQWzozG3iJj5D14IcnB9ZtLuasFJYPkVNBDi6d3HRZAkgFYl3AW
	 bcZ2oNcj6tteeGd9eB1hQxupsUompyo4Bx/StrVGVY8qQXaKDkROUOdDrwHwjhWBDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUxRK00D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3C2606A33F;
	Wed, 16 Dec 2026 11:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUxRK00D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A3E1F00936;
	Wed, 16 Dec 2026 11:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420166;
	bh=ZTO+bn/CeFl9j1ZjzZ5N+ieWKSOqbHDGZXXxwtUOQHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OUxRK00DaZiVsIroJFAkY0lZMOMX4ngv38kbm9rEMyX2zVBJ/TQ0WFJG7HLr3kRoK
	 RC59NsW4fyaFYTvbJpHFZHqfpKC2aThXHZFm+D2IWdGV6xeHAvUbPD8irl9FbJftWu
	 87rT8WKI2bUDoKLuM9NFcpAxseMdBr+bLZ4FhxjG6HN/+2W6ysF7Ns9JzYE1JSx5KF
	 oljBgTfc4+Eo0+4nYHwKBjkpgcPYtOtS3F+o17CDFC5nTQ+vwJVWvFkjVLREIgJdkt
	 Apfuciq2Q1Ya1yT+VNS6PNZFqJ9VMcYkC0Ww+jlKrpFa3jLwRHlZi4hpufB5xomH40
	 t3ptChWlCabPg==
Date: Wed, 16 Dec 2026 11:22:35 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
Message-ID: <ayJwZ_lXFziZ-a6L@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>

On Tue, Dec 15, 2026 at 11:40:20AM -0800, Andrew Morton wrote:
> On Tue, 15 Dec 2026 15:47:34 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>
> > The usual deal - some more fixes found by our algorithmic overlords,
> > filtered and beat into shape for your viewing pleasure.
> >
> > I filtered 11 patches down to 4 (!), and we're left with:
> >
> > * mlock (~medium priority) - per-CPU mlock batching could race in such
> >   a way that folios are left mlock()'d even after being munlock()'d.
> >
> > * mlock (low priority) - don't mlock ZONE_DEVICE folios, which nothing
> >   ever munlocks, leaving the Mlocked count too high.
> >
> > * madvise (low priority) - don't hold zapped pages while waiting for
> >   uffd.
> >
> > * madvise (low priority) - stop MADV_GUARD_INSTALL on a fatal signal.
> >
> > None really need to be prioritised for 7.4, can send all for the 7.5 merge
> > window.
>
> Sure.  I'll scoop these into mm-new - I'm accumulating a little pile in
> there for the next cycle.  I expect I'll be retransmitting many of
> these to others once various trees are set up, we'll see.

Ack, though fixes sent this week would ideally go in the PR for 7.5, OTOH if we
want some more time in -next, can send as hotfixes in 7.5-rc1!

>
> This makes things (much) more convenient for me and for others when
> preparing new material, poking at things, testing, trying fixups, etc.

Ack yeah, we will need to figure out what tree means what at some point
though. I guess 'rough cut of everything' is still useful in general.

>
>
>
> Claude isn't very happy with [1/4], so I did a quick runtime test:
>
> : 1) The direct path takes the lruvec lock once per folio where the batch
> : took it once per 31 folios, and that hurts when several processes mlock
> : the same file.
> :
> : Test: a 64 CPU KVM guest with one NUMA node.  One process keeps a 64MB
> : memfd mlocked.  N more processes map the same memfd and loop, either
> : mlock() + munlock() of pages which are already mapped, or mmap() +
> : mlock() + munmap() so that mlock() faults the pages in.  Millions of
> : pages mlocked per second, median of three 10 second runs:
> :
> :                              before    after
> :     mapped,    1 process      11.56    10.85     94%
> :     mapped,   16 processes    25.53     5.68     22%
> :     mapped,   64 processes    22.48     3.32     15%
> :     faulting,  1 process       7.07     7.04    100%
> :     faulting, 64 processes    15.15     2.67     18%
> :
> : With 64 processes the time spent in mlock() goes from 1.5us to 18.6us
> : per page.  I don't have a profile, but the lruvec lock is the obvious
> : suspect.
>
> A 6x slowdown is a lot.  Many processes mlocking the same file is the
> case which Hugh's mlock rework was written for (ebcbc6ea7d8a
> "mm/munlock: delete page_mlock() and all its works").  He said "We have
> recommended some applications to mlock their userspace" so presumably
> real-world workloads care about this.

Ack I'll take a look at it.

>
> : 2) A batched mlock cannot tell "my munlock has already run" from "this
> : is a second mapping".  If two mlocks of one small folio are both queued
> : before either batch is drained, mlock_count now ends up as 1.  That
> : needs no race and no second CPU:
> :
> : - map 8 pages of a memfd twice, mlock2(MLOCK_ONFAULT) both mappings
> : - touch the pages through the first mapping, then through the second
> : - munmap() the first mapping
> :
> : nr_mlock then drops by 8 pages although the second mapping is still
> : VM_LOCKED.  Without the patch it stays where it was.  Reclaim will mlock
> : the folios again when it finds them, and mm/mlock.c already allows
> : mlock_count to undercount, but until now that needed the folio to be off
> : the LRU at the wrong moment.
>
> I haven't got my head around this at all yet, but it seems minor.
> Shall poke at it between eggnogs.

OK let me investigate, wonder if it's similar to what Gregory mentioned?

--
Cheers, Lorenzo
