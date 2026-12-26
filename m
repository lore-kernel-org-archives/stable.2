Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267078;
	b=MJc287PDJT5BZ1JDGrjd8WZvOXc7WOUwlJmmmDWr3u+zhEfE5tBQLm1EKRQu6pw62iBp
	 DrWvlyxXawQaTgW6TNYR6WJw4IhIAedKFnHyumjktyinwUG+S6AS5+o5LGuUHOwIfqdXq
	 N5YQHIFWY06dsHRqRSwcGaau/Iw/cbDnVTtrta16JjXAO1nWbXTDrnvRau8/F8jJK/8SI
	 dYEvWNqdnhvu1biYpf7tMYxFZpX1kNppnf2oQ9mlun7TtIDzPoGfHbIU+/lsimryb++P1
	 gqLhzK9F53udb1lLZd5xqMDOFPbmOJd9Z6zaJhrT5CRH/asbnZbVp5dantL8prQPn4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267078;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DmkVtT9Yp1lC2G5lP89kWLB8DWXEGFf3M3HW+zp5dqo=;
	b=rlChkqCEUXHo72mTqRTvWNv8fIyMQiKY4h7QBnFiEUpOVkopamQsVOjtwhptgzQoUTpy
	 tfFOaoSJ67BblSC+Dbbv84ZfBNsO8+BU1kGZRhfUTgeYbzsXWa+RS73BK8NkSbJr6xurx
	 yzSoZHymSHc1pXXZzvM88VidAczvmwcjC6fNJFLCqKymG0Q7Y6+J3nrnjkSdxPfZEP9Tu
	 UH9+Iw5vypfCiFSiesMXZmPMKqssey19e180wNfTt5aXtDGrrw4U4/PVcfrabu0Dn5SNK
	 ITclZvFb9CA75GzsORi4q6gO3kVUZ5JmH0UCJIZn0fOywHRJwIs3snHzr3hBSdnDp3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7cpIP0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4870C606A31A;
	Sat, 26 Dec 2026 06:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7cpIP0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031BE1F000D9;
	Sat, 26 Dec 2026 06:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798267077;
	bh=DmkVtT9Yp1lC2G5lP89kWLB8DWXEGFf3M3HW+zp5dqo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H7cpIP0tU9YavXD84OBUx/iW8pRNX/1UPYcjY2ai+yQTNBJ9Twiu+G0CwIkz4YNap
	 g9KH8ud7EdivD2t+CoYmbCc2S/DlZhAmesgtTElLscMAv4rYNO91VYSfP3cLQ4W5sk
	 BFJDb3rC6tm2rYsBgxLKjzwuuKyc5he1hn57XiJCgQ0njxFCiI4xOMe6c6UYao5ctS
	 5dEpYxQ86srXI7AoRwUyDmKWC+gfaEeQHnSTiuVypBQfRaEPt4fgnzlVHTea0R+ojL
	 bICKi0H2s/NJb8hf3c89jOcrxr94Ch6cOdmsTDXCdDV8lgY/XyPv0CZh9VRkydPtwM
	 kLQNPbdu9Okzg==
Subject: Re: [PATCH v4] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
From: netdev-bot+sashiko@kernel.org
To: tristmd@gmail.com
Cc: robin@protonic.nl, o.rempel@pengutronix.de, kernel@pengutronix.de,
 socketcan@hartkopp.net, mkl@pengutronix.de, bigeasy@linutronix.de,
 clrkwllms@kernel.org, rostedt@goodmis.org, linux-can@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, tristan@talencesecurity.com, kuba@kernel.org
Date: Sat, 26 Dec 2026 06:37:56 +0000
Message-ID: <179826707651.3130.12332808060483878828@kernel.org>
In-Reply-To: <20261224173604.2361657-1-tristmd@gmail.com>
References: <20261224173604.2361657-1-tristmd@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 1 (1) · High: 2 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] j1939_ecu_unmap_all() in net/can/j1939/bus.c pins the ECUs
  on priv->ecus under priv->lock (lines 120-125), drops the lock, walks…
