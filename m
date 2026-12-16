Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412947;
	b=asBq2yzxPxVdy5PcM8ovdkq2m0qZMF/DUhnevPhuoKWqecHMYbvVfqyHqFGGEHvHzjaM
	 X3t/rGV06I5ZNEq70jJlowellbQdmh+b4bzhww71rMVQKgridJYUJLk9Xi0qua4UjkDMb
	 65vC5BviJyvLaRFAJEwbt9xRXloatGogEu4xR1q6sznSiinRClRHznV0nhZhFxy1xHCca
	 xyHWSfh0P+wMK5UsGYXsVUUnNRw32ie55KGwGQObeGAjY7ZnCXrDc3yIeYN/0ehx5CANi
	 mdJnChpDrnGvXH5iU5Wcf9UlcjnVnuvJpBeNxdseOyEv5osBh8O/7hJl1Dqx1brrIyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j/EQIwr6hNhAcscXmtZI14lLdppLUKI/BGZ9svfAwCE=;
	b=HQEOFhnBuUnJA17JRhip4NIpC10Soj84KAGcvi4kn8BT7gqyQNDKzCI/ntk3YNTOKaUP
	 /kYqfC2nDJab99t2nGwgXuEyWHUwX9hLVtjuZLyCcD3IXPhaPuhu4diPVcSI+ebIsu2DK
	 gzuuaHmAUDwkbIeRDLpwsanZrvwkEw/tLuYB5IukKoIH0rfkRTO5g9acFO5w4YmSR4cdp
	 tNWWxzmhEQ5Rdv+y5OXQkxslAGDsCV1UDJRlwzdnQko44A3lnufuGJOenegFcUNkdK3pE
	 YvcCyrcPMy2W+Amui5mquVA0TtRikgPCfEG+wFQ2VRe5g6MZffiYgqTRqpbTxwQJCdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huCY0D9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953D8606A31F;
	Wed, 16 Dec 2026 09:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huCY0D9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E27111F00936;
	Wed, 16 Dec 2026 09:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412947;
	bh=j/EQIwr6hNhAcscXmtZI14lLdppLUKI/BGZ9svfAwCE=;
	h=From:To:Cc:Subject:Date;
	b=huCY0D9nKmxgp4Y2LZINoPQieqXtxM3zD1Q7VQ7U1iWeMMPuoJE9TmMyhDumHFQ79
	 bd69qfnJOLwRkhLxKlVi4fNliaD+FA9jLNhKGc1AqHuVcVZLsHWkpVTPXLjSsLrpPe
	 OoHTxzO9h4/6R2XnPAmbE0K5bS1fsVcc9LqU3MmEJ02vjirVBuNtflt+OghdnqieOE
	 fnvhUY2xmlaG1N3ZI9ZFnFZmORt3cLV97gcY9QSQc2vRXFqT8bggbIbKo+gcK1M/dN
	 IOtYETyl5vPEQ1jN0lCCgqAW+D7llIxJcHHvxWrtxU9xBzpt8hQJWduSgjJx8HrUou
	 VWxfz4WJuQiuw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ying Xue <ying.xue@windriver.com>,
	Parthasarathy Bhuvaragan <parthasarathy.bhuvaragan@ericsson.com>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] tipc: Defer purging cong_links to tipc_sock_destruct()
Date: Wed, 16 Dec 2026 09:22:13 +0000
Message-ID: <20261216092222.1355846-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

In tipc_release(), tipc_dest_list_purge() is called on tsk->cong_links
and tsk->cong_link_cnt is cleared after release_sock() has already
dropped the socket lock.

However, a concurrent tipc_sk_rcv() that resolved the socket via
tipc_sk_lookup() before tipc_sk_remove() still holds a socket reference
and can acquire the socket spinlock after release_sock() returns.  When
such a receiver processes a SOCK_WAKEUP message in tipc_sk_proto_rcv(),
it calls tipc_dest_del() on tsk->cong_links and decrements
tsk->cong_link_cnt concurrently with the unlocked purge in
tipc_release(), leading to list corruption, use-after-free, or a
double-free of struct tipc_dest.

Move tipc_dest_list_purge() into tipc_sock_destruct() and drop the
unlocked clear of tsk->cong_link_cnt in tipc_release(), mirroring how
receive queue purging is deferred until the final socket reference is
released and no concurrent receive or timer paths remain.

Fixes: 365ad353c256 ("tipc: reduce risk of user starvation during link congestion")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/tipc/socket.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/tipc/socket.c b/net/tipc/socket.c
index 486620193a60..55e0988043e7 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -650,8 +650,6 @@ static int tipc_release(struct socket *sock)
 	sock_orphan(sk);
 	/* Reject any messages that accumulated in backlog queue */
 	release_sock(sk);
-	tipc_dest_list_purge(&tsk->cong_links);
-	tsk->cong_link_cnt = 0;
 	call_rcu(&tsk->rcu, tipc_sk_callback);
 	sock->sk = NULL;
 
@@ -2146,6 +2144,7 @@ static void tipc_data_ready(struct sock *sk)
 static void tipc_sock_destruct(struct sock *sk)
 {
 	__skb_queue_purge(&sk->sk_receive_queue);
+	tipc_dest_list_purge(&tipc_sk(sk)->cong_links);
 }
 
 static void tipc_sk_proto_rcv(struct sock *sk,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

