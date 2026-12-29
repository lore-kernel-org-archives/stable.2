Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575700;
	b=VgS/EZeZX821FpoKwCPb/1N6THxE6/guSpiBhgZUZzTEZ5qQ0aySCSa6Q/tPcF+UaL7I
	 1w+bFGjJkQYmkcAYZOivwOaQtJ+Tf5DtVG9PSbUtts2sDgWimunEZ8H18FQvMwJUtFLge
	 c99S7JdHtdYy/kXS+rYFKVHhI8Bv9vyXjv0kv2UWOf5Lu63k8TKpM4FZi5x4rvzyow56G
	 88oG0iLSwdtcXRYfXwVZlxnif52u4kH/x2sFXVSEaithZRfQGvi8QrCxXPsfJm+LCAsvI
	 50IaJU5sdcJq/hRKon681zcAlBzobYUbI1trqfs2LmIQRF8BJ6sIYz0JMQRj1T/AwFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575700;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CeBtC+l+o04XLuShi9+ED7WMC472AQzGKrtONZfQtoQ=;
	b=xJE2eKq+62JXl3wXzOUB0x+vq1NVYJR7/BdNeVZt2gJLBcHsHWq05wttDno7UJALP3sK
	 qz9Le9H++ofgDDphdgdYs0h8x1dNPd+YJhsQ82K+cqV46mcTQxwb4sVBhw5xVqw3w+0QL
	 7cCm9v99mnKh127MYYC5AMhBv/mBxS22v8hsezvVyifq8HT634gOGv6N7uAZOcmu+muhG
	 HfP1Zi9GpIHVIh173assKt2CmDeJ99NdGKLoGVMKMViwJDZ0VXK6yvCjTMDv1TKyOnBjg
	 C/iFZS0TOMAYsnOcUcYmSVvxQfXb7cfRcZYC0ayHFTFPJhm2E9GDT7L65CM/SrUtjvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUf9G6nz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D42606A6A8;
	Tue, 29 Dec 2026 20:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUf9G6nz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8AD81F000DA;
	Tue, 29 Dec 2026 20:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575700;
	bh=CeBtC+l+o04XLuShi9+ED7WMC472AQzGKrtONZfQtoQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NUf9G6nzC2NmUX65/jYGIvMlqeSz1d8RwbMBjQ8wqKhqzXDT07iyXUErLczeQKuoN
	 Lh55iHpji0MT9/80blWg5eyLlGxfSBEjuCDkGD5VwY3thEHeDxKlHHG9RSX33Y/LJH
	 pFToFpkiMwMLahadxQnxDQtVcZ1tcD9/5auXD4vFCWRYMvw0bwv9mvGBFk257em+aF
	 pG8frWzh4pVuiiPhRxURuCwzUfPst8VnATsij5mXUt3QqJemk6GyA00rSgMhZie2b6
	 D5tGjwytQvQyIalRocoTqLEJ3y+07wKuYGkJcs7Z3xtErmNutiVIG229WPJr/DgjCL
	 QS6kIrhT7O34A==
Subject: Re: [PATCH] can: j1939: transport: fix session leak when a timer is
 rescheduled
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: robin@protonic.nl, o.rempel@pengutronix.de, socketcan@hartkopp.net,
 mkl@pengutronix.de, kernel@pengutronix.de, linux-can@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Tue, 29 Dec 2026 20:21:39 +0000
Message-ID: <179857569947.3130.17982853844299808968@kernel.org>
In-Reply-To: <20261228071354.239-1-sbfmt06@gmail.com>
References: <20261228071354.239-1-sbfmt06@gmail.com>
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

Critical: 0 · High: 2 (3) · Medium: 0 (3) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The leak described in the changelog is still reachable through
  session activation.
- [High] The patch introduces an ABBA deadlock on PREEMPT_RT.
- [Low] The new comment in struct j1939_session says txtimer_lock and
  rxtimer_lock "serialize cancel and restart of the timers above", but…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the
  out_session_cancel paths in j1939_xtp_rx_cts_one() and…
- [High] This problem wasn't introduced by this patch, but
  j1939_session_cancel() calls j1939_tp_set_rxtimeout(), and so…
- [High] This problem wasn't introduced by this patch, but
  j1939_session_tx_dat() can read 7 bytes before the start of a…
- [Medium] This problem wasn't introduced by this patch, but a repeated
  DT frame at a non-final block boundary can make the receiver send the…
- [Medium] This problem wasn't introduced by this patch, but
  j1939_xtp_rx_dat_one() reads and updates session->pkt.rx and…
- [Medium] This problem wasn't introduced by this patch, but timer
  rescheduling is not coordinated with session deactivation.
- [Low] This problem wasn't introduced by this patch, but the existing
  comment in struct j1939_session says "last_cmd, last & block are…

