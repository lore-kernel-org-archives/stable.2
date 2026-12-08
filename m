Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737444;
	b=HU9LnKz+Plh8b8zsc4NBmlEvDVZau0VF3ffO2VH9i+WIP/CPwjvZDKaBTCr6iX3+V5eA
	 nA/WEEX+ITBImp41aPr0aQ9cwBfzEmOC2XAOPbxYqINZG/D238HF86tv9YaU0z4YiAmV9
	 y+lDQErkDail0WwKa43/cYFGlK1PmF8IRMS2V24M43gCdwD3aBDKDu59LXAL9WCH07MAZ
	 n/pG/ERGgzb8EbobZeu3470vtGafVrjOfufwD7svcnQIoXspU+GXu3h0aTOI5j8Uv987d
	 t+OX//7AzmVm+N738mbg9edJ3vUoNg+YFCDI7ll1hT9e2nJBj0PY/3p15HszWhzRsHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LP3jGC9lWPgmLz/GiIQn12yqqKjt1sXl/i07lnjg330=;
	b=nub3uu7rTyWtuVDUa3C8C96kVVow9JDj750nwtvJx9j8DrSxOOjUu9DFTvn7cOeflE4P
	 gt4chngXxyjUdhVXEjvc75OxGGKjh4hyGmJdircdLVx2PrhzG69X3cz1206OxzPKivQ/n
	 rxVyINgAVwGrAFyASbjHZX2RartesY4RiuoLRitty0T/9x1dTTcCXJuDr4MX0vKhE2gbe
	 XlvBlFIxOT4zrtYcLCKbKKt7uzKqGqq5aCW2zwZNK3IJArPqhsXh6TTKSsf3yRhOiLEOv
	 pNuvQSuuZZKFV/NnSL/LIsDkHpSk9tPDk/DfqkGnSgSKOsSU2bBSjUIGlD22HCCJeuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=UM6xkqVZ;
	arc=none smtp.remote-ip=209.85.221.97
