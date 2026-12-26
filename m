Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263831;
	b=010Kaa+lQFslCR8RKfnpz+lnHRoTVn0dliQcoYd1XMh+L71SvXG7hq9lPO27mhwbEX9+
	 SFARIoAcRxPnfhwuJ8rWmw+cJ+K3nx50S+tDID9SM/+2X5flshmFkDIylFdxS8ShJwGH2
	 qR8gTmlN6P0G+AlT+WJrNfauWbjj6TjG1kruwMRfQMBZtAbBozJgQO1j+hUOXIaEAg0uO
	 2twkotA42bFltAKvO7fcy7J4ai8d2d54tr5EMzbGS5ur5G0+fDH59EaNYA5/UUe6JAE8E
	 rdHdUBKY38VKTRVWE6R6nILLixuR015QUhR8vBdM+j8f9fStfUhqtPXuT3RDf+mx31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263831;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hp4V465Kj0ew/Wa/qvmMB8aNXWxrh/172CfGIRPRgAQ=;
	b=NA8crtKsRLx2fuW3XwY5SQJBdUrjBiiFzVs/hP1EzSq9k/+qQuGCxp/UDkNTWGUD5n6r
	 rhI2qFZFjE2uYFxZ9TdlrxBx+HYM6FfgQWJ1tN5KOHt951PhoNa5PfidS0Bpmvk8/Ztms
	 sQFdmFnSM41alEQUKp5d/IfAEBPrbjz1yjdS0op6TFDLId/OGaUw4UZ5mxSOclKAU8RDe
	 vY9SofdbrSLjgdQ/FuwZSmiJXQPbt9JErhpt+24oVgcRMGVtOvsa8hyPb7Tut9BpwBiYW
	 2i1LDb1Vna55K5maOkYhHU3m91iPPJ6ZpyaUpK/qdzfmsTEXR7PtS+SVMzYyial/Zaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlPiDmu+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391F3606A31F;
	Sat, 26 Dec 2026 05:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlPiDmu+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B2F1F000DA;
	Sat, 26 Dec 2026 05:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798263830;
	bh=hp4V465Kj0ew/Wa/qvmMB8aNXWxrh/172CfGIRPRgAQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UlPiDmu+KYBuXiwTUhzwCGAUvIlqnksKTLKWVZDMBefsA+15mFHzEYdek6dvIlHqS
	 pQGGaKTtNwcS4LCl9kYzRPjG2c7Mml2uWSN4Ux3APBgih/KIiX/dfXEYTQHZNtZCmw
	 tTJwcpgcBKWVx++782ZsFIdyE+5LHI2NIJ5O4x16wcsFptjQ9MXHXfGKeQo2UuRjQC
	 iRBFfNyAqc2rMIofPvYhTcC+rnL2XgUuQ9e8eARwaWE2SrveATwL4sDl91IO1q1EoQ
	 HwSKjdnLi88XPCxcV2cm2eWvshFwgjHVpfQIO6goewqOc68v0jpi9qJYF6gA3mpQ8c
	 gEVDBZQH7pKrA==
Subject: Re: [PATCH v3] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
From: netdev-bot+sashiko@kernel.org
To: tristmd@gmail.com
Cc: robin@protonic.nl, o.rempel@pengutronix.de, kernel@pengutronix.de,
 socketcan@hartkopp.net, mkl@pengutronix.de,
 penguin-kernel@I-love.SAKURA.ne.jp, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 tristan@talencesecurity.com, kuba@kernel.org
Date: Sat, 26 Dec 2026 05:43:49 +0000
Message-ID: <179826382956.3130.7279680542882095911@kernel.org>
In-Reply-To: <20261224164315.1910684-1-tristmd@gmail.com>
References: <20261224164315.1910684-1-tristmd@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On PREEMPT_RT, the new hrtimer_cancel() calls under priv->lock
  in j1939_ecu_unmap_all() can deadlock against the hrtimer softirq.
- [Medium] The leak described in the commit message cannot happen on the
  tree this patch applies to.
- [Medium] Cancelling address-claim timers in j1939_ecu_unmap_all()
  breaks address claiming across an interface down/up cycle.
- [Medium] The new timer cancellation is not final when the last socket
  closes while the interface is still up.
- [Low] The Fixes: tag names the wrong commit, and the stable tag omits a
  prerequisite.
