Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654167;
	b=3ntsEdFlpk5nJvtCtTAaJ8XWs4HVv9NskNGtd42nI9DiPqT7DxspO0YXtzqAK4DV7JiT
	 eilzp1FH+3epZDFhnIRaXo+RJeoLGBKx4QfZEEedj6HDJIU3CgueeokMHLVOTafO3NLTg
	 cztXxrBFCN9zolpzARYc8IcXQPbLzKXYltLw2GuZnDNPQAj5LbocVLCpH+yJ5hjt015k2
	 T4iPhhfFmrkbnSNLqR6EH2gMTx/lNtUjyBfMnRszSTX6nWJidcJn6WCzN3SJyC/e5jWnV
	 BMUWWlEpqBXmgwoTwXf8F/2Wl5bW4YOkj38Cuch/tep8QLLDPPH96nW/3g9ZvxGVBLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654167;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qKn1OILo9JY9E4DBuk8DLowmwQzN4+LYQi6rdgcvRj0=;
	b=PZ2yCVA0Hkt/8OwRgXv4HAoVvvaKzcqichMy1Qw9GGa5TAPzZFJjyiaUudQZ/gQuieFG
	 W6FYB8Revm2fWVKGUPUxMhwa7Dg22Z5/axcyn/YAUh9ijl3Q80fkOZPVDx9owqvFM0w9g
	 dtFClgn/C7bQvS01VWkVSMYM21kDiINrlykKLb1AOZc2BBMTS9OTQptGZEwb5NPIUMzV0
	 /rU/Wdt8AuaZ73zU0jYfggxhUVfWpE1FZe+jR6dvqoVJxQOnSSMqJEKhkk6gKAtPXZRnK
	 O0qOj/Z9ftxc2NVURbpMdNZQnjwOsVEl4p47NhZTp82UFczJlCsEWVlz5RM4kSZaN1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm8l8jVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23B3606A68B;
	Wed, 30 Dec 2026 18:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm8l8jVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03AB51F000C2;
	Wed, 30 Dec 2026 18:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798654166;
	bh=qKn1OILo9JY9E4DBuk8DLowmwQzN4+LYQi6rdgcvRj0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dm8l8jVS+Ndr6o1dKtxriABdihdH9aJymdyuLUXGrZdVdbM27l+87QHbNtsfyRlvQ
	 r/Sy0DWvlBqtXI3YnU/ndXy1nSJUkZ7e3ps5DUH+CbkrXGFVWpwHND6opkx0QvKg/j
	 fEsCCdKUIK2GVc9sQJ9BV8IgxsAnbk3W+TLFNLeVg30DKGJx1gsn1gSCQfdDJKZp0m
	 ye/mqJ1P0UM4YsU3AMzX9TmiO6bRXYDgm02CJqbokt/tWk259IKuNL04R3XwVsrsf+
	 4w/Jy+YxiHlbWx/hwrkNJdLzPm44b5wjC1LZEBrMBuqnNcKlZMpNOn0upRK29bbpzX
	 eE14//s2UNpaw==
Subject: Re: [PATCH net] l2tp: fix deadlock when a tunnel is routed over l2tp
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 18:09:25 +0000
Message-ID: <179865416550.2435140.10234305588132833103@kernel.org>
In-Reply-To: <20261228083846.631-1-sbfmt06@gmail.com>
References: <20261228083846.631-1-sbfmt06@gmail.com>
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

Critical: 1 · High: 2 (1) · Medium: 3 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] l2tp_xmit_queue() evaluates l2tp_sk_is_v6(sk) a second time
  after the socket lock is dropped, to choose between ip6_xmit() and…
- [High] The recursion check added to l2tp_xmit_core() does not stop the
  loop described in the changelog when the l2tpeth devices use their…
- [High] The changelog says that two tunnels routed over each other could
  deadlock between two CPUs.
- [Medium] Moving the route lookup into l2tp_route() silently changes how
  route failures are reported.
- [Medium] Socket fields that must match the route computed under the
  lock are read again after the lock is released.
