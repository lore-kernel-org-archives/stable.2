Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521362;
	b=rWHiDvTTFjI9eieQXUMoheZEaDMQAQV7G0kD5CRYTg0pY67EeETNKemKdndnvuGswQhk
	 TYom1QUmuKyJMT4vSsPO7MrFgJtLLYvYEeEGV+Um/7N+2/f1j0t+7VBIpQQRv1SeckjWP
	 vorUCUidltXA/7OV4D/mpiEfNkghxuj5y1EjXUuWDaMIpPg7wiKtPoN3gP7J2ThPVV9Yz
	 8xxYy1aRQQySMZVIx0wtAfMd31p1VUjz7x+XTGlhTQZtabL9pEH1541HOeqsENqx0kA4G
	 ug1PYeUWew2LrNoTakwBJRPzBym7rCRZ27waBCzoobdCLO4/cChSTaMhet+snezSfzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521362;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Y2A0TGUSD5GjMROZDt3gRHXYc13oX2Fgc8m8zfHvAu0=;
	b=NZHNbtOaCiMHLJJhI93/MCmp5DnLcRo2QresQ77l5y3JkAjswXaXSQc+80SUw44D2nyb
	 WStFyE7rXpBbdcuLczVrv6cRyIBDw6jtY8+Q8VT87b6m+9ryt3eW/KDFgyledpRKaTbW0
	 pcXJJVmNkx6UPMt8lHuPhE3r2KrF0ihvLGQbeBRpNtFskVOCuYTCtsMCPwiJnlrttP//i
	 sq7HiNB55OiPPAtDWOJ6JttzgSgfKjd6XiRLH4THsk1ifRCWY5sob+i7S14vMO/8ueIs1
	 9vV1IjCGLyPiY2hOAHV6egyVj+Qbdlw8+GIN75jnhDbj1RqGPmZx6dNtp/61unM/62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3xJOaYI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4C2606A31F;
	Tue, 29 Dec 2026 05:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3xJOaYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6940C1F000D9;
	Tue, 29 Dec 2026 05:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521362;
	bh=Y2A0TGUSD5GjMROZDt3gRHXYc13oX2Fgc8m8zfHvAu0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E3xJOaYIzt1iETeSTglHrORawUbArAzITgNNs7oEhR+7gVUlmfOmhakuVSMyE3a9j
	 GLNYnvJPx8xv76OuekvK0D9jGsCQH2PPnyvVSJHdVlAzc0LnDT5QuyNEBrPrBaZ7XN
	 iZ+CEYwqza1lwfPz5d1SbFykXCfheqvbwYDYu7pc3UG05WYRQadCfjMRhzJZdcM4vK
	 RMxcq2efQJriLvVQ9BBtTSIRNO2U8e3lsprXra6jguJuvtu0HThu557rffJ6/GQ6I5
	 jbR/8rp0Y2/5eGetdlEQP9VDyxFjfBwz7eOq5fvh1XmHUpHE0xqkqLYtlr0N2A2wZ5
	 L0ag+Qrga8IUQ==
Subject: Re: [PATCH net v4] x25: call sock_orphan() in x25_release() for every
 socket state
From: netdev-bot+sashiko@kernel.org
To: sid753855@gmail.com
Cc: ms@dev.tdt.de, davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-x25@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 29 Dec 2026 05:16:00 +0000
Message-ID: <179852136097.2435140.8268838249063861697@kernel.org>
In-Reply-To: <20261225050338.513-1-sid753855@gmail.com>
References: <20261225050338.513-1-sid753855@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] Moving sock_orphan() to the top of x25_release()
  (net/x25/af_x25.c:713) exposes STATE_0, STATE_2 and STATE_5 sockets to…
- [Low] The commit message misidentifies the skb whose destructor
  triggers the use-after-free.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but closing a
  listening X.25 socket with unaccepted connections leaks one x25_neigh…