--

can: j1939: transport: fix session leak when a timer is rescheduled

This commit fixes a j1939 session reference leak that occurs when an already
queued txtimer or rxtimer is started again, which makes
unregister_netdevice() wait forever. It cancels the txtimer in the DT receive
path before restarting it, and adds one spinlock per timer so that cancel and
restart happen as one step.

> diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
> index 5ed4f4b592e36..c1d6bd6bd85f6 100644
> --- a/net/can/j1939/j1939-priv.h
> +++ b/net/can/j1939/j1939-priv.h
> @@ -291,6 +291,8 @@ struct j1939_session {
>  		unsigned int dpo;
>  	} pkt;
>  	struct hrtimer txtimer, rxtimer;
> +	/* serialize cancel and restart of the timers above */
> +	spinlock_t txtimer_lock, rxtimer_lock;

[Severity: Low]
Is this comment in struct j1939_session accurate? Only
j1939_tp_reschedule_txtimer() and j1939_tp_set_rxtimeout() take these locks.

These places in net/can/j1939/transport.c touch the same timers without them:

  j1939_session_timers_cancel()   cancels both timers
  j1939_cancel_active_session()   hrtimer_try_to_cancel() on both timers
  j1939_tp_rxtimer()              restarts the rxtimer
  j1939_tp_schedule_txtimer()     when called directly

A teardown path can therefore still run between the cancel and the start in
j1939_tp_reschedule_txtimer().

Could the comment say that the locks only make cancel-and-start atomic
between users of the two helpers?

[Severity: Low]
This is a pre-existing issue, but the older comment in the same struct in
net/can/j1939/j1939-priv.h says:

	 * last_cmd, last & block are protected by ->lock

It also says that pkt.tx is modified only with the txtimer. The struct has no
member named lock, and j1939_xtp_rx_cts_one() writes pkt.last, pkt.tx and
last_cmd from the receive path without a session lock.
j1939_xtp_rx_dat_one() does the same for last_cmd.

Now that the struct gains its first two spinlocks, could a reader mistake one
of them for the documented ->lock? Would it make sense to update that comment
as well?

>  };
>  
>  struct j1939_sock {
> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..f28204d17fb39 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -721,13 +721,25 @@ void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
>  		      HRTIMER_MODE_REL_SOFT);
>  }
>  
> -static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
> -					  int msec)
> +/* Received frames can be processed on several CPUs at once. Cancel and start
> + * have to be one step, or the reference of a queued timer is lost.
> + */
> +static void j1939_tp_reschedule_txtimer(struct j1939_session *session, int msec)
>  {
> +	spin_lock_bh(&session->txtimer_lock);
> +	j1939_session_txtimer_cancel(session);
> +	j1939_tp_schedule_txtimer(session, msec);
> +	spin_unlock_bh(&session->txtimer_lock);
> +}

[Severity: High]
Can the session reference still leak through session activation in
net/can/j1939/socket.c?

