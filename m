Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459894;
	b=dfKpAhipinwtVPNk6+1xb0M5VajBaee6lAP2Zq9VP8EswuzJbJICPGeCq4byeyLPhago
	 3GQdmWiZJJgfYC9kYjH4Ax1o3n+VIzTck3/0RylzMtf2gPR16rHs8AZUo/Z1AdWimHpQ9
	 w9T6ZuxwzGIe38XJIdm/ayfI3nHCYEeA2KRPGnSp0kwJ9Dcfr9+AlgEOqkB2W+wttOwNv
	 Mw0A1iNPjnqo11x6oyLXrkvMzsRJLK/NjI5rtif+0co4RGXrmMzikHUoU2nLvWl3ASwAF
	 YtGzMDXXny9JLwjGoKBnAkPGP1pogLtzrLtcNHQbUveOBCR14gF/dEO7Bezl5BXxrzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459894;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fK6uh61rxspnwWfzXmkMALaLMFYuUDOjPl5qgWn40VU=;
	b=HEGg62PJZkdWJAL49NjRtGZV7W1RFu8sB3TqZ3BHXk43mJBsEXh7syMLhiP7u8fV3Ql9
	 yzHvXl2TxBY8uMFGgj33OdzEq+Qg7EOcb3RIbI9hYnESH6NjnCYHwrwsGf5NPeCh3uBVY
	 81SePX1psDcndB/gQLuv8QuZNQajdFECp00iM07kLwRxWkqh9rSRO2Qt0kMgJahPCks64
	 IAA1ISvlwAxUseGiTovX0Zh2fXjvXbg5UkgofX5KN4PRzSRhfSv8lhTIkwklBq4pt2vbB
	 xSE+yasfRu1882x9ZdCpJyHEjqHwe5VWrfM4EODs8d3Sm+5ct6ukF0nJzIImLAISQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0vAXaVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33794606A31D;
	Wed, 16 Dec 2026 22:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0vAXaVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 385901F00936;
	Wed, 16 Dec 2026 22:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459893;
	bh=fK6uh61rxspnwWfzXmkMALaLMFYuUDOjPl5qgWn40VU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K0vAXaVSBXzsNUs8V11qeHiamt2UdcMpnFd0HDDph51sdnebeo9WUcIB+kK9n2KLI
	 YIaRADrDAd/k1GmIIzRHBC/n0FCovMvJk/LfvyL23mui22+JnXW7lU8r3oAU0e0tpz
	 2A4cjVMp1KY1VMkE93y9tEYBmG06JGFmIpBKkSHryuikvnC1BlkxQTDzCnFYIo/lPj
	 8hIpFxSt6D2IiWCO0R9hWjgZdmYGySdt/PlozKKXCNR/oc4fqxF4MwxCJ8D31grqB4
	 XMzPVwb9pK72OysgzBneDblPaJPje3nQ2b2RMJ5m0RgxCB6YoNRQ1sa5/t+gCvUnIS
	 A3jqgImooivSg==
Subject: Re: [PATCH net] net/x25: keep the call when a signal interrupts a
 blocking connect()
From: netdev-bot+sashiko@kernel.org
To: ms@dev.tdt.de
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-x25@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 16 Dec 2026 22:24:52 +0000
Message-ID: <179745989273.3136.3617389040108873411@kernel.org>
In-Reply-To: <20261214-x25-connect-signal-v1-1-60899c6e9117@dev.tdt.de>
References: <20261214-x25-connect-signal-v1-1-60899c6e9117@dev.tdt.de>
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

- [Medium] The commit message understates what the old signal path did.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but x25_sendmsg()
  and x25_output() still dereference x25->neighbour after retaking the…

--

net/x25: keep the call when a signal interrupts a blocking connect()

When a signal interrupts the wait in
x25_wait_for_connection_establishment(), x25_connect() now leaves the
call in progress and returns -ERESTARTSYS. Before, it dropped the
neighbour and reset x25->state, and the call was lost. This matches
what is already done for a nonblocking connect().

Link: https://lore.kernel.org/all/20261207-x25-kill-by-neigh-v4-1-88eea241a0cb@dev.tdt.de/

> - x25_wait_for_connection_establishment() checks for a signal before
>   it checks for TCP_ESTABLISHED, so the same happens if CALL ACCEPTED
>   has already been processed. Then the next connect() returns 0, but
>   x25_sendmsg() fails with -ENETUNREACH. A thread that waits for
>   memory in x25_sendmsg() or x25_output() at that moment finds
>   x25->neighbour NULL once it has the socket again, and the fragments
>   it has queued stay on the write queue until the socket is closed.

