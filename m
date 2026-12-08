Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745513;
	b=3AJeLKRLp8NaqIZ61EXPvwsGJC4RHqQJb8tIbrlhJOUIeVNadtl6mHt/kjikA2xfoQkm
	 J2PEe1ZbD4ofEm+jZ6HN7kbfu21WjhjUlwmtivZbbrgHIcX2rAQ79/I4PVBBmh42yajGj
	 9wpyY5g5K6nMz1NjDf/YkX+wpIDvlLSCxjzl7U+qcLW2Y+MDa53w84ZuYOwMWeXCunioO
	 X2BOQD9TC511GtNNKMCYEbuBU6rAJKKYrQF9MLiXnvT2ruePiIxV+X3oN1Qw/uxX6/FzA
	 HJO47IPdwhvQ8EjTR345SsfEnyXpfovoK5NVF52dXoQCLLCwb4AYmj2Cb7wGohlOPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i5HebeDxOc1R3gJyjPEH66cyQpr8l+PtzO3RQdFqK0A=;
	b=a0iYeRVjZt0iXdGBCCAOlwqdJRWD8lhuFMII41kNSyJkGKN64JNfTVzBGpJo7TkdnEhA
	 QnkiTNCXOK0i/bBsUCtKIDqnuPBLwREc2IyjyOjP2ZUinlRSrN3DUvA9yuv0n1lZji7Wn
	 jvSchBZyQYn4mrGJOsK6kEB5HXN85heD72PRwcSiM3YS0oq1MphGtO6HNzFCHpS341TOO
	 mR2WBNhGqwIE70R8pJ3w6m6C0QuiVrZldUT8XhIWcxT9uVWJN1l8NyuLRUta2a2+8clh5
	 hugOCTewUbUq0bbk4r8RJi6NlXFKNr1qf9hMJ82HhoVXGFtkAEaNqkCv80dJwGKwepQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QylmG/42";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23447606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QylmG/42
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228DC1F0092B;
	Tue,  8 Dec 2026 15:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745512;
	bh=i5HebeDxOc1R3gJyjPEH66cyQpr8l+PtzO3RQdFqK0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QylmG/42y9O6CMUpiCvsgIakuDZQfiq0WF0xRwO2msUt1Myr2gAkYOs+EDPSI7jDw
	 P14U4QcwZDN8UCkS7cOg83xnG+iKceWby2cXvmt/RezVAMb6g2uUQUSozGpOU/GlQ/
	 j4RmJ3EjUkYedCKLbJ1XpyUVT+n0d2lPUBYDWXzOw+O4q7sT4SRQVA6t9QOXtMbP8R
	 pNikSwoisn3zVzauOqQynWSDl5LJNzsNlIJAxvoj/sQJn0Pw6O0Qbzoo1LYgYKUmOw
	 5nLyxcrNb1jcHIagqDb2zTuvCYCyP8O+6evI/KaLwkhawepZxBLod5AUEYOZmcZZWe
	 Y0rJkdDJZGR2A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/3] inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
Date: Tue,  8 Dec 2026 10:58:28 -0500
Message-ID: <20261208155809.2727611-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120746-stroller-luckiness-e8b6@gregkh>
References: <2026120746-stroller-luckiness-e8b6@gregkh>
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

[ Upstream commit d5c539155431cfb93d3ea8080649ea093102a490 ]

Only called once from inet_csk_listen_start(), it can be static.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-2-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 90fecf474972 ("tcp: drain the queues of a listen() that fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/request_sock.h      |  2 --
 net/core/request_sock.c         | 24 ------------------------
 net/ipv4/inet_connection_sock.c |  9 +++++++++
 3 files changed, 9 insertions(+), 26 deletions(-)

diff --git a/include/net/request_sock.h b/include/net/request_sock.h
index 7ed76b942f4ce..105a5458df9f5 100644
--- a/include/net/request_sock.h
+++ b/include/net/request_sock.h
@@ -188,8 +188,6 @@ struct request_sock_queue {
 					     */
 };
 
-void reqsk_queue_alloc(struct request_sock_queue *queue);
-
 void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
 			   bool reset);
 
diff --git a/net/core/request_sock.c b/net/core/request_sock.c
index 63de5c635842b..9832f4490d2b6 100644
--- a/net/core/request_sock.c
+++ b/net/core/request_sock.c
@@ -16,30 +16,6 @@
 
 #include <net/request_sock.h>
 
-/*
- * Maximum number of SYN_RECV sockets in queue per LISTEN socket.
- * One SYN_RECV socket costs about 80bytes on a 32bit machine.
- * It would be better to replace it with a global counter for all sockets
- * but then some measure against one socket starving all other sockets
- * would be needed.
- *
- * The minimum value of it is 128. Experiments with real servers show that
- * it is absolutely not enough even at 100conn/sec. 256 cures most
- * of problems.
- * This value is adjusted to 128 for low memory machines,
- * and it will increase in proportion to the memory of machine.
- * Note : Dont forget somaxconn that may limit backlog too.
- */
-
-void reqsk_queue_alloc(struct request_sock_queue *queue)
-{
-	queue->fastopenq.rskq_rst_head = NULL;
-	queue->fastopenq.rskq_rst_tail = NULL;
-	queue->fastopenq.qlen = 0;
-
-	queue->rskq_accept_head = NULL;
-}
-
 /*
  * This function is called to set a Fast Open socket's "fastopen_rsk" field
  * to NULL when a TFO socket no longer needs to access the request_sock.
diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 18de3512c624c..c9ab2d6e25372 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1303,6 +1303,15 @@ static int inet_ulp_can_listen(const struct sock *sk)
 	return 0;
 }
 
+static void reqsk_queue_alloc(struct request_sock_queue *queue)
+{
+	queue->fastopenq.rskq_rst_head = NULL;
+	queue->fastopenq.rskq_rst_tail = NULL;
+	queue->fastopenq.qlen = 0;
+
+	queue->rskq_accept_head = NULL;
+}
+
 int inet_csk_listen_start(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
-- 
2.53.0

