Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256718;
	b=hfrbt/6Ebe/4MX3orXmaALZyugAaMgokXuVoBGAWzlG74timTKDc5jHbuVjkOi2WrvGz
	 Yi6xvO7zPCwNskhiGdMlK+y5eYDoJR/CAv2v0V/f8tC3u5qMKMtwhHoxLM3KijAaJncjU
	 vD0aQxVZ5Q0gk2HZc3cpwPsezVDXqS4A8cAqMzOVSezpSQdSgbp/NQzdS/GeRzfNB1ojf
	 DvDfKozg4m/Ef9irvJkonTtV5ISoVt+/VOcBQctgI8p0OxVvAUR5Tpwtkvbm9R16pQjO5
	 vs5gBt5Gz+SLGvoVRp9tJQyaExdNGdeuT79CIsi/eKPwFKYEte6q39XVyqaAqQipCkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZWo4IUYrnpWOqTA0IF64NQ3uvuCM5oX+j5TRUakJEMQ=;
	b=XHZVmNujAhqmTDsPjP/FJfgM2/eZjJLHneDRWHy56KUYwewL1j0xcaUZ63pNQ9MZPdZ3
	 xzdNBfT8Rn+BVA0w2RIBGgVCZxGjdUHRHmDLn9KQahya27JD2hYhEhm5F352DLCtg+g29
	 vVI6s4flBGcMy9Lqvuka3KnxapAeR5/eeGcWM6kaerqxncGX36wfdCqOIsU8zzz6ExxjT
	 yvPZ8ifodWH3lHv0Pr6PyNmH4EWsSCHF57n+woUOFFqlB9QJBOIX95R7qxpkdx+OTvS6f
	 3VgG9FH0LAVUrKerAB465vnw16yi3+ymFOsSxF2mNmonVghVFAddjwOSUjs6cDbNXCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b="E6zFweG/";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7B3606A331
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7B3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E6zFweG/
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so2305244f8f.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797256716; x=1797861516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWo4IUYrnpWOqTA0IF64NQ3uvuCM5oX+j5TRUakJEMQ=;
        b=E6zFweG/4UzHiC5mkh2aNIW+aBaCVjwb7p94NNiaFtmWdwBsETQ8AfvvtvprgHNf4a
         qXQ9lXInWrbGLH2xnVo1EaAI1MSSFrAPI0aVAGIXyshml6BQGQTUt7VMpMbQyvcodvNc
         Ry9fC9m5VeuYwag0ykrXAVHXG3AZ2ydFJj/J6F/p/qJuD0eKY/RHNyteE53wi8PVXWAr
         M+vxmIYdAjh98nb4WXuUQLH6GnWZlP1NS0+OMeknH/rnKYP0tZIRErmKRbKmozhJgY71
         JtqIHu00oMz2jvD+hyW1m7fbJOwA4M3EbcvX5Bvw8UXVMFZDdUuoBmqDa0M+vQvAzP00
         VEKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256716; x=1797861516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZWo4IUYrnpWOqTA0IF64NQ3uvuCM5oX+j5TRUakJEMQ=;
        b=TcDw4sCiqy7t7L2qKX6oCnzrC7GLhlewVCa+C2XO/FJJakozoAJDzOmt09KsIpd4iU
         7xGRDvigQtisJGF8cIDxGczKwRw2RzqtoAIyT7CzRUToPbDnkKxB1F3vEsYI4YDt6XdM
         boB3ODDaAZ4JTmu60v6MAEza7P6Rm0LbNz5iUVHJf6vfDA280HOhNb/5cstRzyebFL33
         EOGMO9ANUgo9TDPqWdPBmO/C6B2N4Ghwlwq6fNIOnumrxATubPQvSRD8ZHGio/cysppP
         Actuyro+uxnL/VTlphiroQ0GjYFxB3S/M6Xb6TdB4mkg6PhxiawiSU+may+Z10g2UQlW
         +B1A==
X-Forwarded-Encrypted: i=1; AL+hErH5B0F4a0D+fKKAwRupVtAs7R/5jClTHf6a90RuRJq+gTT3DsORCDDODaTk6vjeEySJsm/jRkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/aZlFcHXPE6aXF0jqAyXpxyp6pcIqnbkCKHvqqtDWcPQTQNSY
	psyWkMN2Yrhx6iPz16oI5HXFyoEH0jje+rEpILmuRmS4AU/2RCzJlecRPxwL2zRfoRKW80r01W3
	fIy09Ef/VnItrI3sKxSswPTY9OKpiWC5pYRVdxA9GBnugKNCM57Q=
