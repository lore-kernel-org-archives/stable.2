Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717470;
	b=guAM4vvh5sQQAvY3H3E10m7iNOqSEPtBC1n9s5hRyRXjjjsprdTgksB5zcAnM6XFwZXq
	 DXl0QCCHMda1x587P1rs126KySu5HENB1G95Wbqx3LmBKDqjCQfuAyR30Sc8IkGrai6Bc
	 NXK3OKEX5k6ECGDNL/k6Uzn1DWg4BUslNexx8xfLLxWvxjNVweuigx2R+2ugX0BO7jI9T
	 82iI/d8SaFi/kaXQvnrt+qlwdeqjPYNB6z3ou97YJBEG+iVSzRPKesqluH3UYmfoYVukJ
	 5oSXqfX3gqg8guyaJ8cCD/N4c7a7c9bYpDir4FdC+dcFdTB/VEbdcshuesuwkdbPwlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jPRN6sJbLhuUmRF7Y1DUYS7SZQE+V354MJzNqp69UxE=;
	b=QmhewVp0UsGhdn2vF4B4g/d5+Shy4d+gjWnhNceFgS/RgVkpdIGguZMpAxqHkIKgZk0R
	 +uQ3oafYsdWKpS7JKTHGYcTMpUA5laLgXMZcgw1MKQeunurbQbj4cswcAyXSvZwz2k7Qn
	 wdKo8fheBdIpZXgxk0ApZmSIoQUK0kGTLqCojpsYsGwATzN3+MCrWqsnfeFbWxnRBw02e
	 1jBbKDN9jjlDVK4WEJWaqTirHeINmn8dwyb5X0RD7i3O7M8B2s1RuJP2Zoy98HiHwI1Xk
	 pyYgOoeWHVGzLYq4cTMYeY9BfH1O9rV4p9sb7eWQ6Y4iR5eWwqiJC/zD64AggiFoa4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BE4Eb8Cr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC032606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BE4Eb8Cr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FEC1F000DA;
	Sat, 19 Dec 2026 21:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717470;
	bh=jPRN6sJbLhuUmRF7Y1DUYS7SZQE+V354MJzNqp69UxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BE4Eb8CrO2NqjCVTyxcBEkOU7wBnp0ccqEtcbIxPzLJWs9qPFUJg/KUVh7QTB6Ysc
	 ChsQn9d4FyT2LV+ieo3ksOATpu/X1tKAVwzU1mdw1OZ4lYi8NoGsmKEfzPQR7DvGaO
	 +WYmj3BzKf+6fj3BfLsc5cYne0eA9z2B0vanUMZ1HI3msKpp666OoJTzTJKwWBjstn
	 tD/wY46AEVtC1g28ezjbTH8MbIiu6Mv4v+cuUWGA1yVFpFPO4yFmS4D4egC28qNJoj
	 mUzdAiambX+Zt5Txl3jFiZ0gqqUhI1m5dMxXLc0Xqs4PLCuUPTgPGX8g+3seDGbzt/
	 Psw7wZyzD+1Qg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	David Ahern <dsahern@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/4] tcp: move tcp_v4_early_demux() to net/ipv4/ip_input.c
Date: Sat, 19 Dec 2026 16:57:46 -0500
Message-ID: <20261219215722.2886974-3-sashal@kernel.org>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit 50636e5ff8861c35ebb190521ba540074ab583ad ]

tcp_v4_early_demux() has a single caller : ip_rcv_finish_core().

Move it to net/ipv4/ip_input.c and mark it static, for possible
compiler/linker optimizations.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260306131130.654991-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: e84bb99b8176 ("tcp: fix IPv4/IPv6 type confusion on receive")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/tcp.h   |  1 -
 net/ipv4/ip_input.c | 39 +++++++++++++++++++++++++++++++++++++++
 net/ipv4/tcp_ipv4.c | 38 --------------------------------------
 3 files changed, 39 insertions(+), 39 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index 26157029d0e48..018094f9dec81 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -356,7 +356,6 @@ int tcp_v4_err(struct sk_buff *skb, u32);
 
 void tcp_shutdown(struct sock *sk, int how);
 
