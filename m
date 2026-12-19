Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688457;
	b=DqheMdMTIiuE6ig431RG7xrttQIx85PpzOwikq87+d/EHsaXNVnXVMiUu93gd6tnfdRn
	 zHrh/7qoUYw8458+vJAh93+UVGFmaJIzZ8IrB3GRJV3PVzdvCxUpX8UWTQlRhKU7VbCLE
	 JLC7xKzIDaNxobfV0jnOTrzVooautUFcK7nxQ72z7ES/yjjSr6Sg+iens4jYTnIaxajDR
	 zQ8tRXWv1h43qeXiPQ+Y31obdbSpxiXDvikhqoRPLYJupnpdxlEfFFwEusbB1LaYB8bcC
	 J/EWEM4Z03Gqjgrp6dz804o+JMqi+EPFBNNQbKGQUQ2SPpZHYdAK72tiyqAgSGciL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688457;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rOICuRPt0Dwv+RsCKgCc2dtZtRhzf6m7696QwKJitvM=;
	b=zeHKGSjRf1UKLu2byvXWx5S5VlCqb2Jn2yvaLZRF54OlRcT+u+sq9FrtNci5/+zB8sj3
	 YxNnNKoZN0zPr5cGFj7JiQ7QS4/25b7EU5zJTI1UV4EmJc3fIsHwHBNKMba4m9xeHj5yD
	 0UjCFzuRwtU1IHf0km1Z26v/IMdS/MarQ1LR7UdXSQS/SgxfsO+UDm9CNLl8l2kwyFzlM
	 n0OZjGcgTzDFSdiQ4VfK5fWak7emlOu4BiXaktqZvli+Ri/YKPMYJXFjvMnADE3lUYMYU
	 MMklK+VmDuULc8sn0bCIwMMM/1W4dISh2PvwLPSbbg+1W+N119RCX8PQykrNyCwo5Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eh6JZ/Dh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A3A606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eh6JZ/Dh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C4C91F000D9;
	Sat, 19 Dec 2026 13:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688456;
	bh=rOICuRPt0Dwv+RsCKgCc2dtZtRhzf6m7696QwKJitvM=;
	h=Subject:To:Cc:From:Date;
	b=eh6JZ/DhZAd2vx5Kf3EcP4eCQYX+Ltw6MKQK21oNaqMR1yyOJpSMYAZxlavoAsj3r
	 TIIhDDg6AjLGmuyVdYp9hRqZWFeTTor8tPSjgx/ak1J/0ucGH2y4P3y6nFITL84MEt
	 lrHW5p5oUt2N0WalAJdwr08qkHbVspga7ImrnWCY=
Subject: FAILED: patch "[PATCH] tcp: fix IPv4/IPv6 type confusion on receive" failed to apply to 6.12-stable tree
To: juanagusnicco@gmail.com,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:44:50 +0100
Message-ID: <2026121950-tremble-whooping-20d1@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x e84bb99b8176a962ac79f64540e25c23efbb72e5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121950-tremble-whooping-20d1@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e84bb99b8176a962ac79f64540e25c23efbb72e5 Mon Sep 17 00:00:00 2001
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Sun, 13 Dec 2026 01:54:47 -0500
Subject: [PATCH] tcp: fix IPv4/IPv6 type confusion on receive

tcp_v6_early_demux() attaches the found socket's cached input route
without checking its family. A v4-mapped socket caches an IPv4 route
and is hashed by its IPv4 tuple, so an IPv6 packet from ::ffff:R to
::ffff:L whose IPv6 hash collides with that hash gets the rtable and is
passed to ip_local_deliver(). Later packets in the same receive list to
that destination inherit the route through the route hint, so IPv4 code
parses IPv6 headers chosen by the sender.

A follower that IPv4 sees as the final ACK of an IPv4 handshake on a
dual-stack listener creates an IPv6 child that ends up holding an IPv4
route. Its next transmit reads rt6i_idev past the object and increments
a per-CPU counter through the value read:

  BUG: KASAN: slab-out-of-bounds in ip6_xmit+0x141/0x1020
  Read of size 8 at addr ff110000127e36d0 by task python3/265

