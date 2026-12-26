Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798284470;
	b=F5zs7cgDL0At4ov10z2D9MBzcKL1gf9d7P2DR8LO+2JJ1bI7t86UAVfLjfyxE/rt5ZAn
	 3uFpC3NqkXESI0AztuhOMwRB1v5BUyakG+UbSj1Eq1kY4eOGsGDCshq1Izc3FcSChmpqm
	 kduk4/+fpwc9/AMudpRDFRr+I13ef3mnptMRcJQYrKRTw5wE6VRFtyLRXZ7wJ9ZC1Fzoj
	 m6o09YiQ+g2cPqYQ7WTSfC4OGWuIsmCN3sAYUOE4Y321XKLrnFvad/lEGM+EQYooIZsVP
	 0PCVsD++HwJi3BDI6KiaiXVrCVueY/G27eHiBA3WFZ/0iV0/8CkCoXBwNp5G7In7odw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284470;
	h=Received:DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=szOc2akc5QzmPA2YgxBeISpifTmQ3NLzU65HDMdodCo=;
	b=zZSpErVP7trgx2XXjQB/S8baG2dZ/vE0fM20+wOk6NH+acKcgD/Dn6crflKo154iIUCu
	 RWf+NH3bXbemg7pGoQj9z2ilqCZUu+wS5eQO8axS1+LB05TWCgSOzVsH7tR7eDF/VvSu7
	 vYtBSvG3jnT0Yk2F4FM4ATFuHFXrEcbYoKFYmcEnmj9ABxenVVrNDaHSvrigP80hB7g9Y
	 6ZgBTEBPxVMJqQQ9VuYfHgvHzD6RLX4gmuqpS5q1R6Q84e+ysIZtvdjOR+vSQs7131w7O
	 cYi3nkSTHSFeDpKJTMxzAO9MzBIBUxNznuHJOoVWH5AM+PvpVU11WoJkPtq95huZCag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOcaUEgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B306606A31A;
	Sat, 26 Dec 2026 11:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOcaUEgK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798284469;
	b=r5Whb/kZQLNPv5TyZdmjPQhmwgWalPdab21OT5AJ6OVnf5+hDpQ68EwoP5XQkCGi1Fvh
	 zwGjd1CF/xVHDz4cCiMcUgg87ig5RG8NtwIubXYpeEj58iAlZTwtwylVWDhsz2+6gpU69
	 UszPHsO096Sgns5BtggycV0kxulDYt1Rl4fiNwv8J+HsHgALok2mCDS5rXvc9A7SQVflo
	 86JX/eRhAM318naTrRhB9UvOWvmwJcBjsgrEoeVUAENqdJduES07/S69xTUWkVcc6+sJT
	 SctKsFjqvTQRUG01KT6iuocwzznJ8WjYmRWf13ZokBPs8EJ0sHvSN0uVrAyJgvgeeuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798284469;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=szOc2akc5QzmPA2YgxBeISpifTmQ3NLzU65HDMdodCo=;
	b=Fp0DAOYHPd05rzxWe/ArLycFpo6TlvVFffoa/LJTpn/vaMDsOk2usvL911x4jsGtEFAz
	 XhrScN+tN/mToC0KAZEf/THPE1pKfGVD2QbNM/6Vv4oixTvi/2gm03T1pUULye/CGeA2w
	 D9FpRtV/bppQHb4hV6He9H0JqL0WT9iLFZyjgW1P/C+y+zFYeaP4S/0cQFgd8JSJFk6d0
	 Top2R9ZM05WTVXsINJ/z76WnfiQ00ygognwtpqYxLbDn0wQrgJD4meXd5ZQkVciwRAXqm
	 IzJM4nzqwLTiBb3ZgqhJ+S8WhQjYmOGJyZ5BUMoFuJGzJDGlvWgd8FhTzQCAlD5BuPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 052DE1F000DB;
	Sat, 26 Dec 2026 11:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798284469;
	bh=szOc2akc5QzmPA2YgxBeISpifTmQ3NLzU65HDMdodCo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BOcaUEgK46K/rbkbHFqWvQuSpb0r0a/X2FMB48izU+lJOpyYc9UHli7ZqCQz2Nppj
	 XQB5qT2S9r7sZuA7Git7oDXw9YyEkr3rRVKsIaXXDq/uoGAkEKaYEhkToVomoOdeaf
	 wEGcW1WWhmRFdqi78xPWLcQnBvhn9AVOMI6gqr0WprSmSX4LhTkN8rh7GgMBnFeFDQ
	 AzjZLiBBuoHaiv63TKOvIqpm/9rGIYTVQFelMDdMQ5WhNXgnfdp6p1CwVwxrRa0NOG
	 vyJvajoeq+DRPuLsA2HSW7gOvOjGZJXfDBPAHiojVfeBKtwxF9wkbTsKSEa0XbpXXB
	 dVNJjYpt4b1Ig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 578B757BEC;
	Sat, 26 Dec 2026 11:27:48 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 19:26:48 +0800
Subject: [PATCH net] ovpn: disallow TCP ULP stacking on ovpn sockets
To: Antonio Quartulli <antonio@openvpn.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Neal Cardwell <ncardwell@google.com>
Cc: Ralf Lici <ralf@mandelbit.com>, Sabrina Dubroca <sd@queasysnail.net>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Message-ID: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4>
X-Mailer: b4 0.16.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798284467; l=4161;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=7WjFyJzG9nqgnPbfKXHV+gtgrNnn+LlrBVfLPo7NQXA=;
 b=p3/EXrlM24PGuLi2L8bqlgRtgpH0x+AOoJ85Bf2/VcL5T6qZCCKBbuRy17bIhcZvZbRAiXjMz
 jKOwL8tqcNlCvvCaEpaQIJybCB5uo4FJ+4B3GVFDyAddQrjShi8wAaC
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

