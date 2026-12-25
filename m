Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190603;
	b=PXe3bakYUxXrKtXitT0IiHMbn2AegAEEBVwi4YIXhL1qCWVrKXfZqe2x/9eGjQyxybne
	 HLP6PQe1EWsJebGElulQNDZTi9e5ehzpboUqkflXbjT4SXu7T0vm5LIoQmnZztCxGaocB
	 KEEgHw8xM/LMwTxs6DM8KhykywGdj0+WN2s3oeUXwk0bRWv1EiOX16m4RkiYqcmQsTUHD
	 hId8tAWHcs9iHaR3DP5+pH57N4no7gTC7ZMRUjHvvYEZdK4A8HoBikRIgbkIeJwsZYaPT
	 Uhog8N1YUh/K7YT9TZfTwXIs1W6CL9Tlb3P2o2aM7mnYOq+cvm+bV6eGDHgqu3DmGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190603;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7vrtNWkwF77D2o8JHFaU6GZENyviLIjyUssJhCVqnS8=;
	b=S3p0WsCuILH4vTkw8oP77UJUEjiHwINu9Ylm86dpn/rmEn+7gmmwCU5x6l43rR96fQDL
	 jlhkjpfxkszyPRFEq8kf49AH5TaQ6YKCwEUcCs5YgXsYC9pHVP9wfJWxiO/Ne3C0BzBW/
	 BeIb3qBbsE1W8xHD1bEVV+QYHmon2EtEdvHXY/h2sDhjV4iSFMtXfT7RVeKuvEqjRkaUS
	 GmHH8zglydje7oE/VDpk26m2kiN0YuHGauBUfcvxGH0s59igXsUfdJDXgEyfUKDqJFMQp
	 p47+ns+CEa6DD+qSY4ogFGiBig+M++5Di2EVjGIzhE8/u2c8koKTahKbN7+B2T8XCsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCp9FW6z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C19606A31A;
	Fri, 25 Dec 2026 09:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCp9FW6z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD221F000D9;
	Fri, 25 Dec 2026 09:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798190603;
	bh=7vrtNWkwF77D2o8JHFaU6GZENyviLIjyUssJhCVqnS8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OCp9FW6znj6Y/HTpyqaBYZIDuSXOQgiO+wwRFgw3hl5RdZuNhhHKuuNC04T5vuuMr
	 BqZq0o9Z/4n6JV7WEKg/CGeo9kAPcKN5n53ISw7xQjmnSR08I/Wi3nEhO0KqlyEQr7
	 Vl5Pu4N7zgLqr2m3mS1dGtWmvp5rO+BTqnBwa86/wrElRFhaf+ZYdVyTHNyNH+vkAX
	 XErD9Vj4SQFPZMBq8mBxXaOPY+xzYsKJd58Rz6bSIoyDrb8HhUOSy20PZtREhtRUqn
	 exh6/KuYnSNoUiT2QSnoU5Q5DPISyYxGkK1DsAWN3rH436nWXKmR4n3kkb1JhNXdpy
	 3qIxeIg+1GSZQ==
Subject: Re: [PATCH] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
From: netdev-bot+sashiko@kernel.org
To: tristmd@gmail.com
Cc: robin@protonic.nl, o.rempel@pengutronix.de, socketcan@hartkopp.net,
 mkl@pengutronix.de, kernel@pengutronix.de, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 tristan@talencesecurity.com, kuba@kernel.org
Date: Fri, 25 Dec 2026 09:23:22 +0000
Message-ID: <179819060220.3130.16895021614016837678@kernel.org>
In-Reply-To: <20261223194332.3608401-1-tristan@talencesecurity.com>
References: <20261223194332.3608401-1-tristan@talencesecurity.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 1 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The j1939_ecu_timer_cancel() call added to j1939_ecu_unmap_all()
  (net/can/j1939/bus.c:117) never cancels a pending address-claim timer,…
- [High] On PREEMPT_RT, the new hrtimer_cancel() under
  write_lock_bh(&priv->lock) in j1939_ecu_unmap_all()…
- [Medium] The commit message presents an already-fixed leak as still
  open.
