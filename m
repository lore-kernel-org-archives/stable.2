Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253912;
	b=pgvkyc46JXYWPF1Y3up5RiYVrhAKjIOamcyYQ52neIGpNX2c+C1t8+AD/zcJTOMTtCM7
	 0vYkNJV9JQC/hV3XPFV7VAS43ToaATGDLBcgDP9zOSQTwCvy+uuFKF61xJFQAjrTbmvQ8
	 +PDbuBJk2zrU0JQZaJsBDQwcxoWSA0HdFFHNFIM3Gh8TlMsm9GbgGxz0y8jRUSOOZ2TS4
	 AQSOvL2nkSkg6Ipqc2xt+nemDhK/qkF8zseUuXApbEug+y3FlD6u5MWN/OI88SxmaJ3Lv
	 m2uBS/wjWSmsIH7GP2aPEEsW6nCvNul5yGCBURecqTUagHN8LsbBO6mi4dSP14HZyUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253912;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yzsPqLfjQU5NbzGczHZsAOIA5C1+5ymXAWKWrR39ADk=;
	b=OD2mjA+UsGGzt21rQUtWXW+CJJS/LhssvH/a/YWuYsMmqH2tzHp18T58d5E5fKiB/fnU
	 +RwB3JZoBR1J3dLqSPiv/uQF+olXlvR5u7f5/i6exbHYxIAkqPWYyeJzHMtYLeXo8EEtt
	 TYn8lNL0iQGrQ6ilGj+HBsNHSI5Xaj6zL6dw9tQ7ufpt2DYKQkKtueUTYXpWT5/LntOb4
	 CcvrMGNunHJwElAx+dIiOxXpgR6Tk8mBzOBoxCgI9OnMJffDAMIwFJVGAU0Qcx/oSJWgV
	 eA8moJXx6SKnpgAa5d7N43Gtp1eIq0eRixKzL3EYh9SXP9gnCmy5rE9ZA9UMIvAtDjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNLgoRh5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB39C606A31A;
	Sat, 26 Dec 2026 02:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNLgoRh5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85941F000D9;
	Sat, 26 Dec 2026 02:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798253912;
	bh=yzsPqLfjQU5NbzGczHZsAOIA5C1+5ymXAWKWrR39ADk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RNLgoRh5Kv5U7TWvX3bPesZKAZo8/caT1JENGqgHMkA3qgng660zhkTWcoY7UlOuR
	 8kAvVyqAJyQp1hl1zHrRnVJQFxbXF1l4ioxSwdAZ9RDjX/ScgVMNlYvR7ALy17JnCQ
	 r4uLpocQb1WYmYrKsOyN8M2Zw+stqlnOsLJKcD1Mj9hlg+kmIMliJA8VLAQhz3VyTl
	 jnEjEaPc5pXY13ajO3ivUHWe5fWugL0GvV2Ze0WXVtnZTRPgMwF5hvLW9nuFYw88AK
	 dTm3cimaBTvcijIXDowEgpNw+FuVBUacThuy+HXZ4uTSy8DiLnydhZNej22zRKcBSI
	 ENetFh6zb3Y0A==
Subject: Re: [PATCH v2] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
From: netdev-bot+sashiko@kernel.org
To: tristmd@gmail.com
Cc: robin@protonic.nl, o.rempel@pengutronix.de, socketcan@hartkopp.net,
 mkl@pengutronix.de, kernel@pengutronix.de, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, tristan@talencesecurity.com, kuba@kernel.org
Date: Sat, 26 Dec 2026 02:58:31 +0000
Message-ID: <179825391128.3130.14201959799874339655@kernel.org>
In-Reply-To: <20261224140405.549609-1-tristmd@gmail.com>
References: <20261224140405.549609-1-tristmd@gmail.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 1 (1) · High: 1 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] Use-after-free introduced in j1939_ecu_unmap_all()
  (net/can/j1939/bus.c:116-117).
