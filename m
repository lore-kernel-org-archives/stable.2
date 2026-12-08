Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745108;
	b=aayyBjCZr14YFnrwKYbJYpxKibEOS8PzHwOotDf4m7vAq4+UJiKpAGLzsFOifgkx5tn1
	 Oxwj0AZEO40PBc/y1oKtFCsMTuuHPj+RuQMPkOufPIQjPss/ecNsqxDb1lEWrDvu1JMdw
	 Nri11kSBPc4WLuP8ivT47mejHgPnBApn7uUnfLuuuQEKwadk5slCHXcJQDVdMWmLnlSrX
	 wY76kXb5pcZ5mzThAcMc96Zc3tWVS4SZJ2v6D9dIJFilFzlXFj2FFbXMzviS7lWZ3p2KN
	 bRyKE6ueRVQUc5FEIbYKfCi36ZR4zC2zKuiyWwbwgPUyOjYBz70ljBUTthWnUxYX6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N9dBddckfJyRFNrp3PeJDH5BYshzBjrHuS4Giy97TZU=;
	b=Jz8aUv3xzdNEtCOByDMFZoOIbiAHcFD8p+k8SM4DWDgNVuOyuAEkkOeHg271myq7kyST
	 4uAD+sIEfLutOx9hensIH5lcEcIHiVxlgtJ7jXXJobUZG7E4t62e4/er7Or+0Xc+BA4Fd
	 uoQ7f3KkBJwVCoEvQ2mV3t9yTu4ZKBCFMKS5v8hsGTX3w7OYyVu7W8/7cJJo0AwqHf8bR
	 57mVanohCw33kpFKpGuiy20M+DPDcOWLz4FPvfwReTb50OOAoWJO9z+073LVoCjy2eYR2
	 68Vja/WupzMhg60lSsFJAfJEM6bQJATCA6Rgddn3sCTl2M2aeD20t0zdURKvKe7BNNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYrqxIyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F96606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYrqxIyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA06E1F0092B;
	Tue,  8 Dec 2026 15:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745107;
	bh=N9dBddckfJyRFNrp3PeJDH5BYshzBjrHuS4Giy97TZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YYrqxIyObVlw1W0mOpEGFKFVNxRHUBckR4Nh7pHHxSrlMCM/iuUSqFOyXIWsaaYr1
	 7+foZek/UmorhszkEjM3Q5zq6Vywu2/60xRuVfTUfmjiSWCBTVqGeaqfO+iKqQNi+J
	 EVvIq4jC5YMoaLmVJeNIxxnF58FJf6KFvC/WFzPbUYLEF802OSa86OVktDG7500UTj
	 fCvCJnoRwtdMbz1nF2D6a6Q/bLO/egI22pN9AtocZGHnIBxg/j/Ssuvl2CFlCcXMif
	 6ru/6Jp2NRkoDkFgdaxvrjug3hOZ2+N8LhoytkvkYIuyMDDhfcpW89OBpYEYoy0b5F
	 MrIj8fN4x0/uA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers
Date: Tue,  8 Dec 2026 10:51:45 -0500
Message-ID: <20261208155128.2723081-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120735-partridge-absinthe-6cf4@gregkh>
References: <2026120735-partridge-absinthe-6cf4@gregkh>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 9f2264b0730ab53993fa67460597824edae708bf ]

req->num_timeout counts the SYN-ACK timeouts of a request and is used as
a shift amount:

	/* tcp_reqsk_timeout() */
	u64 timeout = (u64)req->timeout << req->num_timeout;
	/* tcp_fastopen_synack_timer() */
	req->timeout << req->num_timeout

Once it climbs past the width of the shifted type the shift is UB. Seen
with tcp_synack_retries=255 and a peer that never completes the
handshake:

  UBSAN: shift-out-of-bounds in ./include/net/tcp.h:917:34
  shift exponent 64 is too large for 64-bit type 'long long unsigned int'
  Call Trace:
   <TASK>
   dump_stack_lvl+0xc1/0xf0
   dump_stack+0x10/0x20
   __ubsan_handle_shift_out_of_bounds+0x1d1/0x390
   reqsk_timer_handler.cold+0x1c/0x5d
   call_timer_fn+0x17d/0x510
   __run_timers+0x662/0xab0
   run_timer_softirq+0xdf/0x260
   handle_softirqs+0x204/0x9b0
   __irq_exit_rcu+0x13c/0x220
   irq_exit_rcu+0xe/0x20
   sysvec_apic_timer_interrupt+0x40/0xd0
   asm_sysvec_apic_timer_interrupt+0x1b/0x20

The sysctl is not needed: TCP_SYNCNT=127 on the listener gets there
too, and the TFO shift is 32-bit, so it is UB from num_timeout 32.

The value can also wrap to 0 before the shift count is out of range,
which arms a zero-length timer. E.g. with HZ=1000 and req->timeout ==
1000, (u64)1000 << 61 and (u32)1000 << 29 are both 0.

