Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273919;
	b=OSD8OXRJaRSEV22NjydE/plpG9iiKJVaGUIooWEmbQzOqEDmHXHZ7lG7cZAEqWC9umQ+
	 5iTee8LCRdyG4B3J0sfmRR9oJxqDwGjnKqmKZlA3JsBKn+wQz5+505McFtG/Ux3g9PPE7
	 CQCDnDIUizDIOBwC/kCvKdO6fpR5SWRGoZj5juB+4kJAloCgzMDzUIXJIl2w0TQF5fvge
	 h1mjuxnqZLBN7uHKytoH7/lmSJuLeGy0BD6v+g6Z1XK2D7w/NsbrWq+K+ldrdAb4jOmTF
	 sfQsAdqlJR1/OWPtJg6545uC/fepN1aLwAhQb8Xvuex1D8aXtVUVJAwV7gOA6T37Qqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273919;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wznwvgq0BINKOaE6aWwPBkF3zsNkgxC2sVbr/vOvjz0=;
	b=c6wAgEL1enQ3m0WEH5T5RvlyZpKz411rgyHbRJ+XF/292IDJWz9FayjqjZtDFQcpzoaK
	 nhGZ0vf47EyQYduFv+FjAPRP12Xh7FxL8s/3zn6rhjKDy3IqBVaW6VCFcsefVvL6AJg6L
	 FRDvhuLJ6tC+5CRoRt1U5HDT0H1SBrDWfNj66+Bne1VAMgFNBVO5K6jjdo/vC8r8mwM70
	 HmXy0j0wYVK+YFpq1D7YT7Wgcjhmlb1H1b9rXNtLu6/e2dCMHRrRWl4f1BEeaiUx+PF5f
	 9J7zX/WHN3zchhAUz0pI+LN+FwPlzjgvi0dywqXGHAMalPKPZANr4LvRANd0W0bdevA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJdpLG3m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A50D606A31D;
	Mon, 14 Dec 2026 18:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJdpLG3m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797273918;
	b=hRS9yRDH1Evltn0b9tUKDwsgP2ku2vxp1VFkLHzr/iM0kAB7Uhk3eOZ6qXg0XGUoALem
	 jCReHuuNftgV9XAF912Vun2+ZuDz0upAl+2CCj1PsPVcURdU6zH2H1Ge1Kvow9w6445tr
	 mSwEbwe8Zk7k+FWyCGbcPApnxSYe5QUEz6Q6QF4skSKc5WI63TpS5Jvop5SBho+9eFzta
	 +783pNk+AFjKaw0xnwkSh0XHsn+HpfbhSkt62mIylPznWr3YVJsfzpgIs7Q2eXfEqVVwC
	 MZ+W8tVOO/YVQPocQeY4RsCmEmONbvzA621wFKPwR8Sh9zM6KRJNqpAk/sjywEBVJiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797273918;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wznwvgq0BINKOaE6aWwPBkF3zsNkgxC2sVbr/vOvjz0=;
	b=GOo86Luv+hAx6D8hYi9J790hXkUpdclBRDRDYYQrH9yZhjB/DzknxPRPh2rmPVFLnSlc
	 /FHBsCvfMMHhLc26DUboRtCDRJ1F0s4QlbRx/Qo/pDCzyA20whfqY1Ld26Ga/Su899poS
	 wZAKnP8Ti4glNGwTX6CO0/cD+IZGOHM5jwLxzR7S5g9KpJ288DS+VZezBpmyrrrkXUZjS
	 E1OVXjh0hLGNkL2x3Kpn6SGpQw5BTCgrLxhnZGxTPgY3H9hCZo4ZhBZMT3cKXz/rBtF9N
	 UeM2+F7w3lnpshiGh/wJUhn0ohT8qyTS1FlEwtw2l88TpbEWi7qQjwN7a7cAlZH6brA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 431301F01565;
	Mon, 14 Dec 2026 18:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273918;
	bh=wznwvgq0BINKOaE6aWwPBkF3zsNkgxC2sVbr/vOvjz0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EJdpLG3meio9S0AOKi/r5BHG9mxITX3ZPvPyGfDvgXGF4wtYMTXPvA+S6VGN5jje7
	 vE6x7o/fVIM1mfY0nK/aVJ7rmbqEN6hGOjMtNPYqKXoH0ZKirWSAFeMrVjjWu92lvz
	 CVVCXph+z1HoKr83sKin4nWkX+9woeM7EoPmL67ngsQ/RjahuZXYSYEGRMcl2dQviF
	 92z9KoUcGgBhw58n/rVDzKX2sbRvdvVlwMFytcYyvFIjrZrcHEKynA0cekWjCZtgeS
	 HN3AYvTEzWG5+rKq765eUrp5n7g2QsYv21rUTXamnF2o7bv7H4pKcmblDOhCMPsUh8
	 qdE5hUOp7oM8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C93AB53CD0;
	Mon, 14 Dec 2026 18:45:17 +0000 (UTC)
