Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547428;
	b=CXfA0Z42y1vc3jX4mb7WUeLyhqq1GmR2OV9Hj7SIPood0w/5ccfanwHmfftd/qfwyi4z
	 ypjlRLErpWYomzjxPr7if7swEesOA1GQVTxUQE4Bcs7mHMLv5+dJGX3nmgYpduuCexkUP
	 XqLD4JJHG+JsBB4RvcIIBu5+YMXUletM2XCEwCN3RXUGYwfBXbSU+Obq9WY8PiFLLfOlQ
	 Ea1BXSaCMPpSkwE0YLUz06himrRT0qJzOQ2//HSkxlqcbzNRF5z68DFu5TSZm+KV/Tbnq
	 Zq1jr+9RVjbsJvwAnhz/5lfaIitdJesMndR7njCIhYOsmdrK3tuJ2C+QepptBxo5dhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547428;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aOZwdvazzx3gyeKYA8QdLFupylyi+hw0bk7W4rW8Xy8=;
	b=YY1RBftbsJGad8jkuFHksNl5lODk1T5BOnKUa03Nm4Nog/1UcWUz8qDjKOmY78dBbe0w
	 HXgqRnJQbz9GFsBhxiyMfwt1dJj3dV6v5dsoeyao9qeMeBcLgsItK/g6oJfNx26UgrVwn
	 Jz/tgMXXoleEplhijspo2O0BhxcqbmjH8VD1gdEfnWZOuZY8BwmE5VhPFfgzOmuzbrm1u
	 c1+FLAHeorFG/lI2hVKh+QFBewo72lC0+GUQW9/EwU+dPkZyO0Yt5vMgqs2MMO9+mFBE8
	 Oz9+O4a1Ca5B5CSOtcHpmKWxeOsbRBBw6HThzeHiKOVVYX9FxXodz1ZqqnungLPc++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TMA/BTbD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA07606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMA/BTbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F871F000D9;
	Tue, 29 Dec 2026 12:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547427;
	bh=aOZwdvazzx3gyeKYA8QdLFupylyi+hw0bk7W4rW8Xy8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TMA/BTbDHlyCsTohvOnu86VZqVajDijoZLpzu3Fjwvqv/CS8LI3YykJts68OPvVyg
	 OrDE0vJ3njPLBKbBIlJxNvw+UeVPCO8RWj2jgx9vG0/72vI9ahRNH4IaWJobMS1w99
	 ontS65dvb6OF7WbLGkT64sguUgyfOZHU3yBdhuj5tlSf+MXFEl9UB9pypDlqYEeK0f
	 Ao5SKY1NtetEuP0FlT1M2AV3S06l7AxMgZFEH4KmvYrx1w0EFGOqKy9gmAwsAv5Plh
	 /Ma7rt5fwFjHq2PZxWz5RsbPztaBYnzuMse9fRHuebxfsapy0rf8acPk6donM4SFJm
	 k6liB0+sx4oXg==
Date: Tue, 29 Dec 2026 12:30:25 +0000
From: Harry Yoo <harry@kernel.org>
To: dickson.wu@certik.com
Cc: stable@vger.kernel.org, Imre Kaloz <kaloz@kernel.org>, 
	azpijr@gmail.com, Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH 6.6.y] mm/slab: sample slab_state once in
 kmem_cache_destroy()
Message-ID: <azOmJxDvmbyOFVke@kernel.org>
References: <2026110450-golf-tricolor-c37d@gregkh>
 <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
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
In-Reply-To: <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>

