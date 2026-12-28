Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491854;
	b=hAfd/AaRsWBg4xvISd2niAyNvLH+XodKOaJLjinTuT8y8BvNLgf4OHJy5qL8UBx7BSQ7
	 UtXC4l+kDY4+O2JgF2kSxv5HjQepzIP2xnfE58BBVgzyzycaNMgMxi5euUrRxopnblzVY
	 6XcG1EyofmkvCx1de9bP/0Ek9hWSUYO1275alZZxD4ZeMukWfrlN/g061wuJ+F7h8Vb6o
	 rRlOQMsNT32eKYfvDE0aRQVMX7O86bCJasZXlk3rgTgLNyt5zis1dk1JMLtE8lbyluxnz
	 S2gEATDAyLNMxkvZHqy9g66kP1PenN1aXGGr6HSl7IV4irBFfO9kJQMePHjOT+CLpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491854;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+s9o8Ms4FiHl8AXGBYIhFOAiSVlOB3zkvAoXq3BB3u4=;
	b=4kfoKK9RbMB8vHrp2wH+/ImVk+vA4+h02zaTAtgmimlUSo15tonPz3hMSq+gXH60KuVz
	 Y5KdpTx6jGn0ZraByMR+IHq3bsIEzZhLNW8/rqftFqW5QTm3NiV9aeUdawBvmN8zmOG3q
	 Gx5dsKoCcYFC6TfygMSfjjJ+9PRO7m3WdHauHgKog9b6MK3/qd0bvYxl3vpdki3D3cyfX
	 x4rFoi82XEzgZHjxdRHSw32PEhr9pz3U2ByWZ9ThomSWamtqdV78D0ZsRWf9ZkMSP15YX
	 pHP4VgA1a7AN5GHYsUZWGPmRhyhjNYdPO/3QUSsafOblS8YnAsyuqKLXfTfItox+6pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0QQLZ+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F4D606A31F;
	Mon, 28 Dec 2026 21:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0QQLZ+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475B11F000D9;
	Mon, 28 Dec 2026 21:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491854;
	bh=+s9o8Ms4FiHl8AXGBYIhFOAiSVlOB3zkvAoXq3BB3u4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S0QQLZ+S1k2UsBGujGUdTDRX/h70lkUjW9gBBY+kCqJNYYmaqt0w/xl74s/5lko6n
	 daqMuNpTVXKzGR+5gGoPg0mhzqw8oTWYOPHsUIqakqC5VOjz0mcjeQ6FJS16PErZrn
	 VxzBPDs1WbQPBrzHY6AK0lisvPUu/wu4NGoB0vLlqjTlCwD+WLHLpbPV3rf9Httdve
	 KDi6lYgKif7ovRYO1xRnmrePT9f7kVryEDBqrJySYBbMZEULZh6k5RtAsZuu98wt/I
	 i3/vPV/sOewR+UUIT0uHVTzgrU1C0spQO25ZQEvQrb4RsVdyaElVCow8K3KA5nMw9J
	 EyvkwmaZ8mAjQ==
Subject: Re: [PATCH net 1/2] net/sched: sch_sfq: serialise perturbation rehash
 with reset
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, vinicius.gomes@intel.com, victor@mojatatu.com,
 toke@redhat.com, stable@vger.kernel.org, sashiko-bot@kernel.org
Date: Mon, 28 Dec 2026 21:04:12 +0000
Message-ID: <179849185279.2435140.14892924783545825767@kernel.org>
In-Reply-To: <SER-QDTR.v1.r0.20261224151213-1@mojatatu.com>
References: <SER-QDTR.v1.r0.20261224151213-1@mojatatu.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/sched: sch_sfq: perturb_lock still races unlocked parent
  reset

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  sfq_perturbation() (net/sched/sch_sfq.c:619-620) reads the root lock…
- [Low] This problem wasn't introduced by this patch, but the comment
  above qdisc_reset() (net/sched/sch_generic.c:1110) says "Under…

--

net/sched: sch_sfq: serialise perturbation rehash with reset

This commit adds a private perturb_lock to struct sfq_sched_data so that
sfq_rehash(), run from the perturbation timer, cannot run at the same time
as sfq_reset() on a deleted or replaced qdisc tree. The lock is taken around
the rehash in sfq_perturbation(), nested inside the root lock, and around the
dequeue/free loop in sfq_reset().

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030042312.74363-1-kylebot%40openai.com
Link: https://lore.kernel.org/netdev/cover.1795540952.git.kylebot@openai.com/
Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@kernel.org/

> diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
> index 8bbcfc9e85d94..62241d8b242c5 100644
> --- a/net/sched/sch_sfq.c
> +++ b/net/sched/sch_sfq.c

[ ... ]