[Severity: Medium]
Does this cover everything that happens to a thread waiting in
x25_sendmsg() or x25_output()?

Before this patch, the -ERESTARTSYS path in x25_connect() went to
out_put_neigh and set x25->neighbour = NULL. It set neither sk_err nor
SEND_SHUTDOWN. It could do this while another thread had dropped the
socket lock around sock_alloc_send_skb().

x25_sendmsg() checks the pointer only before it drops the lock:

net/x25/af_x25.c:x25_sendmsg() {
    ...
	rc = -ENETUNREACH;
	if (!x25->neighbour)
		goto out;
    ...
	release_sock(sk);
	skb = sock_alloc_send_skb(sk, size, noblock, &rc);
	lock_sock(sk);
    ...
	if (msg->msg_flags & MSG_OOB) {
		if (x25->neighbour->extended) {
    ...
	} else {
		if (x25->neighbour->extended) {
    ...
}

x25_output() does the same for every non-final fragment:

net/x25/x25_out.c:x25_output() {
    ...
			release_sock(sk);
			skbn = sock_alloc_send_skb(sk, frontlen + max_len,
						   noblock, &err);
			lock_sock(sk);
    ...
			if (skb->len > 0) {
				if (x25->neighbour->extended)
    ...
}

As far as I can tell, fragments are left on the write queue only when
the window covers the allocation of the last fragment. In that case
x25_kick() returns early because x25->state is X25_STATE_0. The header
build in x25_sendmsg() and every non-final fragment in x25_output()
would dereference a NULL x25->neighbour instead.

This also seems reachable in the first case the message describes
(signal before CALL ACCEPTED). A sendto() whose msg_name matches
dest_addr skips the TCP_ESTABLISHED check in x25_sendmsg(). So a sender
can be in the allocation window while the call is still in TCP_SYN_SENT.

Since this is tagged for stable, could the commit message say that the
old signal path could cause a NULL pointer dereference in x25_sendmsg()
and x25_output()?

> diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
> index ddb32d582e4f8..ac629fa34f2d3 100644
> --- a/net/x25/af_x25.c
> +++ b/net/x25/af_x25.c
> @@ -816,6 +816,9 @@ static int x25_connect(struct socket *sock, struct sockaddr_unsized *uaddr,
>  		goto out_put_route;
>  
>  	rc = x25_wait_for_connection_establishment(sk);
> +	/* Like a nonblocking connect, a signal leaves the call in progress */
> +	if (rc == -ERESTARTSYS)
> +		goto out_put_route;
>  	if (rc)
>  		goto out_put_neigh;
>  

[Severity: High]
This isn't a bug introduced by this patch, but x25->neighbour can still
become NULL while x25_sendmsg() or x25_output() has the socket lock
dropped. This happens through x25_disconnect():

net/x25/x25_subr.c:x25_disconnect() {
    ...
	if (x25->neighbour) {
		read_lock_bh(&x25_list_lock);
		x25_neigh_put(x25->neighbour);
		x25->neighbour = NULL;
		read_unlock_bh(&x25_list_lock);
	}
}

While the sender is between release_sock() and lock_sock(),
x25_disconnect() can be reached from several places:

- RX softirq. x25_receive_data() handles the frame directly when
  !sock_owned_by_user(sk). A CLEAR REQUEST from the peer then goes
  x25_process_rx_frame()->x25_state3_machine()->x25_disconnect(). In
  state 1, the state 1 machine calls it with ECONNREFUSED.
- Timer. T21 expiry moves the call to X25_STATE_2, then T23 expiry
  calls x25_disconnect() with ETIMEDOUT from x25_do_timer_expiry().
- x25_kill_by_neigh(), on link or netdev events.

sock_alloc_send_pskb() checks sock_error() and SEND_SHUTDOWN only at
the top of its wait loop, before it allocates. A disconnect during the
GFP_KERNEL allocation, or between its return and lock_sock(), goes
unnoticed, and a valid skb is returned.

After lock_sock(), x25_sendmsg() reads x25->neighbour->extended before
any sk_state check. x25_output() does the same for non-final fragments.
A sendto() whose msg_name matches dest_addr can also hit this window
while the call is still in TCP_SYN_SENT.

Could a CLEAR REQUEST from the peer, or a T23 timeout, then cause a NULL
pointer dereference here with the socket lock held?

Would it make sense to check x25->neighbour (or sk_state) again after
each lock_sock() in these two functions?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-x25-connect-signal-v1-1-60899c6e9117%40dev.tdt.de