- [Low] The comment in j1939_ecu_timer_handler() that justifies
  write_trylock() is now incomplete.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the new
  priv->ecus walk in j1939_ecu_unmap_all() is exposed to it.

--

can: j1939: cancel ECU timers in j1939_ecu_unmap_all()

This patch makes j1939_ecu_unmap_all() cancel the address-claim timers of all
ECUs on priv->ecus before it unmaps the entries in priv->ents[]. The stated
goal is to stop a pending timer from re-mapping an ECU after the network
device is unregistered, which would leak the ndev and priv structures.

> If a pending timer fires after the network device is unregistered,
> j1939_ecu_timer_handler() re-maps the ECU into priv->ents[], creating a
> stale reference that leaks the ndev and priv structures when teardown
> resumes.

[Severity: Medium]
Can this leak still happen on the tree this patch applies to?

Commit 9b66149381eb ("can: j1939: fix "struct j1939_ecu" refcount leak") is
already in the base, and it added this check:

net/can/j1939/bus.c:j1939_ecu_map_locked() {
	...
	if (!kref_read(&priv->rx_kref))
		return;
	...
}

On NETDEV_UNREGISTER, the unmap is reached with rx_kref already at zero:

j1939_sk_netdev_event_unregister()
  j1939_netdev_stop()
    kref_put_mutex(&priv->rx_kref, __j1939_rx_release, ...)
      __j1939_rx_release()
        j1939_ecu_unmap_all()

A timer firing after that point skips the mapping, and
j1939_ecu_timer_handler() then drops the timer's own ECU reference. The
release looks delayed until the timer fires, rather than leaked.

If the handler gets priv->lock while rx_kref is still non-zero, the final
j1939_ecu_unmap_all() removes that mapping afterwards.

Is there a path that still leaks with 9b66149381eb applied? If not, could the
commit message mention that commit and describe this change as a cleanup that
releases the references sooner?

> Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
> Cc: stable@vger.kernel.org

[Severity: Low]
Is this the right Fixes: target?

93a27b5891b8 only added the j1939_cancel_active_session() and
j1939_sk_netdev_event_netdown() calls to the NETDEV_UNREGISTER case in
net/can/j1939/main.c:j1939_netdev_notify(). It did not touch
j1939_ecu_unmap_all(), the ECU timer or the ents[] mapping.