- [Medium] l2tp: unconditional flowi and LSM hook on cached-route fast
  path

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the new
  l2tp_route_v4() and l2tp_route_v6() still use __sk_dst_check(), which…
- [Medium] This problem wasn't introduced by this patch, but
  l2tp_route_v6() rebuilds an incomplete IPv6 routing key on a dst cache…
- [Medium] This problem wasn't introduced by this patch, but
  l2tp_xmit_queue() reports a dropped packet as sent when IP output…
- [Medium] This problem wasn't introduced by this patch, but session->ns
  is read, incremented and masked in l2tp_build_l2tpv2_header() and…

--

l2tp: fix deadlock when a tunnel is routed over l2tp

This patch routes the packet in l2tp_xmit_core() under the tunnel socket
lock, then drops the lock before passing the packet to IP. This avoids the
self-deadlock when the tunnel peer is reached over another session of the
same tunnel. It also applies the recursion limit used by the other IP
tunnels.

> An unprivileged user can set this up in a user and network namespace, and
> hang all CPUs by using one tunnel per CPU. Two tunnels which are routed
> over each other could also deadlock between two CPUs.

[Severity: High]
Is the two-tunnel, two-CPU deadlock still reachable for PPPoL2TP sessions?

In drivers/net/ppp/ppp_generic.c, __ppp_xmit_process() takes ppp->wlock and
ppp_push() takes pch->downl. Both are held across the channel transmit:

ppp_start_xmit()
  ppp_xmit_process()
    __ppp_xmit_process()            takes ppp->wlock
      ppp_push()                    takes pch->downl
        chan->ops->start_xmit()
          pppol2tp_xmit()
            l2tp_xmit_skb()
              ip_queue_xmit() or ip6_xmit()

pppol2tp_connect() sets po->chan.direct_xmit = true, so the ppp device is
noqueue and a nested transmit enters the next ppp device synchronously.

If the peer of ppp0's tunnel is routed via ppp1, and the peer of ppp1's
tunnel is routed via ppp0:

CPU0 sends on ppp0                  CPU1 sends on ppp1
  holds ppp0->wlock                   holds ppp1->wlock
  spins on ppp1->wlock                spins on ppp0->wlock

The xmit_recursion->owner == current check in ppp_xmit_process() only
catches re-entry on the same CPU. The new dev_recursion_level() check does
not trigger either, because each CPU is only a few levels deep.

The PPP locks predate this patch, but should the changelog say that this
case remains, or can it be handled as well?

> diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
> index aec84c8893b6b..fdf5e6381ac38 100644
> --- a/net/l2tp/l2tp_core.c
> +++ b/net/l2tp/l2tp_core.c
> @@ -1214,19 +1214,92 @@ static int l2tp_build_l2tpv3_header(struct l2tp_session *session, void *buf,
>  	return bufp - optr;
>  }

[Severity: Medium]
This is a pre-existing issue, but can two CPUs transmitting on the same
session with send_seq enabled emit duplicate sequence numbers here?

l2tp_build_l2tpv3_header() updates session->ns with separate plain
operations:

	l2h = 0x40000000 | session->ns;
	session->ns++;
	session->ns &= 0xffffff;

l2tp_build_l2tpv2_header() does the same with a 0xffff mask.

l2tp_xmit_core() calls both builders before spin_lock_nested(), so nothing
serialises the update. l2tp_eth sets dev->lltx = true, so with a noqueue
qdisc two CPUs can get here for one session. pppol2tp_sendmsg() can also run
concurrently with pppol2tp_xmit().