On Sun, Dec 06, 2026 at 10:00:18PM +0000, Dickson Wu via B4 Relay wrote:
> From: Imre Kaloz <kaloz@kernel.org>
> 
> commit 088bfdc0d7947d623f4899b9011c866e4445074d upstream.
> 
> kmem_cache_release() tests slab_state >= FULL after kmem_cache_destroy()
> has dropped slab_mutex and unlinked the cache, and for a
> SLAB_TYPESAFE_BY_RCU cache after rcu_barrier(). If slab_late_init() runs
> before that test it sets slab_state to FULL but skips the unlinked cache,
> which never got a sysfs entry, so sysfs_slab_release() calls kobject_put()
> on a kobject that was never initialized:
> 
>   WARNING: lib/kobject.c:734 at kobject_put+0x64/0x2c0, CPU#1: kworker/u8:3/55
>   kobject: '(null)' ((____ptrval____)): is not initialized, yet kobject_put() is being called.
>   refcount_t: underflow; use-after-free.
>   kobject_put+0x64/0x2c0
>   sysfs_slab_release+0xc/0x20
>   kmem_cache_destroy+0x104/0x1e0
>   bioset_exit+0x13c/0x1e0
>   disk_release+0x54/0x140
>   put_disk+0x18/0x40
>   floppy_async_init+0xbec/0xd10
> 
> slab_state >= FULL asks whether the cache has a kobject, which cache
> creation skips while slab_state <= UP. UP is the state just below FULL,
> so a false sample cannot skip a kobject_put() that was owed.
> 
> Seen on sparc64 at boot, where the asynchronous floppy init tears down
> its bio slab while the late initcalls are running.
> 
> Sample slab_state once, under slab_mutex which slab_late_init() holds
> when it sets FULL, and use the result for both the unlink and the
> release.
> 
> The history of this problem dates back to v3.2:
> 
>   Commit 69cb8e6b7c29 ("slub: free slabs without holding locks") in
>   v3.2 moved sysfs_slab_remove() outside slub_lock and introduced
>   a race condition between kmem_cache_destroy() and slab_sysfs_init().
> 
>   Commit 945cf2b6199be ("mm/sl[aou]b: Extract a common function for
>   kmem_cache_destroy") in v3.7 accidentally closed the race while
>   extracting a common implementation for kmem_cache_destroy().
> 
>   Commit 5413dfba88d6 ("slub: drop mutex before deleting sysfs entry")
>   in v3.8 re-opened the race by dropping slab_mutex around
>   sysfs_slab_remove() in __kmem_cache_shutdown(), to avoid a lockdep
>   splat between slab_mutex and the sysfs lock.
> 
>   Commit 657dc2f97220 ("slab: remove synchronous rcu_barrier() call in
>   memcg cache release path") in v4.11 shifted from synchronous
>   rcu_barrier() to asynchronous RCU work for SLAB_TYPESAFE_BY_RCU caches.
>   That commit, again, accidentally closed the race by moving
>   sysfs_slab_release() to shutdown_cache(), but only for
>   !SLAB_TYPESAFE_BY_RCU caches because destruction of
>   SLAB_TYPESAFE_BY_RCU caches is done in an RCU work.
> 
>   Commit 0495e337b703 ("mm/slab_common: Deleting kobject in
>   kmem_cache_destroy() without holding slab_mutex/cpu_hotplug_lock") in
>   v6.0 re-introduced the race for !SLAB_TYPESAFE_BY_RCU caches.
> 
> Fixes: 69cb8e6b7c29 ("slub: free slabs without holding locks")
> Fixes: 5413dfba88d6 ("slub: drop mutex before deleting sysfs entry")
> Fixes: 0495e337b703 ("mm/slab_common: Deleting kobject in kmem_cache_destroy() without holding slab_mutex/cpu_hotplug_lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
> Link: https://patch.msgid.link/20261014150844.8536-1-kaloz@kernel.org
> Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> [ adapted to 6.6.y: guard sysfs teardown with kobject state bits ]
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> ---
> 6.6.y still frees SLAB_TYPESAFE_BY_RCU caches from an async worker,
> so a slab_state sample taken in kmem_cache_destroy() cannot follow the
> cache to its release. Instead, the two sysfs helpers check the
> per-cache kobject state, which does not change once the cache is off
> slab_caches. Caches destroyed before FULL keep the 6.6 behaviour.
> 
> Tested on v6.6.164:
> - x86_64 allmodconfig W=1 build of mm/slab_common.o and mm/slub.o,
>   base vs patched, no new warnings
> - booted base and patched kernels under QEMU/KVM: /sys/kernel/slab
>   present and all six slub_test KUnit cases pass on both. The
>   boot-time race with slab_late_init() was not exercised at runtime.
> 
> The backport and the test runs were prepared with AI coding tools
> (OpenAI Codex agents, with review by Claude). I went over the result
> before signing off.

What motivated you to backport this to v6.6, did you encounter
a real issue (without prompting an LLM to reproduce) this backport
will resolve?

The race has been there for decades and I don't think it's worth
backporting this proactively unless we could observe this in the real
world.

> ---
>  mm/slub.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 4ada836b8e972..b900ce7b689c8 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -6239,13 +6239,13 @@ static int sysfs_slab_add(struct kmem_cache *s)
>  
>  void sysfs_slab_unlink(struct kmem_cache *s)
>  {
> -	if (slab_state >= FULL)
> +	if (s->kobj.state_in_sysfs)
>  		kobject_del(&s->kobj);
>  }
>  
>  void sysfs_slab_release(struct kmem_cache *s)
>  {
> -	if (slab_state >= FULL)
> +	if (s->kobj.state_initialized)
>  		kobject_put(&s->kobj);
>  }
>  
> 
> ---
> base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
> change-id: 20261206-slab-66c-bcf9ef38db44
> 
> Best regards,
> --  
> Dickson Wu <dickson.wu@certik.com>
> 
> 

-- 
Cheers,
Harry / Hyeonggon
