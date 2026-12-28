Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491855;
	b=MQNOS1kLHPTuD2tbYziUZAAMK3smLYLUHlTznfgdOWcXJ6PjlrTD9ikr+nXyFmnNRVtg
	 InLSENQFMi+2wIJsrrfz4Y3WDvhiv7MVtt2TgXzkzTUSJPvS/WOYt17SU/msyhD0jSZdY
	 PddBaAuH2EorgfnbShmtjk9LEb4s3xQn25BpgIFfRi8tYxH2SlnbeDB/tC4QasuTkkdjr
	 LJMPaTi+lwa7De2Zbz+7tP5yziZDEg/qoK/GhVMAIiNTpUGRGRQ+fi30sYFvSKG3KXfGV
	 TNsMZS6DJU0QdXD2dl8hKGAmqJCtjfpckkHGWu98eS2m3SdVi9uR6Ryrx1CrbrrCL5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491855;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jSeXwfhWm/Y+S4BBQPkLd6cx71bWYa0MNpj3d0aPzv4=;
	b=dk+Jn/In6k2Jf3bG1GIDGt8Zh1Z1YYDWHvtzD4FHqD8AIkGIfkV3/xBlIy8FQGu6jBBp
	 ZhQh9l5gz33DkONZLczDDq3XbZpSFasv9ymk5i594M+T0YL6wi3cKbuWT6lBPIDS1SECb
	 bAkWt8IIPQ4XU3m1mCPl40xA9m5uq96pbWgRXFRpDCo90SKFf3eZ2LknCfro3cSq7vZXn
	 Lknq4UdWF9fjqmdK1RpHAP7pmSzBju6lCPEFFKqWC3fbxvZkR9rSgFzDFHl39ssk7tZl1
	 Gk4nFOnt5dqHzhOOc8zmBtFhJkIpcIW4PvLyNiA1MGYnMr1x/hNKrgnKccR0VU7C86w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1rhs0MQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAB4606A68B;
	Mon, 28 Dec 2026 21:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1rhs0MQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89BBA1F000DA;
	Mon, 28 Dec 2026 21:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491855;
	bh=jSeXwfhWm/Y+S4BBQPkLd6cx71bWYa0MNpj3d0aPzv4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z1rhs0MQUAwVluW7uZ7DNVmk1YIWv4WM84RD2fn/GmTb0jeZCqFLQ1kYpIbEu9O0K
	 7uf4kpocTLSKkzkhSLF9Ene01DgI0tqFFWr8Xt0uPhB0bCK5VuHZSlxawWsah9erN/
	 nmX96pv5Zs1DfAlBloJTQ8RaDe9dk15UeeCh9kudNwWOW5HnDz0+o2SeRWvtQYO29G
	 GtG7oe8EG3qG7UfdK02qpzw5DQvWk4ROOc3mwrsRNVPm5OpuQgHooyvs1ml3cXlOlX
	 XB9/X9KkWdGLA2WB54D525Y9uRoYWhtBOQYKcAP9X1nACM/5EzWcfiotBO/n4Jypbh
	 uny1PWwPc2o6w==
Subject: Re: [PATCH net 2/2] net/sched: stop qdisc_tree_reduce_backlog() at a
 detached parent
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, vinicius.gomes@intel.com, victor@mojatatu.com,
 toke@redhat.com, stable@vger.kernel.org, sashiko-bot@kernel.org
Date: Mon, 28 Dec 2026 21:04:14 +0000
Message-ID: <179849185414.2435140.11426003585430629905@kernel.org>
In-Reply-To: <SER-QDTR.v1.r0.20261224151213-2@mojatatu.com>
References: <SER-QDTR.v1.r0.20261224151213-2@mojatatu.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (4) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] qdisc_tree_reduce_backlog() now runs cops->find() and
  cops->leaf() on whatever qdisc the device-wide handle lookup returns,…
- [Medium] qdisc_tree_reduce_backlog() now calls cops->leaf() on every
  parent it finds, holding only rcu_read_lock() and possibly a qdisc…
- [Low] The commit message says the new class lookup and leaf check run
  'at every level on every drop' and cost 'well below the existing…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  taprio_graft() replaces a child without purging it or subtracting its…
- [Medium] This problem wasn't introduced by this patch, but
  taprio_graft() sets TCQ_F_NOPARENT on every grafted child, including…
- [Medium] This problem wasn't introduced by this patch, but multiq never
  adds packet lengths to its own qstats.backlog, while…
- [Medium] This problem wasn't introduced by this patch, but
  multiq_tune() ignores a NULL return from qdisc_create_dflt() and still…

--

net/sched: stop qdisc_tree_reduce_backlog() at a detached parent

This commit makes qdisc_tree_reduce_backlog() walk up only to a parent whose
class leaf is still the child, and drops the WARN_ON_ONCE() for a missing
parent. qdisc_replace(), prio_tune() and multiq_tune() now purge a child
before unlinking it, so that live trees still pass the new check.

Link: https://sashiko.dev/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@kernel.org/

