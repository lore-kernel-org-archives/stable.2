Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447140;
	b=cKTVA8Cd80JxAoedLFnFg2dbfEyjkVirc7U9iPFNLrAcWKLt+DTIyeuiEpgALJJDo/Vd
	 MQIP1gmo1Wd7PL37OfoAxXPzVDtpTJA7tJA5k5yNOqsc8K9KISDlVVg/8J4h201F5rZ6s
	 1tBms9MhH1zso79zjLrTCBpelpNYp83mm8YSul8tZd2bZh8CvMWX5J7O0otuBP1ugLy0J
	 /sCfRwoLWOUR2DK+vz4O4fe6KyXOjftFOA0pwMntJ0opxtcmWbI3etKfshcpVYqp8vN9V
	 tIMxaQJNXem5jTRjJOKuU78jb2dFfz0JATOIra3V21D8E5t80nz+NtaKrgSQEHEdGbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6FrVd6W3F+ixT2aQZJhqQPuWFYBys0IzPxVgZjg/hkQ=;
	b=ZAKyO6ykZBmk9Mgue7L70ywI4Md9mMy4pCRRlKCwtiZQy7tVEnHNUYEbzqH0FFOeh1ot
	 KBIdz3hh9UU2zzyq/PI7fzk2WGz11yzhEuEc4W2gw9K10frnTl7puviT9W7Kia+b6xHYW
	 rZYcMMzKbExOskgoNpkEbnF4vI72o7DcH9Fpe2ABXNUMLxXpdS0OhVK64vfTwxCCZ3BjC
	 mljGQ5zdRI13431Yid4NY01uHY/nnXpZsn4VhJDucg3ObhXmfLex+X/5E+RjIrVAcl9p6
	 aL1OSQsliBJVCKBg4VKv99tRsmC0aHydQvEG7srGq15Yqu3rpOaHTtshMONhkBrUAiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsTC6le3;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1409C606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1409C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsTC6le3
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso1603027a91.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 00:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447139; x=1799051939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6FrVd6W3F+ixT2aQZJhqQPuWFYBys0IzPxVgZjg/hkQ=;
        b=rsTC6le3Du3V5vtjiI+HdO2Sv0keeXBPg++dBx5MWa+7KSep5JcNXnWpS81Dz9J0fh
         aGNeRMLG/5KlpNdqCkzBuqj9YVr/l6+TkLw+SmeHV9AcMG7/ZTkSd0SjSDeTbIVmGe5a
         l82D4D6afL5+nqolwWYcAQHwfc0wJj2KssAh2MV7HbcuvcegW4NrSNyVj+roXMbYeh95
         S0cOFSOrlnbtY+fPFy9tVptsK7TVO7CsLYiqHIusOdr9KA6kzCULpao3mjL2jQll0mni
         GrlFUD4AN+9+Ke+1LNqi/gclFtgEzXtxDb+YL1lPaP+JspxClGzxZYYvP9w4Z6lv3uV6
         eOAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447139; x=1799051939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6FrVd6W3F+ixT2aQZJhqQPuWFYBys0IzPxVgZjg/hkQ=;
        b=G+KyhLZ8AFl1Wallur1X2HZV8xa1m6zxPeI9g9SqTdjkqqY/jh6mwY1qg0Dp72UXqt
         BJLv6kuOWoau+hY76HzgyIph25fXC2+b9tIT0UOyLxLD+K9ZaazMxR3axNH7syYcVoqp
         FObxBd3l+yrQ1lbLHUasjUEOvSVAP0sfIAnw12zY6xs6Ld0cSd1priAd8OhIW+9Od1HL
         iCVmLQVjSCIH+8AK8MJQKEUmBfSAE5kdx3eqeZUklL3ZERllOPWAOFhEO/TzR17iC2EP
         Qvz/VyWIC7cfq83vhWA7Eh9k4+YHxzMZkJMRUS544MDJA5JPARuSAt44raWPPEZ3w9aU
         H3ng==
X-Forwarded-Encrypted: i=1; AL+hErFvoU9btMhLulQWCup+0fgqESOIRGZVNtufoblHQYxDZ6aDXw7rgXsV58PSYTiumKYgTdl0aJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlJxyYHqUwJm+2i3BzVgSCMXiO0CQfBCuV14XDUYlBR5kn3drY
	spDUwdBD4fjFUH/bOWzEduMgqVdWP6v1sr1BpRoLT4a3K0Sy1+yCH8q4
