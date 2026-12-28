Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478116;
	b=Ysklq/FpHqmxIdpBifSlZZqoh2sH/vMr6f3xdXKQopUASaJ97V/CFFdsjJqBe6R8YIw/
	 Cc/TS91zuUGUMzk71ZV6Imd82mZOtAUbiNv98VaPP27vKA9liKMJ/M3bloUznrFwal/vA
	 5/BvCyfpIJj5O7O8SMJgXO+AGDBq/bQib8ksfambXJafezeBHz/c1UOt3A73E1K7yioIT
	 vbT/8p7wOH+U5jp88Y3XUwXbI2hkTAr6f/7ENJNY+VSX+MskYibMnP3Z4Vq4cK/VNwSkw
	 Ou8Z7DZLhKQGllVP92FQVc08cb6wkVPRi3YilsEm0Nvq8Z9aSxs2Z7YArOOkcULnixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oJ4xuhdnJm+laMNNWcvSgfLl0aO+k8wyHG7VRq4fBVg=;
	b=amyRhZciC7UUrCq/aQzezw4Jf3mk2HYweIuNprfMfWe8lqp9NHS5oTQwO+ojm0KqmH8L
	 nqKkXPLyCEukR9l9LTNjCUPXFQXDheNxB8JMd+u2/52rfehp0EyOvOpRiZjJl2UOTVQ13
	 euIHXEZ2JNQBIpGOyyiJdUCLd+pSQff5/nerk6ujzn3OwKj74ui35O5kPXvSYHHjjhmMP
	 3lbYRW3KE4+Bn3vEeCvUM3MitEHTlwLnI6tMYHuXaTEiOPuk9wRddsV74+M0LbLIhcKxD
	 Co95lIua8MkO9LfcZ2En1oyvwmw41AaXeOQGpycFqzkYxh9nZAvdZ9GRWlkmfCh0n/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhg1jahN;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F87E606A687
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F87E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhg1jahN
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so49439115e9.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478114; x=1799082914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJ4xuhdnJm+laMNNWcvSgfLl0aO+k8wyHG7VRq4fBVg=;
        b=Vhg1jahNFeRT+MXLMh+ttZm6ep5TYFZVuJiIAtxyBH4b5dsBgHNReSxN3S4uqMHwCz
         Jf/5TE7SCyrP/67QzyZnBu3EFhprTCvXaPVrK6vpobFgzhMUZPL8zUmnn8x7h32V1ipC
         nS3VgirjUGhJAONORYxMBoeqC9ULfasX2YJTT2I3ZboRsmcs2RNnv4oOWwwMKJvHqjlX
         ckAplzRjm61ipy58bUKXWCAkPJh/F6jYm+XM1997YIEL/RkAxRDYNm9eN1Es2qeWmwft
         YufT6JXuUrzO7G5jDOuFSLnVy1dh6hKbvr+oVz4iXu0v0RpgoGfB6gv9PWUAxfPpbKs2
         g/Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478114; x=1799082914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oJ4xuhdnJm+laMNNWcvSgfLl0aO+k8wyHG7VRq4fBVg=;
        b=gjbSNw6z4OuQhCExv1L97yxvsAw03JBd8mHoBNxjVV0pyiqeesm+fP37HxrMjjsCMI
         mVeiyEdtpUQ17wEevg/GJBuQ5pIIpGducEa+h4fH4wXOE2h3ak/ItlEzRNnidxv5WKeQ
         CpqEyhJA85yiYaqX5p0JrKWoAnRiImpXYMPg5mDLv+JwFW2bXVzb22iWrdSzGzo/S6C2
         BVCVoZP1wn68KJI/V1+HQshjx86v16cxTGOPKpWm0l5+A9r+38a9D0jYmdmBMD6pETSd
         tVeNkYjlrOD1ueslh94yekm7BegbcuM0Hp9EnoV8CgsMwwYiu3w9NiGqrriKVK9M5vc5
         +O2Q==
X-Gm-Message-State: AB4q+uHXlylrz6Ug1SoOV/tqDQP8fq3LUrUBItGoP0xcOr9oxy7ea9wL
	s5YCbSad6Zn3vEfwWPcTix5Z+ArckdyQPYtUq7ged1GmMFThXCyVEP7x42sdpQv0Kpo=
X-Gm-Gg: AZFdTZebEgP1jijrRElmEkHAJ4slDYpogmusY8vbuNtU4F5up1Xq53yJ/uFYWbcNpUH
	nb9wKfSiBxWJ1uikScZ2Sdzg/u1mvMVcRD6U3vleq3OrAROypDaVszY1MTxpcGwTcVU7+NcfZ/u
	CUmc9g2V84ADoP+Pc5W2GhnorDMZJfEERw9hiC+E7o9OlARDsuRoBaj/FQA7AtHRvANuhtHn8L7
	yJNe0HEi+rAqgYuGD+CYHtkkDqzvYsa69bvdIMDGAOb5RvXx2ivYubKDnfByh8ESCxBg7QHKGuu
	fNGQCJpe9LwlWB4rXn1skq/RS7YD+X5Y4tDkd5eNkBgo8jRELyeVAUT2c6B39OT5/QCSIu7eNm0
	+Nc5MPAe7/UOA0lLZ5WlqGDGCa0fGLKOPAEnj99A/WSG1nWbOYzQoyI+K2CSM9vvuhXQUOhAfIL
	oOx7i4lKts01Yv8ud4pL+ch8FMkkTJnosjuVJDqN66sQJd15qizXH8Yg/KYAkQSsqFeOBRrs/Vt
	4evju+ss8DfFNMOyRw6UWYoR2J4HvE6pWatsA8UFU/HYxXvaxS47tL8m6jegfAiJkdrMi2+1I3f
	YuUMZM635TLjAdEAUselOm/HPcmwm8egMDOG5dgGnTbvcJPnWFkg0xAIC/q/GFQ9Nt/p
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr335857845e9.21.1798478114265;
        Mon, 28 Dec 2026 09:15:14 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm533887945e9.2.2026.12.28.09.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:13 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] tcp: fix IPv4/IPv6 type confusion on receive
Date: Mon, 28 Dec 2026 18:15:10 +0100
Message-ID: <20261228171510.195177-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121950-replica-unbolted-866d@gregkh>
References: <2026121950-replica-unbolted-866d@gregkh>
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

Backport note: In 6.6.y tcp_v4_early_demux() still lives in net/ipv4/tcp_ipv4.c and
tcp_v6_early_demux() in net/ipv6/tcp_ipv6.c, so the same dst family checks
are applied there. The tcp_v6_rcv() change is unchanged.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 net/ipv4/tcp_ipv4.c |  7 ++++++-
 net/ipv6/tcp_ipv6.c | 11 ++++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 3321c0f63..7234fd354 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -1821,8 +1821,13 @@ int tcp_v4_early_demux(struct sk_buff *skb)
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
index 8fac727f7..02cfde70e 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1602,6 +1602,12 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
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
@@ -1846,8 +1852,11 @@ void tcp_v6_early_demux(struct sk_buff *skb)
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
2.43.0

