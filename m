Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742949;
	b=bpYrg+NVKykmaC/MX0cfISMiaIeux3btGead836N6yLAwztdJVE8tdVvfRAOO7phwfLz
	 j7tNjKl00gcmAvM7ebL9xI8SommQtrn6RzDGKfz8ldlH2GD73L/E+IUo7rpltmHU+pTFz
	 RyGRqH2zNgMpBc1YRt/DolSeQ/FtOHP9tFaofVWxQrNzAlFg0YKAZGA5Ys+7MqoaDUJv2
	 /cmnb6jfwvQAOlt69Iw5hN9jOO+SDcPMuatHFBjc62+7Bb6d1Qp1RhdbS0E6wSInhBFX8
	 AhHuPig5e0L6+sRP1EnalDmEdTaoGsz+Zx4QdWqDpDe4UxdcGwA6soPFokSUfty+dEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GTY9c0vTF/mclygPFOrQOzGekf6adNyL1zDvolsgzok=;
	b=d/UHu46cRkRmSkgU2l9V1T/8JfSJCROskr05YE59dpRd1xB0NEW0GfP7//ceD0PcxJxE
	 Ekr0V9r6PW5RnNnEU3HMQc2KAhBNlZ8zxP7oipfkh2ES2JUnL64Yb/UxgVl8WdKhy41NH
	 RDav9IIZDrvNnvL06Mvmkuy4UA74yr3peha6+KCWQIfymLrDYZrruDMOT4YMubTLEvmA8
	 xxf3ETxs6iQtjK1FPP9hby04XA6HseDHMtAyrW1Wdka6S/KkW0k38UApTAMghHHZIUn1x
	 tL/lafMq3VA+immy0CSL0o6G1EcB6+w6B3AGBLVbzs8sgCxLa5yddqsNtCJ4NZYKD9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qqry3S9O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCB4606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qqry3S9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5207A1F0092B;
	Tue,  8 Dec 2026 15:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742949;
	bh=GTY9c0vTF/mclygPFOrQOzGekf6adNyL1zDvolsgzok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qqry3S9OBbSQVjKYkB3ufU8RYBHHtGCnjjFjKeTwN14SzYknKGU+CvK8WPoTRXSeG
	 qG90u6fWZXdD8AG//qtekrDe04/mEuZWGiJxuT9N5mOdCognuQ21wN7sCMwbuXk0Uj
	 7h/dvMOjl4DrhtibnQMLG7G2iyz7OXnA/J0ieWW3Hw5E2VjIW0ixEbwjULPD9P9lA0
	 3Ur8EgOzGAV4TZcgSVbOp73tgWCIc6VDLP8Otk07Tj74ny0bUlmhqTmWh0nUGL0bKI
	 M5wFjPlm+E1Fh3y6cgydGbAJnLryQr5FIzGiNt8hMXvBsqPp1O1SzDayiaRBwf98+S
	 S1KYXmThvSH6g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Sashiko AI review <netdev-bot+sashiko@kernel.org>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] tcp: purge Fast Open RST queue when listen() fails
Date: Tue,  8 Dec 2026 10:15:46 -0500
Message-ID: <20261208151519.2546534-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120744-repulsive-dotted-2dc6@gregkh>
References: <2026120744-repulsive-dotted-2dc6@gregkh>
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
index 8eaa90689e1bf..3f7bf8d4f01bf 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1341,6 +1341,22 @@ static int inet_ulp_can_listen(const struct sock *sk)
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
@@ -1390,6 +1406,12 @@ int inet_csk_listen_start(struct sock *sk)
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
 
@@ -1494,7 +1516,7 @@ void inet_csk_listen_stop(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 	struct request_sock_queue *queue = &icsk->icsk_accept_queue;
-	struct request_sock *next, *req;
+	struct request_sock *req;
 
 	/* Following specs, it would be better either to send FIN
 	 * (and enter FIN-WAIT-1, it is normal close)
@@ -1550,16 +1572,7 @@ void inet_csk_listen_stop(struct sock *sk)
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
 
-- 
2.53.0

