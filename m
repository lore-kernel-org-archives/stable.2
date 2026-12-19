Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720417;
	b=igZq00GQ2jfS12NyeZLtYysd+UQi6NH+g451bfr2c/el9ZPKyNiDY/1wHdaEgZuhDRrF
	 dfTX1FSco42sOJcFpZBj72yZqWF7mCj+CLI22BrZOU2FNnG/qy4TxAHnClgpy7SaZnH7l
	 HmteNvSDGv6fXP9LZK8yXrB1K1yUDWQWGuYfJ9kheShWfI+tO7UurHafRxtC1mPqAC639
	 843fxV4+fuRSL5j43QhXqeQ3JDTAPdUOQeNBoHf26aV0L9SVOO1nPIcgHdhKXDBNRarfI
	 +ww+GQyTEHQmb1fcqr3YKX9WLTEQ1cDfwptZRuovm+XdewOW9knffGO7efJoIZPsNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LUMF7p8fOefBNaMK20iEdwO7UN0LVuhKaQ5wLIiiWWA=;
	b=adVAHQ7anLMbTIsDmiMnXYa2+PGS1aT+HBHB4BT2qBqe2BBbwoKnWZ5blbRnKuWPmS5F
	 XyEaI0eoNndXP+tjvv+X350CepxVeDl9U0BdABen+ARE+r76qg4V4kWzxI3+u3RE4Aykf
	 0Lch1KRiVoygPu6jGFG6DaB8MAb1Po72M6zfBrsjaiilmRBsJkIPBosinftLKawOq8M64
	 CR9sWhcij3/jrFPUb5+XmL+/MfzyeWWDHDS9eL1FdwNUWmtrH3DyiAbhy8k+MhjfuVQdG
	 IvOkMPrWN8W5Y4eUJVFnnKD07ISlxRhmm3MyFpGL3sVd7gJS60511t8D5HMbtTUV2cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBa7TmoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AB5606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBa7TmoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BFA71F000D9;
	Sat, 19 Dec 2026 22:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720416;
	bh=LUMF7p8fOefBNaMK20iEdwO7UN0LVuhKaQ5wLIiiWWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bBa7TmoS95AHaaDbsRskLllMcU+mF+OMZ69rWa6/d4djuR9phOS7V/auzO59UtRRC
	 oN56y9Rdw5TqPsSr+yXY8LX98MZPsokrab8g06lAfu5qmfhiAPCvkGSA7cxOJSkTY0
	 GqPJUzXEG31uc11rqOve2P4f6eKpTaioT4rPH3kaeUSxHwe5Nr2AgZqbfGvSWUlAxv
	 xLmGy5rHkcaLdecNkpMmL2vO59znG2faxNI6UtQaORtWTjqi9SWumcd8a/psSkH21w
	 f6jEfpy7O8cZ6ufYv4qxNK0BSM6nzymk23JroCSIQxGugQGTR3afeh/TvfuWf+KGMv
	 ss/6oknbb6acQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] tcp: fix IPv4/IPv6 type confusion on receive
Date: Sat, 19 Dec 2026 17:46:55 -0500
Message-ID: <20261219224628.2986038-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121950-tremble-whooping-20d1@gregkh>
References: <2026121950-tremble-whooping-20d1@gregkh>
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
[ sashal: Adjusted patch context for the original early demux locations and the explicit hash table argument to __inet6_lookup_skb(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_ipv4.c |  7 ++++++-
 net/ipv6/tcp_ipv6.c | 11 ++++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 6a5660cece2bd..9cfbfbc60beaa 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -2031,8 +2031,13 @@ int tcp_v4_early_demux(struct sk_buff *skb)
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
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 2a7c7660240dc..04a0a8e2d7850 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1768,6 +1768,12 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
 	th = (const struct tcphdr *)skb->data;
 	hdr = ipv6_hdr(skb);
 
+	if (unlikely(ipv6_addr_v4mapped(&hdr->saddr))) {
+		__IP6_INC_STATS(net, NULL, IPSTATS_MIB_INHDRERRORS);
+		drop_reason = SKB_DROP_REASON_IP_INHDR;
+		goto discard_it;
+	}
+
 lookup:
 	sk = __inet6_lookup_skb(net->ipv4.tcp_death_row.hashinfo, skb, __tcp_hdrlen(th),
 				th->source, th->dest, inet6_iif(skb), sdif,
@@ -2024,8 +2030,11 @@ void tcp_v6_early_demux(struct sk_buff *skb)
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
-- 
2.53.0