Received: from mail-wr1-f97.google.com (mail-wr1-f97.google.com [209.85.221.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F22E606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F22E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=UM6xkqVZ
Received: by mail-wr1-f97.google.com with SMTP id ffacd0b85a97d-490b7266f7bso505332f8f.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796737442; x=1797342242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LP3jGC9lWPgmLz/GiIQn12yqqKjt1sXl/i07lnjg330=;
        b=UM6xkqVZIdZJ3eSxJUqlTEqnsjHZU1L+ILgtkjIONRY3wSZfXp1iaQh8VgnAupNKaJ
         GdilHM7qlNkrKEgfOycgejsMtKSzPL0lrcpyI4L2lqseSuqcFLMRO3yn77stNSktQpFY
         abbgeusttdsw/KMqGNp0NakXnKOouzF0Nk02ARCdoscqa6EPkxLuG8kv94+kR0BuNMVd
         I6XgZ7MEQk2rJQkVUlhUIFeCn8b0f5PeGWUNTM/MC3XxSknGz4bNvV4jT31kIvY4Objj
         ybq6hzN1uBvvEHvdjaMzrsW6fvbizWLSypshRBZpMav1L/3p/6dfJmftUMwrTpdUJBlJ
         SF2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737442; x=1797342242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LP3jGC9lWPgmLz/GiIQn12yqqKjt1sXl/i07lnjg330=;
        b=00u33yEbNesVRqR95wJ8Dg8IbG9ThLfZj5JXVVAE3eTZzKGZJ02cQmZf8wTVJp11z8
         bulQUqJd9Cw6Ga6Vvi4RW6UbIUttZ13MKdvxCc2sUvH6o7LA+dwEOSRy3YuohuzAtGVf
         dUeJN2bPHWRzX0b0rGY8DltEQqHaKVVa1Gmw59GmDC3RdYwo+R7F06iPBKoeVzZAsHAQ
         uYzcK3HSRjl0YEyVjOETIvDhT0DYvR1438A2hSTga0RRayAFJ1v6o5Lclph1SIZpyBT2
         vh4mup+qhVwp6+XR7uKt9igrVTh7worDWzFbMpxh2dkxxG7sy3c1d5smlzpAEhcgfPOd
         eB6A==
X-Forwarded-Encrypted: i=1; AL+hErH9h5I4xybSsBotlOFMhsQm/rUae5zEirVWzH0eyl5V0D4hqk1qwimoa5wG6MCBOijUBnawEgM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/A8GlUAQV4RIYY/vzmOpeWQwr/PCfDGTzVc8QbI1o8HQ9I8cT5
	z6Kv4m+8+KqAlHFfKDs/SUKGxJMbTcMTkxxSJps+go6gHY3upMh8YGY3C0KWLJOq4ASzTh7PeaD
	PaJoZkQjhnMlc1zoUU/k9xa8/bo6vWRvrUR0f
X-Gm-Gg: AZFdTZc/gcXnq20Mv9cll8lCHdDljOVX6Y4ZZWY4Gks7IobHHBJnc5o8KtArgmo6yBk
	89OXWLAhVPOsPEa3k4lQWTL8xx/7Nmx05fF5tGqsQdHEoQ8Y312Ub6ltdQYO9fYakBnfeTLOmGI
	UX1hONBpEjbCrsGPKth1JfOnEjt7OzEFjTVhnEwK4IfY8qRPv0wN1DWnh2MIQ6XvlrUDZ3KJECe
	WG+jiSqx75xLeY1RIb4t61vPx3ui1QXk/aBhRW5G+mOWwY4uBHU3L+qfphi080uDGzVVaF1LiuM
	Hqlwh8ixbajJ7D856IEvKFHgZMixWFa77bBlylbAWgNXOipEnOfsgb1OxKmeQ4XdauEcq0fiKVM
	CePz8LZj35g3vVS4srcHaPU46DA==
X-Received: by 2002:a05:600c:e547:10b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc0a43112amr20772255e9.1.1796737441546;
        Tue, 08 Dec 2026 05:44:01 -0800 (PST)
Received: from smtpservice.6wind.com ([185.13.181.2])
        by smtp-relay.gmail.com with UTF8SMTP id 5b1f17b1804b1-4bc06bf334fsm8383445e9.10.2026.12.08.05.44.01;
        Tue, 08 Dec 2026 05:44:01 -0800 (PST)
X-Relaying-Domain: 6wind.com
Received: from localhost (bretzel.dev.6wind.com [10.17.1.57])
	by smtpservice.6wind.com (Postfix) with UTF8SMTP id 5A7DA12BAE;
	Tue,  8 Dec 2026 14:44:01 +0100 (CET)
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	James Chapman <jchapman@katalix.com>,
	Simon Horman <horms@kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>
Cc: netdev@vger.kernel.org,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4] pppox: drop queued packets on channel handoff
Date: Tue,  8 Dec 2026 14:43:25 +0100
Message-ID: <20261208134359.4028549-1-nicolas.dichtel@6wind.com>
X-Mailer: git-send-email 2.47.3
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

Commit 92c1bf630abf ("pppox: drain queued packets on channel handoff")
added a synchronize_net() call to PPPIOCGCHAN, so that the receive paths
that observed the old state finish queueing their packets before the queue
is drained.

PPPIOCGCHAN is issued once per session by PPP daemons, so each session
setup now waits for a full RCU grace period. With accel-ppp, the PPPoE
session setup rate drops from ~1100 to ~250 sessions per second, and the
latency of pppox_ioctl() goes from a few microseconds to 4-8 ms. L2TP is
affected as well: the setup rate of an LNS is more than halved.

The regression was triggered in CI testing by a PPPoE performance test
(accel-ppp server in a VM using ConnectX-6 VFs, bngblaster client) on an
unmodified kernel. It was validated by reverting 92c1bf630abf, which
restores the v7.2 setup rate, and by measuring the latency of pppox_ioctl()
while PPPoE sessions are being set up:

  bpftrace -e 'kprobe:pppox_ioctl { @s[tid] = nsecs }
    kretprobe:pppox_ioctl /@s[tid]/ {
      @us = hist((nsecs - @s[tid]) / 1000); delete(@s[tid]); }'

Waiting for a grace period only for the lockless receive paths is not an
option, as PPPoE is going to receive packets without serialization as well,
once its __sk_receive_skb() call is removed.

Purging the queue right away is not enough either: a receive path that
observed the old state can still queue packets after the purge. Instead,
defer the work to an RCU callback, so that PPPIOCGCHAN does not block: on
the PPPOX_BOUND transition, take a reference on the socket and queue an RCU
callback with call_rcu(). Once the receive paths that observed the old
state are done, the callback purges the receive queue and releases the
socket.

The queued packets are dropped rather than delivered to generic PPP, as the
callback runs in softirq context and cannot serialize with the
unregistration of the channel. These packets are early PPP control frames,
which the peer retransmits. Before the faulty commit, they were not
delivered either: they stayed in the queue until the socket was destroyed.

Only PPPoE allows reconnecting a socket that was bound. A callback queued
for the previous binding must not purge the queue of the new session, which
is readable, and the rcu_head cannot be reused while the callback is
pending. Thus, pppoe_connect() waits for a pending callback before
connecting the socket again. This is rare, as it requires a reconnection
before the callback runs. As a result, the rcu_head is free on each
PPPOX_BOUND transition. The callback clears purge_pending with a release
store, so that the rcu_head is seen as released before it is queued again.
Nothing is done when PPPIOCGCHAN is issued on an already bound socket, such
as a PPTP one, which is bound by bind(). pppox_exit() waits for the pending
callbacks.

This fix was tested against the reproducer: the PPPoE setup rate goes from
~250 to ~1070 sessions per second, and the L2TP (LNS) setup rate from ~270
to ~710 sessions per second. The pppoe.sh and pppol2tp.sh selftests also
pass.

Fixes: 92c1bf630abf ("pppox: drain queued packets on channel handoff")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
---

v4:
  - wait for a pending purge in pppoe_connect() before connecting the
    socket again, so that it does not drop the packets of the new session
    (Sashiko)
  - clear purge_pending with smp_store_release() (Sashiko)
  - remove the synchronous purge from PPPIOCGCHAN, it is no longer needed

v3: https://lore.kernel.org/netdev/20261201173520.3359805-1-nicolas.dichtel@6wind.com/
  - defer the purge to an RCU callback (Qingfang)
  - do nothing when PPPIOCGCHAN is issued on an already bound socket
  - if the purge of a previous binding is still pending, wait for a grace
    period and purge the queue synchronously
  - wait for the pending callbacks in pppox_exit()
  - add the L2TP setup rates to the commit log

v2: https://lore.kernel.org/netdev/20261130101628.1560335-1-nicolas.dichtel@6wind.com/
  - drop the queued packets instead of waiting for a grace period
    only for lockless receive paths (Qingfang)
  - new subject, was "pppox: only wait for a grace period for lockless

v1: https://lore.kernel.org/netdev/20261127152822.2098330-1-nicolas.dichtel@6wind.com/

 drivers/net/ppp/pppoe.c  |  2 ++
 drivers/net/ppp/pppox.c  | 48 +++++++++++++++++++++++++++++++---------
 include/linux/if_pppox.h |  4 ++++
 3 files changed, 43 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ppp/pppoe.c b/drivers/net/ppp/pppoe.c
index 67c28ac763ef..3f02c66a409f 100644
--- a/drivers/net/ppp/pppoe.c
+++ b/drivers/net/ppp/pppoe.c
@@ -641,6 +641,8 @@ static int pppoe_connect(struct socket *sock, struct sockaddr_unsized *uservaddr
 
 	/* Re-bind in session stage only */
 	if (stage_session(sp->sa_addr.pppoe.sid)) {
+		pppox_wait_purge(po);
+
 		error = -ENODEV;
 		net = sock_net(sk);
 		dev = dev_get_by_name(net, sp->sa_addr.pppoe.dev);
diff --git a/drivers/net/ppp/pppox.c b/drivers/net/ppp/pppox.c
index a6f72c813bef..0d298f9f1904 100644
--- a/drivers/net/ppp/pppox.c
+++ b/drivers/net/ppp/pppox.c
@@ -64,6 +64,32 @@ EXPORT_SYMBOL(register_pppox_proto);
 EXPORT_SYMBOL(unregister_pppox_proto);
 EXPORT_SYMBOL(pppox_unbind_sock);
 
+static void pppox_purge_rcv_queue(struct rcu_head *head)
+{
+	struct pppox_sock *po = container_of(head, struct pppox_sock,
+					     purge_rcu);
+	struct sock *sk = &po->sk;
+
+	skb_queue_purge(&sk->sk_receive_queue);
+	/* Pairs with smp_load_acquire() in pppox_wait_purge(): the rcu_head
+	 * must be seen as released before it is queued again.
+	 */
+	smp_store_release(&po->purge_pending, false);
+	sock_put(sk);
+}
+
+/* Called with the socket lock held, before a socket that may have been bound
+ * is connected again, so that the purge of a previous binding does not drop
+ * the packets of the new session.
+ */
+void pppox_wait_purge(struct pppox_sock *po)
+{
+	/* Pairs with smp_store_release() in pppox_purge_rcv_queue(). */
+	if (smp_load_acquire(&po->purge_pending))
+		rcu_barrier();
+}
+EXPORT_SYMBOL(pppox_wait_purge);
+
 int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 {
 	struct sock *sk = sock->sk;
@@ -74,7 +100,6 @@ int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 
 	switch (cmd) {
 	case PPPIOCGCHAN: {
-		struct sk_buff *skb;
 		int index;
 
 		rc = -ENOTCONN;
@@ -91,18 +116,17 @@ int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 		 * generic PPP; pppd then attaches the returned channel to
 		 * /dev/ppp.
 		 */
+		if (sk->sk_state & PPPOX_BOUND)
+			break;
 		sk->sk_state |= PPPOX_BOUND;
-		/* Let lockless receive paths finish queueing against the old
-		 * state.
+		/* A bound socket is no longer readable: drop the packets
+		 * queued before the handoff, once the receive paths that
+		 * observed the old state are done. Do not wait for them here:
+		 * this ioctl is issued for each session setup.
 		 */
-		synchronize_net();
-		/* Drain packets queued before the handoff because a bound
-		 * socket is no longer readable.
-		 */
-		while ((skb = skb_dequeue(&sk->sk_receive_queue))) {
-			skb_orphan(skb);
-			ppp_input(&po->chan, skb);
-		}
+		WRITE_ONCE(po->purge_pending, true);
+		sock_hold(sk);
+		call_rcu(&po->purge_rcu, pppox_purge_rcv_queue);
 		break;
 	}
 	default:
@@ -161,6 +185,8 @@ static int __init pppox_init(void)
 static void __exit pppox_exit(void)
 {
 	sock_unregister(PF_PPPOX);
+	/* Wait for pending pppox_purge_rcv_queue() calls. */
+	rcu_barrier();
 }
 
 module_init(pppox_init);
diff --git a/include/linux/if_pppox.h b/include/linux/if_pppox.h
index 594d6dc3f4c9..5fc295bd8a67 100644
--- a/include/linux/if_pppox.h
+++ b/include/linux/if_pppox.h
@@ -47,6 +47,9 @@ struct pppox_sock {
 		struct pptp_opt  pptp;
 	} proto;
 	__be16			num;
+	/* Purge of the receive queue after the PPPOX_BOUND transition */
+	struct rcu_head		purge_rcu;
+	bool			purge_pending;
 };
 #define pppoe_dev	proto.pppoe.dev
 #define pppoe_ifindex	proto.pppoe.ifindex
@@ -69,6 +72,7 @@ struct pppox_proto {
 extern int register_pppox_proto(int proto_num, const struct pppox_proto *pp);
 extern void unregister_pppox_proto(int proto_num);
 extern void pppox_unbind_sock(struct sock *sk);/* delete ppp-channel binding */
+void pppox_wait_purge(struct pppox_sock *po);
 extern int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg);
 extern int pppox_compat_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg);
 
-- 
2.47.3