> The class lookup and leaf check now run at every level on every drop
> instead of only when the child becomes empty; classful lookups are O(1) or
> short hash walks, well below the existing qdisc_lookup_rcu() cost.

[Severity: Low]
This isn't a functional bug, but is this description of the added cost
accurate?

The new lookups also run when nothing was dropped. tbf_segment() in
net/sched/sch_tbf.c calls the helper after fully successful segmentation:

	qdisc_tree_reduce_backlog(sch, 1 - nb, prev_len - len);

The GSO enqueue path in net/sched/sch_dualpi2.c does the same, and
sfq_rehash() in net/sched/sch_sfq.c ends with an unconditional call even when
dropped is 0.

On the relative cost, qdisc_match_from_root() returns after one handle
comparison when the parent is the root qdisc:

	if (!(root->flags & TCQ_F_BUILTIN) &&
	    root->handle == handle)
		return root;

An htb, hfsc, drr or qfq parent then adds a class hash walk and an indirect
->leaf() call on top of that.

Could the changelog mention the callers that do not drop packets, and either
qualify the cost claim or back it with measurements?

> diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
> index 07fce017061f0..484ae2a5b6417 100644
> --- a/include/net/sch_generic.h
> +++ b/include/net/sch_generic.h
> @@ -1392,9 +1392,9 @@ static inline struct Qdisc *qdisc_replace(struct Qdisc *sch, struct Qdisc *new,
>  
>  	sch_tree_lock(sch);
>  	old = *pold;
> -	*pold = new;
>  	if (old != NULL)
>  		qdisc_purge_queue(old);
> +	*pold = new;
>  	sch_tree_unlock(sch);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
taprio_graft() in net/sched/sch_taprio.c also purge the old child before
unlinking it?

It does not use qdisc_replace(), and stores the new child directly:

	q->qdiscs[cl - 1] = new;

In software and txtime-assist modes, taprio_enqueue_one() counts each packet
in the taprio root before handing it to the child:

	qdisc_qstats_backlog_inc(sch, skb);
	qdisc_qlen_inc(sch);

When a backlogged child is replaced, the later qdisc_put() resets the child,
but nothing subtracts its packets from the root's qlen and backlog.

Since commit 47e8dbb6e763, taprio_graft() calls dev_deactivate(dev, false),
which no longer resets the root on an interface that is up. Do the stale
values then persist until a later full reset?

> diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> index c3ea91560b90a..04245b53f11a8 100644
> --- a/net/sched/sch_api.c
> +++ b/net/sched/sch_api.c

[ ... ]

> @@ -863,17 +864,21 @@ void qdisc_tree_reduce_backlog(struct Qdisc *sch, int n, int len)
>  		/* Notify parent qdisc only if child qdisc becomes empty. */
>  		notify = !sch->q.qlen;

[Severity: Medium]
This isn't a bug introduced by this patch, but can the walk in
qdisc_tree_reduce_backlog() stop too early for children grafted under a
software-mode taprio?

Just above this point the loop has:

	if (sch->flags & TCQ_F_NOPARENT)
		break;

taprio_attach() in net/sched/sch_taprio.c sets that flag only under
FULL_OFFLOAD_IS_ENABLED(), but taprio_graft() sets it in every mode:

	if (new != &noop_qdisc)
		new->flags |= TCQ_F_ONETXQUEUE | TCQ_F_NOPARENT;

In software mode the taprio root counts the packets held by its children. If
sfq or fq_codel is grafted under a taprio class and later drops queued
packets, the walk breaks before the parent lookup.

Would the root's qlen and backlog then drift upwards?

>  		/* TODO: perform the search on a per txq basis */
> +		child = sch;
>  		sch = qdisc_lookup_rcu(qdisc_dev(sch), TC_H_MAJ(parentid));
> -		if (sch == NULL) {
> -			WARN_ON_ONCE(parentid != TC_H_ROOT);
> +		/* Stop if child was detached from its parent, e.g. its tree
> +		 * was deleted or replaced but not yet destroyed.
> +		 */
> +		if (!sch || !sch->ops->cl_ops)
>  			break;
> -		}
>  		cops = sch->ops->cl_ops;
> +		cl = cops->find(sch, parentid);
> +		if (!cl || cops->leaf(sch, cl) != child)
> +			break;

[Severity: High]
Can these find() and leaf() calls in qdisc_tree_reduce_backlog() read freed
class data when the handle has been reused?

In the handle-reuse case from the commit message, the qdisc returned by the
lookup may be an unrelated one on another TX queue. The caller does not hold
that qdisc's tree lock, and rcu_read_lock() covers struct Qdisc but not its
private class data.

For htb, hfsc, drr and qfq, find() is a plain hash walk in
qdisc_class_find():

	hlist_for_each_entry(cl, &hash->hash[h], hnode) {

Classes are freed with kfree() in htb_destroy_class() and drr_destroy_class(),
and the old bucket array is freed with kvfree() in qdisc_class_hash_grow(),
none of them after a grace period. multiq_leaf() similarly dereferences
q->queues, which multiq_destroy() frees with kfree().

The setup could look like this on a multiqueue device:

  - The root is htb 10: with a backlogged sfq child that has perturb enabled.
  - A filter request on 10: takes a qdisc reference in __tcf_qdisc_find(),
    then drops into request_module() without RTNL.
  - The root is deleted. The extra reference keeps the old tree, its packets
    and the sfq timer alive.
  - An mq root is added, with a new htb 10: under TX queue 1. The old root was
    never in the qdisc hash, so the handle is accepted.

Then:

CPU0
sfq_perturbation()               <- takes the TX queue 0 root lock
  sfq_rehash()
    qdisc_tree_reduce_backlog()
      qdisc_lookup_rcu()         <- returns the new htb 10:
      cops->find()               <- walks the new htb's class hash

CPU1
htb_delete()                     <- takes the TX queue 1 root lock
  htb_destroy_class()
    kfree(cl)

What serializes the walk on CPU0 with the kfree() on CPU1? This sequence comes
from reading the code and has not been reproduced.

Before this patch, find() ran only when the child was empty and the parent had
->qlen_notify. A rehashed sfq still holds packets, so the first-level lookup
did not touch private data on this path. It now does so on every perturbation
of a non-empty queue, even with no drops.

Could the code establish that the qdisc is the real parent, or at least that
it shares the child's root lock, before touching its private data? One option
might be to mark the subtree as detached at graft time.

[Severity: Medium]
Is the new cops->leaf() call in qdisc_tree_reduce_backlog() safe without RTNL
when the parent is mq, cake_mq or mqprio?

mq_leaf() in net/sched/sch_mq.c, which cake_mq also uses, and mqprio_leaf() in
net/sched/sch_mqprio.c both end with:

	return rtnl_dereference(dev_queue->qdisc_sleeping);

rtnl_dereference() accepts only RTNL as protection, so the rcu_read_lock()
held here does not satisfy it.

If a detached sfq's parent handle has been reused by an mq, cake_mq or mqprio
root, this path runs from timer softirq:

sfq_perturbation()
  sfq_rehash()
    qdisc_tree_reduce_backlog()
      mq_leaf()
        rtnl_dereference()

Would that trigger a "suspicious rcu_dereference_protected() usage" splat with
CONFIG_PROVE_RCU? It also looks like an unmarked load of a pointer that RTNL
holders can change concurrently.

->leaf() was not called here before this patch. Would rcu_dereference_rtnl()
in mq_leaf() and mqprio_leaf() match the new calling context?

>  		if (notify && cops->qlen_notify) {

[ ... ]

> diff --git a/net/sched/sch_multiq.c b/net/sched/sch_multiq.c
> index 66df30939aa5c..dd2438ac6b5cf 100644
> --- a/net/sched/sch_multiq.c
> +++ b/net/sched/sch_multiq.c
> @@ -191,16 +191,16 @@ static int multiq_tune(struct Qdisc *sch, struct nlattr *opt,
>  		return -ENOMEM;
>  
>  	sch_tree_lock(sch);
> -	q->bands = qopt->bands;
> -	for (i = q->bands; i < q->max_bands; i++) {
> +	for (i = qopt->bands; i < q->max_bands; i++) {
>  		if (q->queues[i] != &noop_qdisc) {
>  			struct Qdisc *child = q->queues[i];
>  
> -			q->queues[i] = &noop_qdisc;
>  			qdisc_purge_queue(child);
> +			q->queues[i] = &noop_qdisc;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
this purge in multiq_tune() wrap the multiq qdisc's own qstats.backlog?

multiq_enqueue() and multiq_dequeue() in net/sched/sch_multiq.c update only
the packet count, through qdisc_qlen_inc() and qdisc_qlen_dec(). The byte
backlog is never incremented.

qdisc_purge_queue() passes the child's byte backlog up the tree, where
qdisc_tree_reduce_backlog() does:

	qstats_backlog_sub(sch, len);

When a removed band holds 1500 bytes, the parent's u32 backlog would go from 0
to 4294965796. Replacing a non-empty child in multiq_graft() reaches the same
subtraction through qdisc_replace().

>  			removed[n_removed++] = child;
>  		}
>  	}
> +	q->bands = qopt->bands;
>  
>  	sch_tree_unlock(sch);
>  
> @@ -218,12 +218,11 @@ static int multiq_tune(struct Qdisc *sch, struct nlattr *opt,
>  			if (child) {

[Severity: Medium]
This isn't a bug introduced by this patch, but should multiq_tune() in
net/sched/sch_multiq.c report an error when child is NULL here?

qdisc_create_dflt() returns NULL if the module reference, the qdisc allocation
or ->init() fails. There is no else branch, so the loop moves on and
multiq_tune() still returns 0. multiq_init() returns that result directly.

The active band then stays backed by noop_qdisc, and noop_enqueue() drops
every packet classified to it:

	__qdisc_drop(skb, to_free);
	return NET_XMIT_CN;

Does the netlink request report success in that case while traffic for the
band is discarded?

>  				sch_tree_lock(sch);
>  				old = q->queues[i];
> +				if (old != &noop_qdisc)
> +					qdisc_purge_queue(old);
>  				q->queues[i] = child;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v1.r0.20261224151213%40mojatatu.com
