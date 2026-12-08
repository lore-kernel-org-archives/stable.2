Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745993;
	b=Xs4MRK/8cXXUbF/21R3xHDBlpeuXNm3ENznAi5925E9GB5I9Qqgd5lxeeOQ7gP0ll0fv
	 hBvmkh3dGRWok2DIk7gCXEWKgLag18UmbbzTX4+leAtsqSiqqP7RG3XaSh8bsLlWPZvPn
	 /IRufvHaNoaYCPjQfBBZUn4t2XseQo8yKajrgmih+qX9IMilQJ0wv4fJQsgnsMomNtwpX
	 ojIEuY6IwxEFQZwWEscvepI5BlZEdrn2vwdh0W8SeWbJVPd3akoJGBNpT9oP9jSRju9eT
	 MH67iwYlyeePxDQRcXLwVnIZPn70fR7iKbcdrr75cRRoVdnhfsElTu4wRTyiCb5Sz7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qet2UgyoMCizjoZkGnrlXtAm8MrImqokXaRYVQz8WuA=;
	b=AHQxd7+hpjm57w5cOeQ0lYlvTI8Ef9cEOFuOLbx977CIViMz0Zz9arN8TqODpSL8WkEG
	 cesZurYSPvSwWEdQVI2xpabuWz1/aY/TUxjbFYDNWuriQK/ylkT+1DUD2ZstStARa5rMo
	 e3JAm+9Des21XHICG6Dihr5kFcyMDgIQaqcMuCzcgRhG6tBJV52UUMCFLbsdzvV+4SiSn
	 1a9eFcguYGSGXY/Bui/UhCpTSGjZKakQo3zXd0mioocXZMur6PkyKvOh9PgzhkU4q+9bJ
	 DhLYLSdHG55HJP9vLP3lyy2FolYVL4awdiWfSJAFE/pi3FgLKHLcieM01wbU4Z7i/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jV3vXh9E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27035606A6A2
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jV3vXh9E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692081F00A11;
	Tue,  8 Dec 2026 16:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745993;
	bh=qet2UgyoMCizjoZkGnrlXtAm8MrImqokXaRYVQz8WuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jV3vXh9EvSpNj+28LpSsWIBff57xZougVOj+d/B/xHT3aqPDjgjILc1UbfR7eHAcO
	 aJEOiz17oIzPBaLTsQeaf+fudYwNGD+lrwi5A89K2iEDRkxZ1bnE2TGuT/gVklqU25
	 czWCZqOWz4SlkQ78hpxud99LP2cI3Cxmzr1Dtuwyz23cct9lJEgcZmZIebSgzUMjvA
	 K8be6nxX2anAQk3odJ7Ic1Pg8dDEpqPC9k4HFYaugLbL7MmmTln//AqBNmZVbJiu9u
	 Bzm7ZIAECpbYbjLE3olX2MbRR/PUCbCuEXJP3gOO5pNC3os0Pnp+CsAWRFSr9MiH49
	 qFDv6JaK503zg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/3] inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
Date: Tue,  8 Dec 2026 11:06:29 -0500
Message-ID: <20261208160607.2757280-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120747-prism-fondling-100c@gregkh>
References: <2026120747-prism-fondling-100c@gregkh>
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
index 56b724b604577..43f4b45bad5ee 100644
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