X-Gm-Gg: AZFdTZchMvTiUJYqWrBKzWlQKJ+wu/+YbMquLsQD/c0NIVxWoiLLq2DDrUwp8jDJQxj
	YSgQXHAQHDK03QXt6Uz473Nix3qKBW/83Ws7Wq4ueNt62Af4Xx28MY+wMRT06p607jLJvZoiow0
	u6y6YPxNdD6Q9ahSgge2emn5WwlMXt0NuZqhTMH5ch/c0ZYyc53CEaX9LWcpZWrRtOFFJ8U/yvu
	NPm8Spfw1YUN3yI++ZSX++Ldiibf3BL2CbhEdKkXA5nVYTICUzXjUKBBuQJbpOrWbYbSXc/6uGq
	HvUHEGyxjahmJlFxdxLDE8nTPy+gRHlXR5keBDZXweXajElvwIf/bSVSSm7NHCW8kGNTqjU4xWM
	uOli5xy90sFS2gHV33crRSVkKiLlcnmsF9RKM4PvFYxtIdtixndtvm1bsRNZpM6rG54eOKyPZMo
	n7duKyQ1C7JW9AtOH7xQCwpziuQpv+bLSxErMCa7kYRzogjXuhP3yxGneMYc5P7hrxRyulW9mmj
	3OFOX2FEBvGsor5dW95Bdh8+DUrxUgMG9cSSELg6sz0kwOWBMY308XOOtT+/gh+3mWNjx9dEBtd
	P8pl2fE4xZInyET6CsGrbIgeDLaf43aNV+xjzpFs8v6Zw1Y8gD1P8V91sHX1361MuQIrSVW7B/I
	gt1D43PfFjjQ=
X-Received: by 2002:a17:90b:1809:b0:3bb:8c11:c7cd with SMTP id 98e67ed59e1d1-3bbbb5beaf3mr15422376a91.37.1798447139176;
        Mon, 28 Dec 2026 00:38:59 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm18868885a91.15.2026.12.28.00.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:38:58 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] l2tp: fix deadlock when a tunnel is routed over l2tp
Date: Mon, 28 Dec 2026 17:38:46 +0900
Message-ID: <20261228083846.631-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

l2tp_xmit_core() holds the tunnel socket lock while it passes the packet
to IP. If the route to the tunnel peer goes over another session of the
same tunnel, the packet comes back to l2tp_xmit_core() on the same CPU,
which then spins forever on the lock it already holds, with BHs disabled:

  rcu: INFO: rcu_sched self-detected stall on CPU
  RIP: 0010:queued_spin_lock_slowpath
   l2tp_xmit_skb
   l2tp_eth_dev_xmit
   dev_hard_start_xmit
   sch_direct_xmit
   __dev_queue_xmit
   ...

An unprivileged user can set this up in a user and network namespace, and
hang all CPUs by using one tunnel per CPU. Two tunnels which are routed
over each other could also deadlock between two CPUs.

The lock is needed for the checks of the socket state and for the cached
route, but not for the transmission. Route the packet under the lock, and
send it after the lock is released. ip_queue_xmit() skips its own route
lookup for a routed packet. inet6_csk_xmit() can not do that, so call
ip6_xmit() directly. RCU keeps the route valid. The flow is now on the
stack instead of in the socket, where another CPU could change it.

Without the lock such a loop would recurse, so also apply the recursion
limit of the other IP tunnels. Long chains of different L2TP tunnels need
it too, they could overflow the stack before.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
(also with lockdep, KASAN and PREEMPT_RT) and 6.18.71.

Fixes: 6af88da14ee2 ("l2tp: Fix locking in l2tp_core.c")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
Without "net: count qdisc transmits in the tunnel recursion level", which I
sent separately, devices with a qdisc between the tunnels are not counted, so
that a chain with many VLANs can still overflow the stack. The deadlock fix
does not depend on it.

"[PATCH net-next v10] l2tp: fix double dst_release() on sk_dst_cache race"
from June changes the same function. It is not in the tree I used, and as far
as I can see it still transmits with the lock held.