- [High] j1939_ecu_unmap_all() in net/can/j1939/bus.c sets ecu->addr =
  J1939_IDLE_ADDR for every ECU on priv->ecus (line 122) before the…
- [High] j1939_ecu_unmap_all() in net/can/j1939/bus.c cancels each
  address-claim timer once (lines 139-140) but nothing stops the timer…
- [Medium] The commit message and the new comment in
  j1939_ecu_unmap_all() (net/can/j1939/bus.c lines 135-137) misdescribe…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  j1939_ac_recv() (net/can/j1939/address-claim.c lines 260 and 268) and…
- [High] This problem wasn't introduced by this patch, but the priv->lock
  versus softirq_expiry_lock ABBA deadlock that the new comment in…

--

can: j1939: cancel ECU timers in j1939_ecu_unmap_all()

This commit makes j1939_ecu_unmap_all() cancel the address-claim timers of
all ECUs on priv->ecus, so that a pending timer no longer pins the ECU, priv
and ndev after teardown. It pins each ECU and resets its address under
priv->lock, cancels the timers without the lock, then drops the pins and
unmaps the remaining priv->ents[] entries.

> j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
> NETDEV_UNREGISTER, but does not cancel the address-claim timers.

[ ... ]

> The pending timer holds a kref on the ECU, keeping the ECU, priv, and
> ndev structures pinned until the timer eventually fires.  While the
> rx_kref guard in j1939_ecu_map_locked() prevents re-mapping after
> teardown, the stale timer still delays resource release.

[Severity: Medium]
Is this description complete? j1939_netdev_notify() in net/can/j1939/main.c
also calls j1939_ecu_unmap_all() directly for NETDEV_DOWN:

	case NETDEV_DOWN:
		j1939_cancel_active_session(priv, NULL);
		j1939_sk_netdev_event_netdown(priv);
		j1939_ecu_unmap_all(priv);
		break;

j1939_sk_netdev_event_netdown() leaves the sockets bound, so they still hold
their rx_kref references on this path. The rx_kref guard in
j1939_ecu_map_locked() therefore doesn't prevent re-mapping there.

The new comment in j1939_ecu_unmap_all() in net/can/j1939/bus.c relies on the
same assumption to justify the lockless list walk:

	 * The list is stable during this traversal: rx_kref is zero,
	 * so no new ECUs can be mapped, and the extra kref above
	 * prevents any ECU from being freed and unlinked.

Even when rx_kref is zero, the guard only covers writes to priv->ents[]. It
does not cover j1939_ecu_create_locked(), which adds to the priv->ecus list
being walked.

