Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539350;
	b=sIKp+HasIkcmK1Om+sM4rcwBnOTOKC05t4opSSNu+z+wLQRn8qVR3dZP13qogtUJQZ4z
	 JpZowMHsM9QeBWGeD4XkpIh2nD35K2z1asGH9GXtyas2W6UN9RuSd5L4NOpH+qhM5TqRB
	 OIoS13FG5a/Cu4OPFgrjIODrnff1Vgvyq/aFBLYnNUUqdKcE6n3iB9RIDKgFBCNQ76tX6
	 7FZJ4IRl0z8xgirDlWMqWxwTwmG9PS8JS4O1COoKG4LiH3KqDCAacf4dbWsnb3/jFo/K6
	 oCnS/mw3XP08OVG9Rr/+djF9NoGvwgdg71S8xO7zsc0o1VckTLwa3NBLZqC+DlrWiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+p6H2rjbNccCwe7HdjN4lvNp5tkpeoh9WsUhnjJjrFs=;
	b=S9WChlSUOhLjfAsdCvA0X1VczWElG5HDwwEpO90M5ld3Z3M7MLIFYGuYidHlsSZZTn8O
	 H8arLx3Ws0www9q501LVpgBOhkbGXqUs24Ad/XHjkEKxjiNWw4GLM69XNagIMM2vnmxVr
	 GnMMt8nraV5d8azRXHxw9Ch3fyrYv+DC/MFA3zN6BimrS+1r/UEnY9hE6uje8miOaE0+f
	 7WbbcB7AXk1nFCvH0Birm709iJsXgq/pfgnto1MfLLspCAqbdsx+mChFa0iehYPPNxUFM
	 RWB8eRu7k/N+wyiqLxHpnZ/C5nqCalx91uGr4LcusHC9x8pGdfIx82vqp8oNRG++9rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhosB5Rs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7A0606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhosB5Rs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3510D1F000D9;
	Thu, 17 Dec 2026 20:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539349;
	bh=+p6H2rjbNccCwe7HdjN4lvNp5tkpeoh9WsUhnjJjrFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VhosB5RsGFZds4HWNemIoRnw5wq/Z/MOmSCCSCIld7jbB3jF50vBU4XZlUyU3qW/C
	 KaqZAmQUPsfYvdjhlNIneVAMEB8ZTBYC4+HSy1bka2cxUjA/5DbGjgIQcc7P2X8FFY
	 0Qcfwbm+35JwjGW/QTS/jjaGFORBDC3CX0eEuwGO+MU/UPc4VzKtKfTC+R95s06Aqt
	 9WN7TnZTTScxwwTEwYKAP8R1hO0q9ylgtLEXsgzr6NK0oGxt8EBSxXIY7E01nu2vzH
	 kUevep3cpdN2YrVZKS+nlGQebtV9dpQ+EyJ8kuawFzUGiE8u5fxfqWlnl4v9xcdPW5
	 imwB7Gp2GLbwQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Quanye Yang <quanyeyang@proton.me>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] mptcp: annotate lockless access to sk->sk_err
Date: Thu, 17 Dec 2026 15:29:07 -0500
Message-ID: <20261217202812.167881-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121639-expand-precision-ba03@gregkh>
References: <2026121639-expand-precision-ba03@gregkh>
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

From: Quanye Yang <quanyeyang@proton.me>

[ Upstream commit 97870870b7dd7970d4e6090b63627abf2ee3e6a5 ]

sock_error() can clear sk_err with xchg() without the socket lock.

On the no-data msk recv and splice paths, call sock_error() once and
only stop when it returns a non-zero error. Annotate the remaining
msk send and subflow error-report peeks with READ_ONCE().

Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20260925-mptcp-sk-err-net-v5-2-0cac04d6ea48@proton.me
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: de40645ec9a2 ("mptcp: return EOF after a DATA_FIN, as TCP does")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 14 ++++++--------
 net/mptcp/subflow.c  |  4 ++--
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 30baa52036a10..14f092e2cbd97 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -964,7 +964,7 @@ static bool move_skbs_to_msk(struct mptcp_sock *msk, struct sock *ssk)
 
 	moved = __mptcp_move_skbs_from_subflow(msk, ssk, true);
 	__mptcp_ofo_queue(msk);
-	if (unlikely(ssk->sk_err))
+	if (unlikely(READ_ONCE(ssk->sk_err)))
 		__mptcp_subflow_error_report(sk, ssk);
 
 	/* If the moves have caught up with the DATA_FIN sequence number
@@ -2028,7 +2028,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 	ret = -EPIPE;
-	if (unlikely(sk->sk_err || (sk->sk_shutdown & SEND_SHUTDOWN)))
+	if (unlikely(READ_ONCE(sk->sk_err) || (sk->sk_shutdown & SEND_SHUTDOWN)))
 		goto do_error;
 
 	pfrag = sk_page_frag(sk);
@@ -2431,10 +2431,9 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 			    !timeo)
 				break;
 		} else {
-			if (sk->sk_err) {
-				copied = sock_error(sk);
+			copied = sock_error(sk);
+			if (copied)
 				break;
-			}
 
 			if (sk->sk_shutdown & RCV_SHUTDOWN)
 				break;
@@ -4789,10 +4788,9 @@ static ssize_t mptcp_splice_read(struct socket *sock, loff_t *ppos,
 				break;
 			if (sock_flag(sk, SOCK_DONE))
 				break;
-			if (sk->sk_err) {
-				ret = sock_error(sk);
+			ret = sock_error(sk);
+			if (ret)
 				break;
-			}
 			if (sk->sk_shutdown & RCV_SHUTDOWN)
 				break;
 			if (sk->sk_state == TCP_CLOSE) {
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 3085eb0902e6f..f80a6b77c59a4 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1617,7 +1617,7 @@ static void subflow_data_ready(struct sock *sk)
 		if (mptcp_data_avail(msk) < parent->sk_rcvlowat &&
 		    (tcp_sk(sk)->rcv_nxt - tcp_sk(sk)->rcv_wup) > inet_csk(sk)->icsk_ack.rcv_mss)
 			inet_csk(sk)->icsk_ack.pending |= ICSK_ACK_NOW;
-	} else if (unlikely(sk->sk_err)) {
+	} else if (unlikely(READ_ONCE(sk->sk_err))) {
 		subflow_error_report(sk);
 	}
 }
@@ -1974,7 +1974,7 @@ static void subflow_state_change(struct sock *sk)
 	 */
 	if (mptcp_subflow_data_available(sk))
 		mptcp_data_ready(parent, sk);
-	else if (unlikely(sk->sk_err))
+	else if (unlikely(READ_ONCE(sk->sk_err)))
 		subflow_error_report(sk);
 
 	subflow_sched_work_if_closed(mptcp_sk(parent), sk);
-- 
2.53.0