- [Medium] This problem wasn't introduced by this patch, but an incoming
  Call Request that races with x25_release() of the listener can queue a…
- [Medium] This problem wasn't introduced by this patch, but
  __x25_destroy_socket() modifies unaccepted child sockets without…

--

x25: call sock_orphan() in x25_release() for every socket state

This commit moves sock_orphan() ahead of the state switch in x25_release()
so that sk->sk_wq and sk->sk_socket are cleared for every socket state. It
addresses a slab-use-after-free in sock_def_write_space() when an skb charged
to the socket is freed by LAPB after the socket has been closed.

> After x25_release() returns, any path that still holds a reference to
> the sock and later invokes sk->sk_write_space() will dereference the
> stale sk->sk_wq pointer, causing a slab-use-after-free in
> sock_inode_cache.  One such path is LAPB: lapb_kick() clones skbs
> charged to the socket via skb_set_owner_w(), and when the LAPB ack
> arrives after close, the clone's destructor (sock_wfree) calls
> sk->sk_write_space() -> sock_def_write_space() ->
> rcu_dereference(sk->sk_wq) on freed memory.

[Severity: Low]
This isn't a bug in the code, but is lapb_kick() the right function to name
here?

The clone charged to the socket appears to come from x25_kick():

net/x25/x25_out.c:x25_kick() {
    ...
		if ((skbn = skb_clone(skb, GFP_ATOMIC)) == NULL) {
    ...
		skb_set_owner_w(skbn, sk);
    ...
}

lapb_data_request() then puts that clone on lapb->write_queue. lapb_kick()
makes a separate full copy for transmission and keeps the skb it was given:

net/lapb/lapb_out.c:lapb_kick() {
    ...
			skbn = skb_copy(skb, GFP_ATOMIC);
    ...
			skb_queue_tail(&lapb->ack_queue, skb);
    ...
}

When the ack arrives, lapb_frames_acked() in net/lapb/lapb_subr.c dequeues
from lapb->ack_queue and calls kfree_skb(), so it frees the clone made by
x25_kick() and not a buffer created by lapb_kick().

Could the changelog say that the skb cloned and charged in x25_kick() stays
on the LAPB ack_queue until it is acknowledged?

> diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
> index b15046beb6c62..eed6969c2b3df 100644
> --- a/net/x25/af_x25.c
> +++ b/net/x25/af_x25.c
> @@ -710,6 +710,7 @@ static int x25_release(struct socket *sock)
>  
>  	sock_hold(sk);
>  	lock_sock(sk);
> +	sock_orphan(sk);

[Severity: Medium]
Can this open a race with readers of /proc/net/x25/socket for sockets in
X25_STATE_0, X25_STATE_2 and X25_STATE_5?

x25_seq_socket_show() tests sk_socket and then uses it, holding only
x25_list_lock:

net/x25/x25_proc.c:x25_seq_socket_show() {
    ...
		   s->sk_socket ? SOCK_INODE(s->sk_socket)->i_ino : (u64)0);
    ...
}

sock_orphan() clears sk_socket under sk_callback_lock, so no common lock
covers both sides. With the call moved here, sk_socket becomes NULL while
the socket is still linked on x25_list, because __x25_destroy_socket() only
unlinks it later:

CPU0                                CPU1
x25_seq_socket_show()
  s->sk_socket is non-NULL
                                    x25_release()
                                      sock_orphan()
                                        sk->sk_socket = NULL
  SOCK_INODE(s->sk_socket)->i_ino

If the compiler emits two separate loads of s->sk_socket, would CPU0 then
dereference SOCK_INODE(NULL)->i_ino?

Before this patch, sockets in these three states were unlinked without
sk_socket being cleared, so they did not have this window. Sockets in
X25_STATE_1, X25_STATE_3 and X25_STATE_4 already did.

Would it make sense to use sock_i_ino(s) in x25_seq_socket_show()? It does a
single READ_ONCE(sk->sk_ino) and never dereferences sk_socket, which would
cover all states.