From: Tobias Wiesing via B4 Relay <devnull+tobias.hueske.digital@kernel.org>
Date: Mon, 14 Dec 2026 19:45:14 +0100
Subject: [PATCH net 1/2] tcp: record the TSval of ACKs sent by a request
 socket
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
To: Eric Dumazet <edumazet@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org, 
 Tobias Wiesing <tobias@hueske.digital>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797273916; l=4471;
 i=tobias@hueske.digital; s=20261214; h=from:subject:message-id;
 bh=ZEjtQFL30I3nFIQJNj3f5ffItEm2fcpDEg1X97sv7zs=;
 b=bXwU/7wrNsMqTCoJI+VcfaJcQo0sqvKuPrF6g3HPEdAq14+LiDq5L5yVJdxo4je0JRkAPcTPn
 8GDuHUrmKUFCC4YchXrlhXz9PoCLUDumJVFBoljHUftvHXMRWmgRXlX
X-Developer-Key: i=tobias@hueske.digital; a=ed25519;
 pk=lB2Y4ypQoRXtPVaWuTqeApFTGBeNRUtOBOkAd6ysrGE=
X-Endpoint-Received: by B4 Relay for tobias@hueske.digital/20261214 with
 auth_id=1877
X-Original-From: Tobias Wiesing <tobias@hueske.digital>
Reply-To: tobias@hueske.digital
Content-Transfer-Encoding: 7bit

From: Tobias Wiesing <tobias@hueske.digital>