> -/* Queue the packet to IP for output: tunnel socket lock must be held */
> -static int l2tp_xmit_queue(struct l2tp_tunnel *tunnel, struct sk_buff *skb, struct flowi *fl)
> +#if IS_ENABLED(CONFIG_IPV6)
> +static int l2tp_route_v6(struct sock *sk, struct sk_buff *skb, struct flowi6 *fl6)
> +{

[ ... ]

> +	fl6->saddr = np->saddr;
> +	fl6->flowlabel = np->flow_label;
> +	fl6->flowi6_oif = sk->sk_bound_dev_if;

[Severity: Medium]
This isn't a bug introduced by this patch, since inet6_csk_route_socket()
built the same reduced key, but is this IPv6 routing key complete enough for
a userspace-provided datagram socket?

ip6_datagram_flow_key_init(), which is used when the socket is connected,
includes the traffic class:

	fl6->flowlabel = ip6_make_flowinfo(np->tclass, np->flow_label);

It also takes the output interface from sticky_pktinfo, mcast_oif and
ucast_oif. l2tp_route_v6() uses only np->flow_label and sk_bound_dev_if.

After setsockopt(IPV6_TCLASS) calls sk_dst_reset(), the next transmit does a
new lookup with this key. fib6_rule_match() compares ip6_dscp(fl6->flowlabel)
with the rule, so a DSCP rule that matched at connect time no longer matches.

Can the packet then take a different route, while l2tp_xmit_queue() still
sends it with inet6_sk(sk)->tclass?

[ ... ]

> +	dst = __sk_dst_check(sk, np->dst_cookie);

[ ... ]

> +	rt = dst_rtable(__sk_dst_check(sk, 0));

[Severity: Medium]
Does this now do the full route lookup setup for every packet, even when
the cached route is still valid?

l2tp_route_v4() calls inet_sk_init_flowi4() before __sk_dst_check().
l2tp_route_v6() likewise clears and fills the whole flowi6 and calls
security_sk_classify_flow() before it looks at the cached dst.

Before this patch, __ip_queue_xmit() and inet6_csk_xmit() checked the
cached dst first, and only built the flow and called the LSM hook when
that check failed.

On a cache hit most of this work is unused. __ip_queue_xmit() only takes
saddr and daddr from the flowi4, and ip6_xmit() does not use
flowi6_oif, flowi6_mark, flowi6_uid or flowi6_secid here.
security_sk_classify_flow() only fills in flowic_secid, but with SELinux
enabled it costs an out-of-line hook call and a dereference of
sk->sk_security for each packet.

All of this runs with sk->sk_lock.slock held. Every CPU that sends over
the tunnel takes that lock, so this adds to the hold time in the transmit
hot path.

As the flow is on the stack now, some fields do have to be set on a cache
hit as well: the addresses, including the source-route case for the IPv4
daddr, and for IPv6 also the protocol, flow label and ports, which
ip6_make_flowlabel() may hash.

Could __sk_dst_check() come first, with the remaining setup and
security_sk_classify_flow() done only when a new lookup is needed? Or is
there a reason to build the complete flow each time?

[ ... ]

> +/* Route the packet to the tunnel peer. The tunnel socket lock must be held, it
> + * protects the cached route. The caller must stay in the same RCU read-side
> + * critical section until the packet is sent.
> + */

[Severity: High]
This is a pre-existing issue, but does the tunnel socket lock really protect
the cached route for UDP tunnel sockets, as the new comment says?

udp_sendmsg() on a connected socket calls sk_dst_check() and sk_dst_set()
without the socket lock. ip6_sk_dst_lookup_flow() also calls sk_dst_check()
on the IPv6 UDP transmit path.

l2tp_route_v4() and l2tp_route_v6() use __sk_dst_check(), which clears the
cache with a plain store and then releases the dst it read earlier:

	RCU_INIT_POINTER(sk->sk_dst_cache, NULL);
	dst_release(dst);

If a route change makes the cached dst obsolete, can this happen?

CPU0 l2tp_route_v4()                CPU1 udp_sendmsg() on the tunnel fd
  __sk_dst_check()
    reads obsolete dst D
                                      sk_dst_check()
                                        sk_dst_reset()
                                          xchg() removes D
                                          dst_release(D)
    sk_dst_cache = NULL
    dst_release(D)

That would drop the single reference owned by the cache twice. The plain
store can also overwrite a dst that udp_sendmsg() has just installed, which
would leak that dst reference.

The old code had the same race through ip_queue_xmit() and inet6_csk_xmit().
The notes below the changelog also mention a separate patch, "l2tp: fix
double dst_release() on sk_dst_cache race".

Could the comment at least avoid documenting a locking rule that does not
hold for UDP sockets?

[ ... ]

> +static int l2tp_xmit_queue(struct sock *sk, struct sk_buff *skb, struct flowi *fl)
>  {
>  	int err;
>  
>  	skb->ignore_df = 1;
> -	skb_dst_drop(skb);
> +	dev_xmit_recursion_inc();
>  #if IS_ENABLED(CONFIG_IPV6)
> -	if (l2tp_sk_is_v6(tunnel->sock))
> -		err = inet6_csk_xmit(tunnel->sock, skb, NULL);
> +	if (l2tp_sk_is_v6(sk))

[Severity: Critical]
Can this second l2tp_sk_is_v6(sk) check give a different answer than the one
in l2tp_route()?

l2tp_route() picks the dst type and the member of fl to initialise while the
socket lock is held. l2tp_xmit_queue() repeats the check after the lock has
been dropped.

For a userspace-provided AF_INET6 UDP tunnel socket, a concurrent connect()
can switch sk->sk_v6_daddr between a v4-mapped and a native IPv6 address in
that window:

CPU0 l2tp_xmit_core()               CPU1 connect()
  l2tp_route()
    l2tp_route_v4()
      attaches a struct rtable
  spin_unlock()
                                      __ip6_datagram_connect()
                                        sk->sk_v6_daddr = *daddr;
  l2tp_xmit_queue()
    l2tp_sk_is_v6() is now true
    ip6_xmit()

__ip6_datagram_connect() stores the new address before it validates the
route, so a connect() that later fails also opens this window.

ip6_xmit() then calls ip6_dst_idev(), which casts the dst unconditionally:

	return dst_rt6_info(dst)->rt6i_idev;

Does this read past the end of the rtable, with IP6_INC_STATS() then using
the result as a struct inet6_dev pointer? ip6_xmit() would also read
addresses from an on-stack flowi that was only initialised as a flowi4.

In the other direction, __ip_queue_xmit() would treat a struct rt6_info and a
flowi6 as an rtable and a flowi4.

Commit b954f94023dc ("l2tp: fix races with ipv4-mapped ipv6 addresses") fixed
the same type confusion, and its changelog has a KASAN splat in
ip6_dst_idev() called from ip6_xmit(). Before this patch both checks ran
under the socket lock.

Could the family be evaluated once under the lock and passed down, or be
taken from skb_dst(skb)->ops->family?

> +		err = ip6_xmit(sk, skb, &fl->u.ip6, READ_ONCE(sk->sk_mark),
> +			       rcu_dereference(inet6_sk(sk)->opt),
> +			       inet6_sk(sk)->tclass, READ_ONCE(sk->sk_priority));
>  	else
>  #endif
> -		err = ip_queue_xmit(tunnel->sock, skb, fl);
> +		err = ip_queue_xmit(sk, skb, fl);

[Severity: Medium]
Can the values read here be inconsistent with the route that was computed
under the lock?

For IPv6, l2tp_route_v6() uses np->opt and sk->sk_mark under the lock. The
call above reads opt and sk_mark again after the lock is dropped, together
with tclass, which is a plain read without READ_ONCE().

For IPv4, ip_queue_xmit() and __ip_queue_xmit() read inet->tos,
inet->inet_opt, inet->inet_daddr and sk->sk_mark, also without the lock now.

A setsockopt() or connect() on another CPU can change these in between. For
example, with an IPv4 source-route option:

CPU0 l2tp_xmit_core()               CPU1 setsockopt(IP_OPTIONS)
  l2tp_route_v4()
    inet_sk_init_flowi4()
      daddr = ip4_opt->opt.faddr
  spin_unlock()
                                      removes inet->inet_opt
  l2tp_xmit_queue()
    __ip_queue_xmit()
      inet_opt is NULL

Would this packet be addressed to the intermediate hop without the
source-route option?

Before this patch, all of these reads were done with the lock held and the
socket not owned by the user.

> +	dev_xmit_recursion_dec();
>  
>  	return err >= 0 ? NET_XMIT_SUCCESS : NET_XMIT_DROP;
>  }

[Severity: Medium]
This isn't a bug introduced by this patch, but does this return expression
report some dropped packets as sent?

NET_XMIT_DROP is a positive value. When the qdisc of the underlying device
drops the packet, for example in __dev_xmit_skb():

	kfree_skb_reason(skb, SKB_DROP_REASON_QDISC_BURST_DROP);
	return NET_XMIT_DROP;

__ip_queue_xmit() and ip6_xmit() pass that value back, and the err >= 0 test
turns it into NET_XMIT_SUCCESS.

l2tp_xmit_skb() then increments tx_packets and tx_bytes instead of tx_errors,
and l2tp_eth_dev_xmit() calls dev_dstats_tx_add().

> @@ -1239,9 +1312,18 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns

[ ... ]

> +	/* Each nested tunnel uses more of the kernel stack */
> +	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
> +		net_crit_ratelimited("%s: dead loop on tunnel, fix it urgently!\n",
> +				     tunnel->name);
> +		kfree_skb_reason(skb, SKB_DROP_REASON_RECURSION_LIMIT);
> +		return NET_XMIT_DROP;
> +	}