j1939_sk_send_loop() makes the session visible to the receive path first and
starts the txtimer afterwards, without taking txtimer_lock:

	if (!j1939_session_activate(session)) {
		j1939_tp_schedule_txtimer(session, 0);

j1939_sk_queue_activate_next_locked() uses the same sequence for the next
queued session.

If a CTS with matching addresses and PGN is processed between the two calls,
is this sequence possible?

CPU0
j1939_session_activate()
   session is added to active_session_list

CPU1
j1939_xtp_rx_cts_one()
   j1939_tp_reschedule_txtimer(session, 0)
      takes a reference and queues the txtimer

CPU0
j1939_tp_schedule_txtimer()
   takes another reference
   hrtimer_start() only moves the expiry

The callback then runs once and drops one reference. The other one keeps the
session, its skbs, the socket and the netdev reference, so
unregister_netdevice() would wait forever as described in the changelog.

session->last_cmd is still 0 at that point, so the duplicate check in
j1939_xtp_rx_cts_one() does not reject the CTS. Nothing there requires that
the RTS has been sent.

The race existed before, but the changelog describes this kind of leak:

  Starting a timer which is already queued only moves its expiry, so the
  extra reference taken for it is never dropped.

Could the reference be taken only when the timer goes from not queued to
queued, under the lock, for every caller that starts it?

Calling j1939_tp_reschedule_txtimer() from
j1939_sk_queue_activate_next_locked() looks unsafe, because
sk_session_queue_lock is held there and hrtimer_cancel() could wait for a
callback that takes that lock.

[Severity: Medium]
This isn't a bug introduced by this patch, but can
j1939_tp_reschedule_txtimer() rearm the txtimer of a session that has already
been deactivated? j1939_tp_set_rxtimeout() has the same pattern for the
rxtimer.

CPU0
receive handler looks up the session while it is active

CPU1
j1939_xtp_rx_abort_one()
   j1939_session_timers_cancel()
   j1939_session_deactivate_activate_next()
      session->state = J1939_SESSION_DONE

CPU0
j1939_tp_reschedule_txtimer(session, 0)
   arms the txtimer

Neither helper checks session->state, and j1939_tp_txtimer() calls
j1939_xtp_txnext_transmiter() or j1939_xtp_txnext_receiver() without checking
it either. Could this send CTS or DT frames for a session that is already
done?

The armed timer holds its own reference, so this does not look like a
use-after-free or a permanent leak.

> +
> +static void j1939_tp_set_rxtimeout(struct j1939_session *session, int msec)
> +{
> +	spin_lock_bh(&session->rxtimer_lock);
>  	j1939_session_rxtimer_cancel(session);

[Severity: High]
Does holding rxtimer_lock across hrtimer_cancel() in j1939_tp_set_rxtimeout()
introduce a lock inversion on PREEMPT_RT?

There, cancelling a running soft timer blocks on softirq_expiry_lock in
hrtimer_cancel_wait_running() (kernel/time/hrtimer.c). hrtimer_run_softirq()
holds that lock while it runs the callbacks, and the txtimer callback calls
j1939_tp_set_rxtimeout() itself.

With both timers of one session due on CPU1:

CPU1
hrtimer_run_softirq()
   takes softirq_expiry_lock
   runs j1939_tp_rxtimer()

CPU0
j1939_tp_set_rxtimeout()
   takes rxtimer_lock
   hrtimer_try_to_cancel() returns -1, the callback is running

CPU1
   j1939_tp_rxtimer() returns
   hrtimer_sync_wait_running() sees no waiter yet and keeps the lock
   runs j1939_tp_txtimer()

CPU0
   hrtimer_cancel_wait_running()
      blocks on softirq_expiry_lock

CPU1
   j1939_session_tx_dat()
      j1939_tp_set_rxtimeout()
         blocks on rxtimer_lock

Using separate locks per timer does not seem to avoid this, because
softirq_expiry_lock covers all soft timers on that CPU.

Would hrtimer_try_to_cancel() under the lock, instead of waiting there, work
for this helper?

[Severity: High]
This is a pre-existing issue, but can the synchronous cancel in
j1939_tp_set_rxtimeout() deadlock when it is called from
j1939_session_cancel()?

net/can/j1939/transport.c:j1939_session_cancel() {
	j1939_session_list_lock(session->priv);

	if (session->state >= J1939_SESSION_ACTIVE &&
	    session->state < J1939_SESSION_WAITING_ABORT) {
		j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
    ...
}

The rxtimer callback takes the same list lock. If the rxtimer expires while
j1939_tp_txtimer() handles -EOVERFLOW or an error in its default case, which
does not cancel the rxtimer first:

CPU0
j1939_tp_txtimer()
   j1939_session_cancel()
      takes active_session_list_lock

CPU1
j1939_tp_rxtimer()
   j1939_session_list_lock()
      spins on active_session_list_lock

CPU0
      j1939_tp_set_rxtimeout()
         hrtimer_cancel()
            waits for j1939_tp_rxtimer() to finish

With this patch rxtimer_lock is also held during that wait, so other CPUs
that call j1939_tp_set_rxtimeout() for the session would get stuck too.

Lockdep does not model hrtimer_cancel() waiting for a callback on non-RT
kernels, so a clean PROVE_LOCKING run would not show this.

j1939_cancel_active_session() already uses hrtimer_try_to_cancel() under the
list lock. Could j1939_tp_set_rxtimeout() do the same? That would also avoid
the PREEMPT_RT inversion above.

>  	j1939_session_get(session);
>  	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	spin_unlock_bh(&session->rxtimer_lock);
>  }

[ ... ]

> @@ -1494,8 +1506,7 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
>  			if (session->pkt.tx_acked)
>  				j1939_sk_errqueue(session,
>  						  J1939_ERRQUEUE_TX_SCHED);
> -			j1939_session_txtimer_cancel(session);
> -			j1939_tp_schedule_txtimer(session, 0);
> +			j1939_tp_reschedule_txtimer(session, 0);

[Severity: High]
This isn't a bug introduced by this patch, but j1939_xtp_rx_cts_one() changes
pkt.tx before it gets to this cancel, while the txtimer callback may still be
running on another CPU:

	/* TODO: do not set tx here, do it in txtimer */
	session->pkt.tx = session->pkt.tx_acked;

Can this make j1939_session_tx_dat() in net/can/j1939/transport.c read before
the start of the segment data? It looks up se_skb once, but reads pkt.tx again
on every iteration:

	while (session->pkt.tx < pkt_end) {
		dat[0] = session->pkt.tx - session->pkt.dpo + 1;
		offset = (session->pkt.tx * 7) - se_skcb->offset;
		len =  se_skb->len - offset;
		if (len > 7)
			len = 7;

		if (offset + len > se_skb->len) {

Take an ETP transfer where the callback is sending the second segment, with
se_skcb->offset == 1785. If the peer sends a CTS for next packet 254 during
j1939_tp_tx_dat(), pkt.tx becomes 253 and the loop increments it to 254.

The next iteration computes offset = 254 * 7 - 1785 = -7 and len = 7. The sum
offset + len is unsigned and wraps to 0, so the bounds check passes and this
copies from in front of the data:

		memcpy(&dat[1], &tpdat[offset], len);

Those 7 bytes are in the headroom that j1939_sk_alloc_skb() reserves with
skb_reserve() but does not initialize. Would this send stale heap contents on
the CAN bus?

Could j1939_session_tx_dat() read pkt.tx once per iteration and reject
offsets outside the segment?

>  		}
>  	} else {
>  		/* CTS(0) */

[ ... ]

> @@ -1972,7 +1983,7 @@ static void j1939_xtp_rx_dat_one(struct j1939_session *session,
>  	} else if (do_cts_eoma) {
>  		j1939_tp_set_rxtimeout(session, 1250);
>  		if (!session->transmission)
> -			j1939_tp_schedule_txtimer(session, 0);
> +			j1939_tp_reschedule_txtimer(session, 0);

[Severity: Medium]
This is a pre-existing issue, but can a repeated DT frame at a non-final block
boundary still abort the transfer from here?

In j1939_xtp_rx_dat_one(), a repeated last frame of a block does not advance
pkt.rx, but it still satisfies this check until the first CTS is looped back:

		if (session->pkt.rx >= session->pkt.last)
			do_cts_eoma = true;

If the first txtimer callback has already sent its CTS, the timer is started
again, and j1939_xtp_txnext_receiver() bypasses the duplicate check in
j1939_session_tx_cts():

			session->last_txcmd = 0;
			ret = j1939_session_tx_cts(session);

When both CTS frames are looped back with no DT frame in between, the second
one reaches this check in j1939_xtp_rx_cts_one():

	if (session->last_cmd == dat[0]) {
		err = J1939_XTP_ABORT_DUP_SEQ;
		goto out_session_cancel;
	}

Would that abort an otherwise valid transfer?

[Severity: Medium]
This isn't a bug introduced by this patch, but the changelog says that frames
of one session can be processed on several CPUs at once. Is the packet
accounting in j1939_xtp_rx_dat_one() safe in that case?

	if (packet == session->pkt.rx)
		session->pkt.rx++;

No lock is held here. If DT frames N and N+1 are processed concurrently, the
check for N+1 can run while pkt.rx is still N. Frame N+1 is then copied but
never counted, so pkt.rx >= pkt.last is not reached and the transfer would end
in an rxtimer timeout.

If two copies of frame N race and the compiler reloads pkt.rx for the
increment, could pkt.rx also advance twice, so that the transfer is treated as
complete with a packet missing?

session->last_cmd is written without a lock in the same function.

[Severity: High]
This is a pre-existing issue, but can the error path of
j1939_xtp_rx_dat_one() leave a session on the active list with no timer to
remove it?

 out_session_cancel:
	kfree_skb(se_skb);
	j1939_session_timers_cancel(session);
	j1939_session_cancel(session, abort);

j1939_session_cancel() restarts the rxtimer only if the state is below
J1939_SESSION_WAITING_ABORT. The lookup in j1939_session_get_by_addr_locked()
does not filter on state, so a second bad frame can find the same session
again.

For a received BAM session:

  first TP.DT with fewer than 8 data bytes
     j1939_session_cancel() arms the abort timeout
     state = J1939_SESSION_WAITING_ABORT
     no abort is sent, because the session is a broadcast

  second short TP.DT before that timeout expires
     j1939_session_timers_cancel() removes the abort timeout
     j1939_session_cancel() does not rearm it

If the last j1939 socket on the device is then closed, __j1939_rx_release()
in net/can/j1939/main.c clears the priv pointer of the device:

	j1939_priv_set(priv->ndev, NULL);

After that the netdev notifier finds no priv and does not cancel the session.
Would its netdev reference then make unregister_netdevice() hang?

j1939_xtp_rx_rts_session_active() already forces deactivation for a session
in J1939_SESSION_WAITING_ABORT. The out_session_cancel path in
j1939_xtp_rx_cts_one() has the same cancel sequence as the one here, although
for unicast sessions the looped-back abort normally cleans up.

Could these two error paths keep the pending abort timeout when the session
is already waiting for an abort?

>  	} else {
>  		j1939_tp_set_rxtimeout(session, 750);
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228071354.239-1-sbfmt06%40gmail.com
