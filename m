Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745994;
	b=GgoKi2FIQ5X61RHvQlUVn5J9/ntxgR5qxcBwvyRbg6gxSyxyKakSo/ieMmY5wcin2lsh
	 oX9vb2amwgly8dnsxBtBkUcMa+MZxtZx3vjOmzbr6JDI9mOEqevMH/kTNOpdysnOzsDf6
	 vTdA/rEKEn7MY42OA5Y+oGEwQPHsJAwNMi9OH+u/F5eacC06GFVsJTkYIt+aD806Z0sN2
	 ODASvekbsR1d61alOoRc2/U8JjRrINPkP47pxRerAO77WhhQHj/QLezKYwFaSezR2qFeE
	 zRhVZJuE+F6yN2/1QFWpNJK8aB7ma1yWps7QaGrwtup5Fy5RM8MAEzxhBG6CBepL8hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZiW0I3V3RzLqJM8OCvFphvi/jucKo2Aa76kMS3xb0gM=;
	b=pO+G8G8aJ321hWGzKJ39iT4AKl/ymHkllTy74Y18AhCFyH4LrdeGWpm+oiEQdFjN+rZo
	 CGXEBNPjPiyJxiRaW3+uBGiPpAO0NVCgvudiGRD7nGCrBS2vEc6jN+iOMMIECJblCicA7
	 /KjUK787EPnwEvc84gYyDW8N3Xn7JQ+XiFNOI64kpW9O3h0KCzvS3/0rnXQwE13x5SSv1
	 ke9pm9PEAof3/6Pn3+uLYNAQrbr3OJpin386AUjPuICrHZBEdRGIrGcP4wVU/y44kiVTp
	 CEUr4fWic1lRHiCTafx0y2J/TaHDipRBD9z9n7NEx9r0xqg70SYlhcMUgkUYy1TK9CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zjq/JJF7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F0460A260C
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zjq/JJF7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475091F00A06;
	Tue,  8 Dec 2026 16:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745994;
	bh=ZiW0I3V3RzLqJM8OCvFphvi/jucKo2Aa76kMS3xb0gM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zjq/JJF7F3YwT1vfWDaOWnFrfWF02N8a6omlv8P3DMbz/EDQosGobZSliSO4o65A7
	 AOHI9EmL9Yfrx8yvx/7ss8A8ZcXP7K1fVz8MwlcOT2JF47M/HSsVQvaFGfaiQQneeF
	 eDYExADLO9x/H/6k0CnSP0T/Yc6c3g63KkLV2+EnX/3Z+5a630zSwgLZzwLhLSYIoL
	 GbDYFpt1khMkj4vsrkl9lVd0YjE1aQo5FxiMeg14VMr2HzqaPn5TOXqZeyrw541gYJ
	 PSs+BOVBVSm5jHbLFd+9erRv9mSwWFAfKZJUsXFRW3uNOvqskHtiit1oC24ytLhZwk
	 pg+5RuaMGB2pw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Sashiko AI review <netdev-bot+sashiko@kernel.org>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/3] tcp: purge Fast Open RST queue when listen() fails
Date: Tue,  8 Dec 2026 11:06:30 -0500
Message-ID: <20261208160607.2757280-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208160607.2757280-1-sashal@kernel.org>
References: <2026120747-prism-fondling-100c@gregkh>
 <20261208160607.2757280-1-sashal@kernel.org>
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
index 43f4b45bad5ee..968023b55b9f3 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1303,6 +1303,22 @@ static int inet_ulp_can_listen(const struct sock *sk)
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
@@ -1352,6 +1368,12 @@ int inet_csk_listen_start(struct sock *sk)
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
 EXPORT_SYMBOL_GPL(inet_csk_listen_start);
@@ -1459,7 +1481,7 @@ void inet_csk_listen_stop(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 	struct request_sock_queue *queue = &icsk->icsk_accept_queue;
-	struct request_sock *next, *req;
+	struct request_sock *req;
 
 	/* Following specs, it would be better either to send FIN
 	 * (and enter FIN-WAIT-1, it is normal close)
@@ -1514,16 +1536,7 @@ void inet_csk_listen_stop(struct sock *sk)
 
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

