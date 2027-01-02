Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851452;
	b=iEY7+sJbGnSwZlHZjFhgU35myCTVAI9ubzeJOohInAJgzKgA7aO+urA0qsMnM4NAMwRf
	 2Ii879Aeoyic7qtS0v5i2nWvNbDaKa3VDqXolF2qXX8Fla1N6XMF5VdKcs5MGEmQm2Lrx
	 tgWRS5HX/VJppFycEHYcZTI21Jww6MBygRwTkcnmr7ZcLwk6WVGbssuHJXQieHRp3Aqlq
	 YGtW5wZTrUXh8XtJFYsSTM4+bmSmsp2efepDWsNfFb0fmIwI/7zmTF0U8uEQ285NBW/+S
	 Glg3x+pqY42wHS3MaA71wIUD63TbJ80jiT+RtjT5wT3/U8i1sEV2Hs2BBZlVXIznc3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851452;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XjAJNAgvgxGVkly34YFOuOAynMfZrc2zUfuX9bqUU1U=;
	b=tLDXPIDVjQk7f5A7jpirWBd1+fgV4AW3g4lO0ctaqeb4lMFGPeq2RAHRZ6UCs/5tr5SR
	 h7FTOgSXchPRkeU9R0JOwwsgMVKxz9H2L6+AK+TiWnbW8SZHegwTIajigqlHIN4hDF2XV
	 1XcyFhztEq6zrZFNNOmbGItDsTki77STlLmi7kzJs+qGleQOppocgl6TXyQp3RNNit+gh
	 nWscpLm2N+EsdV4+fuoJIwcFuJ7tEbagji7Pqplvy6CjbgzXymqenoDscln3sCGhunPc6
	 e7dPhWuBzb9QWWlKT804toWUdPNbmxpJHI8EcMR7mw+Y3zxa5pU0JnlUhYA3TgRZFxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNOUlELt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED889606A31F;
	Sat,  2 Jan 2027 00:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNOUlELt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C911F000C4;
	Sat,  2 Jan 2027 00:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798851451;
	bh=XjAJNAgvgxGVkly34YFOuOAynMfZrc2zUfuX9bqUU1U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KNOUlELtIiJPzwBiNCsXZAUIPehla4SsLQl4vCRfOEzAEBdoFmCrTnDxpwSF2lhLV
	 NXDvwHhGD9JrVMk4VPJiQlxQ+fdJk0Upt60iYHsuglHti01sattpYE/BJ/a5Qf4uly
	 GGpWiPOHkoy0JrvOfTQVBz2jSMLf+af4AkHrtz/zeNwSKy4Fbtf8uICl3lVrGAW4CL
	 U+ZOVi0rZF6la5feBeOPwBi51roHE7QEc327511taBNJMT/+JGEei1Big9xhvmi9pm
	 0aQq2jdQQ/zfPVbbmzAP7Oqmf1NSwC119nI6uCIemVjlthaagEc4Q4JKYAO9mNYFTP
	 u9hoCSRWgxMEw==
Subject: Re: [PATCH net] net: only defer napi_consume_skb() frees of skbs from
 a remote node
From: netdev-bot+sashiko@kernel.org
To: abuehaze@amazon.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 almasrymina@google.com, kuniyu@google.com, stable@vger.kernel.org
Date: Sat, 02 Jan 2027 00:57:30 +0000
Message-ID: <179885145045.2435140.712173359327799325@kernel.org>
In-Reply-To: <20261229124245.94843-1-abuehaze@amazon.com>
References: <20261229124245.94843-1-abuehaze@amazon.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says a same-node alien skb is "as cheap to
  free locally as on its allocating CPU" and that deferring it "only…
- [Medium] The commit message and the new helper comment justify dropping
  same-node deferral only in terms of slab sheaves.
- [Medium] The changelog says the results were "Measured with the ENA
  driver, which calls napi_consume_skb() on TX completion".
- [Low] The patch carries `Fixes: e20dfbad8aab` and `Cc:
  stable@vger.kernel.org # 7.0+`, but the changelog describes only a…
- [Low] skb_alloc_cpu_on_remote_node() compares
  cpu_to_mem(skb->alloc_cpu) with numa_mem_id().

