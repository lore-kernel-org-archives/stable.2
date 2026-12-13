Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148753;
	b=o31b2SC1k7nVlG/f3eMwsOU/RfST3qVtfsOdFgEshg90mTmqmi3QBFRhm81dCRuTqZ+W
	 0780nZ+dCrp/8feiENJpRfGynzZq7G7U9oIK6NzuMTvkASl0skQil01/upGD1FstvBtaO
	 8J0zEaGy59Z8NmEKdQCTK7iRcjH5ZscDzGMAS4iAJ3HFN52NhOS+/T0jBy+JM7jfmN3Bm
	 SacCjRtKapL0o/UHmyKnzGgCQyYrqSrLIRRc2xMMsMqfeexWpnrlnSJR7fYxaj2kyn+HX
	 vBcAdA1gMhsbIKq+ASwtCp4xOYSMuVS21a/iZA+zzSffm9kyOqh8vsL/ptjnD1Zl1qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148753;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iYqSchYZ2K4Q0zkCJXySuHCTuQiVHELq9c0JNq4H37c=;
	b=Lw4oOOSblotEN2eJh4AYVHymR827Uq/MXxIUoqqyUBWczk29GMh/mibYr9QPE7JuXkFZ
	 6VJ0jB8npc+saQtxHc0bGNGGGVc1gZ1Rr8Vu/u6HtfMJbn1cHbX+lG3UTbNdZ/+KNUPR7
	 fNOsYUdF9KrrzAOnESxFB0XaNS5swR/0Z/SdeGvRDQ4MbjnX49vDloV0yjJa2bPwURfea
	 NL5KwyWjAnF5g25moOjVv5e0sp0TSoFTNlHYOakyhvmXrpBh6zQIyIKGSThQjCxkRzCJ7
	 KZWUtcoRq78Jw5kuFhWFHA++8n4cl8rTdwQHbKIcZ1cPk8JuPQnHmSn8MVErL5zzyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsY8fNWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6225B606A327;
	Sun, 13 Dec 2026 07:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsY8fNWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142521F00936;
	Sun, 13 Dec 2026 07:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797148753;
	bh=iYqSchYZ2K4Q0zkCJXySuHCTuQiVHELq9c0JNq4H37c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NsY8fNWyWghN8XfEflpE+tIodyjDAsUUuRlSBQkxRcABQbgxwXamYn/USNxOnm0aS
	 f/aQq1c8N7gxJtZLgTEiAYVs7y0HWC5UGxeqvMxNM2tKfhEWgyTIODtPgjAMIJ0OK4
	 SzJnOxD4WteyiczVK+dfm0DOJuIalcEh8m7qXGkuAyySTfcYdiyxNy8+A2g2RDz/os
	 2E80eyP6V1Kk2lOoVLN5AEVOfOXWGuuWq8WFU2Fugvx0RPUEDFpTHPjAUFtOklJvqt
	 vwPfBE0OwT9SDtwHIlvM8mXnY5EpMAUOfYYRmIKuwvPZIMomKrR6Yvn6f5Gtsv3FzD
	 EUAotLb25zmGg==
Subject: Re: [PATCH net] net/sched: cls_api: unwind a failed indirect bind
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 pablo@netfilter.org, elic@nvidia.com, jiri@resnulli.us, victor@mojatatu.com,
 q.h.hack.winter@gmail.com, sashiko-bot@kernel.org, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 07:59:11 +0000
Message-ID: <179714875153.3136.15697669827360101771@kernel.org>
In-Reply-To: <CORE-YCVG.v3.r0.20261207115554-1@mojatatu.com>
References: <CORE-YCVG.v3.r0.20261207115554-1@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 2 (2) · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] One failed-bind path is not covered by the fix, and it still
  ends in the use-after-free the patch is meant to close.
- [High] A concurrent provider registration can still replay the record
  of a bind that is about to fail.
- [Medium] Regression: when a provider unregisters, filters offloaded
  through replayed callbacks are no longer removed.
- [Medium] tc_block_indr_cleanup() copies block_cb->indr.unlocked into
  bo.unlocked_driver_cb before it takes rtnl_lock() and…
- [Medium] When a concurrent flow_indr_dev_unregister() claims a callback
  during a failed bind, tcf_block_bind()'s err_unroll pins only the…
- [Medium] net/sched: deferred unwind of claimed bound block_cb desyncs
  offloaded rules