Ten parallel pings on two CPUs, over IPv4, IPv6 and up to three nested L2TP
tunnels, show no loss with this patch.

 net/l2tp/l2tp_core.c | 133 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 109 insertions(+), 24 deletions(-)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index aec84c8893b..fdf5e6381ac 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -1214,19 +1214,92 @@ static int l2tp_build_l2tpv3_header(struct l2tp_session *session, void *buf,
 	return bufp - optr;
 }
 
-/* Queue the packet to IP for output: tunnel socket lock must be held */
-static int l2tp_xmit_queue(struct l2tp_tunnel *tunnel, struct sk_buff *skb, struct flowi *fl)
+#if IS_ENABLED(CONFIG_IPV6)
+static int l2tp_route_v6(struct sock *sk, struct sk_buff *skb, struct flowi6 *fl6)
+{
+	struct ipv6_pinfo *np = inet6_sk(sk);
+	struct inet_sock *inet = inet_sk(sk);
+	struct in6_addr *final_p, final;
+	struct dst_entry *dst;
+
+	memset(fl6, 0, sizeof(*fl6));
+	fl6->flowi6_proto = sk->sk_protocol;
+	fl6->daddr = sk->sk_v6_daddr;
+	fl6->saddr = np->saddr;
+	fl6->flowlabel = np->flow_label;
+	fl6->flowi6_oif = sk->sk_bound_dev_if;
+	fl6->flowi6_mark = READ_ONCE(sk->sk_mark);
+	fl6->fl6_sport = inet->inet_sport;
+	fl6->fl6_dport = inet->inet_dport;
+	fl6->flowi6_uid = sk_uid(sk);
+	security_sk_classify_flow(sk, flowi6_to_flowi_common(fl6));
+
+	dst = __sk_dst_check(sk, np->dst_cookie);
+	if (!dst) {
+		final_p = fl6_update_dst(fl6, rcu_dereference(np->opt), &final);
+		dst = ip6_dst_lookup_flow(sock_net(sk), sk, fl6, final_p);
+		if (IS_ERR(dst))
+			return PTR_ERR(dst);
+		ip6_dst_store(sk, dst, false, false);
+		/* Restore final destination back after routing done */
+		fl6->daddr = sk->sk_v6_daddr;
+	}
+	skb_dst_set_noref(skb, dst);
+
+	return 0;
+}
+#endif
+
+static int l2tp_route_v4(struct sock *sk, struct sk_buff *skb, struct flowi4 *fl4)
+{
+	struct rtable *rt;
+
+	inet_sk_init_flowi4(inet_sk(sk), fl4);
+
+	rt = dst_rtable(__sk_dst_check(sk, 0));
+	if (!rt) {
+		rt = ip_route_output_flow(sock_net(sk), fl4, sk);
+		if (IS_ERR(rt))
+			return PTR_ERR(rt);
+		sk_setup_caps(sk, &rt->dst);
+	}
+	skb_dst_set_noref(skb, &rt->dst);
+
+	return 0;
+}
+
+/* Route the packet to the tunnel peer. The tunnel socket lock must be held, it
+ * protects the cached route. The caller must stay in the same RCU read-side
+ * critical section until the packet is sent.
+ */
+static int l2tp_route(struct sock *sk, struct sk_buff *skb, struct flowi *fl)
+{
+	skb_dst_drop(skb);
+#if IS_ENABLED(CONFIG_IPV6)
+	if (l2tp_sk_is_v6(sk))
+		return l2tp_route_v6(sk, skb, &fl->u.ip6);
+#endif
+	return l2tp_route_v4(sk, skb, &fl->u.ip4);
+}
+
+/* Pass a routed packet to IP for output. The tunnel socket lock must not be
+ * held: the route can lead to another l2tp device, even one of the same tunnel.
+ */
+static int l2tp_xmit_queue(struct sock *sk, struct sk_buff *skb, struct flowi *fl)
 {
 	int err;
 
 	skb->ignore_df = 1;
-	skb_dst_drop(skb);
+	dev_xmit_recursion_inc();
 #if IS_ENABLED(CONFIG_IPV6)
-	if (l2tp_sk_is_v6(tunnel->sock))
-		err = inet6_csk_xmit(tunnel->sock, skb, NULL);
+	if (l2tp_sk_is_v6(sk))
+		err = ip6_xmit(sk, skb, &fl->u.ip6, READ_ONCE(sk->sk_mark),
+			       rcu_dereference(inet6_sk(sk)->opt),
+			       inet6_sk(sk)->tclass, READ_ONCE(sk->sk_priority));
 	else
 #endif
-		err = ip_queue_xmit(tunnel->sock, skb, fl);
+		err = ip_queue_xmit(sk, skb, fl);
+	dev_xmit_recursion_dec();
 
 	return err >= 0 ? NET_XMIT_SUCCESS : NET_XMIT_DROP;
 }