--

net: only defer napi_consume_skb() frees of skbs from a remote node

This patch changes napi_consume_skb() so that an skb allocated on another CPU
is passed to skb_attempt_defer_free() only when that CPU is on a different
memory node. Same-node alien skbs are now freed on the current CPU, on the
basis that SLUB percpu sheaves make such frees cheap. The changelog reports
higher PPS and fewer call-function IPIs on Graviton4 with the ENA driver.

> Measured with the ENA driver, which calls napi_consume_skb() on TX
> completion, TSO off, iperf2 TCP, skb_defer_max=128. Each value is the
> P50 of the per-second total PPS over a 60 s run, averaged over the runs
> listed.

[Severity: Medium]
Is this description of the ENA driver accurate for the tree the patch is
submitted against?

In drivers/net/ethernet/amazon/ena/ena_netdev.c, ena_clean_tx_irq() frees
completed skbs with:

	dev_kfree_skb(skb);

and include/linux/skbuff.h has:

	#define dev_kfree_skb(a)	consume_skb(a)

So the in-tree TX completion path is:

ena_clean_tx_irq()
  consume_skb()
    __kfree_skb()

This never reaches the deferral check in napi_consume_skb(), which is the
only code changed here. Nothing under drivers/net/ethernet/amazon/ena/ calls
napi_consume_skb().

Were the PPS and IPI numbers taken with a modified or out-of-tree ENA driver?

Could the changelog name the exact driver and any extra patches used, or give
numbers from an in-tree driver that calls napi_consume_skb()?

> Fixes: e20dfbad8aab ("net: fix napi_consume_skb() with alien skbs")
> Cc: stable@vger.kernel.org # 7.0+

[Severity: Low]
Is this a stable candidate? The changelog describes a throughput and IPI
count improvement, but no crash, hang, corruption or regression against an
earlier release.

Commit e20dfbad8aab was a measured improvement when it was merged. By the
changelog's own account, the trade-off changed only once e47c897a2949 added
sheaves.

Documentation/process/stable-kernel-rules.rst says this about performance
fixes:

  - Serious issues as reported by a user of a distribution kernel may also
    be considered if they fix a notable performance or interactivity issue.
    As these fixes are not as obvious and have a higher risk of a subtle
    regression they should only be submitted by a distribution kernel
    maintainer and include an addendum linking to a bugzilla entry if it
    exists and additional information on the user-visible impact.

The patch changes where every same-node alien skb is freed on TX completion.
The changelog does not evaluate forwarding with page_pool, or the UDP TX
workload used for e20dfbad8aab.

Could the stable request be justified with a demonstrated regression, or
could the tag be dropped and the patch sent to net-next?

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 1063820f6d169..7ee6c21faddee 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -1524,6 +1524,27 @@ void napi_skb_free_stolen_head(struct sk_buff *skb)
>  	napi_skb_cache_put(skb);
>  }
>  
> +/*
> + * Only hand an alien skb back to its allocating CPU when that CPU is on
> + * another memory node. A same-node free goes to this CPU's percpu slab
> + * sheaf as cheaply as it would on the allocating CPU, so deferring it only
> + * adds the remote kick.

[Severity: Medium]
Does this hold when one CPU only allocates and another CPU on the same node
only frees? That is the TX completion pattern being changed here.

On the free-only CPU, both percpu sheaves fill up. The bulk free then goes to
the shared per-node barn:

napi_skb_cache_put()
  kmem_cache_free_bulk()
    __free_to_pcs_batch()
      barn_replace_full_sheaf()

mm/slub.c:barn_replace_full_sheaf() {
	...
	if (data_race(barn->nr_full) >= MAX_FULL_SHEAVES)
		return ERR_PTR(-E2BIG);
	if (!data_race(barn->nr_empty))
		return ERR_PTR(-ENOMEM);

	if (likely(allow_spin))
		spin_lock_irqsave(&barn->lock, flags);
	...
}

The allocating CPU takes the same barn->lock in barn_replace_empty_sheaf() to
refill. When barn_replace_full_sheaf() fails, the bulk path falls back to
__kmem_cache_free_bulk() and __slab_free(), which is the slow path that
e20dfbad8aab was avoiding.

The comment in mm/slub.c:calculate_sheaf_capacity() says the sizing "should
result in similar lock contention (barn or list_lock)", so sheaves do not
appear to remove this contention.

With deferral, the allocating CPU frees the skb into its own
napi_alloc_cache, and __alloc_skb() can reuse it from there without touching
the barn or slab pages. Isn't that a benefit beyond "only adds the remote
kick"?

Commit e20dfbad8aab reported 80 -> 120 Mpps for UDP TX on an AMD EPYC with
IDPF. Was that kind of workload re-tested with this patch?

If not, could the changelog mention the barn->lock trade-off and the untested
configuration?

> + *                       A remote-node object cannot use the local sheaf
> + * and is still worth returning to its own node.
> + */
> +static bool skb_alloc_cpu_on_remote_node(const struct sk_buff *skb)
> +{

[ ... ]

> +	return cpu_to_mem(cpu) != numa_mem_id();
> +}

