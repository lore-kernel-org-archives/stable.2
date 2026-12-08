Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744207;
	b=SBXYW6ip9d2DQKAG+BcYNyd2+Yrf5YYF1y4UC/R4yFd1LiQr6YsbRoezyCUQyGhafYHj
	 clQSpUu3c6qH8IQao1tIAjX23/QkEIj67mrGSElV2Dwp7I9unPrKALem10yYQgEHORuv9
	 EPqTFSIyBDBbF0G/kNbOhPhhxsalfkxsMQ69lv0e/ZLBDcVILfBGid2GNrtcJ8K8AzaMK
	 3Y77mtzYEs688sRayjHBWjjXZ7WofOS7RJmhWYbITAv9Wy/p9rQWJxMX2D3OL+3q58BcJ
	 n+L20bmjmrWxvefq7ML6hcTIP9YOjk2weVoofH+JYw7TFU/moGClFQxXCZHle5pxsLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kvQM9O/9YiVkNQb4RMcDJjna7pL6r6x5WQuTqu5XMT8=;
	b=XY6sEh3xJMHk8mC2GxIdxeOi7umZi9kqS6RDWP/Oz/Z/sc4eUj2gXQBNaVbzaphKRN+k
	 XoUutFE2lnXRrdnUjxwWcwfiU1O6hZP2Zka1lIW/eldnq3HlmY/DeqlALWOqNgESPj6ii
	 pFHc1QXKjRjWEM/GQjvcUqCgNhreZraATes6rFxAiOjbZU4grFFptAvJQ7Qa8fDgI/Q97
	 2brtCf60ZkQMt7G0H0bfiuf+RXO1OmwuZ+v34d1tvLR1TvUJpAa++gn26Bv39u/tJxMGc
	 GBhYtCYWKMXzdQjx26k67KKZxGuH5yCeOxb/kt8k0A4lnZNU6FDmAVk1NA3aX8R/bgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCQxm2vV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49453606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCQxm2vV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14FF01F00A04;
	Tue,  8 Dec 2026 15:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744206;
	bh=kvQM9O/9YiVkNQb4RMcDJjna7pL6r6x5WQuTqu5XMT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gCQxm2vVZUENkV3ie75Iowoyj0Dh5JSIzURA0D3wQo2jiJ0T8jh92X9pcajieBHM8
	 e1tB167qV890GPnP2FqCMecOF+FfahVn799uzLHi+FtWG91xC3V2avmnGKUVxGiT7j
	 QmZf3HgfhelX9WhH3rbrbckG5lefDyUA+y+0vDFgtq9DhLsHbhcjya34RT7J7K3rHK
	 llP3xyhr1V7ABytq/Pfqitde8+PRinfvnSGJHbfu6iJZ7+xnKDpIXv9tmirf1sejVf
	 PpUBy6aOrG8yjhIK9Ly5ckhPaIX5WXA3VSW/SJ/Zie+6vTOqmzuaPcmYmeQ6L68dK5
	 MbOyn7cZKVL2Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Sashiko AI review <netdev-bot+sashiko@kernel.org>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/3] tcp: purge Fast Open RST queue when listen() fails
Date: Tue,  8 Dec 2026 10:36:42 -0500
Message-ID: <20261208153620.2625472-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208153620.2625472-1-sashal@kernel.org>
References: <2026120745-refreeze-unclothed-99c7@gregkh>
 <20261208153620.2625472-1-sashal@kernel.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 342e62fd34c2674e82bffc89cb5c7091924986d9 ]

inet_csk_listen_start() moves the socket to TCP_LISTEN before calling
->get_port() and ->hash(). If one of them fails, the socket goes back
to TCP_CLOSE without going through inet_csk_listen_stop().

If the socket was a Fast Open listener in a previous life, and was
stopped with shutdown(SHUT_RD) or connect(AF_UNSPEC) while an accepted
Fast Open child was still in TCP_SYN_RECV state, the request_sock of
this child still points to the listener.