X-Gm-Gg: AZFdTZeJXMZrUIr2ddj13J814hAembuOEXua3uluFQN6he6UQO8b58EbmWkEYOzeizz
	C7heuPRZbwxrSsWwV/xImtie4giTSHm2l5JTNzjAim7yCTGdS+W0VFguZgO95Y+rZYU1cQB7pN5
	o5s/gsYqevGGielgFZ0FIX0sEgZ84dooVmPco3iXmfJVXUHcJd7mzX0hLyNqYFyPV5Ih8/JQZoa
	rDQ0KlFlgHKkfzO8LVVcXn8YF3FHCrXdNoun4YnBagZ+QxLelOyrNtlqn7pkyRfuPXzqhg9JMKl
	Iv4OhMLDf6WQ1iZcnl9Zi2nR/dXLCVZNZ6k0UwNs5szoYz8MpZG42kujbiqthivAqM7e4AWHMnE
	R3Q4CMfOnuFowBVV1bri2mkmTFLbamNpS0VHNDy0UYXMgtCg40dap7bzU6m0NU5pl/PN2H05UNE
	6/lgN2IJ27i5Fnx9gESmsH0VUN60/tcsumB1rXofdXsa98Ful81G9m1DdY1Dz6A3UH969uipg2E
	1mrVq9Ez7429CaE7s+OaUBQdyWXvHDSnOOQ0ZNvNgmkN3XdQdI8gwtjyO9lCSEd2OYLqKzNgakh
	SFy43aubQdFDq4bl1BhrBSwyo5hiKQuUf/9GiV2WkLkoWMWkMa3+IMVmpKUyttWBQJG2U3haDiY
	LNyTsIcC5GzBBoRrPSeo=
X-Received: by 2002:a5d:5f86:0:b0:4dc:87ee:2aa8 with SMTP id ffacd0b85a97d-4e5587fe354mr10002028f8f.21.1797256715170;
        Mon, 14 Dec 2026 05:58:35 -0800 (PST)