Could the commit message and the comment be updated to cover the NETDEV_DOWN
caller, including that every link down now cancels in-progress claims and
resets all ECU addresses?

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..b21c504abb50b 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -109,9 +109,40 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
>  
>  void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  {
> +	struct j1939_ecu *ecu, *tmp;
>  	int i;
>  
> +	/*
> +	 * Pin each ECU and reset its address under the lock.  The extra
> +	 * kref prevents j1939_ecu_timer_cancel() -> j1939_ecu_put() from
> +	 * freeing or unlinking the ECU while we iterate locklessly below.
> +	 */
>  	write_lock_bh(&priv->lock);
> +	list_for_each_entry(ecu, &priv->ecus, list) {
> +		ecu->addr = J1939_IDLE_ADDR;

[Severity: High]
Does resetting ecu->addr here turn the unmap loop at the end of
j1939_ecu_unmap_all() into a no-op for every mapped ECU?

j1939_ecu_unmap_locked() uses ecu->addr to find the priv->ents[] slot, and
returns early if the address isn't unicast:

net/can/j1939/bus.c:j1939_ecu_unmap_locked() {
	...
	if (!j1939_address_is_unicast(ecu->addr))
		return;
	...
	ent = &priv->ents[ecu->addr];
	ent->ecu = NULL;
	ent->nusers -= ecu->nusers;
	j1939_ecu_put(ecu);
}

J1939_IDLE_ADDR is 0xfe, which is above J1939_MAX_UNICAST_ADDR (0xfd), so the
early return is always taken. The reference taken by j1939_ecu_map_locked()
is then never dropped, and __j1939_ecu_release() never runs its netdev_put()
and j1939_priv_put().

If an ECU has completed an address claim before the last socket closes, would
this leak the ECU, j1939_priv and net_device references, and leave a later
unregistration of the CAN device waiting forever in netdev_wait_allrefs_any()?

On NETDEV_DOWN with sockets still bound, the stale ents[] entry also survives
the link coming back up. A different ECU claiming that address would then
either be rejected against the stale entry or hit "Trying to map already
mapped ECU" in j1939_ecu_map_locked().

j1939_ac_process() in net/can/j1939/address-claim.c unmaps first and changes
the address afterwards:

	if (ecu->addr != skcb->addr.sa)
		j1939_ecu_unmap_locked(ecu);
	ecu->addr = skcb->addr.sa;

Could the same order be used here?

> +		j1939_ecu_get(ecu);

[Severity: Critical]
This is a pre-existing issue, but can this j1939_ecu_get() find an ECU whose
refcount is already zero?

j1939_ac_recv() and j1939_ac_fixup() in net/can/j1939/address-claim.c call
j1939_ecu_put() without holding priv->lock. If that is the final put,
__j1939_ecu_release() modifies priv->ecus and frees the ECU with no lock held:

	list_del(&ecu->list);
	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
	kfree(ecu);

For a remote ECU whose only reference is its mapping:

CPU0
j1939_ac_recv()
  j1939_ecu_get_by_addr()            takes a reference, drops priv->lock

CPU1
j1939_ac_process()                   claim for the same address, lower name
  j1939_ecu_unmap_locked(prev)       drops the mapping reference
  j1939_ecu_put(prev)

CPU0
  j1939_ecu_put()                    final put, unlocked list_del() and kfree()

This already races with users that hold priv->lock, such as
j1939_ecu_find_by_name_locked() and the list_add_tail() in
j1939_ecu_create_locked(). The new pin loop adds another one, which then goes
on to walk the list without the lock.

Should the final put be serialized with priv->lock, or should list users take
references with kref_get_unless_zero() together with locked unlinking?

> +	}
> +	write_unlock_bh(&priv->lock);
> +
> +	/*
> +	 * Cancel address-claim timers without holding priv->lock.
> +	 * hrtimer_cancel() may wait for a running callback, and on
> +	 * PREEMPT_RT that blocks on softirq_expiry_lock.  If another
> +	 * soft hrtimer callback (e.g. j1939_tp_txtimer) tries to
> +	 * acquire priv->lock from under the same softirq_expiry_lock,
> +	 * holding priv->lock here would cause an ABBA deadlock.

[Severity: High]
This isn't a bug introduced by this patch, but doesn't the deadlock described
in this comment also exist in j1939_ac_process() in
net/can/j1939/address-claim.c?

That function cancels the timer while holding priv->lock for write:

	write_lock_bh(&priv->lock);
	...
	/* cancel pending (previous) address claim */
	j1939_ecu_timer_cancel(ecu);

On PREEMPT_RT, with ac_timer and a session txtimer on the same CPU base:

CPU0
hrtimer_run_softirq()                holds softirq_expiry_lock
  j1939_ecu_timer_handler()          running

CPU1
j1939_ac_process()                   holds priv->lock
  j1939_ecu_timer_cancel()
    hrtimer_cancel()
      hrtimer_cancel_wait_running()  blocks on softirq_expiry_lock

CPU0
  j1939_ecu_timer_handler()          write_trylock() fails, returns
  j1939_tp_txtimer()
    j1939_send_one()
      j1939_ac_fixup()
        j1939_name_to_addr()         blocks on priv->lock

hrtimer_sync_wait_running() only drops the expiry lock between callbacks if
timer_waiters is already non-zero, so CPU0 can keep holding it if CPU1
registers as a waiter just after that check.

The write_trylock() in j1939_ecu_timer_handler() only protects against that
timer's own callback, not against other soft hrtimers on the same base. Could
j1939_ac_process() be changed to avoid the synchronous cancel under
priv->lock as well?

> +	 *
> +	 * The list is stable during this traversal: rx_kref is zero,
> +	 * so no new ECUs can be mapped, and the extra kref above
> +	 * prevents any ECU from being freed and unlinked.
> +	 */
> +	list_for_each_entry(ecu, &priv->ecus, list)
> +		j1939_ecu_timer_cancel(ecu);

[Severity: High]
What prevents an address-claim timer from being re-armed after this loop has
passed it?

__j1939_rx_release() in net/can/j1939/main.c starts the ECU teardown right
after removing the receiver:

	j1939_can_rx_unregister(priv);
	j1939_ecu_unmap_all(priv);

can_rx_unregister() only does hlist_del_rcu() and call_rcu(), so a
j1939_can_recv() already running on another CPU isn't waited for. On
NETDEV_DOWN the receiver stays registered.

That callback can still reach:

j1939_ac_process()
  j1939_ecu_timer_start()
    j1939_ecu_get()
    hrtimer_start()                  another 250 ms

Neither j1939_ecu_create_locked() nor j1939_ecu_timer_start() checks for
teardown, so the new timer can again pin the ECU, priv and ndev until it
fires. On NETDEV_DOWN it can also map the ECU again after the unmap.

The address reset above seems to make this easier to hit. A repeated claim
for the same name and address no longer takes this early exit in
j1939_ac_process(), and restarts the timer instead:

	if (ecu && ecu->addr == skcb->addr.sa) {
		...
		goto out_ecu_put;
	}

The delay is bounded, but it is the same stale timer the commit message sets
out to remove. Would a teardown state checked under priv->lock before
creating ECUs or starting timers close this for both callers? An RCU grace
period after receiver removal would only cover __j1939_rx_release().

> +
> +	write_lock_bh(&priv->lock);
> +	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)
> +		j1939_ecu_put(ecu);

