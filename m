Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434210;
	b=tnYKhFQGYBzerPQuset4G90AZ9TzyjXF0smMsVRJ6sPyxBITV9Iw3MrsOMJDMKPkJn0W
	 CjIakEl4VJKtcW4uXuRJEkXt+RkRbt1RZIzrL0LFgTePwLJZVD+9Uo96rIcVnVsuy73Sf
	 RwaoHE6s7BUmbAbAJLIM216d6b4o6Sxt0kWkgtSqtlxbsUrhlnpVrqx0eHDNFllKUERIM
	 k4NCjmtvcVAHqo9lvhKIoOh9D1h8ItRfhLMQOJieXKr9YJf7fHXkCePepayiEQd37DJz0
	 PS068nL4bpa/5A0noItMTwHPFS9vuDyy6fj16wbdLonsfaGkPOcaOLulTcTrgg4g9Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434210;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jjISsQoOgsZc3df4NjVHnTi6YtxK+PBJdaRV//bBxaE=;
	b=yhRuyQUnvFtG45es5qE8sTDhpoxnHxuLgLKWEKAjQTPi9K1K2ELTCc6H1v8ltwQZaDMY
	 UURNK86qYbeYpYUjksnmTuLkpyv9wLe59TemFoS1UL8flb4oZXI8hrTiQv7Te994Rx1CM
	 NJYgPc44QqGD0b/KP/Uq/55nPzFbh5IEiYAeKCILRwpJ+KvHM+RlWvK47kBX6k97NkIgN
	 6sf95Qmqnqh4UcWmlxj+TgzhMf7VIxP/8FhPh3VNjuCL0/mNvjTIb/Se9HKXAyQ5FWK/h
	 7P9Gsai0f9zfsTKyvPgYGscPveEfFvV1kaJ1YwGLO4pbfSwU27Rx5ANP61oWCXSgqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LX1V+PKC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3AE606A31D;
	Wed, 16 Dec 2026 15:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LX1V+PKC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787141F00936;
	Wed, 16 Dec 2026 15:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434210;
	bh=jjISsQoOgsZc3df4NjVHnTi6YtxK+PBJdaRV//bBxaE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LX1V+PKCkktfFiwre27T5xOXZ+l4k+TCsqN46o5VqiQrVRowc6KrKvwu6lI2Mg2Yq
	 JSjF/Q7CM7GiomQFTO90inY+y++lXYZjVgH3j4IY05sTsLpPzmdEHlrDHKRY7Dllii
	 ESDZ6Z0TK4Tsof1g9hW6dPTzKee/dLf6iusQKRg3Wpzne9N0gkPvomE8wUSuwS02zT
	 tJbXyFPgQCcUJgBrwZIt9qIFrLhomRoVoNI6tnt5KmGAl0KjwcPxkE1kODD+WsWic3
	 s/afKpIUwJzKALCZJ6AM3BwmHElAKXCKotoNfWiHGgA7RBPkBkSx3RT+7V/NAUYtIu
	 NdA5aY+TogJMQ==
Date: Wed, 16 Dec 2026 15:16:44 +0000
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
Message-ID: <ayKrAyy5_09HltU_@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin>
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
In-Reply-To: <ayJwZ_lXFziZ-a6L@gremlin>

On Wed, Dec 16, 2026 at 11:22:35AM +0000, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 15, 2026 at 11:40:20AM -0800, Andrew Morton wrote:
> > Claude isn't very happy with [1/4], so I did a quick runtime test:
> >
> > : 1) The direct path takes the lruvec lock once per folio where the batch
> > : took it once per 31 folios, and that hurts when several processes mlock
> > : the same file.
> > :
> > : Test: a 64 CPU KVM guest with one NUMA node.  One process keeps a 64MB
> > : memfd mlocked.  N more processes map the same memfd and loop, either
> > : mlock() + munlock() of pages which are already mapped, or mmap() +
> > : mlock() + munmap() so that mlock() faults the pages in.  Millions of
> > : pages mlocked per second, median of three 10 second runs:
> > :
> > :                              before    after
> > :     mapped,    1 process      11.56    10.85     94%
> > :     mapped,   16 processes    25.53     5.68     22%
> > :     mapped,   64 processes    22.48     3.32     15%
> > :     faulting,  1 process       7.07     7.04    100%
> > :     faulting, 64 processes    15.15     2.67     18%
> > :
> > : With 64 processes the time spent in mlock() goes from 1.5us to 18.6us
> > : per page.  I don't have a profile, but the lruvec lock is the obvious
> > : suspect.
> >
> > A 6x slowdown is a lot.  Many processes mlocking the same file is the
> > case which Hugh's mlock rework was written for (ebcbc6ea7d8a
> > "mm/munlock: delete page_mlock() and all its works").  He said "We have
> > recommended some applications to mlock their userspace" so presumably
> > real-world workloads care about this.
>
> Ack I'll take a look at it.

OK I have a version that doesn't hammer the lruvec lock so hard, will send
in v2.

>
> >
> > : 2) A batched mlock cannot tell "my munlock has already run" from "this
> > : is a second mapping".  If two mlocks of one small folio are both queued
> > : before either batch is drained, mlock_count now ends up as 1.  That
> > : needs no race and no second CPU:
> > :
> > : - map 8 pages of a memfd twice, mlock2(MLOCK_ONFAULT) both mappings
> > : - touch the pages through the first mapping, then through the second
> > : - munmap() the first mapping
> > :
> > : nr_mlock then drops by 8 pages although the second mapping is still
> > : VM_LOCKED.  Without the patch it stays where it was.  Reclaim will mlock
> > : the folios again when it finds them, and mm/mlock.c already allows
> > : mlock_count to undercount, but until now that needed the folio to be off
> > : the LRU at the wrong moment.
> >
> > I haven't got my head around this at all yet, but it seems minor.
> > Shall poke at it between eggnogs.
>
> OK let me investigate, wonder if it's similar to what Gregory mentioned?

The undercount was pre-existing it seems, and unrelated to this series.

--
Cheers, Lorenzo