-int tcp_v4_early_demux(struct sk_buff *skb);
 int tcp_v4_rcv(struct sk_buff *skb);
 
 void tcp_remove_empty_skb(struct sock *sk);
diff --git a/net/ipv4/ip_input.c b/net/ipv4/ip_input.c
index 0d97ebc3cf751..c74886b1f4453 100644
--- a/net/ipv4/ip_input.c
+++ b/net/ipv4/ip_input.c
@@ -325,6 +325,45 @@ static bool ip_can_use_hint(const struct sk_buff *skb, const struct iphdr *iph,
 	       ip_hdr(hint)->tos == iph->tos;
 }
 
+static int tcp_v4_early_demux(struct sk_buff *skb)
+{
+	struct net *net = dev_net_rcu(skb->dev);
+	const struct iphdr *iph;
+	const struct tcphdr *th;
+	struct sock *sk;
+
+	if (skb->pkt_type != PACKET_HOST)
+		return 0;
+
+	if (!pskb_may_pull(skb, skb_transport_offset(skb) +
+				sizeof(struct tcphdr)))
+		return 0;
+
+	iph = ip_hdr(skb);
+	th = tcp_hdr(skb);
+
+	if (th->doff < sizeof(struct tcphdr) / 4)
+		return 0;
+
+	sk = __inet_lookup_established(net, iph->saddr, th->source,
+				       iph->daddr, ntohs(th->dest),
+				       skb->skb_iif, inet_sdif(skb));
+	if (sk) {
+		skb->sk = sk;
+		skb->destructor = sock_edemux;
+		if (sk_fullsock(sk)) {
+			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
+
+			if (dst)
+				dst = dst_check(dst, 0);
+			if (dst &&
+			    sk->sk_rx_dst_ifindex == skb->skb_iif)
+				skb_dst_set_noref(skb, dst);
+		}
+	}
+	return 0;
+}
+
 static int ip_rcv_finish_core(struct net *net,
 			      struct sk_buff *skb, struct net_device *dev,
 			      const struct sk_buff *hint)
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 2d91c02b0da9c..8bd5a87bea93b 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -2026,44 +2026,6 @@ int tcp_v4_do_rcv(struct sock *sk, struct sk_buff *skb)
 }
 EXPORT_SYMBOL(tcp_v4_do_rcv);
 
-int tcp_v4_early_demux(struct sk_buff *skb)
-{
-	struct net *net = dev_net_rcu(skb->dev);
-	const struct iphdr *iph;
-	const struct tcphdr *th;
-	struct sock *sk;
-
-	if (skb->pkt_type != PACKET_HOST)
-		return 0;
-
-	if (!pskb_may_pull(skb, skb_transport_offset(skb) + sizeof(struct tcphdr)))
-		return 0;
-
-	iph = ip_hdr(skb);
-	th = tcp_hdr(skb);
-
-	if (th->doff < sizeof(struct tcphdr) / 4)
-		return 0;
-
-	sk = __inet_lookup_established(net, iph->saddr, th->source,
-				       iph->daddr, ntohs(th->dest),
-				       skb->skb_iif, inet_sdif(skb));
-	if (sk) {
-		skb->sk = sk;
-		skb->destructor = sock_edemux;
-		if (sk_fullsock(sk)) {
-			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
-
-			if (dst)
-				dst = dst_check(dst, 0);
-			if (dst &&
-			    sk->sk_rx_dst_ifindex == skb->skb_iif)
-				skb_dst_set_noref(skb, dst);
-		}
-	}
-	return 0;
-}
-
 bool tcp_add_backlog(struct sock *sk, struct sk_buff *skb,
 		     enum skb_drop_reason *reason)
 {
-- 
2.53.0

