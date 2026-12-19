Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717471;
	b=0OssBQwzvXUxu1/7kJLAsJeL3jy7C8oCBAAuo4o4bKwl9NLy9K+Cv9qvamg/zYBQyuFS
	 tfUe/UTiFntkw6ySrrsGftBcvRMCeEKMh5b/6Irv61+1T94EAcqRiGx0bnGyZNJn6v7hI
	 xYtZnyO6xF+R491GqQdV8FyLErKGlkgReTmDt6prw+L3UhbdhkIAb83yKYTE4jf+X/FW6
	 Tag8yc8ryu+5qsfgJpYfhlC0KigJZDklCnoZ9ECG8kJpJWUw5MAzLo4zbfR24zRrYoSqA
	 MSzf2H55P8jC+i6DB7wfeHxyTcwZYWq4TcngjK7b8ex/NA3+jw9PbNWde5fbra9IccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0JUKYGu3IFyJ+k0T6T8/Jqk28QfKeJ7a8KBbgZP1uiI=;
	b=CpwRP7uDSY94frCDYl2pLxfw3YjJTh2LE7e5DjTn/3YgWShKfSS+F7jBjRcxjOUBD81V
	 thFirOvFHEMNHlvLFFnUk3OpQCxFBzqN0PbbDUUhPskoXj9GTj/Qhn9U+3vc7rBo1Q5yg
	 3XGMVfhAMe7CGIfpvxRj7IPJuUfPJSn0sDJKhzejxPlb9DSqu07wwkP+lJ2WgJK7Sbjz2
	 tD421dUVA/CoXf9YSxm+mZwiY/wlv8sNDgZc5kqZCwgDaqlzaOW+yjsNVPMFfD6ORdDU6
	 +P/DRDV6F395sWnv4RVFeMr1ls1XITJ4OMPRAYSBFL+y+rwBpYpqjBn5XA8JL03Z2lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N2j6/RIS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A380A606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2j6/RIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05FCB1F000DB;
	Sat, 19 Dec 2026 21:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717471;
	bh=0JUKYGu3IFyJ+k0T6T8/Jqk28QfKeJ7a8KBbgZP1uiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N2j6/RISg87jKWJL7Q1MmM1a8FXHNIUDRzLb0XqEWNcTKzFuJriGkA+Hfa1maAJ14
	 kJzMcAvJCG6C1BYIjEB1RdnMT5C7TiPkwIT7/XydzJb6e4/i2pJl+DpFscpbZjL93x
	 NPa7o4k+/y4Jw9RjRwzH1S6obPselawSJXJ/9dr6d0gGH6EGhMgtvulEK4WLZkNpwm
	 TVjmGSl96IbCyvNGCIBZtkwEROGt/MwuWP8lM8Ti1DGgQeveb2Nolj3Asr8BN4llTC
	 CYtg4eUrvZsz3r7woUgid57bytJbMslvachvdvfL9gGA638D4kDOeZQTU61k0Xloa1
	 7lHXw4xsNFjcQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 4/4] tcp: fix IPv4/IPv6 type confusion on receive
Date: Sat, 19 Dec 2026 16:57:47 -0500
Message-ID: <20261219215722.2886974-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219215722.2886974-1-sashal@kernel.org>
References: <2026121949-freestyle-wielder-23be@gregkh>
 <20261219215722.2886974-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Juan Agustin Niccolini <juanagusnicco@gmail.com>

[ Upstream commit e84bb99b8176a962ac79f64540e25c23efbb72e5 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/ip_input.c  | 7 ++++++-
 net/ipv6/ip6_input.c | 5 ++++-
 net/ipv6/tcp_ipv6.c  | 6 ++++++
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/ip_input.c b/net/ipv4/ip_input.c
index c74886b1f4453..ab92dcfe4a301 100644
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
index 6dc1211eade6a..1a448234685e4 100644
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
index 06e4e4be4177b..c53ebcae17f4e 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1791,6 +1791,12 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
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
-- 
2.53.0