[Severity: High]
Does this check stop the loop from the changelog when the l2tpeth devices use
their default qdisc? l2tp_eth_dev_setup() does not set IFF_NO_QUEUE, so a
real qdisc is attached by default.

Take sessions l2tpeth0 and l2tpeth1 in one tunnel, with the tunnel peer
routed via l2tpeth1. When the packet reaches l2tpeth1 for the second time,
that device's qdisc is already running further up the stack:

__qdisc_run() for l2tpeth1
  l2tp_eth_dev_xmit()
    l2tp_xmit_core()
      l2tp_xmit_queue()             recursion level goes up
        __dev_queue_xmit() to l2tpeth1
          __dev_xmit_skb()
            qdisc already running: enqueue, return success
      l2tp_xmit_queue()             recursion level goes down
  dequeues the same packet and sends it again

The nested transmit is queued rather than recursing, so the level unwinds on
each pass. When the quota is used up, NET_TX softirq continues from level 0.

Can one packet then circulate indefinitely without the level ever exceeding
IP_TUNNEL_RECURSION_LIMIT? Each pass adds a new IP header with a fresh TTL,
so the TTL does not end the loop either.

ignore_df is set and the outer IPv4 header is sent without DF, so the packet
is also fragmented once it outgrows the MTU. Would each fragment then loop
separately until the qdisc limit is reached?

