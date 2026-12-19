Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717470;
	b=Z/Gsycl05EjL9toYaQBA9wknTRE3zqe9kXXfOrNBC3n02jfSUnRKlNEwLn0kbxt7FnHg
	 7bXY0lJHbMCd4MjT6WOKrTfw2YeB/igI0zXTZTkSdEGsC5DJi/QlPd7yYN9TM2RNfFEgR
	 OaR5uByJJbOV4JwFYYmUFCgZuOM29c/wvhrdc1AGmsn7UityQ2AK9pHQTM1QnZ45tK1dQ
	 dNtXuiwpB0DY4iZ4AszNwlSVRpa/H5o4CwzI753DO0/G/HR6uXdfqwdz3kOGPUMldNk6w
	 2KdYyErjLB92qekmPxN26s6ZQh1Tat73so5nuC4IFmn4P6xyo9UR+sIPrO0anT57A4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I7Ara495a9EJ954BwDXrbzi95UCu1m6BL14lf+6dL4A=;
	b=4TLWJYlWBoGU9Rwm23Kf5SS0Zda9R+BBp8WvGKhJLdtFWtoQTUBovnlU9GAZ59GFL9w2
	 VSxAxh5vfEZB+zWJC3KRaDLp4UhgFMfKjF3y2OjeX+z/jvjxk81clasN4KByIMQdnOwh1
	 LUEyY/z5JIGkJ8hpzTd+J4uRE2hdXq2r2twLiRpORqnmM4vx4UALTvnHevcm/HAsJmCes
	 +OeqJhQ+H6JaOz+8XKofBjNUKfbYVjfWhqWukZQrYXzWfoArv1CLngoB0zSwgAIzaOG9l
	 rIMIxLyCgSvJKiBGcjJ2zHWzQtelz9VTRwBnN9ALN3VGILMq2hOSHygiAA1z+2tS3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNSxvYfr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62D2606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNSxvYfr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451791F000DB;
	Sat, 19 Dec 2026 21:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717469;
	bh=I7Ara495a9EJ954BwDXrbzi95UCu1m6BL14lf+6dL4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QNSxvYfr3rJC2HV+7bywU/Cr+Fvl9HFw26Y0uJ6PB/6Jd66BB/BvO40OZ2GbAJPZq
	 6PDDK7wdW84eceFJtZS3N/7JhvXik2HHLaxuTapcfemrGqkUt/LAKjX8x7HxR+ddcs
	 o76yBU3wufi7g9Mz2rKeP9eYOAlSKLD40IkP6NV7/gBiZc7qGoFFNo6taiXJmtVrdO
	 ZyrLlzDEhYAmqsuQ/p5KA6tBDHx93EM/oG9GWqvCCoRDPxBCGmogr0uIicOH1XcVyv
	 0pxQF7DftxObLs8QVXcvvObTzdDq3cx5rrihTrGZgQUsL0gEwSyP9kAfvvqAM51Mxa
	 FZpsRebxbbGjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/4] tcp: move tcp_v6_early_demux() to net/ipv6/ip6_input.c
Date: Sat, 19 Dec 2026 16:57:45 -0500
Message-ID: <20261219215722.2886974-2-sashal@kernel.org>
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

[ Upstream commit 46cb1fcdb75b2dab2f3ed62caad04fe939549943 ]

tcp_v6_early_demux() has a single caller : ip6_rcv_finish_core().

Move it to net/ipv6/ip6_input.c and mark it static, for possible
compiler/linker optimizations.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260304022706.1062459-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: e84bb99b8176 ("tcp: fix IPv4/IPv6 type confusion on receive")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/tcp.h    |  1 -
 net/ipv6/ip6_input.c | 40 ++++++++++++++++++++++++++++++++++++++++
 net/ipv6/tcp_ipv6.c  | 38 --------------------------------------
 3 files changed, 40 insertions(+), 39 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index d5b48d6d53b39..26157029d0e48 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -1129,7 +1129,6 @@ extern const struct inet_connection_sock_af_ops ipv6_specific;
 
 INDIRECT_CALLABLE_DECLARE(void tcp_v6_send_check(struct sock *sk, struct sk_buff *skb));
 INDIRECT_CALLABLE_DECLARE(int tcp_v6_rcv(struct sk_buff *skb));