> @@ -519,10 +520,14 @@ sfq_dequeue(struct Qdisc *sch)
>  static void
>  sfq_reset(struct Qdisc *sch)
>  {
> +	struct sfq_sched_data *q = qdisc_priv(sch);
>  	struct sk_buff *skb;
>  
> +	/* A detached sfq can be reset without its root lock held. */
> +	spin_lock_bh(&q->perturb_lock);

[Severity: Low]
This isn't a bug introduced by this patch, but should the comment above
qdisc_reset() in net/sched/sch_generic.c be updated to match this one?

It currently says:

/* Under qdisc_lock(qdisc) and BH! */

void qdisc_reset(struct Qdisc *qdisc)

The destroy path calls it without taking the qdisc lock or disabling BH:

net/sched/sch_generic.c:__qdisc_destroy() {
	...
	gen_kill_estimator(&qdisc->rate_est);

	qdisc_reset(qdisc);
	...
}

The new comment in sfq_reset() now contradicts the generic one.

Could the generic comment mention the unlocked destroy path, so that other
->reset() implementations do not rely on the root lock to exclude their
timers?

>  	while ((skb = sfq_dequeue(sch)) != NULL)
>  		rtnl_kfree_skbs(skb, skb);
> +	spin_unlock_bh(&q->perturb_lock);
>  }
>  
>  /*
> @@ -613,9 +618,11 @@ static void sfq_perturbation(struct timer_list *t)
>  	rcu_read_lock();
>  	root_lock = qdisc_lock(qdisc_root_sleeping(sch));
>  	spin_lock(root_lock);
> +	spin_lock(&q->perturb_lock);

[Severity: Medium]
Does perturb_lock fully close the race with an unlocked reset, or can
the timer still modify the parents of this sfq while they are being
reset?

sfq_rehash() does not only touch sfq state. It ends with an
unconditional call, even when nothing was dropped:

	qdisc_tree_reduce_backlog(sch, dropped, drop_len);

That walks up into the parent qdiscs, which perturb_lock does not
cover. After a root replace, qdisc_root_sleeping(sch) returns the new
root, so the root lock taken here does not protect the old tree either.

__qdisc_destroy() only unhashes the old root before calling
qdisc_reset(). The intermediate qdiscs stay in dev->qdisc_hash with
their leaf pointers intact until ->destroy() runs, so the walk still
finds them. For the same reason, the check added by the follow-up patch
"net/sched: stop qdisc_tree_reduce_backlog() at a detached parent" does
not appear to stop it.

Take tbf -> htb -> netem -> sfq, where htb has an inner class P in
HTB_CANT_SEND and a leaf class L1 below it in HTB_MAY_BORROW. With
packets queued in the sfq and the root being replaced, could this
happen?

CPU1 sfq_perturbation()
    spin_lock(root_lock)              <- lock of the new root
    spin_lock(&q->perturb_lock)
    sfq_rehash(sch)

CPU0 __qdisc_destroy(tbf)
    qdisc_reset(tbf)                  <- no root lock held
        htb_reset()
            P: clears cl->inner, sets cmode = HTB_CAN_SEND
            L1: qdisc_reset(netem)    <- L1->prio_activity still set
                netem_reset()
                    qdisc_reset_queue()    <- netem q.qlen = 0
                    sfq_reset()
                        spins on perturb_lock

CPU1 sfq_rehash()
    qdisc_tree_reduce_backlog(sch, 0, 0)
        netem q.qlen is 0, so notify is true for its parent
        htb_qlen_notify(L1)
            htb_deactivate_prios()
                htb_remove_class_from_row(P)
                    htb_safe_rb_erase()    <- WARN_ON(1)

P was already off the row because it was in HTB_CANT_SEND, but
htb_reset() has just set its cmode to HTB_CAN_SEND, so
htb_deactivate_prios() tries to erase an empty node. That is a panic
with panic_on_warn=1, which the reproducer in the commit message uses.

Even without the warning, the walk updates q.qlen and qstats of the
parents with no lock shared with the CPU resetting them.

Would it be better to reset the old tree under its own root lock before
dev_graft_qdisc() switches dev_queue->qdisc_sleeping, or to keep timers
on a detached tree from walking up into their parents? sch_pie,
sch_fq_pie, sch_red and sch_dualpi2 also have timers that can run
against an unlocked reset, so is a fix outside sch_sfq worth
considering here?

[Severity: High]
This is a pre-existing issue, but can sfq_perturbation() end up running
sfq_rehash() under the wrong root lock when an offloaded HTB leaf is moved
between tx queues?

The root lock pointer is read and then locked, with no recheck that it is
still the lock protecting this sfq.

htb_offload_move_qdisc() in net/sched/sch_htb.c detaches a live leaf and
then reattaches it with its packets still queued:

	if (dev->flags & IFF_UP)
		dev_deactivate(dev, false);
	qdisc = dev_graft_qdisc(queue_old, NULL);
	...
	cl_old->leaf.q->dev_queue = queue_new;
	...
	qdisc = dev_graft_qdisc(queue_new, cl_old->leaf.q);
	if (dev->flags & IFF_UP)
		dev_activate(dev);

Between the two grafts, qdisc_root_sleeping() on the sfq returns noop_qdisc.
With an sfq leaf that has perturb set and no filters, could this happen?

CPU0 htb_offload_move_qdisc()
    dev_graft_qdisc(queue_old, NULL)

CPU1 sfq_perturbation()
    root_lock = qdisc_lock(qdisc_root_sleeping(sch));  <- noop_qdisc lock
    delayed before spin_lock(root_lock)

CPU0 htb_offload_move_qdisc()
    dev_graft_qdisc(queue_new, cl_old->leaf.q)
    dev_activate(dev)

CPU1 sfq_perturbation()
    spin_lock(root_lock)
    spin_lock(&q->perturb_lock)
    sfq_rehash(sch)

CPU2 __dev_xmit_skb()
    takes the sfq's own qdisc lock
    sfq_enqueue() or sfq_dequeue()

There is no grace period between the first graft and dev_activate(), so the
rcu_read_lock() in the timer does not appear to hold this off.

sfq_enqueue() and the datapath sfq_dequeue() do not take perturb_lock, so
CPU1 and CPU2 would share no lock while both modify the slot lists, dep[],
ht[] and q->tail. Can that corrupt the lists, or free an skb that is still
queued?

Would it make sense to recheck qdisc_root_sleeping(sch) after taking
root_lock, and retry if it changed?

>  	q->perturbation = nkey;
>  	if (!q->filter_list && q->tail)
>  		sfq_rehash(sch);
> +	spin_unlock(&q->perturb_lock);
>  	spin_unlock(root_lock);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-QDTR.v1.r0.20261224151213%40mojatatu.com
