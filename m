Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725116;
	b=zj2ht+jar4b/ahSqMaTpxvgdSPZ/CaczeXVScOMAiYXXIrobjEkq4gjC7qf5EN1miSkc
	 yeicKgYTxCJiunNbcj3vXaS8xeDLZRbec6KOC3hBi2N7t+44m7gVYe+j096Qyiggh4kXF
	 lCx6Liit2n8TKCYvY+eTKlAkYfXhBom1jKSjmMHDf76o1SLzy2uAhqzeohiSoJXwCLEVi
	 GLwCmIvh9J7igSUDSvGclOll2n06XRVTlW4B/BmuBAufmCxoyCEHfAoE/ISrXWZdkmaoz
	 mQpy4KZkNdDLfsFPQv/14G8MFu48Qc2RLD8fYAnhxH6d/nSVZ7ddnGGqSavW9eGxQ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725116;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VY4CDdFJhKmJpgY0so0O49/e/GAlG2oqe/opBFePgtg=;
	b=sXb0eWlQkzUBdRAfG4DK9kdc/48WUCJYJukAjwxs/Tkym25TkC/JkZJcJYVNz1xi4n2t
	 qLygLd1n1v8SSd9YWeN0X9x7wB55opv8j+ndmSv4AasF3SRgTe/o/tt5aiw77Jt7MupKE
	 dmcjTp/I6jcaiSYYAl5eDSlfiy2oKufoYd+roHUA8FbAOWbT6/p8bOnKooYdnWjqB/nJy
	 awQ/Hr6YxyplKGjmot7pXkeqVrri8G4jEini1yKv2nrrQww0x4Tb7uyy/ESzU8jJBFAui
	 pM70/ymrA/FAngqoAjeoD8plCBhCt8oPZN4ppz9yhDXpeQJd5G0tG0LxvF/++LxxHwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0Q85yhD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7876D606A31F;
	Thu, 31 Dec 2026 13:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0Q85yhD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE361F000DA;
	Thu, 31 Dec 2026 13:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798725116;
	bh=VY4CDdFJhKmJpgY0so0O49/e/GAlG2oqe/opBFePgtg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B0Q85yhDUjgvWbdKN0bD0RqUPLNsnoH+hCMfg3eDKds1myBp4l6f/TxaAQxFnwA5j
	 9OO3nAjwtzVxFyuuZnZBh1t69a+aX3zAcvH4xT8MoIQtBa2PjPLb4kL2Az2N4kZpbI
	 +tZtEZ3wYZZk7DXZ2O57UFafESkWE0qxxl4KlhyUHS4M52uBHUU7y6jLuKJ8dPG7hY
	 GNyQmXz6qQYYh6FHI2b6Cs8ffXJW5OhUu7MMME57HkRRyP5YUhvSzrdoSmbTpbvSlB
	 h2PdUK2qr0oyo1a73plidZYjWtPmufPLwvpZlMGLgCUgnzgviZIu6ngWj8mzZjXHEk
	 t0wfKeFcVww6A==
Subject: Re: [PATCH net] l2tp: fix use-after-free of the route and device in
 the reorder queue
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 13:51:55 +0000
Message-ID: <179872511535.2435140.6486232403411899308@kernel.org>
In-Reply-To: <20261229015131.152-1-sbfmt06@gmail.com>
References: <20261229015131.152-1-sbfmt06@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] l2tp_recv_common() (net/l2tp/l2tp_core.c:990) now sets
  skb->dev to the netns loopback device for every L2TP data packet, not…
- [Low] The new comment in l2tp_recv_common()
  (net/l2tp/l2tp_core.c:986-988) says that the outer route is not…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but skb->sk can
  also be a pointer without a reference while an skb waits in…
- [Medium] This problem wasn't introduced by this patch, but
  l2tp_session_del_work() (net/l2tp/l2tp_core.c:1770-1771) unhashes the…
- [Medium] This problem wasn't introduced by this patch, but the receive
  sequencing state of a session is updated both with and without…

--

l2tp: fix use-after-free of the route and device in the reorder queue

An skb that waits in session->reorder_q can outlive the RCU read-side section
that protects its route and receiving device. This commit drops the outer
route and points skb->dev at the loopback device of the tunnel's netns in
l2tp_recv_common(), before the skb is queued.

> diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
> index aec84c8893b6b..f70ff6a9afebf 100644
> --- a/net/l2tp/l2tp_core.c
> +++ b/net/l2tp/l2tp_core.c
> @@ -983,6 +983,12 @@ void l2tp_recv_common(struct l2tp_session *session, struct sk_buff *skb,
>  	L2TP_SKB_CB(skb)->expires = jiffies +
>  		(session->reorder_timeout ? session->reorder_timeout : HZ);
>  
> +	/* The outer route and the receiving device are not refcounted, and
> +	 * can go away while skb waits in reorder_q.
> +	 */

[Severity: Low]
This isn't a runtime problem, but is the comment in l2tp_recv_common()
(net/l2tp/l2tp_core.c) too absolute about the outer route?

The local_input path of ip_route_input_slow() in net/ipv4/route.c only uses
the noref setter when a valid cached route exists:

	rth = rcu_dereference(nhc->nhc_rth_input);
	if (rt_cache_valid(rth)) {
		skb_dst_set_noref(skb, &rth->dst);

When it allocates a new route, it ends with:

	skb_dst_set(skb, &rth->dst);

and the skb then owns a reference. skb_dst_drop() handles both cases, so the
code is fine.

The changelog says "usually not refcounted". Could the comment say that the
outer route may not be refcounted?

> +	skb_dst_drop(skb);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
skb->sk also be a pointer without a reference while the skb waits in
session->reorder_q?

On the L2TP/IP receive path, a TC ingress BPF program can call
bpf_sk_assign() with a SOCK_RCU_FREE socket, for example a bound UDP socket.
The helper in net/core/filter.c takes no reference in that case, and does not
check that the socket matches the packet protocol:

	if (sk_is_refcounted(sk) &&
	    unlikely(!refcount_inc_not_zero_acquire(&sk->sk_refcnt)))
		return -ENOENT;

	skb_orphan(skb);
	skb->sk = sk;
	skb->destructor = sock_pfree;

ip_rcv_core() keeps a prefetched socket, and neither l2tp_ip_recv() nor
l2tp_ip6_recv() steals or orphans it before calling l2tp_recv_common().

With reorder_timeout set and a sequence gap, could this happen?

l2tp_ip_recv()
  l2tp_recv_common()
    l2tp_recv_data_seq()
      l2tp_recv_queue_skb()     skb is held past the RCU section

the assigned socket is closed and freed after a grace period

l2tp_recv_dequeue_skb()
  skb_orphan()
    sock_pfree()
      sk_is_refcounted(sk)      reads the freed socket

The kfree_skb() calls on expiry and purge would reach sock_pfree() as well.
If the memory was reused and SOCK_RCU_FREE appears clear, sock_gen_put() could
also decrement a refcount that the skb does not own.

The UDP encapsulation path looks unaffected, because the UDP receive code
calls inet_steal_sock() first. This comes from reading the code, not from a
reproducer.

Would it make sense to call skb_orphan() here, next to the new
skb_dst_drop(), instead of in l2tp_recv_dequeue_skb()?

> +	skb->dev = tunnel->l2tp_net->loopback_dev;

[Severity: Medium]
Does this change what a socket filter sees for packets that are never held in
reorder_q?

The assignment in l2tp_recv_common() (net/l2tp/l2tp_core.c) comes before the
has_seq check, so it applies to every L2TP data packet. That includes
unsequenced packets, in-order packets and sessions with reorder_timeout == 0.
Those are normally delivered in the same receive context, where the original
device was still valid.

For a PPPoL2TP session socket that is not bound to a PPP channel, the filter
runs before skb->dev is cleared:

pppol2tp_recv()
  sock_queue_rcv_skb()
    sock_queue_rcv_skb_reason()
      sk_filter_reason()        filter reads skb->dev
      __sock_queue_rcv_skb()    sets skb->dev to NULL

convert_bpf_extensions() loads SKF_AD_IFINDEX and SKF_AD_HATYPE through
skb->dev, and bpf_convert_ctx_access() does the same for __sk_buff->ifindex.
A filter that accepts or drops on one of these would now always see the
values of lo, and its verdict could silently change.

__sk_buff->ingress_ifindex is read from skb->skb_iif, which is not changed
here, so it would still report the original interface and disagree with
ifindex.

The changelog says that skb->dev is replaced and that a filter can read it,
but not that the filter-visible value changes, or that it changes for packets
that are never held.

Could the replacement be limited to packets that are really held, or could
the changelog describe this change?

> +
>  	/* Add packet to the session's receive queue. Reordering is done here, if
>  	 * enabled. Saved L2TP protocol info is stored in skb->sb[].
>  	 */

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can an
skb queued from here be leaked when the session is being deleted?

l2tp_session_del_work() in net/l2tp/l2tp_core.c does not wait for receivers
that already hold a session reference:

	l2tp_session_unhash(session);
	l2tp_session_queue_purge(session);

With reorder_timeout set, could this sequence occur?

CPU0
l2tp_udp_encap_recv()
  looks up the session and takes a reference
  l2tp_recv_common()

CPU1
l2tp_session_del_work()
  l2tp_session_unhash()
  l2tp_session_queue_purge()

CPU0
    l2tp_recv_data_seq()
      l2tp_recv_queue_skb()     skb with ns != session->nr
    l2tp_recv_dequeue()         leaves the skb on reorder_q
  l2tp_session_put()            drops the last reference
    l2tp_session_free()

l2tp_session_free() puts the tunnel, calls kfree_rcu() on the session and
drops the module reference, but it does not drain reorder_q. The skb would
then be lost. l2tp_ip_recv() and l2tp_ip6_recv() look the same in this
respect.

Would purging reorder_q in l2tp_session_free(), or waiting for a grace period
between the unhash and the purge, close this?

[Severity: Medium]
This is also a pre-existing issue and was not introduced by this patch, but
is the receive sequencing state of the session properly serialized when two
CPUs receive packets for the same session?

l2tp_recv_dequeue() in net/l2tp/l2tp_core.c updates session->nr and
session->reorder_skip under reorder_q.lock:

	if (session->reorder_skip) {
		session->reorder_skip = 0;
		session->nr = cb->ns;

l2tp_recv_dequeue_skb() updates session->nr after that lock was dropped:

	session->nr++;
	session->nr &= session->nr_max;

l2tp_seq_check_rx_window() and l2tp_recv_data_seq() also use nr, nr_oos,
nr_oos_count and reorder_skip with no lock.

If CPU0 is in the nr++ and mask sequence while CPU1 finds an expired skb and
assigns session->nr = cb->ns, can one of the two updates be lost? In-sequence
packets would then stall in reorder_q until they expire.

Can packets also be delivered out of order, if CPU1 delivers ns=N+1 after
CPU0 has incremented nr, but before CPU0 has called recv_skb() for ns=N?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229015131.152-1-sbfmt06%40gmail.com