This would replace the deadlock with a softirq loop that does not end by
itself.

[ ... ]

> @@ -1328,12 +1403,22 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
>  		break;
>  	}
>  
> -	ret = l2tp_xmit_queue(tunnel, skb, &inet->cork.fl);
> +	if (l2tp_route(sk, skb, &fl))
> +		goto drop_unlock;

[Severity: Medium]
Is the change in how route lookup failures are reported intended?

For IPv4 tunnels, __ip_queue_xmit() used to handle a failed lookup like this:

	IP_INC_STATS(net, IPSTATS_MIB_OUTNOROUTES);
	kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);

For IPv6 tunnels, inet6_csk_xmit() did this:

	WRITE_ONCE(sk->sk_err_soft, -PTR_ERR(dst));
	sk->sk_route_caps = 0;
	sk_skb_reason_drop(sk, skb,
			   SKB_DROP_REASON_IP_OUTNOROUTES);

Now l2tp_route_v4() and l2tp_route_v6() only return the error, and
l2tp_xmit_core() discards it and calls kfree_skb().

When the tunnel peer has no route, this means:

- IpOutNoRoutes is no longer incremented for IPv4 tunnels
- the drop reason becomes SKB_DROP_REASON_NOT_SPECIFIED for both families
- sk_err_soft and sk_route_caps are no longer updated for IPv6 tunnels

l2tp_ip_sendmsg() still counts the same failure in IPSTATS_MIB_OUTNOROUTES.

Could the previous accounting and drop reason be kept, or the change be
mentioned in the changelog?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228083846.631-1-sbfmt06%40gmail.com
