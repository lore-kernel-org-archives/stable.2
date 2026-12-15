Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363622;
	b=mxEULNS31m/FeQ+3I+7K4cgAea0NxyP6D7Gmi5zfpcD4gkH4qraoA1B4CAwSk62XP9uF
	 GVwDl9Si4bakwLRSbX2mX0svUA5DZTMQ2cYwJEt7BPuDzhdRDSyZQ8OSmw+SRNSYpur0U
	 8tqv30n+zjT8H7EOGKY2eBckwKdZ3RmSuhLWCO92tejeuSCHBPrwndxXLdxbyseGbo+19
	 HdIVBGFq8GbcSBlv1deobFZJtgvBkNlUykssAYoCfrDX8k4Nh9P+m+TIw2x6vvTzTzFjz
	 EDTl+gLyqVu56jwbpOg/gBKtcxT48rU2Pk2tRQa6m1tydDAw3ox1JWwKPYqUyx5/d+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363622;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5xtT7Ig3rqjZslep53/DEvT32A25ShgVH6H5AZbV/dE=;
	b=jY3Ws5ftCLsAbCvwB4F/nkTqC864Z9fYKfXOmZeAcSHyLkGq+fHppmS27ppOkIEovh75
	 4lhEm14kqzv8INKEQC3VnTdky/JE/igQBCnBj6aw3nMgqtfnPLzrb6qh7cYCoxMTMb3ta
	 HCbLu1Wa6Z/pYYjjpV8yKkZ/9COg2GeRk5PtymHQV2S+gANTy6jf4v+plxdgyA58V/Laq
	 U6Vovntmabn2CsAf/ZypmoIbSH0IyG1i0S7Q8QLSli5pChuyHw1ddfjyQW3XwUOfNcQIz
	 8YXKpjsUBv9ONNuIE320vztp6j4od3miYAiazf9m8PJpYzs+5wX1VHWxauhZS2+cAsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mMG900eV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B22606A336;
	Tue, 15 Dec 2026 19:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mMG900eV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC331F00936;
	Tue, 15 Dec 2026 19:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797363621;
	bh=5xtT7Ig3rqjZslep53/DEvT32A25ShgVH6H5AZbV/dE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mMG900eVn6qW+NLh0KdKJFeKYz2+rJ9KhA1r7SlLkp3U2UHUAwIl5dwCSWia/WMCa
	 RUBKiJYx5YVpobMncj9FHuWqya7s0Jv/ArqW/0CYZ140p/orC3qrfJoVJk4EErLcSA
	 N5dAwsW6ZUpkBzGNbhlCf0bUMNUWYwEEiXx0Wsws=
Date: Tue, 15 Dec 2026 11:40:20 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Suren Baghdasaryan <surenb@google.com>, Shakeel
 Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn
 <jannh@google.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh
 Dickins <hughd@google.com>, =?ISO-8859-1?Q?J=E9r=F4me?= Glisse
 <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra
 <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>, SJ Park
 <sj@kernel.org>, Chris Mason <mason@kernel.org>, Josef Bacik
 <josef@toxicpanda.com>, linux-mm@kvack.org, linux-doc@vger.kernel.org,
 stable@vger.kernel.org, Hugh Dickins <hughd@google.com>
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
Message-Id: <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 15:47:34 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> The usual deal - some more fixes found by our algorithmic overlords,
> filtered and beat into shape for your viewing pleasure.
> 
> I filtered 11 patches down to 4 (!), and we're left with:
> 
> * mlock (~medium priority) - per-CPU mlock batching could race in such
>   a way that folios are left mlock()'d even after being munlock()'d.
> 
> * mlock (low priority) - don't mlock ZONE_DEVICE folios, which nothing
>   ever munlocks, leaving the Mlocked count too high.
> 
> * madvise (low priority) - don't hold zapped pages while waiting for
>   uffd.
> 
> * madvise (low priority) - stop MADV_GUARD_INSTALL on a fatal signal.
> 
> None really need to be prioritised for 7.4, can send all for the 7.5 merge
> window.

Sure.  I'll scoop these into mm-new - I'm accumulating a little pile in
there for the next cycle.  I expect I'll be retransmitting many of
these to others once various trees are set up, we'll see.

This makes things (much) more convenient for me and for others when
preparing new material, poking at things, testing, trying fixups, etc.



Claude isn't very happy with [1/4], so I did a quick runtime test:

: 1) The direct path takes the lruvec lock once per folio where the batch
: took it once per 31 folios, and that hurts when several processes mlock
: the same file.
: 
: Test: a 64 CPU KVM guest with one NUMA node.  One process keeps a 64MB
: memfd mlocked.  N more processes map the same memfd and loop, either
: mlock() + munlock() of pages which are already mapped, or mmap() +
: mlock() + munmap() so that mlock() faults the pages in.  Millions of
: pages mlocked per second, median of three 10 second runs:
: 
:                              before    after
:     mapped,    1 process      11.56    10.85     94%
:     mapped,   16 processes    25.53     5.68     22%
:     mapped,   64 processes    22.48     3.32     15%
:     faulting,  1 process       7.07     7.04    100%
:     faulting, 64 processes    15.15     2.67     18%
: 
: With 64 processes the time spent in mlock() goes from 1.5us to 18.6us
: per page.  I don't have a profile, but the lruvec lock is the obvious
: suspect.

A 6x slowdown is a lot.  Many processes mlocking the same file is the
case which Hugh's mlock rework was written for (ebcbc6ea7d8a
"mm/munlock: delete page_mlock() and all its works").  He said "We have
recommended some applications to mlock their userspace" so presumably
real-world workloads care about this.

: 2) A batched mlock cannot tell "my munlock has already run" from "this
: is a second mapping".  If two mlocks of one small folio are both queued
: before either batch is drained, mlock_count now ends up as 1.  That
: needs no race and no second CPU:
: 
: - map 8 pages of a memfd twice, mlock2(MLOCK_ONFAULT) both mappings
: - touch the pages through the first mapping, then through the second
: - munmap() the first mapping
: 
: nr_mlock then drops by 8 pages although the second mapping is still
: VM_LOCKED.  Without the patch it stays where it was.  Reclaim will mlock
: the folios again when it finds them, and mm/mlock.c already allows
: mlock_count to undercount, but until now that needed the folio to be off
: the LRU at the wrong moment.

I haven't got my head around this at all yet, but it seems minor. 
Shall poke at it between eggnogs.
