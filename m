Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256713;
	b=QuEAI1j9ctHg+GUIGF1oqik+jNzGyvrV2WgwspFQWEKTuU1wBu6HsjD4ivotw3TY2GLY
	 KFdNsiW2LZK6UMfSXgQVm6nCOgpTlXoyYL6DiWwuT0PYCOJAkXiAVIqNbIvq9nPkmpa2c
	 kLRWp1lFMH98TkU8oHR0ifq4r00DwXQS3UH6kWFdzKUYdYPYu7Q3A3lQ69YUCR2UCiMYD
	 jIJI66imgIt+SGjMpaGUB49SLiUuQyiwFmJc4PPXzW+D4kLjEozCZX/zc2WRq5fsOU3Vc
	 nXtoTmdQ0iGU2QL4s0n3pur1xYbqL/XMlCs5VMNBZaFWtrrNT5pqPVfWQB0g3kUe9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=46XDZeZQYaRLySBDFF7I552ls/rtTT8mvRkWKr+bl5U=;
	b=HVwAmGG+I/bxJQsifysViSsf3fpIZYw6ojw540upSzwF+V2IuYD8SNwQEuC3rBNkP5Xu
	 rf8HEFwkQoTemd6wudr8K5nWRYlruddKP8KfkLTT37Vj3HFQQqHqREg5FOkCVpaAzCz/a
	 BwBRuiUAWx9o9WQ8ASspca9vqfmJBMmJ0c31f2BLucec92uwxp/uKCZnYavPHCrpGW26K
	 Q1PTjXagJjsjTO5D0M+ocWUL9e+kxH40wTZOqCoriHPrj03vpk94lF5Na+LiwD+xp5HIK
	 ajEp1dXh727Zy0Dq1Q32ER6PznuH8eKEwqeUmrZjOozK4TBeW8XItvBPd75/s0+OgyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OUo40KXU;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77720606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77720606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OUo40KXU
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso3832472a12.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797256712; x=1797861512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=46XDZeZQYaRLySBDFF7I552ls/rtTT8mvRkWKr+bl5U=;
        b=OUo40KXUpTsQBfncTYHvhS/dpb+lVaRE0nrBk44VFJ+FYArs8Kxte1SuPytfHwCn0V
         mVn4nynA9K7mev9A67r+TjQw0WCjg5wtSSIal4ed2KuItE/0zLDVHTH8CxxZ6vSx/K47
         udqWKqIfwU3c+Xukr9jOyAEum7Kh2BzRRVvJ2+Xz4CicZLakMhtqwKOBTWkdNUXLiS6c
         uZzQJLfMBiEDDekwBNui5ZquXf9Ytk9TBqi69I5yKTUcvOkbKoKTx2L4msCXmZDHxTIC
         j303cIAPFEUMhdVJ3mMktFSwLydRFHDo2fIYA74TSIlySaq1hEv+9mcZ9Jol7VwqNFVb
         kUYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256712; x=1797861512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=46XDZeZQYaRLySBDFF7I552ls/rtTT8mvRkWKr+bl5U=;
        b=0IacbBpITv5c8b5rB2u2SeE+JLcrwKrISG1r7iqkKiQhtx58J+kDQpGunW3J15hduc
         FKTOAQx5/vR8OAw2uI4HLS/zsyAvPoupbzVPWfKfRhhnyfJkGf9DRPMw5NJ80CHw++3P
         8M2xEuoYd2R1A9VCeDHosGF4a8apipzdJIheP1gI0ea9Kyv8mB1oeQmnZIEmcjDQoiGn
         zjpiRn/8Ye+g83suAJNTOJwe0rARL0gbTZ8TX7sXjzZBY76LIgVISACcmf8VfzQSWgdK
         unP1kncE/gLXB8xvGTFTf2sN1bqgkNOo3VNODwADVCmmmmKXmyNuKDy3OkyuwhDAc0D0
         IkQA==
X-Forwarded-Encrypted: i=1; AL+hErEiMTjJrq9rr1tZtvZy161LR9DSfelgMmFHOuvN4Oc23K3/gZCbWF5svuWC9vXAV5wDeMNHdCo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHVZnBeJjys0WngTnipYVC/VZlloO6pvI99O2Uz1UIRJzzgohv
	4PVtjBASyHy8IuiysIwzoR3xztTtavSMzezp8rOJSEL5ed+j0TjoB8i0J978/IcDZbWxZiI5xMf
	OI7rA09eYAJpafVcq8hc8yZo36NizmFwQw1NgOgh131ZsrxwDd2w=