- [Low] The commit message presents two changes to the normal path as if
  they were part of the failed-bind unwind only.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but nf_tables
  still leaves behind the stale flow_indir_dev_info record that the…
- [High] This problem wasn't introduced by this patch, but
  block->flow_block.cb_list has no single lock shared by all its writers…

--

net/sched: cls_api: unwind a failed indirect bind

This patch unwinds a failed indirect tc block bind. It unlinks the
callbacks the provider created from flow_block_indr_list, unless a
concurrent flow_indr_dev_unregister() has already claimed them. It also
removes the flow_indir_dev_info record that flow_indr_dev_setup_offload()
left behind, and adds bound/claimed/block_ref/unlocked state so the
deferred tc_block_indr_cleanup() knows what to unwind.

Link: https://lore.kernel.org/netdev/20261013162949.25622-1-q.h.hack.winter@gmail.com/
Link: https://lore.kernel.org/netdev/20261018112955.61470-1-q.h.hack.winter@gmail.com/

> diff --git a/net/core/flow_offload.c b/net/core/flow_offload.c
> index 5071d7fe6ce2a..bc838453e22ea 100644
> --- a/net/core/flow_offload.c
> +++ b/net/core/flow_offload.c

[ ... ]

> @@ -586,19 +592,56 @@ static int indir_dev_add(void *data, struct net_device *dev, struct Qdisc *sch,

[ ... ]

> +/* Drop the record of a failed indirect bind so a later provider
> + * registration cannot replay it.
> + */
> +int flow_indr_dev_remove(void *data, struct net_device *dev, struct Qdisc *sch)
> +{
> +	int err;
> +
> +	mutex_lock(&flow_indr_block_lock);
> +	err = indir_dev_remove(data, dev, sch);
> +	mutex_unlock(&flow_indr_block_lock);
> +
> +	return err;
> +}
> +EXPORT_SYMBOL(flow_indr_dev_remove);

[Severity: High]
This isn't a bug introduced by this patch, but nf_tables seems to leave
the same stale flow_indir_dev_info record behind. flow_indr_dev_remove()
is only called from cls_api.

nft_indr_block_offload_cmd() calls flow_indr_dev_setup_offload(dev, NULL,
TC_SETUP_BLOCK, basechain, &bo, ...). For FLOW_BLOCK_BIND, indir_dev_add()
records data == basechain before any provider is asked.

If the provider rejects the device, -EOPNOTSUPP comes back. One example is
mlx5e_rep_check_indr_block_supported() returning false for a non-tunnel
device. The err_flow_block label in nft_flow_block_chain() only unbinds
the devices that had already succeeded:

  err_flow_block:
      list_for_each_entry(hook, &basechain->hook_list, list) {
          list_for_each_entry(ops, &hook->ops_list, list) {
              if (i-- <= 0)
                  break;

nft_flow_rule_offload_abort() starts before the failing NEWCHAIN, so that
chain is never unbound either. The transaction aborts and the base chain
is freed, but the record stays on flow_indir_dev_list.

A later flow_indr_dev_register()->existing_qdiscs_register() then calls
the provider with cur->dev (possibly freed) and cur->data (the freed
basechain). It also does list_splice() into the freed
basechain->flow_block.cb_list.

Commit 74fc4f828769c added the record for every
flow_indr_dev_setup_offload() user. Should nf_tables also drop its record
when a bind fails?

[ ... ]

> @@ -614,7 +657,7 @@ int flow_indr_dev_setup_offload(struct net_device *dev,	struct Qdisc *sch,
>  		if (bo->command == FLOW_BLOCK_BIND)
>  			indir_dev_add(data, dev, sch, type, cleanup, bo);
>  		else if (bo->command == FLOW_BLOCK_UNBIND)
> -			indir_dev_remove(data);
> +			indir_dev_remove(data, dev, sch);

[Severity: Low]
This isn't a bug, but the commit message presents these changes as part
of the failed-bind unwind only:

    Remove the flow_indir_dev_info recorded for this bind, matched by the
    binding device, so no later registration replays it into a freed
    block. A callback records the bind's unlocked_driver_cb setting so
    the deferred unbind keeps lockeddevcnt balanced.

Every FLOW_BLOCK_UNBIND from tc, nf_tables and nf_flow_table reaches
indir_dev_remove() here. So the new dev/sch matching also changes record
lifetime on ordinary successful unbinds. Before, deleting the qdisc of a
second indirect device on a shared block removed the first device's
record.

The new bo.unlocked_driver_cb = block_cb->indr.unlocked in
tc_block_indr_cleanup() also affects every provider unregister. Before,
bo was zero-initialized. mlx5 (en/rep/tc.c sets f->unlocked_driver_cb =
true) and nfp then ran tcf_block_unbind() with unlocked_driver_cb ==
false. That decremented a lockeddevcnt that tcf_block_bind() had never
incremented.

Could the commit message say that these change the normal path and fix
that separate lockeddevcnt underflow, so stable backporters know?

> diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> index bd0d635fe3fed..205fcefa4a650 100644
> --- a/net/sched/cls_api.c
> +++ b/net/sched/cls_api.c

[ ... ]

> @@ -816,17 +817,33 @@ static void tc_block_indr_cleanup(struct flow_block_cb *block_cb)
>  	struct Qdisc *sch = block_cb->indr.sch;
>  	struct netlink_ext_ack extack = {};
>  	struct flow_block_offload bo = {};
> +	bool put;
>  
>  	tcf_block_offload_init(&bo, dev, sch, FLOW_BLOCK_UNBIND,
>  			       block_cb->indr.binder_type,
>  			       &block->flow_block, tcf_block_shared(block),
>  			       &extack);
> +	bo.unlocked_driver_cb = block_cb->indr.unlocked;

[Severity: Medium]
indr.unlocked is read here, before rtnl_lock() and
down_write(&block->cb_lock). tcf_block_bind() writes it under cb_lock:

    block_cb->bound = true;
    block_cb->indr.unlocked = bo->unlocked_driver_cb;
    if (!bo->unlocked_driver_cb)
        block->lockeddevcnt++;

The comment below says fields written under cb_lock are read under it.
This one is read before the lock is taken.

flow_block_indr_init() sets indr.unlocked at allocation time from the
shared bo. A provider that doesn't set unlocked_driver_cb (bnxt, ice,
sfc) can allocate its callback with unlocked == false before mlx5 or nfp
sets bo->unlocked_driver_cb to true.

Can this sequence underflow lockeddevcnt?

  flow_indr_dev_setup_offload() drops flow_indr_block_lock

  flow_indr_dev_unregister() of the locked provider claims the callback
    tc_block_indr_cleanup() reads indr.unlocked == false
    blocks in rtnl_lock()

  binding thread, tcf_block_bind() succeeds
    bound = true, indr.unlocked = true
    lockeddevcnt not incremented

  cleanup resumes, sees bound == true
    tcf_block_unbind() with bo.unlocked_driver_cb == false
      block->lockeddevcnt-- wraps from 0

Would reading indr.unlocked after down_write(&block->cb_lock) avoid this?

> +
> +	/* bound and block_ref are written under cb_lock; read them there. */
>  	rtnl_lock();
>  	down_write(&block->cb_lock);
> -	list_del(&block_cb->driver_list);
> -	list_move(&block_cb->list, &bo.cb_list);
> -	tcf_block_unbind(block, &bo);
> +	put = block_cb->indr.block_ref;
> +	if (!block_cb->bound) {
> +		/* Never played back (failed bind, or replayed from an existing
> +		 * block): no offload to unwind, but unlink it before freeing.
> +		 */

[Severity: Medium]
Is "no offload to unwind" true for callbacks replayed from an existing
block?

existing_qdiscs_register() splices replayed callbacks directly onto the
live block list:

    cb(cur->dev, cur->sch, cb_priv, cur->type, &bo, cur->data, cur->cleanup);
    list_splice(&bo.cb_list, cur->cb_list);

Here cur->cb_list is &block->flow_block.cb_list. tcf_block_bind() never
runs for these callbacks, so bound stays false.

They sit on block->flow_block.cb_list, so __tc_setup_cb_call() offloads
filters added later through them. That raises in_hw_count and
block->offloadcnt.

Before this patch, tc_block_indr_cleanup() always ran tcf_block_unbind().
Its tcf_block_playback_offloads(add=false) sent FLOW_CLS_DESTROY for each
filter and dropped in_hw_count and offloadcnt. With the new !bound branch,
nothing reaches the driver.

Does this leave stale hardware rules and driver per-flow state behind
when the provider unregisters? For example, bnxt_shutdown_tc() destroys
its rhashtable right after flow_indr_dev_unregister().

block->offloadcnt also seems to stay raised. tcf_block_offload_in_use()
would then keep rejecting later binds of indirect or offload-disabled
devices.

This is the scenario that commit 74fc4f828769c in the Fixes tags
supports. Should replayed callbacks still get the removal playback, and
skip only the lockeddevcnt decrement?

> +		list_del_init(&block_cb->driver_list);
> +		list_del_init(&block_cb->list);

[Severity: High]
This is a pre-existing issue, but no single lock seems to cover all the
writers of block->flow_block.cb_list.

existing_qdiscs_register(), reached from flow_indr_dev_register(), does
list_splice() into cur->cb_list (== &block->flow_block.cb_list). It holds
only flow_indr_block_lock.

The other writers are tcf_block_bind(), tcf_block_unbind() and
tc_block_indr_cleanup(), including this new list_del_init(). They hold
rtnl and block->cb_lock for write. __tc_setup_cb_call() walks the list
with cb_lock held for read.

Can a provider registration at probe time, such as
bnxt_init_one()->bnxt_init_tc(), splice into this list while a filter add
is walking it? Or while tcf_block_bind() is splicing into the same head?

A reader could follow a half-linked node whose next still points at the
on-stack bo.cb_list in existing_qdiscs_register(). The new unlink of
replayed callbacks depends on this list. The problem goes back to commit
74fc4f828769c.

> +		flow_block_cb_free(block_cb);
> +	} else {

[ ... ]

> @@ -897,8 +914,11 @@ static int tcf_block_offload_bind(struct tcf_block *block, struct Qdisc *q,
>  	return 0;
>  
>  no_offload_dev_inc:
> -	if (tcf_block_offload_in_use(block))
> +	if (tcf_block_offload_in_use(block)) {
> +		if (!dev->netdev_ops->ndo_setup_tc)
> +			flow_indr_dev_remove(block, dev, q);
> +		goto err_unlock;
> +	}

[Severity: High]
Does this branch handle the case where the playback succeeded?

For a device without ndo_setup_tc(), tcf_block_offload_cmd() ignores
what tcf_block_setup() returns:

    flow_indr_dev_setup_offload(dev, sch, TC_SETUP_BLOCK, block, &bo,
                                tc_block_indr_cleanup);
    tcf_block_setup(block, &bo);

    return -EOPNOTSUPP;

tcf_block_bind() can succeed when every classifier on the block has
->reoffload (flower, matchall, u32, bpf). Each callback then gets bound =
true, and locked drivers get a lockeddevcnt increment. The callbacks are
spliced onto block->flow_block.cb_list.

We then arrive here with err == -EOPNOTSUPP and tcf_block_offload_in_use()
true, so the bind is rejected. Only the record is removed. The callbacks
that were just bound are not unbound.

tcf_block_get_ext() doesn't call tcf_block_offload_unbind() on this path:

  err_dev_insert:
      tcf_block_offload_unbind(block, q, ei);
  err_block_offload_bind:
      tcf_chain0_head_change_cb_del(block, ei);

The qdisc that indr.sch points to is freed. tcf_block_destroy() doesn't
drain flow_block.cb_list either.

Once the shared block's last owner goes away, can the next unregister
reach the freed block?

  flow_indr_dev_unregister()
    __flow_block_indr_cleanup()
    flow_block_indr_notify()
      tc_block_indr_cleanup()
        down_write(&block->cb_lock)    <- freed tcf_block

That looks like the same "slab-use-after-free in flow_indr_dev_unregister"
that the commit message describes. One way to reach it is "tc qdisc add
dev vxlan0 ingress_block N clsact" with a provider that accepts vxlan0
(mlx5 rep, nfp, bnxt, ice, sfc).

While the block is still alive, lockeddevcnt also stays raised. Filter
operations keep going to a callback for a device whose bind was refused.

[Severity: High]
Can a concurrent provider registration still replay this record before it
is removed here?

flow_indr_dev_setup_offload() publishes the record via indir_dev_add()
under flow_indr_block_lock and then drops the mutex. tcf_block_setup() and
tcf_block_bind() run after that. Only then does flow_indr_dev_remove()
take flow_indr_block_lock again.

flow_indr_dev_register() takes only flow_indr_block_lock, not rtnl or
cb_lock. It can run from PCI probe, for example
bnxt_init_one()->bnxt_init_tc(). If it runs in this window,
existing_qdiscs_register() finds the in-flight record. It then splices the
new callback straight onto block->flow_block.cb_list.

The err_unroll path in tcf_block_bind() only walks the local bo->cb_list,
so it never sees that callback. flow_indr_dev_remove() then drops the
record. The replayed callback (bound == false) stays on the block's
cb_list and on flow_block_indr_list, and its indr.sch points at the Qdisc
freed by the failed init.

Once the shared block is destroyed, wouldn't a later unregister run
tc_block_indr_cleanup() on the freed block?

The commit message says no later registration replays the record into a
freed block. The record is published and withdrawn under two separate
acquisitions of flow_indr_block_lock, so a registration can run in
between.

[ ... ]

> @@ -1664,9 +1684,18 @@ static int tcf_block_bind(struct tcf_block *block,
>  
>  err_unroll:
>  	list_for_each_entry_safe(block_cb, next, &bo->cb_list, list) {
> -		list_del(&block_cb->driver_list);
> -		if (i-- > 0) {
> -			list_del(&block_cb->list);
> +		/* Unlink first: a freed node must not stay a list neighbour. */
> +		list_del_init(&block_cb->list);
> +		if (!flow_indr_block_cb_unlink(block_cb)) {
> +			/* Claimed by a concurrent unregister, which owns the
> +			 * free; pin the block until its cleanup runs.
> +			 */
> +			refcount_inc(&block->refcnt);
> +			block_cb->indr.block_ref = true;
> +			continue;
> +		}

[Severity: Medium]
What happens to the offloads of a claimed callback that was already
bound when we skip the removal playback here? It looks like the
provider can drift out of sync with the block.

Suppose two indirect providers each add a callback to bo->cb_list.
flow_indr_dev_setup_offload() drops flow_indr_block_lock. The first
provider then unregisters, and __flow_block_indr_cleanup() claims
cb1. Its tc_block_indr_cleanup() waits for rtnl.

tcf_block_bind() plays the existing filters back into cb1, so cb1 is
bound == true and the first provider's hardware has those rules.
Playback into cb2 then fails, for example because the second provider
rejects a skip_sw filter.

In err_unroll, cb1 is taken off bo->cb_list and we continue without
calling tcf_block_playback_offloads(add=false). cb1 was never spliced
onto block->flow_block.cb_list.

After tcf_block_offload_bind() drops cb_lock and rtnl, other owners
of the shared block can change its filters. The deferred cleanup has
not taken the locks yet:

  filter F1 (played back into cb1) deleted
    tc_setup_cb_destroy() walks block->flow_block.cb_list
    cb1 is not there, no FLOW_CLS_DESTROY to the first provider

  filter F2 added
    never offered to cb1

  tc_block_indr_cleanup(cb1), bound == true
    tcf_block_unbind()
      FLOW_CLS_DESTROY for F2 only

F1 then stays in the first provider's hardware and driver flow state.

If the driver returns 0 when asked to destroy a cookie it does not
know, tc_setup_cb_reoffload() also decrements F2's in_hw_count and
block->offloadcnt. That offload never happened.

The unregister side cannot run cb1's cleanup until we drop rtnl and
cb_lock, so cb1 is still ours to touch at this point. Could err_unroll
do the removal playback and the lockeddevcnt decrement for a bound
claimed callback, then clear bound? The deferred cleanup would then
only take the !bound branch and free it. Or is there a reason the
unwind has to wait for the unregister path?

[Severity: Medium]
This pins the block, but what keeps block_cb->indr.dev alive until the
deferred cleanup runs?

tc_block_indr_cleanup() calls tcf_block_offload_init(&bo, dev, ...)
before rtnl_lock(), and that calls dev_net(dev).

flow_block_indr_notify() runs the claimed cleanups one at a time. Each one
takes and drops rtnl. If this callback isn't first on cleanup_list, its
cleanup starts only after an earlier cleanup has released rtnl.

By then the failed bind has returned. The binding device can be
unregistered and freed, and since it has no qdisc, no unbind runs.

Wouldn't the dev->nd_net read in dev_net() then be a use-after-free?
Claimed callbacks that were bound before the failure have a second
problem: tcf_block_unbind() calls into the driver callback, which may use
its stored netdev.

The commit message says "every claimed callback pins the block with a
reference until that path runs". The cleanup also depends on the device
staying alive.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/CORE-YCVG.v3.r0.20261207115554-1%40mojatatu.com