[Severity: Low]
Should the comment and changelog describe this check as a locality heuristic
rather than as sheaf eligibility? The changelog says these helpers "follow
the same nearest-memory node that can_free_to_pcs() uses", but
mm/slub.c:can_free_to_pcs() differs in three ways.

First, it tests the node of the object, slab_nid(slab), not the node of the
allocating CPU. These can differ:

  - __alloc_skb() accepts an explicit node
  - __skb_clone() copies alloc_cpu from the original skb
  - the nodefer path in skb_attempt_defer_free() can put remote-node sk_buffs
    into the local napi_alloc_cache, where they are reused with alloc_cpu set
    to the local CPU

Second, without CONFIG_HAVE_MEMORYLESS_NODES, which only powerpc defines, a
remote-node object can use the local sheaf when the current node has no
normal memory:

	if (unlikely(!node_state(numa_node, N_NORMAL_MEMORY)))
		goto check_pfmemalloc;

The new helper still defers such skbs, as the code did before this patch.

Third, can_free_to_pcs() rejects pfmemalloc slabs even when they are local.

The object is freed correctly in all of these cases, so this only affects
which path is taken and the accuracy of the description.

> @@ -1546,7 +1567,7 @@ void napi_consume_skb(struct sk_buff *skb, int budget)
>  	DEBUG_NET_WARN_ON_ONCE(!in_softirq());
>  
>  	if (!static_branch_unlikely(&skb_defer_disable_key) &&
> -	    skb->alloc_cpu != smp_processor_id() && !skb_shared(skb)) {
> +	    skb_alloc_cpu_on_remote_node(skb) && !skb_shared(skb)) {
>  		skb_release_head_state(skb);
>  		return skb_attempt_defer_free(skb);
>  	}

[Severity: Medium]
What happens to page_pool pages and page frags with this condition? The
rationale covers slab objects only, but skb_attempt_defer_free() defers the
whole skb. Its kernel-doc gives the purpose as using:

 * the cpu which
 * allocated the skb/pages to reduce false sharing
 * and memory zone spinlock contention.

Consider a forwarded skb with pp_recycle set, received on CPU A and
TX-completed on CPU B in the same node.

Before this patch, napi_consume_skb() on B deferred the skb to A. When A
flushed it in softirq context, page_pool_napi_local() could return true and
the pages could go back to the pool's lockless cache:

net/core/page_pool.c:page_pool_napi_local() {
	...
	cpuid = smp_processor_id();
	if (READ_ONCE(pool->cpuid) == cpuid)
		return true;

	napi = READ_ONCE(pool->p.napi);

	return napi && READ_ONCE(napi->list_owner) == cpuid;
}

After this patch, B calls skb_release_all() itself and that check fails on B.
Each page then goes through page_pool_recycle_in_ring(), which takes the
producer lock on the shared ptr_ring. If the ring is full, the page leaves
the pool through page_pool_return_netmem().

Could this reduce throughput for same-node forwarding or bridging? The
locally generated TCP TX benchmark in the changelog would not show it.

Would it make sense to measure a forwarding workload, or to keep deferring
skbs with pp_recycle set? Could the changelog also mention this change, and
the new comment limit its claim to slab objects?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229124245.94843-1-abuehaze%40amazon.com