ovpn replaces sk->sk_prot on attached TCP sockets and unconditionally
restores the saved sk_prot on detach, which is incompatible with TCP
ULPs such as kTLS or espintcp that also install their own sk_prot and
cleanup callbacks.

Currently ovpn_tcp_socket_attach() only checks sk->sk_user_data, which
ULPs leave NULL, and ovpn_tcp_build_protos() inherits tcp_setsockopt(),
allowing a ULP to be stacked onto an ovpn TCP socket in either order.
Attaching kTLS after ovpn and then deleting the peer clobbers
sk->sk_prot back to tcp_prot, bypassing tls_sk_proto_close() on close,
leaking the TLS context, and triggering WARN_ON_ONCE(sk->sk_forward_alloc)
in inet_sock_destruct() when an open TX record is present.

Reject sockets that already have a ULP in ovpn_tcp_socket_attach(),
reject TCP_ULP in a dedicated ovpn_tcp_setsockopt() wrapper, and use
WRITE_ONCE() when swapping sk->sk_prot.  Also check
sk->sk_prot->setsockopt under lock_sock() in __tcp_set_ulp() so a
concurrent setsockopt(TCP_ULP) cannot race with
ovpn_tcp_socket_attach() after loading tcp_prot.

Fixes: 11851cbd60ea ("ovpn: implement TCP transport")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/net/ovpn/tcp.c | 20 +++++++++++++++-----
 net/ipv4/tcp_ulp.c     |  4 ++++
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
index f6a64e0..8aac85a 100644
--- a/drivers/net/ovpn/tcp.c
+++ b/drivers/net/ovpn/tcp.c
@@ -209,7 +209,7 @@ void ovpn_tcp_socket_detach(struct ovpn_socket *ovpn_sock)
 	/* restore CBs that were saved in ovpn_sock_set_tcp_cb() */
 	sk->sk_data_ready = peer->tcp.sk_cb.sk_data_ready;
 	sk->sk_write_space = peer->tcp.sk_cb.sk_write_space;
-	sk->sk_prot = peer->tcp.sk_cb.prot;
+	WRITE_ONCE(sk->sk_prot, peer->tcp.sk_cb.prot);
 
 	/* tcp_close() may race this function and could set
 	 * sk->sk_socket to NULL. It does so by invoking
@@ -554,8 +554,8 @@ int ovpn_tcp_socket_attach(struct ovpn_socket *ovpn_sock,
 	};
 	int ret;
 
-	/* make sure no pre-existing encapsulation handler exists */
-	if (ovpn_sock->sk->sk_user_data)
+	/* make sure no pre-existing encapsulation handler or ULP exists */
+	if (ovpn_sock->sk->sk_user_data || inet_csk_has_ulp(ovpn_sock->sk))
 		return -EBUSY;
 	rcu_assign_sk_user_data(ovpn_sock->sk, ovpn_sock);
 
@@ -591,10 +591,10 @@ int ovpn_tcp_socket_attach(struct ovpn_socket *ovpn_sock,
 	ovpn_sock->sk->sk_write_space = ovpn_tcp_write_space;
 
 	if (ovpn_sock->sk->sk_family == AF_INET) {
-		ovpn_sock->sk->sk_prot = &ovpn_tcp_prot;
+		WRITE_ONCE(ovpn_sock->sk->sk_prot, &ovpn_tcp_prot);
 		ovpn_sock->sk->sk_socket->ops = &ovpn_tcp_ops;
 	} else {
-		ovpn_sock->sk->sk_prot = &ovpn_tcp6_prot;
+		WRITE_ONCE(ovpn_sock->sk->sk_prot, &ovpn_tcp6_prot);
 		ovpn_sock->sk->sk_socket->ops = &ovpn_tcp6_ops;
 	}
 
@@ -669,6 +669,15 @@ static __poll_t ovpn_tcp_poll(struct file *file, struct socket *sock,
 	return mask;
 }
 
+static int ovpn_tcp_setsockopt(struct sock *sk, int level, int optname,
+			       sockptr_t optval, unsigned int optlen)
+{
+	if (level == SOL_TCP && optname == TCP_ULP)
+		return -EBUSY;
+
+	return tcp_prot.setsockopt(sk, level, optname, optval, optlen);
+}
+
 static void ovpn_tcp_build_protos(struct proto *new_prot,
 				  struct proto_ops *new_ops,
 				  const struct proto *orig_prot,
@@ -681,6 +690,7 @@ static void ovpn_tcp_build_protos(struct proto *new_prot,
 	new_prot->disconnect = ovpn_tcp_disconnect;
 	new_prot->close = ovpn_tcp_close;
 	new_prot->release_cb = ovpn_tcp_release;
+	new_prot->setsockopt = ovpn_tcp_setsockopt;
 	new_ops->poll = ovpn_tcp_poll;
 }
 
diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index b58045d..dc9d10d 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -136,6 +136,10 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
 	if (icsk->icsk_ulp_ops)
 		goto out_err;
 
+	err = -EBUSY;
+	if (READ_ONCE(sk->sk_prot)->setsockopt != tcp_setsockopt)
+		goto out_err;
+
 	err = -EINVAL;
 	if (sk_has_decrypt_user(sk))
 		goto out_err;