-void tcp_v6_early_demux(struct sk_buff *skb);
 
 #endif
 
diff --git a/net/ipv6/ip6_input.c b/net/ipv6/ip6_input.c
index ac32a84103ae6..6dc1211eade6a 100644
--- a/net/ipv6/ip6_input.c
+++ b/net/ipv6/ip6_input.c
@@ -44,6 +44,46 @@
 #include <net/xfrm.h>
 #include <net/inet_ecn.h>
 #include <net/dst_metadata.h>
+#include <net/inet6_hashtables.h>
+
+static void tcp_v6_early_demux(struct sk_buff *skb)
+{
+	struct net *net = dev_net_rcu(skb->dev);
+	const struct ipv6hdr *hdr;
+	const struct tcphdr *th;
+	struct sock *sk;
+
+	if (skb->pkt_type != PACKET_HOST)
+		return;
+
+	if (!pskb_may_pull(skb, skb_transport_offset(skb) +
+				sizeof(struct tcphdr)))
+		return;
+
+	hdr = ipv6_hdr(skb);
+	th = tcp_hdr(skb);
+
+	if (th->doff < sizeof(struct tcphdr) / 4)
+		return;
+
+	/* Note : We use inet6_iif() here, not tcp_v6_iif() */
+	sk = __inet6_lookup_established(net, &hdr->saddr, th->source,
+					&hdr->daddr, ntohs(th->dest),
+					inet6_iif(skb), inet6_sdif(skb));
+	if (sk) {
+		skb->sk = sk;
+		skb->destructor = sock_edemux;
+		if (sk_fullsock(sk)) {
+			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
+
+			if (dst)
+				dst = dst_check(dst, sk->sk_rx_dst_cookie);
+			if (dst &&
+			    sk->sk_rx_dst_ifindex == skb->skb_iif)
+				skb_dst_set_noref(skb, dst);
+		}
+	}
+}
 
 static void ip6_rcv_finish_core(struct net *net, struct sock *sk,
 				struct sk_buff *skb)
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 2e5e6d6a9ff11..06e4e4be4177b 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -2023,44 +2023,6 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
 	goto discard_it;
 }
 
-void tcp_v6_early_demux(struct sk_buff *skb)
-{
-	struct net *net = dev_net_rcu(skb->dev);
-	const struct ipv6hdr *hdr;
-	const struct tcphdr *th;
-	struct sock *sk;
-
-	if (skb->pkt_type != PACKET_HOST)
-		return;
-
-	if (!pskb_may_pull(skb, skb_transport_offset(skb) + sizeof(struct tcphdr)))
-		return;
-
-	hdr = ipv6_hdr(skb);
-	th = tcp_hdr(skb);
-
-	if (th->doff < sizeof(struct tcphdr) / 4)
-		return;
-
-	/* Note : We use inet6_iif() here, not tcp_v6_iif() */
-	sk = __inet6_lookup_established(net, &hdr->saddr, th->source,
-					&hdr->daddr, ntohs(th->dest),
-					inet6_iif(skb), inet6_sdif(skb));
-	if (sk) {
-		skb->sk = sk;
-		skb->destructor = sock_edemux;
-		if (sk_fullsock(sk)) {
-			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
-
-			if (dst)
-				dst = dst_check(dst, sk->sk_rx_dst_cookie);
-			if (dst &&
-			    sk->sk_rx_dst_ifindex == skb->skb_iif)
-				skb_dst_set_noref(skb, dst);
-		}
-	}
-}
-
 static struct timewait_sock_ops tcp6_timewait_sock_ops = {
 	.twsk_obj_size	= sizeof(struct tcp6_timewait_sock),
 };
-- 
2.53.0

