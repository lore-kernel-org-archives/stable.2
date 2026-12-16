Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449322;
	b=kVUEdpY0GFJqW56ooFnICGJNXR85m/p/9zYQZya/bMcwyzWRADrvG8zdPrLeUhPPJgrn
	 dAI7YzjnS/OfWVaOmy1OAO736vbP9I4tM/e/j9MAVW75HL3QXEZdJ4UHvrMgh372+3yul
	 w2diRXoM1ZeulA5jjxY+PnEqp7PqAEKnY9LHBAm8zNHAQjUO7rqpcPG9otjRYhz0C9Hwi
	 xAK8czg5HtbuqGw+lMuo9FSFkJDnoNzRDW1JySbzeTMtrpBT4gF1mm6o4no2JyjLzNJk3
	 NUiSTvaX5qr3EvwC2A6+LpXaM72bsiGM7h6lQpgpUTYPY8qagFMYSJF0cmcl3rNutYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449322;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q8SwhsrRz5eufEoXOBfrU1u5LbQH+mHgthUMU9QAx7k=;
	b=o0aOtdl2Cfv98CMeES6N37YPqpqANtvsUTKoxFgttot8RhNEA0I4yvqojMn1zNpahtxQ
	 f8WNhqa2rqgp0lGt9ERs/PtfpO8xwWdIynEy7hnUXoynEOQuzbTUSBNoOxVEiU0nHtR8m
	 TU7zQwclBw3PPra8dee3CCVjERVZ1CEgcHV9fNoRE0e/Qb0hFxcJP+HNMvYkvkKyBQbuc
	 7XIIZltcYW6rK0ngEjV8H0dNrHjpfzqPIKp9scMb8pjxe/q5UyYtWVF6eY3Wi6NKDJLXG
	 Uaou3EoUNm1aWOW+biLH9vrDX5CUlhrLLKRfla+uNHgfEODkEz6HCUtFVj6oOuCaGKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CF4GOe2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949B2606A331;
	Wed, 16 Dec 2026 19:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CF4GOe2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADA4F1F01565;
	Wed, 16 Dec 2026 19:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449322;
	bh=Q8SwhsrRz5eufEoXOBfrU1u5LbQH+mHgthUMU9QAx7k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CF4GOe2edI3fp0yu9ogMFYBxxP3142mXbASJ4LSErAXS715Bne9x52RdcR1JRkR1Z
	 Y6XY3CDqLKuktqVC/bzLiyh6imyf7pNoMvlEUY2rk4wLWEewgsAB1Dg1huDd9hkEMM
	 CxKzvrbue1z3WtXkOM9/y8Nu3AP83Zn04MyfOFSrb/5VO1zZZjQd92JZ0bL9fM+Niq
	 R91xWHSNl7dNTcOQvrzxF7P2PpquXfx2WXYo1NLNTBw8o8SrNVpRDhsXHFONPYZ324
	 U+2kEGQIXC7fIwhdu4d9tydKV5pChhZLE6mpnHH8Tct/DUvByOV00PVfkizaEJSCKH
	 vmH80NS61ZR8Q==
Subject: Re: [PATCH can 2/4] can: j1939: transport: ignore frames for an
 aborted session
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, robin@protonic.nl, socketcan@hartkopp.net,
 bst@pengutronix.de, ecathinds@gmail.com, dev.kurt@vandijck-laurijssen.be,
 maxime.jayat@mobile-devices.fr, lkp@intel.com, linux-can@vger.kernel.org,
 kernel@pengutronix.de, stable@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 19:28:41 +0000
Message-ID: <179744932122.3133.4945969740499971637@kernel.org>
In-Reply-To: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-2-aff464566204@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-2-aff464566204@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new j1939_session_aborted() check is a lockless snapshot
  of session->state, taken once when the rx handler starts.
- [Medium] The patch ignores received frames on a
  J1939_SESSION_WAITING_ABORT session, but the kernel's own txtimer can…