- [High] can: j1939: PREEMPT_RT lock inversion in j1939_ecu_unmap_all()
- [Medium] Cancelling a pending address claim on NETDEV_DOWN leaves
  ecu->addr set to the unconfirmed address (net/can/j1939/bus.c:116-117).
- [Medium] The failure described in the commit message cannot occur in
  the tree this patch applies to.
- [Low] The stable metadata is misleading.
- [Low] The comment in j1939_ecu_timer_handler()
  (net/can/j1939/bus.c:151-157) that justifies write_trylock() names…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  j1939_ac_recv() (net/can/j1939/address-claim.c:257-268) and…

--

can: j1939: cancel ECU timers in j1939_ecu_unmap_all()

This commit makes j1939_ecu_unmap_all() cancel the address-claim timers of
all ECUs on the priv->ecus list before unmapping the entries in priv->ents[].
The intent is to stop a pending timer from re-mapping an ECU after the
network device has been unregistered.

> j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
> NETDEV_UNREGISTER, but does not cancel the address-claim timers on those
> ECUs.

[ ... ]

> If a pending timer fires after the network device is unregistered,
> j1939_ecu_timer_handler() calls j1939_ecu_map_locked() which re-maps
> the ECU into priv->ents[]. This creates a stale reference to a freed
> ndev, leading to a resource leak and potential further issues when
> the priv structure is later torn down.

[Severity: Medium]
Can this sequence still happen in the tree this patch applies to?

Commit 9b66149381ebe9 ("can: j1939: fix "struct j1939_ecu" refcount leak")
describes the same timer-after-unmap_all scenario, and
j1939_ecu_map_locked() already has this guard:

net/can/j1939/bus.c:j1939_ecu_map_locked() {
    ...
	if (!kref_read(&priv->rx_kref))
		return;
    ...
}

On NETDEV_UNREGISTER, j1939_ecu_unmap_all() is only reached from the final
rx_kref put:

j1939_sk_netdev_event_unregister()
  j1939_netdev_stop()
    kref_put_mutex(&priv->rx_kref, __j1939_rx_release, ...)
      __j1939_rx_release()
        j1939_ecu_unmap_all()

rx_kref is already zero there, so a timer firing later maps nothing and
drops its own reference.

Is "a stale reference to a freed ndev" accurate? j1939_ecu_create_locked()
calls netdev_hold() for each ECU, and that reference is only released in
__j1939_ecu_release().

Re-mapping is still possible on NETDEV_DOWN, where j1939_netdev_notify()
calls j1939_ecu_unmap_all() while rx_kref can be non-zero. That does not
leak, because the final __j1939_rx_release() unmaps again.

Cancelling the timers does stop a timer and its ECU, priv and ndev
references from outliving teardown by up to about 250 ms, but the changelog
does not mention this.

Could the changelog mention 9b66149381ebe9 and the NETDEV_DOWN behaviour
change, and describe a failure that remains with that commit applied?

> Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
> Cc: stable@vger.kernel.org

[Severity: Low]
Is this the right Fixes: target? 93a27b5891b8 only adds
j1939_cancel_active_session() and j1939_sk_netdev_event_netdown() to the
NETDEV_UNREGISTER case. It touches neither j1939_ecu_unmap_all() nor the
address-claim timer.

The missing cancellation seems to date from 9d71dd0c7009, which
9b66149381ebe9 cites for the same leak.