@@ -1239,9 +1312,18 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 	struct sock *sk = tunnel->sock;
 	u16 hdr_len = session->hdr_len;
 	int headroom, uhlen, udp_len;
-	int ret = NET_XMIT_SUCCESS;
 	struct inet_sock *inet;
 	struct udphdr *uh;
+	struct flowi fl;
+	int ret;
+
+	/* Each nested tunnel uses more of the kernel stack */
+	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
+		net_crit_ratelimited("%s: dead loop on tunnel, fix it urgently!\n",
+				     tunnel->name);
+		kfree_skb_reason(skb, SKB_DROP_REASON_RECURSION_LIMIT);
+		return NET_XMIT_DROP;
+	}
 
 	if (tunnel->version == L2TP_HDR_VER_2 && !send_seq)
 		hdr_len -= 4;
@@ -1268,6 +1350,8 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 
 	nf_reset_ct(skb);
 
+	rcu_read_lock();
+
 	/* L2TP uses its own lockdep subclass to avoid lockdep splats caused by
 	 * nested socket calls on the same lockdep socket class. This can
 	 * happen when data from a user socket is routed over l2tp, which uses
@@ -1275,20 +1359,14 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 	 */
 	spin_lock_nested(&sk->sk_lock.slock, L2TP_DEPTH_NESTING);
 
-	if (sock_owned_by_user(sk)) {
-		kfree_skb(skb);
-		ret = NET_XMIT_DROP;
-		goto out_unlock;
-	}
+	if (sock_owned_by_user(sk))
+		goto drop_unlock;
 
 	/* The user-space may change the connection status for the user-space
 	 * provided socket at run time: we must check it under the socket lock
 	 */
-	if (tunnel->fd >= 0 && sk->sk_state != TCP_ESTABLISHED) {
-		kfree_skb(skb);
-		ret = NET_XMIT_DROP;
-		goto out_unlock;
-	}
+	if (tunnel->fd >= 0 && sk->sk_state != TCP_ESTABLISHED)
+		goto drop_unlock;
 
 	/* Report transmitted length before we add encap header, which keeps
 	 * statistics consistent for both UDP and IP encap tx/rx paths.
@@ -1305,11 +1383,8 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 		uh->source = inet->inet_sport;
 		uh->dest = inet->inet_dport;
 		udp_len = uhlen + hdr_len + data_len;
-		if (udp_len > U16_MAX) {
-			kfree_skb(skb);
-			ret = NET_XMIT_DROP;
-			goto out_unlock;
-		}
+		if (udp_len > U16_MAX)
+			goto drop_unlock;
 		udp_set_len_short(uh, udp_len);
 
 		/* Calculate UDP checksum if configured to do so */
@@ -1328,12 +1403,22 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 		break;
 	}
 
-	ret = l2tp_xmit_queue(tunnel, skb, &inet->cork.fl);
+	if (l2tp_route(sk, skb, &fl))
+		goto drop_unlock;
 
-out_unlock:
 	spin_unlock(&sk->sk_lock.slock);
 
+	ret = l2tp_xmit_queue(sk, skb, &fl);
+	rcu_read_unlock();
+
 	return ret;
+
+drop_unlock:
+	spin_unlock(&sk->sk_lock.slock);
+	rcu_read_unlock();
+	kfree_skb(skb);
+
+	return NET_XMIT_DROP;
 }
 
 /* If caller requires the skb to have a ppp header, the header must be
-- 
2.43.0