A valid RST received for this child while the listener is transiently
in TCP_LISTEN state makes reqsk_fastopen_remove() queue the
request_sock in rskq_rst_head. When listen() fails, for instance with
-EADDRINUSE because another SO_REUSEADDR socket started listening on
the same port, nothing reclaims it:

- __tcp_close(), tcp_disconnect() and tcp_abort() only call
  inet_csk_listen_stop() for sockets in TCP_LISTEN state.

- A later successful listen() overwrites rskq_rst_head in
  reqsk_queue_alloc().

The request_sock is leaked, together with the reference it holds
on the listener.

Move the rskq_rst_head purge to a helper, and call it from the
inet_csk_listen_start() error path as well, after the socket state
has been set back to TCP_CLOSE: reqsk_fastopen_remove() checks
sk_state under fastopenq.lock, so it either queued the request before
the purge acquires the lock, or does not queue it at all.

Reported-by: Sashiko AI review <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/netdev/179450310167.2199510.18107423940014989443@kernel.org/
Fixes: 0536fcc039a8 ("tcp: prepare fastopen code for upcoming listener changes")
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Hyunwoo Kim <imv4bel@gmail.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261114111247.21995-1-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 90fecf474972 ("tcp: drain the queues of a listen() that fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_connection_sock.c | 35 ++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index db89318bcf432..d5531bcc7e4f4 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1374,6 +1374,22 @@ static int inet_ulp_can_listen(const struct sock *sk)
 	return 0;
 }
 
+/* Free all the reqs queued in rskq_rst_head. */
+static void reqsk_fastopen_purge_rst(struct request_sock_queue *queue)
+{
+	struct request_sock *next, *req;
+
+	spin_lock_bh(&queue->fastopenq.lock);
+	req = queue->fastopenq.rskq_rst_head;
+	queue->fastopenq.rskq_rst_head = NULL;
+	spin_unlock_bh(&queue->fastopenq.lock);
+	while (req != NULL) {
+		next = req->dl_next;
+		reqsk_put(req);
+		req = next;
+	}
+}
+
 static void reqsk_queue_alloc(struct request_sock_queue *queue)
 {
 	queue->fastopenq.rskq_rst_head = NULL;
@@ -1423,6 +1439,12 @@ int inet_csk_listen_start(struct sock *sk)
 	}
 
 	inet_sk_set_state(sk, TCP_CLOSE);
+
+	/* A Fast Open child accepted before a previous shutdown() of this
+	 * listener might have queued its request in rskq_rst_head while
+	 * we were transiently in TCP_LISTEN state.
+	 */
+	reqsk_fastopen_purge_rst(&icsk->icsk_accept_queue);
 	return err;
 }
 
@@ -1528,7 +1550,7 @@ void inet_csk_listen_stop(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 	struct request_sock_queue *queue = &icsk->icsk_accept_queue;
-	struct request_sock *next, *req;
+	struct request_sock *req;
 
 	/* Following specs, it would be better either to send FIN
 	 * (and enter FIN-WAIT-1, it is normal close)
@@ -1584,16 +1606,7 @@ void inet_csk_listen_stop(struct sock *sk)
 		if (!has_current_bpf_ctx())
 			cond_resched();
 	}
-	/* Free all the reqs queued in rskq_rst_head. */
-	spin_lock_bh(&queue->fastopenq.lock);
-	req = queue->fastopenq.rskq_rst_head;
-	queue->fastopenq.rskq_rst_head = NULL;
-	spin_unlock_bh(&queue->fastopenq.lock);
-	while (req != NULL) {
-		next = req->dl_next;
-		reqsk_put(req);
-		req = next;
-	}
+	reqsk_fastopen_purge_rst(queue);
 	WARN_ON_ONCE(sk->sk_ack_backlog);
 }
 EXPORT_SYMBOL_GPL(inet_csk_listen_stop);
-- 
2.53.0