Received: from inifinity.homelan.mandelbit.com ([2001:67c:2fbc:1:4624:8675:7d6b:bd66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091f7sm10022283f8f.18.2026.12.14.05.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:58:34 -0800 (PST)
From: Antonio Quartulli <antonio@openvpn.net>
To: netdev@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Ralf Lici <ralf@mandelbit.com>,
	stable@vger.kernel.org,
	Antonio Quartulli <antonio@openvpn.net>
Subject: [PATCH net 4/4] ovpn: recheck UDP socket family before transmit
Date: Mon, 14 Dec 2026 14:58:27 +0100
Message-ID: <20261214135827.1480856-5-antonio@openvpn.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214135827.1480856-1-antonio@openvpn.net>
References: <20261214135827.1480856-1-antonio@openvpn.net>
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

From: Ralf Lici <ralf@mandelbit.com>

ovpn validates UDP peer remotes against the socket family when the
remote endpoint is configured through netlink. That is not enough, as
both the remote of a peer and the state of its socket can change after
the peer was configured.

The remote changes on RX when a peer floats. ovpn looks up the peer by
its peer ID without checking that the packet was received on the peer's
own socket, and takes the new remote family from the outer packet. If
the instance has UDP sockets of different families attached, a peer
using an AF_INET socket can therefore float to an IPv6 remote when a
valid packet for it arrives over IPv6 on another socket. Likewise, a
peer using an IPv6-only socket can float to an IPv4 remote.

The socket itself also remains owned by userspace. IPV6_V6ONLY can still
be set after the socket was attached, as long as it is not bound yet,
which leaves a dual-stack AF_INET6 socket unable to send to an IPv4
remote.

The IPv6 TX path relies on the socket carrying IPv6 state, as
ip6_dst_lookup_flow() dereferences inet6_sk(sk), which is NULL for
native AF_INET sockets. Checking the family at transmit time
guarantees that ovpn_udp6_output() is only reached with a socket that
has valid IPv6 state, regardless of how the peer remote was installed.

Recheck the socket family in ovpn_udp_output before selecting the UDP
transmit path. When the peer remote family no longer matches the socket
state, emit a ratelimited warning, drop the packet with -EAFNOSUPPORT
and delete the peer with TRANSPORT_ERROR.

Peer deletion is deferred through a common transport-error work item,
because the UDP transmit path can run from non-sleepable contexts while
ovpn_peer_del may release sockets and sleep. Use the same helper for TCP
transport errors instead of keeping a TCP-only deferred delete work
item.

Fixes: 08857b5ec5d9 ("ovpn: implement basic TX path (UDP)")
Cc: stable@vger.kernel.org
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: Antonio Quartulli <antonio@openvpn.net>
---
 drivers/net/ovpn/peer.c | 19 +++++++++++++++++++
 drivers/net/ovpn/peer.h |  5 +++--
 drivers/net/ovpn/tcp.c  | 23 +++--------------------
 drivers/net/ovpn/udp.c  | 28 +++++++++++++++++++++++++---
 4 files changed, 50 insertions(+), 25 deletions(-)

diff --git a/drivers/net/ovpn/peer.c b/drivers/net/ovpn/peer.c
index 2067825bb5b6..5e22015351eb 100644
--- a/drivers/net/ovpn/peer.c
+++ b/drivers/net/ovpn/peer.c
@@ -83,6 +83,24 @@ static void ovpn_peer_keepalive_send(struct work_struct *work)
 	local_bh_enable();
 }
 
+static void ovpn_peer_transport_error_work(struct work_struct *work)
+{
+	struct ovpn_peer *peer = container_of(work, struct ovpn_peer,
+					      transport_error_work);
+
+	ovpn_peer_del(peer, OVPN_DEL_PEER_REASON_TRANSPORT_ERROR);
+	ovpn_peer_put(peer);
+}
+
+void ovpn_peer_del_transport_error(struct ovpn_peer *peer)
+{
+	if (WARN_ON(!ovpn_peer_hold(peer)))
+		return;
+
+	if (!queue_work(ovpn_wq, &peer->transport_error_work))
+		ovpn_peer_put(peer);
+}
+
 /**
  * ovpn_peer_new - allocate and initialize a new peer object
  * @ovpn: the openvpn instance inside which the peer should be created
@@ -117,6 +135,7 @@ struct ovpn_peer *ovpn_peer_new(struct ovpn_priv *ovpn, u32 id)
 	kref_init(&peer->refcount);
 	ovpn_peer_stats_init(&peer->vpn_stats);
 	ovpn_peer_stats_init(&peer->link_stats);
+	INIT_WORK(&peer->transport_error_work, ovpn_peer_transport_error_work);
 	INIT_WORK(&peer->keepalive_work, ovpn_peer_keepalive_send);
 
 	ret = dst_cache_init(&peer->dst_cache, GFP_KERNEL);
diff --git a/drivers/net/ovpn/peer.h b/drivers/net/ovpn/peer.h
index 8256c628f769..de3222a9a232 100644
--- a/drivers/net/ovpn/peer.h
+++ b/drivers/net/ovpn/peer.h
@@ -72,6 +72,7 @@ struct ovpn_route_key {
  * @refcount: reference counter
  * @rcu: used to free peer in an RCU safe way
  * @release_entry: entry for the socket release list
+ * @transport_error_work: work used to delete peer on transport error
  * @keepalive_work: used to schedule keepalive sending
  */
 struct ovpn_peer {
@@ -107,8 +108,6 @@ struct ovpn_peer {
 			struct proto *prot;
 			const struct proto_ops *ops;
 		} sk_cb;
-
-		struct work_struct defer_del_work;
 	} tcp;
 	struct ovpn_crypto_state crypto;
 	struct dst_cache dst_cache;
@@ -128,6 +127,7 @@ struct ovpn_peer {
 	struct kref refcount;
 	struct rcu_head rcu;
 	struct llist_node release_entry;
+	struct work_struct transport_error_work;
 	struct work_struct keepalive_work;
 };
 
@@ -156,6 +156,7 @@ static inline void ovpn_peer_put(struct ovpn_peer *peer)
 struct ovpn_peer *ovpn_peer_new(struct ovpn_priv *ovpn, u32 id);
 int ovpn_peer_add(struct ovpn_priv *ovpn, struct ovpn_peer *peer);
 int ovpn_peer_del(struct ovpn_peer *peer, enum ovpn_del_peer_reason reason);
+void ovpn_peer_del_transport_error(struct ovpn_peer *peer);
 void ovpn_peers_free(struct ovpn_priv *ovpn, struct sock *sock,
 		     enum ovpn_del_peer_reason reason);
 
diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
index 36f3ff237990..f6a64e04d9af 100644
--- a/drivers/net/ovpn/tcp.c
+++ b/drivers/net/ovpn/tcp.c
@@ -143,11 +143,7 @@ static void ovpn_tcp_rcv(struct strparser *strp, struct sk_buff *skb)
 	ovpn_recv(peer, skb);
 	return;
 err:
-	/* take reference for deferred peer deletion. should never fail */
-	if (WARN_ON(!ovpn_peer_hold(peer)))
-		goto err_nopeer;
-	if (!queue_work(ovpn_wq, &peer->tcp.defer_del_work))
-		ovpn_peer_put(peer);
+	ovpn_peer_del_transport_error(peer);
 	ovpn_dev_dstats_rx_dropped(peer->ovpn->dev);
 err_nopeer:
 	kfree_skb(skb);
@@ -235,7 +231,7 @@ void ovpn_tcp_socket_wait_finish(struct ovpn_socket *sock)
 {
 	struct ovpn_peer *peer = sock->peer;
 
-	/* NOTE: we don't wait for peer->tcp.defer_del_work to finish:
+	/* NOTE: we don't wait for peer->transport_error_work to finish:
 	 * either the worker is not running or this function
 	 * was invoked by that worker.
 	 */
@@ -278,9 +274,7 @@ static void ovpn_tcp_send_sock(struct ovpn_peer *peer, struct sock *sk)
 			/* in case of TCP error we can't recover the VPN
 			 * stream therefore we abort the connection
 			 */
-			ovpn_peer_hold(peer);
-			if (!queue_work(ovpn_wq, &peer->tcp.defer_del_work))
-				ovpn_peer_put(peer);
+			ovpn_peer_del_transport_error(peer);
 
 			/* we bail out immediately and keep tx_in_progress set
 			 * to true. This way we prevent more TX attempts
@@ -550,15 +544,6 @@ static void ovpn_tcp_build_protos(struct proto *new_prot,
 				  const struct proto *orig_prot,
 				  const struct proto_ops *orig_ops);
 
-static void ovpn_tcp_peer_del_work(struct work_struct *work)
-{
-	struct ovpn_peer *peer = container_of(work, struct ovpn_peer,
-					      tcp.defer_del_work);
-
-	ovpn_peer_del(peer, OVPN_DEL_PEER_REASON_TRANSPORT_ERROR);
-	ovpn_peer_put(peer);
-}
-
 /* Set TCP encapsulation callbacks */
 int ovpn_tcp_socket_attach(struct ovpn_socket *ovpn_sock,
 			   struct ovpn_peer *peer)
@@ -591,8 +576,6 @@ int ovpn_tcp_socket_attach(struct ovpn_socket *ovpn_sock,
 		goto err;
 	}
 
-	INIT_WORK(&peer->tcp.defer_del_work, ovpn_tcp_peer_del_work);
-
 	__sk_dst_reset(ovpn_sock->sk);
 	skb_queue_head_init(&peer->tcp.user_queue);
 	skb_queue_head_init(&peer->tcp.out_queue);
diff --git a/drivers/net/ovpn/udp.c b/drivers/net/ovpn/udp.c
index 055cdb1bee13..b61df8945391 100644
--- a/drivers/net/ovpn/udp.c
+++ b/drivers/net/ovpn/udp.c
@@ -415,6 +415,7 @@ static int ovpn_udp_output(struct ovpn_peer *peer, struct dst_cache *cache,
 			   struct sock *sk, struct sk_buff *skb,
 			   struct ovpn_route_key *key)
 {
+	unsigned short sock_family;
 	struct ovpn_bind *bind;
 	int ret;
 
@@ -431,18 +432,39 @@ static int ovpn_udp_output(struct ovpn_peer *peer, struct dst_cache *cache,
 		goto out;
 	}
 
+	sock_family = READ_ONCE(sk->sk_family);
+	ret = -EAFNOSUPPORT;
 	switch (bind->remote.in4.sin_family) {
 	case AF_INET:
+		/* IPv4 remote on an IPv6-only socket: either IPV6_V6ONLY was
+		 * set after attach or the peer floated here via another socket
+		 */
+		if (unlikely(sock_family == AF_INET6 && ipv6_only_sock(sk))) {
+			net_warn_ratelimited("%s: peer %u: IPv4 remote, IPv6-only socket\n",
+					     netdev_name(peer->ovpn->dev),
+					     peer->id);
+			ovpn_peer_del_transport_error(peer);
+			break;
+		}
+
 		ret = ovpn_udp4_output(peer, bind, cache, sk, skb, key);
 		break;
 #if IS_ENABLED(CONFIG_IPV6)
 	case AF_INET6:
+		/* IPv6 remote on an AF_INET socket: the peer floated here via
+		 * another socket
+		 */
+		if (unlikely(sock_family != AF_INET6)) {
+			net_warn_ratelimited("%s: peer %u: IPv6 remote, IPv4 socket\n",
+					     netdev_name(peer->ovpn->dev),
+					     peer->id);
+			ovpn_peer_del_transport_error(peer);
+			break;
+		}
+
 		ret = ovpn_udp6_output(peer, bind, cache, sk, skb, key);
 		break;
 #endif
-	default:
-		ret = -EAFNOSUPPORT;
-		break;
 	}
 
 out:
-- 
2.56.1