X-Gm-Gg: AZFdTZeYc61XJ7zZtOcvEBJQfWGVRtLUU7vfs27y5sPj/uEze01eJQjITLsLbRarLMV
	bS98kF5oNAIxvjpjgZ3PFDyHGB1cy+CmZaXtYWL+o2ZrsUp7EJvNLQoVoUGjtZyr2Wu8+C1KS+4
	URPgP9c3goa0qyuGSrzrENzgd/Xi8WS8uS75xgeTitAb3G4rYt1C9vSf33WQNEXbqexg8DharcB
	vbXvx/zfdAMU5kSIn8cJTBgPnvnvugMfU075ZIB2165hq6fv4tJUHjby7+ZLf2V/glyAbzD4eRs
	NO0a2xCntalGOyi4f4ql3LLs1XeUNR60nud5xVFjh+2f1zWZaDASxyKTzLooSmK87LcATfm7Ivs
	rJcQNDNKd449hWbkn9GHlGtYX354B48CyxPVZG+K9FwLVXkj9OcSzJhv3dXhsYkDNhWUAcGN1Kf
	3d/rdILWRMGickVdm644akRKeMWuhn+2CaBf8ktnrZIn9ofUgXQH/Zq+vBDHCnitoyntNQaSkIS
	AhMYChqZqpY8rG65u7i0HGU76ru6ve9czWPvwBNba8bwnrOOhfpBb+XgKVv2ulD4aYCAa6zNdkn
	TtVcGJZv1FX9xVSGI9NK+1ZD8hp8LzW1c0mWkKWinNre2ZSgYfGAhkoMtFXkmKccjS/u0cRboZI
	3CiGU4jKsWzz5Yrsr3zQ=
X-Received: by 2002:a05:6402:2344:b0:6c6:17ba:5c57 with SMTP id 4fb4d7f45d1cf-6c617c9a7c3mr1643849a12.21.1797256711744;
        Mon, 14 Dec 2026 05:58:31 -0800 (PST)