The missing cancellation seems to date from 9d71dd0c7009 ("can: add support of
SAE J1939 protocol").

Should the stable tag also note the dependency on 32ef7b4de77b ("can: j1939:
avoid address-claim timer deadlock")? That commit changed the timer callback
to use write_trylock(), and the new loop relies on this because it cancels the
timer with priv->lock held.

A tree with 93a27b5891b8 but without 32ef7b4de77b would match the tags here,
and applying this patch there would add another instance of that deadlock.

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..8140562eb9467 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
>  
>  void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  {
> +	struct j1939_ecu *ecu, *tmp;
>  	int i;
>  
>  	write_lock_bh(&priv->lock);
> +	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)

[Severity: Critical]
[Finding: gpt-6-3-astra-1-4-placeholder]That last Finding tag is wrong: I wrote a made-up ID there. The correct one is gpt-6-3-astra-5-16. Please discard everything above and use only the complete report below.

can: j1939: cancel ECU timers in j1939_ecu_unmap_all()

This patch makes j1939_ecu_unmap_all() cancel the address-claim timers of all
ECUs on priv->ecus before it unmaps the entries in priv->ents[]. The stated
goal is to stop a pending timer from re-mapping an ECU after the network
device is unregistered, which would leak the ndev and priv structures.

> If a pending timer fires after the network device is unregistered,
> j1939_ecu_timer_handler() re-maps the ECU into priv->ents[], creating a
> stale reference that leaks the ndev and priv structures when teardown
> resumes.

[Severity: Medium]
Can this leak still happen on the tree this patch applies to?

Commit 9b66149381eb ("can: j1939: fix "struct j1939_ecu" refcount leak") is
already in the base, and it added this check:

net/can/j1939/bus.c:j1939_ecu_map_locked() {
	...
	if (!kref_read(&priv->rx_kref))
		return;
	...
}

On NETDEV_UNREGISTER, the unmap is reached with rx_kref already at zero:

j1939_sk_netdev_event_unregister()
  j1939_netdev_stop()
    kref_put_mutex(&priv->rx_kref, __j1939_rx_release, ...)
      __j1939_rx_release()
        j1939_ecu_unmap_all()

A timer firing after that point skips the mapping, and
j1939_ecu_timer_handler() then drops the timer's own ECU reference. The
release looks delayed until the timer fires, rather than leaked.

If the handler gets priv->lock while rx_kref is still non-zero, the final
j1939_ecu_unmap_all() removes that mapping afterwards.

Is there a path that still leaks with 9b66149381eb applied? If not, could the
commit message mention that commit and describe this change as a cleanup that
releases the references sooner?

> Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
> Cc: stable@vger.kernel.org

[Severity: Low]
Is this the right Fixes: target?

93a27b5891b8 only added the j1939_cancel_active_session() and
j1939_sk_netdev_event_netdown() calls to the NETDEV_UNREGISTER case in
net/can/j1939/main.c:j1939_netdev_notify(). It did not touch
j1939_ecu_unmap_all(), the ECU timer or the ents[] mapping.

The missing cancellation seems to date from 9d71dd0c7009 ("can: add support of
SAE J1939 protocol").

Should the stable tag also note the dependency on 32ef7b4de77b ("can: j1939:
avoid address-claim timer deadlock")? That commit changed the timer callback
to use write_trylock(), and the new loop relies on this because it cancels the
timer with priv->lock held.

A tree with 93a27b5891b8 but without 32ef7b4de77b would match the tags here,
and applying this patch there would add another instance of that deadlock.

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..8140562eb9467 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
>  
>  void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  {
> +	struct j1939_ecu *ecu, *tmp;
>  	int i;
>  
>  	write_lock_bh(&priv->lock);
> +	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)

[Severity: Critical]
This is a pre-existing issue, not introduced by this patch, but can the new
walk of priv->ecus in j1939_ecu_unmap_all() touch a freed ECU?

The final put unlinks and frees the ECU without taking priv->lock:

net/can/j1939/bus.c:__j1939_ecu_release() {
	...
	list_del(&ecu->list);
	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
	kfree(ecu);
	...
}

In net/can/j1939/address-claim.c, j1939_ac_recv() and j1939_ac_fixup() both
call j1939_ecu_put() with no lock held. For example, in j1939_ac_recv():

	ecu = j1939_ecu_get_by_addr(priv, skcb->addr.sa);
	if (ecu) {
		skcb->addr.src_name = ecu->name;
		j1939_ecu_put(ecu);
	}

list_for_each_entry_safe() only covers removal of the current entry by the
walking thread, so this sequence looks possible:

CPU0 (receive)
  j1939_ac_recv() holds a temporary reference on mapped ECU B

CPU2 (receive)
  j1939_ac_process() handles a contending claim
    j1939_ecu_unmap_locked(prev) drops the ents[] reference on B
  priv->lock is released, and CPU0 now has the last reference

CPU1
  j1939_ecu_unmap_all() takes priv->lock
    loads B as ecu or tmp

CPU0
  j1939_ecu_put(B)
    list_del() and kfree() without priv->lock

CPU1
  uses B->ac_timer or B->list.next after the free

Receivers can still be running here when the last socket closes with the
interface up, because __j1939_rx_release() does not wait for a grace period
after can_rx_unregister().

Existing list users such as j1939_ecu_find_by_name_locked() have the same
exposure. Could the final put be done under priv->lock, for example with a
kref_put_lock() style helper?

> +		j1939_ecu_timer_cancel(ecu);

[Severity: High]
On PREEMPT_RT, can this j1939_ecu_timer_cancel() call in
j1939_ecu_unmap_all() deadlock against the hrtimer softirq?

If the ECU timer callback is running, hrtimer_cancel() blocks here while
priv->lock is held for write:

kernel/time/hrtimer.c:hrtimer_cancel_wait_running() {
	...
	atomic_inc(&base->cpu_base->timer_waiters);
	spin_lock_bh(&base->cpu_base->softirq_expiry_lock);
	...
}

The hrtimer softirq holds softirq_expiry_lock while it runs soft timer
callbacks. One of those callbacks can block on priv->lock:

j1939_tp_txtimer()
  j1939_send_one()
    j1939_ac_fixup()
      j1939_name_to_addr()
        read_lock_bh(&priv->lock)

The write_trylock() in j1939_ecu_timer_handler() only covers the ECU timer's
own callback. A possible sequence is:

CPU0
  j1939_ecu_unmap_all() holds priv->lock
    hrtimer_try_to_cancel() returns -1, the ECU handler is running on CPU1
    delayed before atomic_inc(&timer_waiters)

CPU1 (hrtimer softirq, holds softirq_expiry_lock)
  j1939_ecu_timer_handler() fails write_trylock(), returns HRTIMER_RESTART
  hrtimer_sync_wait_running() sees timer_waiters == 0, keeps the expiry lock
  j1939_tp_txtimer() blocks on priv->lock

CPU0
  blocks on softirq_expiry_lock

j1939_ac_process() already cancels the timer under priv->lock in the same way.
This patch adds the pattern to the teardown and NETDEV_DOWN paths, for every
ECU on the list.

Would it work to take ECU references under the lock and cancel the timers
after dropping it?

[Severity: Medium]
What happens to a pending address claim when the interface goes down and comes
back up?

The commit message only discusses NETDEV_UNREGISTER, but
net/can/j1939/main.c:j1939_netdev_notify() also calls this function for
NETDEV_DOWN, where sockets stay bound:

	case NETDEV_DOWN:
		j1939_cancel_active_session(priv, NULL);
		j1939_sk_netdev_event_netdown(priv);
		j1939_ecu_unmap_all(priv);
		break;

If a socket bound by name has a claim pending at that point, the new loop
cancels the timer. The ECU survives on the socket's reference with ecu->addr
still set to the claimed address, but it is not mapped and has no timer.

When the application repeats the same claim after link up, the shortcut in
net/can/j1939/address-claim.c:j1939_ac_process() is taken and the timer is
never restarted:

	if (ecu && ecu->addr == skcb->addr.sa) {
		...
		goto out_ecu_put;
	}

j1939_name_to_addr() then returns J1939_IDLE_ADDR for the unmapped ECU, and
name-based sends fail in j1939_ac_fixup() with -EADDRNOTAVAIL.

Before this patch the pending timer was left alone on NETDEV_DOWN, so it fired
and mapped the ECU. ECUs that were already mapped at NETDEV_DOWN hit the same
shortcut without this patch, and the change extends that to pending claims.

Could the cancellation be limited to the final teardown in
__j1939_rx_release(), or could the NETDEV_DOWN path also reset ecu->addr to
J1939_IDLE_ADDR?

[Severity: Medium]
Can a new ac_timer be started after this loop in j1939_ecu_unmap_all() has
finished, when the last socket closes with the interface still up?

net/can/j1939/main.c:__j1939_rx_release() {
	...
	j1939_can_rx_unregister(priv);
	j1939_ecu_unmap_all(priv);
	...
}

net/can/af_can.c:can_rx_unregister() uses hlist_del_rcu() and call_rcu(), and
returns without waiting for running receivers.

A j1939_can_recv() already in flight on another CPU can be waiting for
priv->lock in j1939_ac_process(). Once the lock is dropped it can call
j1939_ecu_timer_start(), which does not check rx_kref, and nothing cancels
that timer.

The late handler skips the mapping because rx_kref is zero, so the leak from
the commit message does not come back. The ECU, priv and netdev references are
held for up to about another 250 ms.

The timer holds no module reference and j1939_module_exit() does not drain ECU
timers. If the module could be unloaded inside that window, the timer could
fire into freed module text, though it is not confirmed that an unload can fit
there.

The NETDEV_UNREGISTER path does not look exposed, since the device is closed
and synchronize_net() is called before the notification. The ordering gap is
also older than this patch, which narrows it.

Would a grace period between the receiver unregister and the cancellation
help, or a check that refuses to start the timer once rx_kref is zero?

[Severity: Low]
This isn't a runtime bug, but should the comment in
net/can/j1939/bus.c:j1939_ecu_timer_handler() be updated for this new caller?

	/*
	 * j1939_ac_process() cancels this timer while holding priv->lock.
	 * Don't block here, otherwise the timer and receive paths can
	 * deadlock waiting for each other on different CPUs. Retry shortly
	 * if the lock is held by the address claim writer or by a reader on
	 * the receive path.
	 */

j1939_ecu_unmap_all() now also cancels the timer with priv->lock held, and it
is reached from the NETDEV_DOWN notifier and __j1939_rx_release() rather than
from the receive path.

Could the comment name this function too, or state the general rule that the
timer may be cancelled with priv->lock held?

> +
>  	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
>  		if (priv->ents[i].ecu)
>  			j1939_ecu_unmap_locked(priv->ents[i].ecu);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224164315.1910684-1-tristmd%40gmail.com
