Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745513;
	b=YS8VcaoOuW6SyuCR3pU3v8fZ/ug13b9RaFPx4gz26ZeXryYZ0TkCKjhjknSaWmd3TIDu
	 ZVtVWHTZ/+Hx/wNUmJAmi+e6DdbUgKwsvUgiGXi6MNoV0osOjOhn85Dwe7xcSVuPcFOxO
	 lVaezwinj5MX6eOMzy8e8ihyRL3B/cGQz0VMWJi0HVdaMyKwzAynWRCIvwt0CKLl8XsqV
	 tejZdV6b+uKBDrC32Gs8Pc0u0pfnb44cE+WTTINGiUhoIfLQairMhvnrp/5A2drL1hp6Q
	 kz2ABVCsLexet7Gd6Pqsfp4RrVdzfY1efxdfvXq1XS26WNhltUB/I3VqNxkoVYJ0MuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IVOC631EpwzcyAJnh/nvzR/oqCIw1HJgScrG6h8QsjQ=;
	b=Cr+KbMbKx+PKf8q3nuiopTyJWfzQkloV51NL/5vcViOi+QnmpbLgXMrRY1XhCmPQONRs
	 RVaQfJ384H5m1UJJIonHO9ZqXi1t73gmv0rOH2UU7p4WL4/2ufxfKhEpVRlt57PwbFqPv
	 yIInfMwT3WOgREgekBisytStvAOjVBvpmRdAmo/CClBl6G/mfIdMiOHudqH9ISJ5xB09q
	 zpkV5Z+e56WRa3v34C7XBd+p/FyEpkL7eQ5fked2O0KLsjoixVD28kmF92GqMxJrWbI6M
	 IgLk1DUAErPZEl47etEBLQs9bnfIdCpDS9WEFWadMHITOX+1KK+Q34dBo8wqqLZy7kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKEM2Ain;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA96606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKEM2Ain
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41C91F00936;
	Tue,  8 Dec 2026 15:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745513;
	bh=IVOC631EpwzcyAJnh/nvzR/oqCIw1HJgScrG6h8QsjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jKEM2AincD2s50qD8mENFqGJspd9z4p/ITZ2j4ejyTLaCyMWl3NqHac/alaJ+kRe8
	 +xD42vSveRPOViUPirate00xNw7IjIo0APjnWVunLcjYvvk3lNlEPBltq5PXIdJXlP
	 aKCtKkVcFYSmja5DeAZR0y2hj08whdQqt57HUeMrr/6DPZFyHXOIXAkqOXN0HUkrLP
	 CmPKW2JeJLUSTED2LOiQjoh0lrVE30SQLMwBcg3H/7OP02z4JyMYhCGuyEPcFao4cX
	 00z+DOwVXhCsO6sUG4WxVnpk0SQ7O5uPksoJ03c7wQ1i4E+yx54fMPdmWsiLZeQ9Ob
	 tZnjLIg7iNBJw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Sashiko AI review <netdev-bot+sashiko@kernel.org>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/3] tcp: purge Fast Open RST queue when listen() fails
Date: Tue,  8 Dec 2026 10:58:29 -0500
Message-ID: <20261208155809.2727611-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208155809.2727611-1-sashal@kernel.org>
References: <2026120746-stroller-luckiness-e8b6@gregkh>
 <20261208155809.2727611-1-sashal@kernel.org>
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
index c9ab2d6e25372..58b92bafc1dc8 100644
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
@@ -1515,16 +1537,7 @@ void inet_csk_listen_stop(struct sock *sk)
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