num_timeout is a 7-bit field. Once a retransmit limit is above 127 the
"num_timeout >= limit" check can never be true, the request is never
expired by that limit, and after the field wraps to 0
reqsk_timer_handler() decrements queue->young again on the next expiry.

 - split tcp_reqsk_timeout() into tcp_reqsk_timeout_sk() and cap the
   shift at 32 there, same as inet_csk_rto_backoff() in the next patch.
   req->timeout << 32 is already above tcp_rto_max(), so the clamped
   result does not change.
 - cap max_retries / max_syn_ack_retries at MAX_TCP_SYNCNT (127), the
   largest value the field can hold. The sysctl range is left alone:
   narrowing it would make setups that write 128..255 fail with
   -EINVAL, and the caps are needed anyway for TCP_DEFER_ACCEPT and the
   TFO "+ 1". 128..255 now act as 127.
 - cap the TCP_DEFER_ACCEPT conversion in secs_to_retrans() at 127 too;
   larger values kept an acked request from ever expiring. getsockopt()
   now reports at most 14527 instead of 29887 seconds.
 - route the TFO path through the same helper.
 - document that tcp_synack_retries values above 127 act as 127.

Found by checking sysctl ranges against their users. Reproduced in a VM
with UBSAN: tcp_synack_retries=255 and tcp_rto_max_ms=1000 on the
server, and an iptables rule dropping the final ACK of the handshake.
The splat shows up after about 64 seconds, and is gone with this patch.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: e6c022a4fa2d ("tcp: better retrans tracking for defer-accept")
Cc: stable@vger.kernel.org
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261120040447.195446-1-jiayuan.chen@linux.dev
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Reused the existing reqsk_timeout(req, TCP_RTO_MAX) helper instead of adding tcp_reqsk_timeout_sk(sk, req). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/networking/ip-sysctl.rst | 2 +-
 include/net/inet_connection_sock.h     | 3 ++-
 net/ipv4/inet_connection_sock.c        | 1 +
 net/ipv4/tcp.c                         | 2 +-
 net/ipv4/tcp_timer.c                   | 3 ++-
 5 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 4c862c06ab2c8..ccb832a00aaa7 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -760,7 +760,7 @@ tcp_stdurg - BOOLEAN
 
 tcp_synack_retries - INTEGER
 	Number of times SYNACKs for a passive TCP connection attempt will
-	be retransmitted. Should not be higher than 255. Default value
+	be retransmitted. Values above 127 are treated as 127. Default value
 	is 5, which corresponds to 31seconds till the last retransmission
 	with the current initial RTO of 1second. With this the final timeout
 	for a passive TCP connection will happen after 63seconds.
diff --git a/include/net/inet_connection_sock.h b/include/net/inet_connection_sock.h
index 0034f92e739c2..b1fd4a5f2d23d 100644
--- a/include/net/inet_connection_sock.h
+++ b/include/net/inet_connection_sock.h
@@ -301,7 +301,8 @@ void inet_csk_reqsk_queue_drop_and_put(struct sock *sk, struct request_sock *req
 static inline unsigned long
 reqsk_timeout(struct request_sock *req, unsigned long max_timeout)
 {
-	u64 timeout = (u64)req->timeout << req->num_timeout;
+	/* timeout << 32 is already above TCP_RTO_MAX. */
+	u64 timeout = (u64)req->timeout << min_t(u8, req->num_timeout, 32);
 
 	return (unsigned long)min_t(u64, timeout, max_timeout);
 }
diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 56b724b604577..6f1388e96c98d 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1066,6 +1066,7 @@ static void reqsk_timer_handler(struct timer_list *t)
 	net = sock_net(sk_listener);
 	max_syn_ack_retries = READ_ONCE(icsk->icsk_syn_retries) ? :
 		READ_ONCE(net->ipv4.sysctl_tcp_synack_retries);
+	max_syn_ack_retries = min_t(int, max_syn_ack_retries, MAX_TCP_SYNCNT);
 	/* Normally all the openreqs are young and become mature
 	 * (i.e. converted to established socket) for first timeout.
 	 * If synack was not acknowledged for 1 second, it means
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index d78abb0b05431..64fbe7673428a 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -364,7 +364,7 @@ static u8 secs_to_retrans(int seconds, int timeout, int rto_max)
 		int period = timeout;
 
 		res = 1;
-		while (seconds > period && res < 255) {
+		while (seconds > period && res < MAX_TCP_SYNCNT) {
 			res++;
 			timeout <<= 1;
 			if (timeout > rto_max)
diff --git a/net/ipv4/tcp_timer.c b/net/ipv4/tcp_timer.c
index b9e671732d53a..61c967b6c1b0f 100644
--- a/net/ipv4/tcp_timer.c
+++ b/net/ipv4/tcp_timer.c
@@ -423,6 +423,7 @@ static void tcp_fastopen_synack_timer(struct sock *sk, struct request_sock *req)
 	 */
 	max_retries = READ_ONCE(icsk->icsk_syn_retries) ? :
 		READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_synack_retries) + 1;
+	max_retries = min_t(int, max_retries, MAX_TCP_SYNCNT);
 
 	if (req->num_timeout >= max_retries) {
 		tcp_write_err(sk);
@@ -442,7 +443,7 @@ static void tcp_fastopen_synack_timer(struct sock *sk, struct request_sock *req)
 	if (!tp->retrans_stamp)
 		tp->retrans_stamp = tcp_time_stamp(tp);
 	inet_csk_reset_xmit_timer(sk, ICSK_TIME_RETRANS,
-			  req->timeout << req->num_timeout, TCP_RTO_MAX);
+				  reqsk_timeout(req, TCP_RTO_MAX), TCP_RTO_MAX);
 }
 
 static bool tcp_rtx_probe0_timed_out(const struct sock *sk,
-- 
2.53.0