- [Low] The Fixes: tag names the wrong commit.
- [Low] The patch author address does not match the sign-off.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but an address-
  claim timer that is still pending when the last J1939 socket closes…
- [Medium] This problem wasn't introduced by this patch, but
  j1939_ecu_unmap_all() removes ECUs from priv->ents[] without resetting…

--

can: j1939: cancel ECU timers in j1939_ecu_unmap_all()

This commit adds a j1939_ecu_timer_cancel() call for each ECU found in
priv->ents[] before j1939_ecu_unmap_all() unmaps it. The intent is to stop
the 250 ms address claim timer from re-mapping an ECU after the unmap, and to
release the reference taken by j1939_ecu_timer_start() synchronously.

> j1939_ecu_unmap_all() removes ECUs from the address table but does
> not cancel their address claim timer. If the 250 ms timer fires after
> unmapping, j1939_ecu_timer_handler() re-maps the ECU into priv->ents[],
> creating a stale reference that keeps priv and ndev pinned.  Repeated
> interface creation and removal leaks network namespaces.

[Severity: Medium]
Is this leak still reachable in the current tree?

Commit 9b66149381eb ("can: j1939: fix "struct j1939_ecu" refcount leak")
appears to have fixed the same sequence with this check:

net/can/j1939/bus.c:j1939_ecu_map_locked() {
	...
	if (!kref_read(&priv->rx_kref))
		return;
	...
}

On the final j1939_netdev_stop()->__j1939_rx_release() path, rx_kref is
already 0. A late timer then returns without mapping, and
j1939_ecu_timer_handler() still drops the timer reference.

On NETDEV_DOWN with a socket still bound, a late timer can map the ECU. That
mapping seems to be removed on NETDEV_UNREGISTER, when
j1939_sk_netdev_event_unregister() calls j1939_netdev_stop() for each bound
socket and the last call runs j1939_ecu_unmap_all() again.

Could the commit message mention 9b66149381eb and explain how the namespace
leak can still occur, ideally with a reproducer?

> Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")

[Severity: Low]
Is this the right Fixes: target? Commit 93a27b5891b8 only added two calls to
the NETDEV_UNREGISTER case of j1939_netdev_notify() in net/can/j1939/main.c:

	j1939_cancel_active_session(priv, NULL);
	j1939_sk_netdev_event_netdown(priv);

It did not touch j1939_ecu_unmap_all(), ac_timer, or the mapping done from
j1939_ecu_timer_handler().

