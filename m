Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742816;
	b=okpjYQUVLxNQ30VJ8xCrlAiVR1XFUNNkwVjocx4DefGSO56pvM8MMQ5T1FJlW/s1sneg
	 b1EjPKL4DkdiUSD2v30F5qZA9sUNg6qeQp/163P8dwQL0RrC1ZxgJy5O/D8vsCzs6DMhp
	 D5yP0PVg7qqzeV0gfsLZRYzlerUfWbiGQbNDLWICfSnE7rsWoVhZtq1vw9w+4noQurSW3
	 SbrrdLPTrDcNyVxpMr3kdgObfDOy5G4MwsmWV0/PeQ85SfcvMUxzsUK7aqlq95q0UqiRC
	 u212Q98a12/NMZLZ3ixt1NP9Y7+IV0cWhNwk+a1GDFk4LxvSAPNv4pCS0qFp+Nv6cBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7stsCOwBd+UfPLwF07KJcju+gwzIw64ESAydmLVFZ/Q=;
	b=mLoKr6gu2GufGHh5Z3CCYMkBQqMekiqY39A2qak6gOZI+ADq8vDXdQL6lfCEJmVrxH6c
	 HQqkmU5FTzWvanKaVRp6U7eAZ2TqkIgswlsVh/huUtIip65Otovy05qk4k9fVyNMD9JpC
	 w9J0GjtpPjHQ5dWWZGlUy9cY2FaHRVz42LRDmOsMvOxWV8Ycg7bQx5SYsOww0tjXn4dZ9
	 CgocC7Mbwy/NCQ99D5o7n8XZg0XUiLzdBwZl+SAYlJMwWjNYJsmq2Wv2y+WbioPq4Ldfn
	 7rHorCU5JhHGQxODEbGlheZnvzfQnL6mQrtl4RKaA6u3jW0HSfHOhcOJ/TZjy/URoxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxhGss22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F48606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxhGss22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D43D1F0092B;
	Tue,  8 Dec 2026 15:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742815;
	bh=7stsCOwBd+UfPLwF07KJcju+gwzIw64ESAydmLVFZ/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fxhGss22ZIUMnaaCKrP6pgOJLIrhvq9GvDFxb8XR/s3NZAdD2ZG10Gk14B9vqOVmJ
	 +MXcIluJHlbPPAmpzfCN+CRQI5dclPaZ651KxYzdfmfWO8BwETW1KI5I6PMnOjRQ90
	 UfOiIalAJyzy7unpJkJcGtLShYC1iAACzd/M1okZfA6/BcAx/lXQuTCmoEcdPuId17
	 eY1zZeok9DSUIUBF22L2Hb1nes8pQDSfzk+EhOqfeboIILyREpxtoZilRsncQlCfpv
	 YZaFuQlVpEWSr/8wZhQGTuV67KlHo0Si6301xqwDq/ZeHSr/nzpEm3cy0Y/qh9f2r/
	 NykG60Zd2IBpA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] tcp: Apply max RTO to non-TFO SYN+ACK.
Date: Tue,  8 Dec 2026 10:13:32 -0500
Message-ID: <20261208151325.2546276-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120732-proposal-rejoice-b907@gregkh>
References: <2026120732-proposal-rejoice-b907@gregkh>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 1e9d3005e02cba82047d49f859982fc73b9a100b ]

Since commit 54a378f43425 ("tcp: add the ability to control
max RTO"), TFO SYN+ACK RTO is capped by the TFO full sk's
inet_csk(sk)->icsk_rto_max.

The value is inherited from the parent listener.

Let's apply the same cap to non-TFO SYN+ACK.

Note that req->rsk_listener is always non-NULL when we call
tcp_reqsk_timeout() in reqsk_timer_handler() or tcp_check_req().

It could be NULL for SYN cookie req, but we do not use
req->timeout then.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20251106003357.273403-6-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 9f2264b0730a ("tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/tcp.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index 779aea49ca586..bdbaed7645ffa 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -842,7 +842,8 @@ static inline unsigned long tcp_reqsk_timeout(struct request_sock *req)
 {
 	u64 timeout = (u64)req->timeout << req->num_timeout;
 
-	return (unsigned long)min_t(u64, timeout, TCP_RTO_MAX);
+	return (unsigned long)min_t(u64, timeout,
+				    tcp_rto_max(req->rsk_listener));
 }
 
 u32 tcp_delack_max(const struct sock *sk);
-- 
2.53.0