Should the stable request also name 32ef7b4de77b34 ("can: j1939: avoid
address-claim timer deadlock") as a prerequisite? That commit changed
j1939_ecu_timer_handler() from write_lock_bh() to write_trylock().

If this patch is applied to a tree without it, can this deadlock?

CPU1
j1939_ecu_unmap_all()
  write_lock_bh(&priv->lock)
  j1939_ecu_timer_cancel()
    hrtimer_cancel()              <- waits for the running handler

CPU2
j1939_ecu_timer_handler()
  write_lock_bh(&priv->lock)      <- waits for CPU1

The target tree already has the trylock, so it is not affected. The contents
of the stable branches were not checked.

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..d857e93140c8e 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
>  
>  void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  {
> +	struct j1939_ecu *ecu;
>  	int i;
>  
>  	write_lock_bh(&priv->lock);
> +	list_for_each_entry(ecu, &priv->ecus, list)
> +		j1939_ecu_timer_cancel(ecu);

[Severity: High]
Can this deadlock on CONFIG_PREEMPT_RT?

ecu->ac_timer is set up with HRTIMER_MODE_REL_SOFT, and
j1939_ecu_unmap_all() now calls hrtimer_cancel() on it with priv->lock
held for writing. On PREEMPT_RT, if the callback is running,
hrtimer_cancel() goes through hrtimer_cancel_wait_running(), which takes
cpu_base->softirq_expiry_lock. That gives the order:

  priv->lock -> softirq_expiry_lock

hrtimer_run_softirq() holds softirq_expiry_lock while it runs the soft
hrtimer callbacks, and the transport timer is one of them:

hrtimer_run_softirq()             <- takes softirq_expiry_lock
  j1939_tp_txtimer()
    j1939_simple_txnext() or j1939_xtp_txnext_*()
      j1939_send_one()
        j1939_ac_fixup()
          j1939_ecu_get_by_name()
            read_lock_bh(&priv->lock)

That is the reverse order:

  softirq_expiry_lock -> priv->lock

The write_trylock() in j1939_ecu_timer_handler() does not help, because
the lock is taken by a different timer on the same CPU base:

CPU0
j1939_ecu_unmap_all()
  write_lock_bh(&priv->lock)
  hrtimer_cancel(&ecu->ac_timer)
    hrtimer_try_to_cancel()       <- returns -1, callback running

CPU1
hrtimer_run_softirq()             <- holds softirq_expiry_lock
  j1939_ecu_timer_handler()
    write_trylock() fails, returns HRTIMER_RESTART
  hrtimer_sync_wait_running()     <- timer_waiters still 0, lock kept
  j1939_tp_txtimer()
    read_lock_bh(&priv->lock)     <- waits for CPU0

CPU0
    hrtimer_cancel_wait_running()
      spin_lock_bh(softirq_expiry_lock)   <- waits for CPU1

Neither side can make progress, so the closing task and the soft hrtimer
processing on CPU1 are both stuck. The window is narrow, but lockdep can
report the inversion without hitting it.

An unprivileged user can reach this path by closing the last J1939
socket, via j1939_sk_release() -> j1939_netdev_stop() ->
__j1939_rx_release(). __j1939_rx_release() does not cancel active
transport sessions first, so a session txtimer may still be armed.
NETDEV_DOWN also calls j1939_ecu_unmap_all().

j1939_ac_process() already cancels the timer under priv->lock, so the
inversion itself is not new, but this patch adds it to the teardown and
NETDEV_DOWN paths.

Could the timers be cancelled without holding priv->lock here, for
example by taking a reference on each ECU under the lock and calling
hrtimer_cancel() after dropping it? If so, what would stop a new address
claim from re-arming a timer in between on NETDEV_DOWN, where rx_kref can
still be non-zero? And should j1939_ac_process() be converted the same
way?

[Severity: Critical]
Can this loop in j1939_ecu_unmap_all() (net/can/j1939/bus.c) read
ecu->list.next from a freed ECU?

For a claim from a NAME that has not been seen before, j1939_ac_process()
creates the ECU, starts the timer and drops the creation reference:

net/can/j1939/address-claim.c:j1939_ac_process() {
    ...
	j1939_ecu_timer_start(ecu);
 out_ecu_put:
	j1939_ecu_put(ecu);
    ...
}

For the next 250 ms the armed timer holds the only reference. The ECU is on
priv->ecus but not yet in priv->ents[].

If j1939_ecu_unmap_all() runs in that window, from NETDEV_DOWN or from
__j1939_rx_release() when the last socket closes:

j1939_ecu_unmap_all()
  j1939_ecu_timer_cancel(ecu)
    hrtimer_cancel() returns 1
    j1939_ecu_put(ecu)
      __j1939_ecu_release()
        list_del(&ecu->list);
        kfree(ecu);

list_for_each_entry() then loads ecu->list.next from the freed object. If
that memory still holds LIST_POISON1, the next hrtimer_cancel() works on a
bogus pointer. If it was reallocated, the loop operates on unrelated data.

The same state is reachable locally by sending a claim and closing the last
J1939 socket within 250 ms, since j1939_sk_release() calls
j1939_local_ecu_put() before j1939_netdev_stop().

Would list_for_each_entry_safe() work here?

[Severity: Medium]
What happens to an ECU that survives this cancellation in
j1939_ecu_unmap_all() (net/can/j1939/bus.c) on NETDEV_DOWN?

j1939_ac_process() stores the proposed address in ecu->addr before starting
the timer. If the interface goes down within 250 ms of the claim, the timer
is cancelled but ecu->addr keeps the unconfirmed address. A socket bound
with that NAME keeps the ECU alive.

When the interface comes back up and the same claim is repeated,
j1939_ac_process() takes the early exit and does not restart the timer:

net/can/j1939/address-claim.c:j1939_ac_process() {
    ...
	if (ecu && ecu->addr == skcb->addr.sa) {
    ...
		goto out_ecu_put;
	}
    ...
}

The ECU then stays unmapped, and j1939_ac_fixup() keeps returning
-EADDRNOTAVAIL for sends using that NAME. This lasts until a different
address is claimed or every socket holding the NAME releases it.

Before this patch the timer still fired after NETDEV_DOWN and mapped the
ECU, because rx_kref is non-zero while the socket is bound. ECUs that were
already mapped at NETDEV_DOWN had the same stale address problem before this
change.

Should ecu->addr be reset to J1939_IDLE_ADDR when a pending claim is
cancelled here?

[Severity: Low]
This isn't a bug, but should the comment in j1939_ecu_timer_handler()
(net/can/j1939/bus.c) be updated as well? It explains the write_trylock() by
naming only j1939_ac_process():

	/*
	 * j1939_ac_process() cancels this timer while holding priv->lock.
	 * Don't block here, otherwise the timer and receive paths can
	 * deadlock waiting for each other on different CPUs. Retry shortly
	 * if the lock is held by the address claim writer or by a reader on
	 * the receive path.
	 */

With this patch, j1939_ecu_unmap_all() also cancels the timer under
priv->lock and relies on the same trylock. The comment could name both
callers or state the rule generally.

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but can
priv->ecus change underneath this walk even though priv->lock is held?

j1939_ac_recv() and j1939_ac_fixup() (net/can/j1939/address-claim.c) drop
their temporary ECU references without holding priv->lock, for example:

net/can/j1939/address-claim.c:j1939_ac_recv() {
    ...
		ecu = j1939_ecu_get_by_addr(priv, skcb->addr.sa);
		if (ecu) {
			skcb->addr.src_name = ecu->name;
			j1939_ecu_put(ecu);
		}
    ...
}

__j1939_ecu_release() neither takes nor asserts priv->lock before calling
list_del() and kfree(). If the unlocked put is the final one:

CPU1
j1939_ac_recv()
  j1939_ecu_get_by_addr()         <- map ref + temporary ref

CPU2
j1939_ac_process()                <- holds priv->lock
  j1939_ecu_unmap_locked(prev)    <- drops the map ref

CPU1
  j1939_ecu_put()                 <- final put, priv->lock not held
    __j1939_ecu_release()
      list_del(&ecu->list);
      kfree(ecu);

Another CPU holding priv->lock in j1939_ecu_find_by_name_locked(), or in the
new loop here, could then follow a poisoned or freed entry.
j1939_ecu_get_by_name_locked() could also call kref_get() on an ECU whose
refcount is already zero.

list_for_each_entry_safe() would not close this race, since the saved next
entry could be the one being freed. This was traced in the code and not
reproduced.

Could the final put be made to run under priv->lock?

> +
>  	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
>  		if (priv->ents[i].ecu)
>  			j1939_ecu_unmap_locked(priv->ents[i].ecu);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224140405.549609-1-tristmd%40gmail.com
