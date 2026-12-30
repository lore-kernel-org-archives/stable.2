Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650439;
	b=YdVW5ZPPJbnnZZT3jj5FfS94sql3HmP7KxGzLjQXH7XV7MqR97Q5WJQKs8q9Ip2gsYhi
	 cEv+EdAyYhZt0oxN6AWhteBadzdGatQOF60BGigyJ6+kZPNKH5VWd59sdgCtIg8vsSO6M
	 NudnBDmxq9BUMeOc3oZgSF4AEEAxviFT94zz2RJYdxk69+aJDyZuiSa2zYIZ8VuDzr8Mb
	 KoBWddV8vv0vcqmvjGiJatwG1jjz+1P0+J4Nuv9eCmOn14VfySoo8CAAM82flTJMtrzFJ
	 mWIsXKutZZ2hHOXliQqTC2IYJtcRD4HgVir/4hx6vNuWHL7/zQDM6McK5Jh5As0+pog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650439;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZcZvBja3ZmFUT+WfDQjYywUWM++hbfaP5RRvqJArSLM=;
	b=O9Ktn09d9HtVYD4o3qjCa6HbW/xYRewE51phPLjqn87j+pQjU2m+7H+Gx/pNW6wFbiJ0
	 bt4eqVBIg2jya6dL2h6+2lcrRGtq7y11pYy5OMXctco+Uo7lWImtlHljaLPX6yiKTNv3D
	 cxuH6LfRfhaqsw81hFqBlt4BwefEfQaJmoREXmql9CNbmBR07Sm2oIbKXrdGVILOFS3zM
	 GA/cJWzjfjXXkxZN4x+12FzvN1KCtlf8oukoAxDan0X5x9XhfLlc8rTKNDh2Qr5RgltAT
	 XYhCnf25yvgBog0+0nsHwDDepfOIWQlbjLCEwRh6BgPNcmvFWirlZMHH7sy5IsCa5VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOUXLDVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B08606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOUXLDVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD13B1F000C2;
	Wed, 30 Dec 2026 17:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650439;
	bh=ZcZvBja3ZmFUT+WfDQjYywUWM++hbfaP5RRvqJArSLM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TOUXLDVNXCHmNwdJ1q2Wv+5eT8PZrttIk+iVDFVpgA9/Sg98UFt0IFnCwuJKgt/q+
	 BwQRF0nAB8LfZb4N7XBZ27VphP1hDLFnwDy65Q6CEdAeNwGRVcgHGSw1S/XVNV3IYy
	 13b/Zg53Skur7iE86k9ccSf55ykPSBy7DdeY0WYy4mA1kYH6Wj58KoyX43rRS3LeTK
	 fVANA52b4mXimQ9ovxm9QyZXCi7miyIRPtvrSePP5FwJ1eo85Hans+SiTUzdVbwhb+
	 TYJQC2OLcvVZ0+ApYzz2MU+B5POF2hUD9BQyTdeY1G1nOkdCIwrP/Tu8L1zaSqLZBJ
	 F8CamI2yhmF/Q==
Date: Wed, 30 Dec 2026 09:07:17 -0800
From: Harry Yoo <harry@kernel.org>
To: Kalesh Singh <kaleshsingh@google.com>
Cc: stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	android-mm@google.com, android-kernel-team@google.com, 
	Willy Huang <willyhuang@google.com>, Martin Liu <liumartin@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, 
	Quentin Perret <qperret@google.com>, Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale
 free pointer
Message-ID: <azUobxKenaT19JeG@kernel.org>
References: <20261222083919.1847464-1-kaleshsingh@google.com>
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
In-Reply-To: <20261222083919.1847464-1-kaleshsingh@google.com>

Hi Kalesh, Willy, and Martin.
Thanks for discovering and fixing the issue.

On Tue, Dec 22, 2026 at 08:39:19AM +0000, Kalesh Singh wrote:
> [ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
>   usage from allocation paths") removed this code in v7.0 and cannot be
>   backported on its own. ]

Agreed.

> The lockless allocation fastpath reads the free pointer of the first
> freelist object before the tid cmpxchg confirms that the freelist is
> unchanged. If the task is preempted right after loading that object,
> the object can be allocated, its slab freed and the page removed from
> the linear map, for example by an unprivileged memfd_secret() user. The
> read then faults and the kernel oopses. Only debug_pagealloc kernels
> use copy_from_kernel_nofault() for this read.