>  	switch (x25->state) {
>  
>  		case X25_STATE_0:

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
closing a listening socket with unaccepted connections leak one x25_neigh
reference per pending child?

The child takes a reference when the call arrives:

net/x25/af_x25.c:x25_rx_call_request() {
    ...
	x25_neigh_hold(nb);
	makex25->neighbour     = nb;
    ...
}

When the listener is closed, x25_release() calls __x25_destroy_socket(),
which marks each queued child for destruction by the heartbeat:

net/x25/af_x25.c:__x25_destroy_socket() {
    ...
			skb->sk->sk_state = TCP_LISTEN;
			sock_set_flag(skb->sk, SOCK_DEAD);
			x25_start_heartbeat(skb->sk);
			x25_sk(skb->sk)->state = X25_STATE_0;
    ...
}

The child is later destroyed through:

x25_heartbeat_expiry()
  x25_destroy_socket_from_timer()
    __x25_destroy_socket()

Nothing on that path calls x25_disconnect() or x25_neigh_put(), so is the
reference in x25_sk(child)->neighbour lost when the child is freed?

[Severity: Medium]
This is also a pre-existing issue and was not introduced by this patch, but
can an incoming Call Request queue a new child on a listener whose receive
queue has already been drained?

x25_rx_call_request() gets the listener from x25_find_listener() with only a
refcount, and does not take the listener's socket lock. It does not recheck
sk_state or SOCK_DEAD before queueing the child:

net/x25/af_x25.c:x25_rx_call_request() {
    ...
	x25_insert_socket(make);

	skb_queue_head(&sk->sk_receive_queue, skb);

	x25_start_heartbeat(make);

	if (!sock_flag(sk, SOCK_DEAD))
		sk->sk_data_ready(sk);
    ...
}

__x25_destroy_socket() drains sk_receive_queue only once:

CPU0                                CPU1
x25_rx_call_request()
  x25_find_listener()
                                    x25_release()
                                      __x25_destroy_socket()
                                        drains sk_receive_queue
  x25_insert_socket(make)
  skb_queue_head()
  sock_put(sk)

If CPU0 drops the last reference, the listener is freed with the skb still
queued. Does that leak the skb and leave the child sock on x25_list with its
heartbeat re-arming indefinitely?

The child's x25_neigh reference would also stay held until the call is
cleared or the link goes down.

The new sock_orphan() position sets SOCK_DEAD earlier, but the flag is only
tested after the skb has been queued, so the window remains.

[Severity: Medium]
This is another pre-existing issue that was not introduced by this patch, but
can an unaccepted child lose the TCP_LISTEN marker that
__x25_destroy_socket() relies on to have it reaped?

__x25_destroy_socket() in net/x25/af_x25.c writes the child's sk_state,
SOCK_DEAD flag, heartbeat timer and x25 state with only the listener locked.
The child is still on x25_list with a valid neighbour, so either of these
paths can find it:

x25_kill_by_neigh_sync()
  x25_disconnect()

x25_kill_by_neigh()
  x25_kill_sock()
    x25_disconnect()

x25_disconnect() sets sk_state to TCP_CLOSE. If the link goes down, or the
peer sends a Restart Request, before the child's heartbeat fires about five
seconds later, this check no longer matches:

net/x25/x25_timer.c:x25_heartbeat_expiry() {
    ...
			if (sock_flag(sk, SOCK_DESTROY) ||
			    (sk->sk_state == TCP_LISTEN &&
			     sock_flag(sk, SOCK_DEAD))) {
    ...
}

Would the child sock then stay on x25_list with its heartbeat re-arming and
never be freed?

Taking the child's socket lock in __x25_destroy_socket() would not be enough
by itself, since sk_state can also be overwritten after the update completes.
Could a persistent marker such as SOCK_DESTROY be set on the child as well?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225050338.513-1-sid753855%40gmail.com