Since commit 3ba075278c11 ("tcp: be less liberal in TSEcr received
while in SYN_RECV state"), tcp_check_req() drops a segment whose TSecr
is not between snt_tsval_first and snt_tsval_last, the TSvals of the
SYNACKs sent. A request socket also sends ACKs: for an out-of-window or
PAWS-rejected segment, and as the challenge ACK on such a drop. These
carry the current TSval, which is not recorded. A peer that echoes it
is then dropped (TcpExtTSEcrRejected) until it retransmits with an
older TSecr after the next SYNACK.

Without TCP_DEFER_ACCEPT the request rarely outlives the third ACK, and
the next SYNACK retransmit follows soon. With it, the bare third ACK is
dropped, the request stays in SYN_RECV and no SYNACK is retransmitted
before the defer period ends. A client that sends a keepalive probe on
the idle connection gets such an ACK, and its first request is not
taken before its first retransmit after that SYNACK, which comes 31 s
after the connect for TCP_DEFER_ACCEPT of 30 s, Apache's default on
Linux.

A listener with TCP_DEFER_ACCEPT of 30 s, a client with SO_KEEPALIVE
and TCP_KEEPIDLE of 2 s that sends its request after 4 s idle, on
7.4-rc7:

  before: request read after 52.75 s, TcpExtTSEcrRejected +9
  after:  request read after  0.02 s, TcpExtTSEcrRejected +0

Record the TSval of these ACKs in snt_tsval_last. The accepted range
stays between the first SYNACK and now, which SYNACK retransmits reach
as well. A reqsk ACK that races a SYNACK retransmit may store the older
of two TSvals; the echo of the newer one is then dropped once, as with
two racing SYNACKs today.

Fixes: 3ba075278c11 ("tcp: be less liberal in TSEcr received while in SYN_RECV state")
Cc: stable@vger.kernel.org
Signed-off-by: Tobias Wiesing <tobias@hueske.digital>
---
 net/ipv4/tcp_ipv4.c | 9 ++++++++-
 net/ipv6/tcp_ipv6.c | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index c817120aa14..5367d9dc34c 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -1087,6 +1087,7 @@ static void tcp_v4_timewait_ack(struct sock *sk, struct sk_buff *skb,
 static void tcp_v4_reqsk_send_ack(const struct sock *sk, struct sk_buff *skb,
 				  struct request_sock *req)
 {
+	u32 tsval = tcp_rsk_tsval(tcp_rsk(req));
 	struct tcp_key key = {};
 
 	/* sk->sk_state == TCP_LISTEN -> for regular TCP_SYN_RECV
@@ -1148,11 +1149,17 @@ static void tcp_v4_reqsk_send_ack(const struct sock *sk, struct sk_buff *skb,
 			key.type = TCP_KEY_MD5;
 	}
 
+	/* tcp_check_req() accepts a TSecr between the first and the last TSval
+	 * the request socket sent: record the one of this ACK.
+	 */
+	if (inet_rsk(req)->tstamp_ok)
+		WRITE_ONCE(tcp_rsk(req)->snt_tsval_last, tsval);
+
 	/* Cleaning ECN bits of TW ACKs of oow data or is paws_reject */
 	tcp_v4_send_ack(sk, skb, seq,
 			tcp_rsk(req)->rcv_nxt,
 			tcp_synack_window(req) >> inet_rsk(req)->rcv_wscale,
-			tcp_rsk_tsval(tcp_rsk(req)),
+			tsval,
 			req->ts_recent,
 			0, &key,
 			inet_rsk(req)->no_srccheck ? IP_REPLY_ARG_NOSRCCHECK : 0,
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 4ffb91952f6..fb13f404ecd 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1221,6 +1221,7 @@ static void tcp_v6_timewait_ack(struct sock *sk, struct sk_buff *skb,
 static void tcp_v6_reqsk_send_ack(const struct sock *sk, struct sk_buff *skb,
 				  struct request_sock *req)
 {
+	u32 tsval = tcp_rsk_tsval(tcp_rsk(req));
 	struct tcp_key key = {};
 
 #ifdef CONFIG_TCP_AO
@@ -1277,6 +1278,12 @@ static void tcp_v6_reqsk_send_ack(const struct sock *sk, struct sk_buff *skb,
 #endif
 	}
 
+	/* tcp_check_req() accepts a TSecr between the first and the last TSval
+	 * the request socket sent: record the one of this ACK.
+	 */
+	if (inet_rsk(req)->tstamp_ok)
+		WRITE_ONCE(tcp_rsk(req)->snt_tsval_last, tsval);
+
 	/* sk->sk_state == TCP_LISTEN -> for regular TCP_SYN_RECV
 	 * sk->sk_state == TCP_SYN_RECV -> for Fast Open.
 	 */
@@ -1284,7 +1291,7 @@ static void tcp_v6_reqsk_send_ack(const struct sock *sk, struct sk_buff *skb,
 			tcp_rsk(req)->snt_isn + 1 : tcp_sk(sk)->snd_nxt,
 			tcp_rsk(req)->rcv_nxt,
 			tcp_synack_window(req) >> inet_rsk(req)->rcv_wscale,
-			tcp_rsk_tsval(tcp_rsk(req)),
+			tsval,
 			req->ts_recent, sk->sk_bound_dev_if,
 			&key, ipv6_get_dsfield(ipv6_hdr(skb)) & ~INET_ECN_MASK,
 			0,

-- 
Git-157)