[Severity: Critical]
Can this loop drop a reference on an ECU that the first loop never pinned?

priv->lock is released between the pin loop and this one, and
j1939_ecu_create_locked() adds to priv->ecus without checking rx_kref or any
teardown state. New ECUs can appear in that window from:

  - j1939_ac_process(), via a j1939_can_recv() still in flight in the
    __j1939_rx_release() path, or via the still registered receiver on
    NETDEV_DOWN

  - j1939_sk_bind() -> j1939_local_ecu_get(), when an already bound socket is
    bound again with a new name

If j1939_ac_process() adds an ECU after the cancel loop has finished:

CPU0
j1939_ecu_unmap_all()
  pin loop, then write_unlock_bh()
  cancel loop finishes

CPU1
j1939_ac_process()
  j1939_ecu_create_locked()          kref 1
  j1939_ecu_timer_start()            kref 2
  j1939_ecu_put()                    kref 1, owned by the timer

CPU0
  j1939_ecu_put()                    kref 0, kfree()

__j1939_ecu_release() doesn't cancel ac_timer, so would the hrtimer softirq
then use the freed ECU when the timer expires?

If the ECU is added while the cancel loop is still walking the list,
j1939_ecu_timer_cancel() can drop the last reference instead. In that case
list_del() and kfree() run without priv->lock, and the non-safe
list_for_each_entry() reads ecu->list.next from freed memory.

In the re-bind case the single reference belongs to the socket, so this put
would free an ECU that the socket still expects to release later through
j1939_local_ecu_put().

Before this patch priv->lock was held across the whole function, so this
window is new. Could the function track which ECUs it pinned and only drop
references on those?

> +
>  	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
>  		if (priv->ents[i].ecu)
>  			j1939_ecu_unmap_locked(priv->ents[i].ecu);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224173604.2361657-1-tristmd%40gmail.com
