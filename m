Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911845;
	b=aGETWvGYVmDlBFLJT4aNpK+6vVrfkbQPIwh6SfXXCodktgqiKsI3t4jneju31GD2un9+
	 LytjkIdjvnDyrrjnJd0ksdYViAWp+BVlZLfPY8CbXVlaq62LcHNCBlW7Cw1Gr5XIRNmmJ
	 l/eZrt5bvRw431sZsKKWXtDJURU2pBmv59k6wIDCzp1HIU6pZ7T5IFYm9fEslIRAD1mrx
	 elpdhkUQL10cCgukpflxsmb9Yp4du4U7MZDbW7THs+rnTwceG7Lut6uaZkPoBdAsW/CAc
	 dLXH5ZaF7++9c6hTuD2PuwQ4BE5HCLztsEIflm/eEuGNL6qXkZ5N4vk9v3K+2hH8fTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911845;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=ozzbSbxGmQQlCRrF26O4uf2e/2W4Ab+p9njUeMk+7Jw=;
	b=sqsekD2ljvOFJbb1gurSQBbv/UyqvCeG3FL84UcolN+NSdJocDv3hLmbpIOj2BqC+LUR
	 csiYjUs4MMWZZEhP/J04POlQdWRqY67juHrBEv32xIgkj0l7NeeYYKiVqUFrA8UsTbSvA
	 auQ6MR6GJyiJy8nKf/n0+Fo5yIY6hhdQXfvv+4u1sXsfnvzHjWjnkw0P6jIL6ZzRlFwg+
	 1mA6jgSSwH6kaSdTDBSa0ny7WStzEZqk93X89IZwzoje3bIKGcvTlX3PLT8aDhe6TtgWu
	 oRZy4AHZqN5B1x0N/9WfiMX+42G/D01fs4TGXcZf7rKy0qlSbLXnFf+FZ3KQSnSjWKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=qnze9xVV;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F3F606A336;
	Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=qnze9xVV
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jlZNq2Cn4zFqfj;
	Thu, 10 Dec 2026 15:10:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796911835;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ozzbSbxGmQQlCRrF26O4uf2e/2W4Ab+p9njUeMk+7Jw=;
	b=qnze9xVVEpgH6Ip9QEvvrKOOFgfYR3DBHwDGBQudVUJAhVAhWIDVUmeDvSvieR2DybsbOe
	c894kAOvVH0J98n9cRsFuPkGQTuZz0psQP4Ef7+F03cvD8Y0ZJawpkMGucI8vloLpkn+tH
	JAho8vrwKBbZeEK91r+I2ZZ3VpfuoR+bOjaUZTJbw8DSFXlIVzCs4xOV3vhj4gZDHr1OrE
	WdcYdWxmynYdwpyxUVBlY0+2YDopj4o9jFLZtyngw2QHaC8n2C3jQgyEDOCRXmHVtS+MhD
	OeDcY9orf5FZ45dmzRhMjibs28hKT/Xr5n8KLiMRfeJMKHggkFKQu2F2ayp8cQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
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
Subject: [PATCH net 1/4] ovpn: drop TCP packets instead of deadlocking on nested socket locks
Date: Thu, 10 Dec 2026 15:10:24 +0100
Message-ID: <20261210141027.1691668-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210141027.1691668-1-antonio@mandelbit.com>
References: <20261210141027.1691668-1-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jlZNq2Cn4zFqfj

From: Antonio Quartulli <antonio@openvpn.net>

A TCP transport socket may transmit while its spinlock is held, e.g. in
ovpn_tcp_send_skb(), ovpn_tcp_release() or the TCP RX/timer paths. If
the outer packet is routed into an ovpn interface, ovpn_tcp_send_skb()
spins on the spinlock of the selected peer's socket while the first one
is still held. This deadlocks when it is the same socket or when two
peers are routed through each other.

When the skb was generated by an ovpn TCP transport socket, only
trylock the target socket and drop the packet if the lock is busy.

Packets that no longer carry the originating transport socket are not
covered. Legitimate nested TCP tunnels may lose packets, and
throughput, when the outer socket lock is busy.

Fixes: 11851cbd60ea ("ovpn: implement TCP transport")
Cc: stable@vger.kernel.org
Cc: Ji WANG <jiwangcdi@gmail.com>
Reported-by: Bernhard Schmidt <berni@birkenwald.de>
Closes: https://lore.kernel.org/openvpn-devel/auJj5Ld6uMjPb2eS@fliwatuet.svr02.mucip.net/
Signed-off-by: Antonio Quartulli <antonio@openvpn.net>
---
 drivers/net/ovpn/tcp.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
index 8fe8a8e750a4..c2931e370486 100644
--- a/drivers/net/ovpn/tcp.c
+++ b/drivers/net/ovpn/tcp.c
@@ -343,6 +343,18 @@ static void ovpn_tcp_send_sock_skb(struct ovpn_peer *peer, struct sock *sk,
 	ovpn_tcp_send_sock(peer, sk);
 }
 
+/* true if skb was generated by an ovpn TCP transport socket */
+static bool ovpn_tcp_skb_from_transport(const struct sk_buff *skb)
+{
+	const struct proto *prot;
+
+	if (!skb->sk)
+		return false;
+
+	prot = READ_ONCE(skb->sk->sk_prot);
+	return prot == &ovpn_tcp_prot || prot == &ovpn_tcp6_prot;
+}
+
 void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct sock *sk,
 		       struct sk_buff *skb)
 {
@@ -350,7 +362,19 @@ void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct sock *sk,
 
 	*(__be16 *)__skb_push(skb, sizeof(u16)) = htons(len);
 
-	spin_lock_nested(&sk->sk_lock.slock, OVPN_TCP_DEPTH_NESTING);
+	/* the outer packet of a transport socket may be routed back into
+	 * ovpn while that socket's lock is held: never spin in this case,
+	 * as it may be this same lock or one in a lock cycle
+	 */
+	if (ovpn_tcp_skb_from_transport(skb)) {
+		if (!spin_trylock(&sk->sk_lock.slock)) {
+			ovpn_dev_dstats_tx_dropped(peer->ovpn->dev);
+			kfree_skb(skb);
+			return;
+		}
+	} else {
+		spin_lock_nested(&sk->sk_lock.slock, OVPN_TCP_DEPTH_NESTING);
+	}
 	if (sock_owned_by_user(sk)) {
 		if (skb_queue_len(&peer->tcp.out_queue) >=
 		    READ_ONCE(net_hotdata.max_backlog)) {
-- 
2.56.1

