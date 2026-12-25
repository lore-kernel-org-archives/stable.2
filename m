Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167630;
	b=zaETbD/zMt1lKkpcOyIfL/Vv1HVKFLncHwaSzf3mr9hB20cLsuSAllwGBlJ0bN7vrICI
	 2VWrspoH03ZUgmrTIZQhspMKfd7FTQK9LVkuxL/z0qhAn3IULiwy4tatKa7dKWb0fuKCU
	 qjNlyg7duL3CCOmjN/Nj13Y8F/gSJ6PC7a0EQDx+wVB/GRv2DD6wVyuXfe8Oj0erVnu3n
	 LdxbpxC4IPw1Jq9UitJNfzcJQjZv/r07cTy3Yp/q0WdHIL7vMMcXjnZu31eBu6rwisgVx
	 BJiwOLN72toP6LLacLi+WzhtuVWwLRVSKLX5TPj+xnGQfXvvdm+IxRpMAnCVqgmrjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167630;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=k3BQkk0gddZthhN0UNBt/VrGB3U79QRnpb8MK/5Hx+I=;
	b=W5fNBo/am3KDWO271RD9FEVX3f8RJzciT5lLwq6YpVS5nt/jwrYkcgjKhc9hn+aqW2Hm
	 +woyA8blPhzHY+Gky04VIbk2r8Roz55TTw1DJcwA0J3Z+emWhUYAaGT3Gpx5f7OeI6a9J
	 60Wyn1xI5K56tJwE90qsqQk3Vqu3GYEP+OHSMJDHiejMF8g7drXSmekjb90Fbk7+NIEk7
	 C/0ble1RzX5JsTYz2kp3ai5THRdTSbm3Tp3zbxvRYmYdjPUTrz1O2T+yDnv1sPYA67nvb
	 6NsMP3fq3VsnKi11WZEIQ3rLRqSbrKCWYZejndLkBu5f/yb4d06naFY3d48puK/6viQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiwnf6hf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38E0606A31A;
	Fri, 25 Dec 2026 03:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiwnf6hf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E70F1F000DA;
	Fri, 25 Dec 2026 03:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798167630;
	bh=k3BQkk0gddZthhN0UNBt/VrGB3U79QRnpb8MK/5Hx+I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kiwnf6hfVlq+o2owdIyiVBUh+2lVkmKK/pyVpsHySE5EhtfkLF0TzkQjgciTt28/4
	 WMYSfG40pTWgEEzllPEzMOuL4Dhasmr536ddit69KDG+HXrmtvph2MmwVRjn9+FmF9
	 Ql/WYQGOS7bMysmWEq/AQ9LK1URGFjUGXSYGfIEiFAia3vttCFMIkJY47dPEpNUbHr
	 dtXM7Ugmr22qCNLlz0Xr+6tFhBb3AxqC20qhm/yPPyuxmRaA3Lk+6kQqC9UlS4gmZj
	 7ISUflMmwERU4TUDp530GjH3avm5jJfIiWK4PyfEUYuyY83AvHG61YetqUW9DmD0ks
	 6SKPtsl1JgJrA==
Subject: Re: [PATCH net v2 1/4] rxrpc: Fix use-after-free of the socket in
 rxrpc_post_challenge()
From: netdev-bot+sashiko@kernel.org
To: ihopenre@gmail.com
Cc: netdev@vger.kernel.org, linux-afs@lists.infradead.org, dhowells@redhat.com,
 marc.dionne@auristor.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Fri, 25 Dec 2026 03:00:29 +0000
Message-ID: <179816762919.179043.5894214204495273382@kernel.org>
In-Reply-To: <20261222115807.289718-2-ihopenre@gmail.com>
References: <20261222115807.289718-2-ihopenre@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] rxrpc: rxrpc_post_challenge() bypasses
  RXRPC_SOCK_MANAGE_RESPONSE on release

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  relies on it and leaves it in place.

--

rxrpc: Fix use-after-free of the socket in rxrpc_post_challenge()

The patch makes rxrpc_post_challenge() skip calls that have
RXRPC_CALL_RELEASED set before it dereferences call->socket. This stops
the I/O thread from reading a freed rxrpc_sock when a CHALLENGE arrives.
In that case the kernel answers the CHALLENGE itself, so later calls on
the connection don't stall.

> diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
> index 611c790bc6d0c..474db9952b117 100644
> --- a/net/rxrpc/conn_event.c
> +++ b/net/rxrpc/conn_event.c
> @@ -451,6 +451,15 @@ static bool rxrpc_post_challenge(struct rxrpc_connection *conn,
>  	for (int i = 0; i < ARRAY_SIZE(conn->channels); i++) {
>  		if (conn->channels[i].call) {
>  			call = conn->channels[i].call;
> +			/* A released call may still be on its channel, but
> +			 * its socket may have been freed.  Let the kernel
> +			 * respond so that the connection isn't left unsecured.
> +			 */
> +			if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
> +				respond = true;
> +				call = NULL;
> +				continue;
> +			}

[Severity: Medium]
Can this bypass RXRPC_SOCK_MANAGE_RESPONSE when the call has been
released but its socket is still open?

RXRPC_CALL_RELEASED is set whenever a single call is released, not only
when the socket is closed. For example, rxrpc_recvmsg() calls
rxrpc_release_call() on a completed call while the socket stays in use,
and afs_free_call() does the same through rxrpc_kernel_shutdown_call()
while net->socket stays open.

If a CHALLENGE arrives in that window, and no other channel has an
unreleased call whose socket manages responses, could this happen?

afs_free_call()
  rxrpc_kernel_shutdown_call()
    rxrpc_release_call()          /* sets RXRPC_CALL_RELEASED */

I/O thread, before the call is disconnected from its channel
  rxrpc_post_challenge()
    /* loop ends with respond == true, call == NULL */
    rxrpc_post_packet_to_conn()

connection processor
  rxrpc_process_event()
    rxgk_respond_to_challenge_no_appdata()

The kernel then sends a valid RESPONSE with empty appdata, and the
application never sees the CHALLENGE. For kafs, that skips the
service_id check in afs_respond_to_challenge() and leaves out
server->cm_rxgk_appdata, which carries the callback manager token. A
userspace socket that manages responses loses its chance to inspect or
reject the CHALLENGE, or to supply its own appdata.

The effect can outlast the released call. The connection stays in its
bundle, and rxrpc_look_up_bundle() matches only on peer, key,
security_level and upgrade. Later calls can therefore reuse a connection
that was secured without the application data, and a server that
challenges only once gives no second chance to supply it.

The commit message says the CHALLENGE is answered "as it is for a socket
that does not manage responses", but here the socket may have asked to
manage them. Before this patch, the flag was still honoured if the
socket was open.

call->socket can't safely be dereferenced once the flag is seen, so the
socket flag can't simply be tested here. Could the manage-response
setting be recorded somewhere that outlives the socket, such as in the
call or the connection, so that this case can be told apart? If so, what
should happen to the CHALLENGE then, given your point that dropping it
could stall later calls? Would it be better to stop the connection from
being reused?

If answering without appdata is the intended trade-off, could the commit
message and the comment say so explicitly?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. It
matters here because the commit message points to rxrpc_notify_socket()
as the model for this fix:

    Fix this by skipping calls that have RXRPC_CALL_RELEASED set, as
    rxrpc_notify_socket() does.  The flag is set before the socket can be
    released and the socket is freed by RCU, so a call seen without the flag
    under the RCU read lock still has a valid socket.

The new check in rxrpc_post_challenge() runs inside rcu_read_lock(), so
it follows that rule. rxrpc_notify_socket() in net/rxrpc/recvmsg.c tests
the flag before it takes the RCU read lock:

net/rxrpc/recvmsg.c:rxrpc_notify_socket() {
    ...
	if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
		rxrpc_see_call(call, rxrpc_call_see_notify_released);
		return;
	}

	rcu_read_lock();

	rx = rcu_dereference(call->socket);
	sk = &rx->sk;
	if (rx && sk->sk_state < RXRPC_CLOSE) {
    ...
			spin_lock_irqsave(&rx->recvmsg_lock, flags);
			if (list_empty(&call->recvmsg_link)) {
				rxrpc_get_call(call, rxrpc_call_get_notify_socket);
				list_add_tail(&call->recvmsg_link, &rx->recvmsg_q);
			}
    ...
				sk->sk_data_ready(sk);
    ...
}

The I/O thread callers hold no outer RCU read lock:

  - rxrpc_input_packet_on_conn() runs after rcu_read_unlock().
  - rxrpc_input_call_event() is called from rxrpc_io_thread() with no
    RCU lock held.

Both can reach rxrpc_notify_socket() through rxrpc_input_data() or
rxrpc_set_call_completion(). The call also holds no sock_hold() on
call->socket.

With CONFIG_PREEMPT_RCU, could this sequence happen?

I/O thread
rxrpc_notify_socket()
    test_bit(RXRPC_CALL_RELEASED) -> clear
    <preempted before rcu_read_lock()>

Socket owner
close()
  rxrpc_release_sock()
    rxrpc_release_calls_on_socket()   /* sets RXRPC_CALL_RELEASED */
    sock_put()                        /* SOCK_RCU_FREE -> call_rcu() */

  <grace period ends; the I/O thread is not in a read-side section>
  __sk_destruct() frees the rxrpc_sock

I/O thread resumes
    rcu_read_lock();
    rx = rcu_dereference(call->socket);    /* freed socket */
    spin_lock_irqsave(&rx->recvmsg_lock, flags);
    list_add_tail(&call->recvmsg_link, &rx->recvmsg_q);
    sk->sk_data_ready(sk);

If so, that looks like the same use-after-free class as the one fixed
here. This time it includes writes into the freed socket and an indirect
call through sk->sk_data_ready.

Would it make sense to move the RXRPC_CALL_RELEASED test in
rxrpc_notify_socket() inside the rcu_read_lock() section? Also, should
the commit message stop citing rxrpc_notify_socket() as already doing
this correctly?

>  			rx = rcu_dereference(call->socket);
>  			if (!rx) {
>  				call = NULL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222115807.289718-1-ihopenre%40gmail.com