Received: from inifinity.homelan.mandelbit.com ([2001:67c:2fbc:1:4624:8675:7d6b:bd66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091f7sm10022283f8f.18.2026.12.14.05.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:58:31 -0800 (PST)
From: Antonio Quartulli <antonio@openvpn.net>
To: netdev@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Ralf Lici <ralf@mandelbit.com>,
	Antonio Quartulli <antonio@openvpn.net>,
	stable@vger.kernel.org,
	Ji WANG <jiwangcdi@gmail.com>,
	Bernhard Schmidt <berni@birkenwald.de>
Subject: [PATCH net 1/4] ovpn: avoid nesting TCP transport socket locks
Date: Mon, 14 Dec 2026 14:58:24 +0100
Message-ID: <20261214135827.1480856-2-antonio@openvpn.net>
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

A TCP transport socket may transmit while its spinlock is held, e.g. in
ovpn_tcp_send_skb(), ovpn_tcp_release() or the TCP RX/timer paths. If
the outer packet is routed into an ovpn interface, ovpn_tcp_send_skb()
takes the spinlock of the selected peer's socket while the first one is
still held. This deadlocks when it is the same socket or when two peers
are routed through each other.

The originating socket cannot be reliably identified from the skb:
skb->sk may be unset, and a qdisc on the ovpn device may dequeue another
flow's packet while a transport socket lock is held. Therefore use
spin_trylock() and defer transmission to the TX worker when the socket
lock is busy, including on plain contention. out_queue becomes
the generic deferred TX queue, protected by its own lock since packets
are now added without the socket lock. New packets are queued behind
deferred ones to keep ordering, and the queue is drained by the next
ovpn sender, the TX worker or release_cb. Nothing is sent on a socket
that was meanwhile detached or attached to another peer.

Under contention, e.g. while the RX path holds the socket lock, some TX
now goes through the worker, at the cost of some latency and CPU.

Fixes: 11851cbd60ea ("ovpn: implement TCP transport")
Cc: stable@vger.kernel.org
Cc: Ji WANG <jiwangcdi@gmail.com>
Reported-by: Bernhard Schmidt <berni@birkenwald.de>
Closes: https://lore.kernel.org/openvpn-devel/auJj5Ld6uMjPb2eS@fliwatuet.svr02.mucip.net/
Signed-off-by: Antonio Quartulli <antonio@openvpn.net>
---
 drivers/net/ovpn/io.c   |   2 +-
 drivers/net/ovpn/peer.h |   2 +-
 drivers/net/ovpn/tcp.c  | 117 +++++++++++++++++++++++++++++-----------
 drivers/net/ovpn/tcp.h  |   2 +-
 4 files changed, 88 insertions(+), 35 deletions(-)

diff --git a/drivers/net/ovpn/io.c b/drivers/net/ovpn/io.c
index f14eb4e6c46a..3282c3b0bf58 100644
--- a/drivers/net/ovpn/io.c
+++ b/drivers/net/ovpn/io.c
@@ -284,7 +284,7 @@ void ovpn_encrypt_post(void *data, int ret)
 		ovpn_udp_send_skb(peer, sock->sk, skb);
 		break;
 	case IPPROTO_TCP:
-		ovpn_tcp_send_skb(peer, sock->sk, skb);
+		ovpn_tcp_send_skb(peer, sock, skb);
 		break;
 	default:
 		/* no transport configured yet */
diff --git a/drivers/net/ovpn/peer.h b/drivers/net/ovpn/peer.h
index 1879bfb76992..8256c628f769 100644
--- a/drivers/net/ovpn/peer.h
+++ b/drivers/net/ovpn/peer.h
@@ -45,7 +45,7 @@ struct ovpn_route_key {
  * @tcp: keeps track of TCP specific state
  * @tcp.strp: stream parser context (TCP only)
  * @tcp.user_queue: received packets that have to go to userspace (TCP only)
- * @tcp.out_queue: packets on hold while socket is taken by user (TCP only)
+ * @tcp.out_queue: packets deferred for later transmission (TCP only)
  * @tcp.tx_in_progress: true if TX is already ongoing (TCP only)
  * @tcp.out_msg.skb: packet scheduled for sending (TCP only)
  * @tcp.out_msg.offset: offset where next send should start (TCP only)
diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
index 8fe8a8e750a4..36f3ff237990 100644
--- a/drivers/net/ovpn/tcp.c
+++ b/drivers/net/ovpn/tcp.c
@@ -23,11 +23,6 @@
 #include "skb.h"
 #include "tcp.h"
 
-#define OVPN_TCP_DEPTH_NESTING	2
-#if OVPN_TCP_DEPTH_NESTING == SINGLE_DEPTH_NESTING
-#error "OVPN TCP requires its own lockdep subclass"
-#endif
-
 static struct proto ovpn_tcp_prot __ro_after_init;
 static struct proto_ops ovpn_tcp_ops __ro_after_init;
 static struct proto ovpn_tcp6_prot __ro_after_init;
@@ -313,6 +308,49 @@ static void ovpn_tcp_send_sock(struct ovpn_peer *peer, struct sock *sk)
 	peer->tcp.tx_in_progress = false;
 }
 
+static void ovpn_tcp_send_sock_skb(struct ovpn_peer *peer, struct sock *sk,
+				   struct sk_buff *skb)
+{
+	if (peer->tcp.out_msg.skb)
+		ovpn_tcp_send_sock(peer, sk);
+
+	if (peer->tcp.out_msg.skb) {
+		ovpn_dev_dstats_tx_dropped(peer->ovpn->dev);
+		kfree_skb(skb);
+		return;
+	}
+
+	peer->tcp.out_msg.skb = skb;
+	peer->tcp.out_msg.len = skb->len;
+	peer->tcp.out_msg.offset = 0;
+	ovpn_tcp_send_sock(peer, sk);
+}
+
+/* send queued packets, dropping them while TX is blocked. Only packets queued
+ * before the call are sent: a packet routed back to this socket is
+ * re-queued while sending, and would otherwise make this loop endless
+ */
+static void ovpn_tcp_flush_queue(struct ovpn_peer *peer, struct sock *sk)
+{
+	unsigned int n = skb_queue_len_lockless(&peer->tcp.out_queue);
+	struct sk_buff *skb;
+
+	while (n-- && (skb = skb_dequeue(&peer->tcp.out_queue)))
+		ovpn_tcp_send_sock_skb(peer, sk, skb);
+}
+
+/* the socket may have been detached or attached to another peer */
+static bool ovpn_tcp_sock_is_attached(struct ovpn_socket *sock)
+{
+	bool ret;
+
+	rcu_read_lock();
+	ret = rcu_dereference_sk_user_data(sock->sk) == sock;
+	rcu_read_unlock();
+
+	return ret;
+}
+
 void ovpn_tcp_tx_work(struct work_struct *work)
 {
 	struct ovpn_socket *sock;
@@ -320,58 +358,77 @@ void ovpn_tcp_tx_work(struct work_struct *work)
 	sock = container_of(work, struct ovpn_socket, tcp_tx_work);
 
 	lock_sock(sock->sk);
-	if (sock->peer)
+	if (sock->peer && ovpn_tcp_sock_is_attached(sock)) {
 		ovpn_tcp_send_sock(sock->peer, sock->sk);
+		ovpn_tcp_flush_queue(sock->peer, sock->sk);
+	}
 	release_sock(sock->sk);
 }
 
-static void ovpn_tcp_send_sock_skb(struct ovpn_peer *peer, struct sock *sk,
-				   struct sk_buff *skb)
+static bool ovpn_tcp_enqueue(struct ovpn_peer *peer, struct sk_buff *skb)
 {
-	if (peer->tcp.out_msg.skb)
-		ovpn_tcp_send_sock(peer, sk);
+	struct sk_buff_head *queue = &peer->tcp.out_queue;
+	unsigned long flags;
+	bool ret = false;
+
+	spin_lock_irqsave(&queue->lock, flags);
+	if (skb_queue_len(queue) < READ_ONCE(net_hotdata.max_backlog)) {
+		__skb_queue_tail(queue, skb);
+		ret = true;
+	}
+	spin_unlock_irqrestore(&queue->lock, flags);
 
-	if (peer->tcp.out_msg.skb) {
+	if (!ret) {
 		ovpn_dev_dstats_tx_dropped(peer->ovpn->dev);
 		kfree_skb(skb);
-		return;
 	}
 
-	peer->tcp.out_msg.skb = skb;
-	peer->tcp.out_msg.len = skb->len;
-	peer->tcp.out_msg.offset = 0;
-	ovpn_tcp_send_sock(peer, sk);
+	return ret;
 }
 
-void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct sock *sk,
+void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct ovpn_socket *sock,
 		       struct sk_buff *skb)
 {
+	struct sock *sk = sock->sk;
 	u16 len = skb->len;
 
 	*(__be16 *)__skb_push(skb, sizeof(u16)) = htons(len);
 
-	spin_lock_nested(&sk->sk_lock.slock, OVPN_TCP_DEPTH_NESTING);
+	/* we may be called while a transport socket spinlock is held (even
+	 * this same one): never spin, defer to the worker instead
+	 */
+	if (!spin_trylock(&sk->sk_lock.slock)) {
+		if (ovpn_tcp_enqueue(peer, skb))
+			queue_work(ovpn_wq, &sock->tcp_tx_work);
+		return;
+	}
+
+	if (unlikely(!ovpn_tcp_sock_is_attached(sock))) {
+		spin_unlock(&sk->sk_lock.slock);
+		ovpn_dev_dstats_tx_dropped(peer->ovpn->dev);
+		kfree_skb(skb);
+		return;
+	}
+
 	if (sock_owned_by_user(sk)) {
-		if (skb_queue_len(&peer->tcp.out_queue) >=
-		    READ_ONCE(net_hotdata.max_backlog)) {
-			ovpn_dev_dstats_tx_dropped(peer->ovpn->dev);
-			kfree_skb(skb);
-			goto unlock;
+		/* flushed by ovpn_tcp_release() */
+		ovpn_tcp_enqueue(peer, skb);
+	} else if (!skb_queue_empty_lockless(&peer->tcp.out_queue)) {
+		/* preserve ordering with deferred packets and drain them here */
+		if (ovpn_tcp_enqueue(peer, skb)) {
+			ovpn_tcp_send_sock(peer, sk);
+			ovpn_tcp_flush_queue(peer, sk);
 		}
-		__skb_queue_tail(&peer->tcp.out_queue, skb);
 	} else {
 		ovpn_tcp_send_sock_skb(peer, sk, skb);
 	}
-unlock:
 	spin_unlock(&sk->sk_lock.slock);
 }
 
 static void ovpn_tcp_release(struct sock *sk)
 {
-	struct sk_buff_head queue;
 	struct ovpn_socket *sock;
 	struct ovpn_peer *peer;
-	struct sk_buff *skb;
 
 	rcu_read_lock();
 	sock = rcu_dereference_sk_user_data(sk);
@@ -391,11 +448,7 @@ static void ovpn_tcp_release(struct sock *sk)
 	}
 	rcu_read_unlock();
 
-	__skb_queue_head_init(&queue);
-	skb_queue_splice_init(&peer->tcp.out_queue, &queue);
-
-	while ((skb = __skb_dequeue(&queue)))
-		ovpn_tcp_send_sock_skb(peer, sk, skb);
+	ovpn_tcp_flush_queue(peer, sk);
 
 	peer->tcp.sk_cb.prot->release_cb(sk);
 	ovpn_peer_put(peer);
diff --git a/drivers/net/ovpn/tcp.h b/drivers/net/ovpn/tcp.h
index a3aa3570ae5e..9f2b5efcbd3a 100644
--- a/drivers/net/ovpn/tcp.h
+++ b/drivers/net/ovpn/tcp.h
@@ -30,7 +30,7 @@ void ovpn_tcp_socket_wait_finish(struct ovpn_socket *sock);
  * Required by the OpenVPN protocol in order to extract packets from
  * the TCP stream on the receiver side.
  */
-void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct sock *sk,
+void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct ovpn_socket *sock,
 		       struct sk_buff *skb);
 void ovpn_tcp_tx_work(struct work_struct *work);
 
-- 
2.56.1