Two followers that IPv4 reassembles into a datagram shorter than the
IPv6 transport offset make skb->len wrap: an ICMP port unreachable then
quotes 511 bytes from past the received frame to an address the sender
chooses. Others reach BUG() in __skb_pull() or a NULL pointer
dereference in ipv6_dup_options().

The sender must be on the same link and find a colliding tuple. Without
the hash keys that is about 2^32 candidates, and a half-open ICMPv6
probe serves as an oracle that tests each one without completing a
connection. Once a colliding tuple is found, a sender can use it as
many times as they want.

A local user who can create a user namespace can skip the search: the
order of /proc/net/tcp, /proc/net/tcp6 and the tcp_metrics dump gives
away the keys of its own network namespace. That leak is out of the
scope of this fix.

tcp_v4_early_demux() can likewise attach an IPv6 route to an IPv4
packet when ip6_dst_check() ignores the cookie.

Without early demux, the same packets still reach tcp_v6_rcv() when
::ffff:L is routed locally, as with a transparent proxy's local ::/0
table or in a user's own network namespace. The established lookup then
hands them to the v4-mapped socket or its request: a backlogged segment
is processed by tcp_v4_do_rcv(), and an ACK completing an IPv4 request
takes the IPv6 branch of tcp_v6_syn_recv_sock().

Fix early demux like commit 5636e6732056 ("udp: do not use a
cross-family sk_rx_dst in early demux"): only use the cached route if
its family matches the packet. Drop TCP segments with a v4-mapped source
in tcp_v6_rcv(): tcp_v6_conn_request() already refuses them on a SYN,
so no IPv6 connection can have such a peer.

Fixes: 41063e9dd119 ("ipv4: Early TCP socket demux.")
Fixes: c7109986db3c ("ipv6: Early TCP socket demux")
Fixes: dcc32f4f183a ("ipv6: weaken the v4mapped source check")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Link: https://patch.msgid.link/20261213065447.56333-1-juanagusnicco@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/ipv4/ip_input.c b/net/ipv4/ip_input.c
index c74886b1f445..ab92dcfe4a30 100644
--- a/net/ipv4/ip_input.c
+++ b/net/ipv4/ip_input.c
@@ -354,8 +354,13 @@ static int tcp_v4_early_demux(struct sk_buff *skb)
 		if (sk_fullsock(sk)) {
 			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
 
-			if (dst)
+			/* IPv6 sockets carry LOOPBACK4_IPV6 as their IPv4
+			 * addresses, so one can be found here with an IPv6 dst.
+			 */
+			if (dst && dst->ops->family == AF_INET)
 				dst = dst_check(dst, 0);
+			else
+				dst = NULL;
 			if (dst &&
 			    sk->sk_rx_dst_ifindex == skb->skb_iif)
 				skb_dst_set_noref(skb, dst);
diff --git a/net/ipv6/ip6_input.c b/net/ipv6/ip6_input.c
index 6dc1211eade6..1a448234685e 100644
--- a/net/ipv6/ip6_input.c
+++ b/net/ipv6/ip6_input.c
@@ -76,8 +76,11 @@ static void tcp_v6_early_demux(struct sk_buff *skb)
 		if (sk_fullsock(sk)) {
 			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
 
-			if (dst)
+			/* An IPv6 socket can cache an IPv4 dst. */
+			if (dst && dst->ops->family == AF_INET6)
 				dst = dst_check(dst, sk->sk_rx_dst_cookie);
+			else
+				dst = NULL;
 			if (dst &&
 			    sk->sk_rx_dst_ifindex == skb->skb_iif)
 				skb_dst_set_noref(skb, dst);
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 4ffb91952f6c..2f13d4f0f511 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1777,6 +1777,12 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
 	th = (const struct tcphdr *)skb->data;
 	hdr = ipv6_hdr(skb);
 
+	if (unlikely(ipv6_addr_v4mapped(&hdr->saddr))) {
+		__IP6_INC_STATS(net, NULL, IPSTATS_MIB_INHDRERRORS);
+		drop_reason = SKB_DROP_REASON_IP_INHDR;
+		goto discard_it;
+	}
+
 lookup:
 	sk = __inet6_lookup_skb(skb, __tcp_hdrlen(th),
 				th->source, th->dest, inet6_iif(skb), sdif,

