Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744206;
	b=E0mvrnhAcia1p7pYV9cwFpnDBft6NCEuAwdi1P+/oyk/d4oaD+Yt4v0TD878uq7Ztuw6
	 90ckTDN1f/8/d6MoOsoZwZgLs1IhyEoC+jqZzeUbi+RemWrU7RLBzQk92OCBBdnzdHv/w
	 gLXUX5qwPIHDE4wJFbDYWKfhwhCN4e2L/DiEWEeBIAcc01nP2izhwzcmUV0hms0m3BskE
	 IuZbuoerUuXUzYxZKVrPjVnNlwfUSBdPp45hGo8Xt9pyBrnfBJXSnt3oajy0I7OuNjESl
	 8l13o8y7Ppy8NtVqTIF2atDnwkLhP0MkTHWzaUx5ROhMOrXXC8lZyjbIafDrOsRKW0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MXYU6bnIf2DlKRXuJyfapAk9+ShH3eMX/OtIvD0zZ5E=;
	b=Y4GnsytZXaHdIH2+rp+Y/WaCSRzAY0Fzx0QCRS+MbKWNGk66q5F8W/87LAVKHWNdnv+c
	 IGMURcYK2Wa3ePxiyhJAkvhVguf3hmrZ/2G1cf/2FXYbzfUUZM9YjiZwak8529ToowZZZ
	 fgjawRULx4s1Vrg+KlguUng4RwbwogosEXB8ukYwO7MQi2R1P5F/4/DSJ1e2GQ5/pCQI3
	 0rhRQ++aMlZXb+i9MA86HXpw9IkjIyNuB2tIhg5DVjfDfHwniWkVTic1lfAtcOdgOks8z
	 2ngabUyGY/XF7rBaJcZW1JvfQPoVA0PN3KkLcHSiqliv6HxRrrZy3msbx9+50IG+2vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkQFsuD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E0F606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkQFsuD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32FA11F00936;
	Tue,  8 Dec 2026 15:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744205;
	bh=MXYU6bnIf2DlKRXuJyfapAk9+ShH3eMX/OtIvD0zZ5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SkQFsuD19ZkYe6PTQUskIfXO6WInswHbuu42oJEBEZSdUUzUkxWYTAm+bcSawd9dE
	 q6sbCpOazbiWWBXYGcCX5ZDNfILgrHdbw0aoaxYYggLy+2G3XY2lqFFvnGjbGv515L
	 cs2BFJyVCbIxbTnhQHHJPzttZBQjONQh58+WE4hzRkRalaTPxLMCKJYRUTNbsbj/7F
	 8K5bxiCOXGi7Yc14UcbdKFzJ27poIJnQUMevpc9BirDwrpciwLdeEaX09NxYyJ76NM
	 +HIHjOyMaDWxRc52qYeZqTcCdGvL8+Ig8TofCPsT7my9cXb/CWrGOmFVjyKGm0Nup9
	 5MfAmyyFSFO1Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/3] inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
Date: Tue,  8 Dec 2026 10:36:41 -0500
Message-ID: <20261208153620.2625472-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120745-refreeze-unclothed-99c7@gregkh>
References: <2026120745-refreeze-unclothed-99c7@gregkh>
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
index 8717559d028b9..aa105b177726e 100644
--- a/include/net/request_sock.h
+++ b/include/net/request_sock.h
@@ -191,8 +191,6 @@ struct request_sock_queue {
 					     */
 };
 
-void reqsk_queue_alloc(struct request_sock_queue *queue);
-
 void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
 			   bool reset);
 
diff --git a/net/core/request_sock.c b/net/core/request_sock.c
index 897a8f01a67b4..31389f875b19b 100644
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
index f07972f4fbf6d..db89318bcf432 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1374,6 +1374,15 @@ static int inet_ulp_can_listen(const struct sock *sk)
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