Makes sense to me.

> Always read the free pointer with __get_kernel_nofault() under
> pagefault_disable() and return NULL on a fault. A fault means the
> object has left the freelist and the tid has changed, so the cmpxchg
> fails and the NULL is never used.

Looks correct to me.

> A test module triggers the oops within 4000 iterations on arm64 and
> x86_64, and patched kernels survive 200000 iterations. In an arm64
> alloc/free microbenchmark the fix costs up to 4.5%.

Did it have any performance impact on x86 microbenchmark?

> Always calling
> copy_from_kernel_nofault() costs about 7.5%.

Maybe let's briefly explain why copy_from_kernel_nofault() is
unnecessasry and __get_kernel_nofault() under
pagefault_enabled()/disabled() is sufficient?

> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")

It probably doesn't matter as even the oldest LTS has the commit, but
perhaps should be:

Fixes: 1393d9a18574 ("slub: Make CONFIG_DEBUG_PAGE_ALLOC work with new fastpath")

Because this made the wrong assumption that only DEBUG_PAGE_ALLOC could
unmap pages from the linear map.

> Reported-by: Willy Huang <willyhuang@google.com>
> Suggested-by: Martin Liu <liumartin@google.com>
> Cc: stable@vger.kernel.org
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Will Deacon <will@kernel.org>
> Cc: Quentin Perret <qperret@google.com>
> Cc: Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
> Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
> ---
> Android hits the same race when pKVM donates a just-freed slab page to
> a guest. Android's pKVM injects the stage-2 abort into the host and
> this read recovers. In upstream stable kernels pKVM BUG()s instead.
> 
> I used AI tools for parts of the analysis, the reproducer and the first
> draft of this patch, and reviewed and tested the result myself.
> 
>  mm/slub.c | 26 ++++++++++++++++++++------
>  1 file changed, 20 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 6cf4be5f9a69..1d90f7e4c743 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -616,15 +616,29 @@ __no_kmsan_checks
>  static inline void *get_freepointer_safe(struct kmem_cache *s, void *object)
>  {
>  	unsigned long freepointer_addr;
> -	freeptr_t p;
> -
> -	if (!debug_pagealloc_enabled_static())
> -		return get_freepointer(s, object);
> +	freeptr_t fp;
>  
>  	object = kasan_reset_tag(object);
>  	freepointer_addr = (unsigned long)object + s->offset;
> -	copy_from_kernel_nofault(&p, (freeptr_t *)freepointer_addr, sizeof(p));
> -	return freelist_ptr_decode(s, p, freepointer_addr);
> +
> +	/*
> +	 * The lockless fastpath calls this before its tid cmpxchg confirms
> +	 * that the object is still at the head of the per-cpu freelist. If
> +	 * the task was preempted after loading the object, the object may
> +	 * have been allocated since, its slab freed and the page removed from
> +	 * the linear map, e.g. by debug_pagealloc or memfd_secret(). The read
> +	 * below then faults. That can only happen once the object has left
> +	 * the freelist, so the cmpxchg will fail and the value returned here
> +	 * is not used.
> +	 */

Maybe let's compress this a bit:

/*
 * The lockless fastpath may access a free pointer when the backing
 * memory is not a slab anymore. This is benign because the cmpxchg
 * failure prevents using the stale value. However, the page may be
 * removed from the linear map, e.g. by debug_pagealloc or
 * memfd_secret(). Tolerate page faults and return NULL on fault.
 */

> +	pagefault_disable();
> +	__get_kernel_nofault(&fp.v, (unsigned long *)freepointer_addr,
> +			     unsigned long, fault);
> +	pagefault_enable();
> +	return freelist_ptr_decode(s, fp, freepointer_addr);
> +fault:
> +	pagefault_enable();

I was not happy to add overhead on the fastpath, so I had tough time
trying to figure out how to avoid that.

A fancy trick like what load_unaligned_zeropad() does looked promising,
but then doing such a trick as a stable-only fix seemed to be too risky.

I am okay with the current approach.

> +	return NULL;
>  }
>  
>  static inline void set_freepointer(struct kmem_cache *s, void *object, void *fp)
> 
> base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
> -- 

-- 
Cheers,
Harry / Hyeonggon