- [Low] In j1939_xtp_rx_eoma_one(), j1939_xtp_rx_cts_one() and
  j1939_xtp_rx_dpo_one() (net/can/j1939/transport.c), the new…

--

can: j1939: transport: ignore frames for an aborted session

This patch adds a j1939_session_aborted() helper. The CTS, DPO, EOMA and
DT receive handlers now return early when the session is in
J1939_SESSION_WAITING_ABORT. The aim is to stop the kernel from
acknowledging and delivering a message after it has aborted the session,
and to stop a second bad frame from cancelling the abort timer and
leaving the session on the active list.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fc9316a16f98c..d97124bc78796 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -319,6 +319,12 @@ void j1939_session_timers_cancel(struct j1939_session *session)
>  	j1939_session_rxtimer_cancel(session);
>  }
>  
> +/* True while the session waits for its abort timer to expire. */
> +static bool j1939_session_aborted(const struct j1939_session *session)
> +{
> +	return session->state == J1939_SESSION_WAITING_ABORT;
> +}

[Severity: Medium]

Does this check fully close the race with the rx and tx timers?

session->state is read here without active_session_list_lock. The
writer is __j1939_session_cancel(), which holds that lock and is called
from j1939_tp_rxtimer() and j1939_tp_txtimer(). Those run in soft hrtimer
context and can run on another CPU at the same time as the NET_RX
handlers.

If the session is aborted right after the check passes, the stuck
session from the commit message can still happen:

CPU0                                  CPU1
j1939_xtp_rx_cts_one()
  j1939_session_aborted() -> false
                                      j1939_tp_rxtimer()
                                        hrtimer_start(&session->rxtimer,
                                            J1939_XTP_ABORT_TIMEOUT_MS)
                                        __j1939_session_cancel()
                                          state = WAITING_ABORT
  duplicate CTS -> out_session_cancel
  j1939_session_timers_cancel()
    cancels the new abort timer
  j1939_session_cancel()
    state is already WAITING_ABORT,
    abort timer is not re-armed

j1939_session_cancel() only arms the timer on the transition:

	if (session->state >= J1939_SESSION_ACTIVE &&
	    session->state < J1939_SESSION_WAITING_ABORT) {
		j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
		__j1939_session_cancel(session, err);
	}

So the session would stay on the active list with no timer. The same
applies to the out_session_cancel path in j1939_xtp_rx_dat_one(). It also
applies to the bad DPO offset path that the later commit "can: j1939:
transport: abort a receive session on a DPO past the message" adds to
j1939_xtp_rx_dpo_one().

The same window also leaves the first scenario from the commit message
reachable. In j1939_xtp_rx_dat_one(), the do_cts_eoma branch can still
call j1939_tp_set_rxtimeout(session, 1250), which replaces the 500 ms
abort timer. It can also still call j1939_tp_schedule_txtimer(), which
sends a CTS or EOMA. In j1939_xtp_rx_eoma_one(),
j1939_session_completed() can still deliver the message after the abort
was sent.

