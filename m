Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745045;
	b=N4EBIhwEqJFBiQTKg59Um5PqXLK5q9lf3bdspZt/5XJsyDCs59dsok2p27MwBTxpZO3I
	 uy3usx4bj14BaI6XmbzdtmipXszsDuKOR+hxBDhBktr8l8Pn6ubochhS0KalX/4V7u6u3
	 Mgu7Q6DznheGAbnuGhBWYGVyvQym7dKu2yx8euNxfpIyPklYc8AKHCNgqjjanLZVcjs6J
	 HDiRHeCZDgZW4taYKVp2gG6YDBizpg9pU/o+TYiPTcPMgsa/HLDtgrhZfL+owacEiUSgf
	 8WdFVY/nUF3OpOpU0Tn4EE3jSeWYSRYeiS/aIE3D4OQ06HPQyfQ7Kk2RczeInm0J/Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0vgvfxjqJ1Y0xrEQuYaouixwVzyaKUzh7xoCYQ+vo4k=;
	b=fyiDaoVZRSKoFBQ/DHfhO4MALPYR0Bj2ygfS+XyTaCzzjTcMCo1tcn8CV0GAGJGCAIsM
	 kcsftvhe+ezbKK/zXD5MHn2icIfJY+8W6LABLxMEyS/oLFlpHx6ck3yZvO9Y+RVx2xfRW
	 nK7jwTf+kD7Z5O8JCRKvygNqrWg02PuCH6GDwRpXMqMltZ0aGQ8FYhPQxM2Z/6DyS4bA+
	 dtqSzCM7cZMEG1RcRXP/nEZRSZVjZ9qMe99cp2icPaBv3CFYhgmfQaNDTMtuHOFIr6Zgc
	 qJfNf4SWeIBJo/Z7y9YYQgjdHDnKU1UlhcbdIueLBxryX6DE16Rv/lO8haqYGjuacgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZd0ypXA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBE2606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZd0ypXA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422531F0092B;
	Tue,  8 Dec 2026 15:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745044;
	bh=0vgvfxjqJ1Y0xrEQuYaouixwVzyaKUzh7xoCYQ+vo4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DZd0ypXAfGYSyZ7OQNEno5x47BAceID9yTXS5YAaRTXluUG+0SRU5gZh35avVMxpR
	 O9fum9Qu7xzSIAwRyJyPaTVCAt/VEvEnvorQQA1IZ+dzAfjL2WNGuAo9k9+z/AZR/K
	 x5S4AHr2BiHv82GYPume8aKs3w0mJZVO7+kOoYhxKFonL9eWoG6xMMfbZmnkeY4LPx
	 YfUGh6TLwg4JJkvBDmsa+iRZpNiEoMmF3VmVVmKvYDjgRInlrBOsf/Xqxpn1+8OafC
	 vHbaptnQIDN3Yd9r85QX9dnf9dMSK/1cseTMBiqnrGIMZtbVcDgEzVaj8pczMENFFJ
	 X6bxXCjHXm5iw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/3] inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
Date: Tue,  8 Dec 2026 10:50:41 -0500
Message-ID: <20261208155015.2713103-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120745-wackiness-moisten-c469@gregkh>
References: <2026120745-wackiness-moisten-c469@gregkh>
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
index ccdbce49f8897..ad0d6663264a3 100644
--- a/include/net/request_sock.h
+++ b/include/net/request_sock.h
@@ -195,8 +195,6 @@ struct request_sock_queue {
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
index 102f7b9a0ebf3..9b3925f59c669 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1398,6 +1398,15 @@ static int inet_ulp_can_listen(const struct sock *sk)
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