The timer and unmap interaction seems to date from 9d71dd0c7009 ("can: add
support of SAE J1939 protocol"), which is also the Fixes: target used by
9b66149381eb.

> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

[Severity: Low]
This isn't a runtime bug, but the commit author address is
tristmd@gmail.com while the only Signed-off-by uses
tristan@talencesecurity.com. checkpatch reports this as
FROM_SIGN_OFF_MISMATCH.

Could the patch be resent with matching addresses, for example with a From:
line in the body that uses the signed-off address?

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..d6d14e44919ae 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -112,9 +112,12 @@ void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  	int i;
>  
>  	write_lock_bh(&priv->lock);
> -	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
> -		if (priv->ents[i].ecu)
> +	for (i = 0; i < ARRAY_SIZE(priv->ents); i++) {
> +		if (priv->ents[i].ecu) {
> +			j1939_ecu_timer_cancel(priv->ents[i].ecu);

[Severity: High]
Can this call ever cancel a pending address claim timer?

The loop in j1939_ecu_unmap_all() only visits ECUs present in priv->ents[],
but an ECU with a pending ac_timer does not seem to be there yet.

The timer is only armed at the end of j1939_ac_process() in
net/can/j1939/address-claim.c, where the ECU is either newly created or has
just been unmapped from its previous address:

	/* save new addr */
	if (ecu->addr != skcb->addr.sa)
		j1939_ecu_unmap_locked(ecu);
	ecu->addr = skcb->addr.sa;
	...
	j1939_ecu_timer_start(ecu);

The ECU only enters priv->ents[] once the timer has expired:

j1939_ecu_timer_handler()
  j1939_ecu_map_locked(ecu)
    ent->ecu = ecu;
  return HRTIMER_NORESTART;

Until then it is only on the priv->ecus list, so it fails the
if (priv->ents[i].ecu) test and is skipped.

If a claim from a new NAME arrives and the interface goes down within 250 ms
while a socket is bound, rx_kref is still non-zero. Doesn't the skipped timer
then fire and map the ECU after j1939_ecu_unmap_all() has finished, as the
commit message describes?

Would the loop need to walk priv->ecus instead? That walk would need
list_for_each_entry_safe() or a temporary ECU reference, because the timer
reference can be the last one on a remote ECU.

[Severity: High]
On PREEMPT_RT, can this hrtimer_cancel() under write_lock_bh(&priv->lock)
deadlock with the hrtimer softirq?

If the ac_timer callback has mapped the ECU and dropped priv->lock but is
still marked as running, hrtimer_cancel() waits in
hrtimer_cancel_wait_running():

	atomic_inc(&base->cpu_base->timer_waiters);
	spin_lock_bh(&base->cpu_base->softirq_expiry_lock);

The softirq holds softirq_expiry_lock while it runs callbacks. If it reads
timer_waiters as 0 in hrtimer_sync_wait_running() before the increment above,
it keeps that lock and starts the next expired timer.

That next timer could be a J1939 transport timer for the same priv:

CPU A
j1939_ecu_unmap_all()
  write_lock_bh(&priv->lock)
  j1939_ecu_timer_cancel()
    hrtimer_cancel()
      hrtimer_cancel_wait_running()
        blocks on softirq_expiry_lock

CPU B, holding softirq_expiry_lock
j1939_tp_rxtimer()
  __j1939_session_cancel()
    j1939_send_one()
      j1939_ac_fixup()
        j1939_name_to_addr()
          read_lock_bh(&priv->lock)
          blocks on CPU A

The write_trylock() in j1939_ecu_timer_handler() only covers that handler,
not the other soft timers run under the same expiry lock.

j1939_ac_process() already cancels the timer under priv->lock, but
j1939_ecu_unmap_all() did not before this patch.

Could the ECUs be collected with references held under priv->lock, and their
timers cancelled after the lock is dropped?

>  			j1939_ecu_unmap_locked(priv->ents[i].ecu);

[Severity: Medium]
This is a pre-existing issue, but can an ECU that survives this unmap get
stuck unmapped after the interface comes back up?

j1939_ecu_unmap_locked() clears ent->ecu but leaves ecu->addr unchanged. An
ECU referenced by a socket bound with a source NAME stays on priv->ecus across
NETDEV_DOWN with its old address still recorded.

When the same NAME then claims the same address, j1939_ac_process() in
net/can/j1939/address-claim.c exits early and never starts the timer:

	if (ecu && ecu->addr == skcb->addr.sa) {
		...
		goto out_ecu_put;
	}

The ECU is never mapped again, so j1939_name_to_addr() returns
J1939_IDLE_ADDR and j1939_ac_fixup() fails sends from that NAME with
-EADDRNOTAVAIL.

If the loop is changed to cancel the timers of pending ECUs, wouldn't those
ECUs end up in the same state unless ecu->addr is also reset?

> +		}
> +	}
>  	write_unlock_bh(&priv->lock);
>  }

[Severity: High]
This isn't a bug introduced by this patch, but can a timer skipped by
j1939_ecu_unmap_all() fire after can_j1939 has been unloaded?

If a claim from a new NAME arms ac_timer and the last socket is closed within
250 ms, __j1939_rx_release() calls j1939_ecu_unmap_all(), which skips the
unmapped ECU and leaves its timer queued.

The timer holds references on the ECU, and through it on priv and the
net_device, but not on the module. Module exit does not cancel or wait for it
either:

net/can/j1939/main.c:j1939_module_exit() {
	can_proto_unregister(&j1939_can_proto);

	unregister_netdevice_notifier(&j1939_netdev_notifier);
}

If the unload completes before the timer expires, would the hrtimer softirq
call j1939_ecu_timer_handler() in freed module text?

Cancelling the timers of all ECUs on priv->ecus during the final rx release
would cover the main case. Receivers still in flight that could arm a timer
would also need to be drained.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223194332.3608401-1-tristan%40talencesecurity.com