j1939_xtp_rx_rts_session_active() already has a fallback for this case:

		} else if (session->state == J1939_SESSION_WAITING_ABORT) {
			/* Force deactivation for the receiver.
			...
			j1939_session_deactivate_activate_next(session);
		}

Would the cts, dat and dpo cancel paths need a similar fallback after
j1939_session_timers_cancel() and j1939_session_cancel()? Alternatively,
the state could be checked under the session list lock.

Separately, this plain read of session->state races with locked writes
on other CPUs, which KCSAN would likely report. Should it use
READ_ONCE()/WRITE_ONCE(), or read the state under the lock?

I could not find a later patch in the series that addresses this.

> +
>  static inline bool j1939_cb_is_broadcast(const struct j1939_sk_buff_cb *skcb)
>  {
>  	return (!skcb->addr.dst_name && (skcb->addr.da == 0xff));
> @@ -1407,6 +1413,9 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
>  	const u8 *dat;
>  	int len;
>  
> +	if (j1939_session_aborted(session))
> +		return;
> +

[Severity: Medium]

Can this early return drop the loopback copy of the kernel's own EOMA,
and so lose a message that was already acknowledged on the bus?

The txtimer can still send an EOMA for a receive session that
j1939_tp_rxtimer() has already aborted. A possible sequence:

1. The last DT in j1939_xtp_rx_dat_one() takes the do_cts_eoma branch.
   That calls j1939_tp_set_rxtimeout(session, 1250) and
   j1939_tp_schedule_txtimer(session, 0).

2. j1939_tp_txtimer()->j1939_xtp_txnext_receiver()->
   j1939_session_tx_eoma() gets -ENOBUFS from can_send() because the CAN
   TX queue is full. The txtimer retries every
   10 + get_random_u32_below(16) ms, up to J1939_XTP_TX_RETRY_LIMIT (100)
   times. That can outlast the 1250 ms rx timeout.

3. j1939_tp_rxtimer() fires, re-arms rxtimer for 500 ms and calls
   __j1939_session_cancel(), so the state becomes WAITING_ABORT. An
   -ENOBUFS failure when sending the abort frame is ignored, and the
   txtimer is not cancelled.

4. j1939_xtp_txnext_receiver() does not check the state, so a later retry
   puts the EOMA on the bus:

		if (session->pkt.rx >= session->pkt.total) {
			ret = j1939_session_tx_eoma(session);

   j1939_session_tx_eoma() then calls j1939_tp_set_rxtimeout(session,
   1250), which replaces the abort timer.

5. The loopback copy goes through
   j1939_tp_cmd_recv()->j1939_xtp_rx_eoma()->j1939_xtp_rx_eoma_one(),
   which now returns here.

6. The rxtimer later deactivates the session, and
   j1939_session_completed() never delivers anything.

Before this patch, the loopback EOMA completed the session and delivered
the data. With this patch the kernel still sends an EOMA after the
abort, and the data is dropped. If the abort frame was lost to -ENOBUFS,
the peer only sees the EOMA and treats the transfer as successful.

Should the txtimer stop transmitting once the session is aborted? For
example, the abort branch of j1939_tp_rxtimer() could cancel it, or
j1939_xtp_txnext_receiver() or j1939_tp_txtimer() could check the state.
I could not find a later patch in the series that changes this.

>  	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
>  		return;
>  
> @@ -1469,6 +1478,9 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
>  
>  	dat = skb->data;
>  
> +	if (j1939_session_aborted(session))
> +		return;
> +
>  	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
>  		return;

[Severity: Low]

Is this check meant to run before j1939_xtp_rx_cmd_bad_pgn()?
j1939_xtp_rx_eoma_one() and j1939_xtp_rx_dpo_one() use the same order.

j1939_session_get_by_addr() finds the session by address pair, not by
PGN. So while a session is in J1939_SESSION_WAITING_ABORT, a CTS, DPO or
EOMA from the same peer with a different PGN is now dropped without a
reply. Before this patch, j1939_xtp_rx_cmd_bad_pgn() answered it with
J1939_XTP_ABORT_ECTS_UNXPECTED_PGN, J1939_XTP_ABORT_BAD_EDPO_PGN or
J1939_XTP_ABORT_OTHER for that PGN.

The commit message only covers frames for the aborted session itself.
The new order also differs from the RTS path:
j1939_xtp_rx_rts_session_active() still calls j1939_xtp_rx_cmd_bad_pgn()
first, even on a WAITING_ABORT receive session:

	if (!session->transmission) {
		if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
			return -EBUSY;

Both scenarios in the commit message involve only same-PGN frames.
Would moving the aborted check after the bad PGN check keep the old
replies and still fix both? I could not find a later patch in the series
that changes this order.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204%40pengutronix.de
