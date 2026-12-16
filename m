Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442925;
	b=oVSuVKRXVzk2POpnMwU5icboexMLLUZ1ddjOu4vGXcba0yZnnFeRGYNSNuoKg+01qYx4
	 gm3PmoFA9FujhmoNphne5qMwTYn4YIMyBYbHUmuj156/QASSeiZ/W4R8T+aSATeQyh2GR
	 DBMQLXeZdkxg5pswR5iH95rLn0lahQ3YXBsQqTpFUKv6mJT2jYs0TtykReuVC9aPbycxQ
	 u/d8X65Ss8riUv+9S3cBc5rua9kfK9XFv4Wm4Br52H7PrEupyk8wb05QT9IwZBzjJ0Fe1
	 Q/lRErMusIeAyzzAEMqBdNskAu2JftZ/AjyQT411P0x1QXd8S/i5AdDyBqRdtPBk5qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E/eBPH5YFgAxkyqiE8eivMSepJF0toVHpgZ9eJGQyiY=;
	b=NnRllm3icNq1xsouL8Ig2zjtmhDPqmMcynbHJGvYsamDWNr75QPOSbonc+I61UKVsgWe
	 Z889/HhHWUMHqNfcGBrh51xEcCgpArd2uqXprB/1VnfPoS0ZIpEzucALzA6GEzBQLIFzx
	 daCJr/a/O8goJ0R8vNs4XF6TIegqnDPKLxneWZtOeIzC6+oHOdofs+wSBOKBwXAV/aQC1
	 jrbDdadIj6F4nGxsEMYqOcz+Slfd9OTYZJwBmNKW8fjHWYTzEfBvG7C1jNALJsYBLXeAQ
	 Ok/CpDCjwzS2hQj82LsnYhViiepqqHqNkM27kI9/HwjcEZEkgr9mfh7qmsRWU09unBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJ6sA7vJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50191606A32D;
	Wed, 16 Dec 2026 17:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJ6sA7vJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8241F01562;
	Wed, 16 Dec 2026 17:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442925;
	bh=E/eBPH5YFgAxkyqiE8eivMSepJF0toVHpgZ9eJGQyiY=;
	h=From:To:Cc:Subject:Date;
	b=jJ6sA7vJ2AeTB2P37ydzIq0b9ca1VsY7Csk+WJLNGnpe3SJkuFShujkzMxOUlw0tx
	 3Zx34EIPA4zG/OpOR69dq1F//7dWIScKWkk0Z54RTZDathgnjaapE9Wnycfp8b0RJJ
	 uk9b7HuNQdZqtCPIuy6y4wb+cA8t7ymyWKeu4uKndhtWzSq6LXPvJ0okOWS3nGskyk
	 asqJD08wLNci4d4Sfj5/NG07PBgQxXUuxCUP+aLSJyUP20rqQm0i/uZINU+yNqTaZW
	 zRVoMErRvL68AztP21P2BXK3ZkHqKfUMYuNOoig17oSViRAn2A09DjhddugGB7+qOL
	 gFOfh7tCDHJHg==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Manas <manas@hacktron.ai>,
	stable@vger.kernel.org
Subject: [PATCH net] tcp: reject connect() of a former listener before TCP_SYN_SENT
Date: Wed, 16 Dec 2026 18:42:00 +0100
Message-ID: <20261216174200.447232-1-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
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

After listen() + shutdown(SHUT_RD), a listener is moved to TCP_CLOSE and
unhashed; inet_unhash() records inet_csk(sk)->unhashed_state = TCP_LISTEN.
A subsequent connect() then enters tcp_v4_connect() / tcp_v6_connect(),
which set TCP_SYN_SENT *before* calling inet_hash_connect():

	tcp_set_state(sk, TCP_SYN_SENT);
	err = inet_hash_connect(tcp_death_row, sk);
	if (err)
		goto failure;		/* -> TCP_CLOSE */

Commit 8cc3aef0cb19 ("tcp: Do not allow buggy transitions between ehash
and lhash2.") added a guard that rejects this transition, but the guard
lives in __inet_hash_connect(), i.e. one step too late: the socket has
already made a transient TCP_SYN_SENT excursion before it is rolled back
to TCP_CLOSE.

That transient state is observable because a SYN that referenced the
socket as a listener before shutdown() unhashed it is processed on the
lockless listener path in tcp_v4_rcv():

	if (sk->sk_state == TCP_LISTEN) {
		ret = tcp_v4_do_rcv(sk, skb);
		goto put_and_return;
	}

This path takes no socket lock, so it is not serialized against the
lock_sock()-held connect()/close() running on another CPU. It can observe
the transient TCP_SYN_SENT and drive tcp_rcv_synsent_state_process() ->
tcp_set_state(sk, TCP_SYN_RECV) -> tcp_send_synack(), which hits
"wrong queue state" (tcp_connect() never ran, so there is no SYN in the
retransmit queue), while the concurrent close() -> inet_csk_destroy_sock()
trips WARN_ON(sk->sk_state != TCP_CLOSE).

Perform the unhashed_state == TCP_LISTEN check at the very start of
tcp_v4_connect() and tcp_v6_connect(), before any tcp_set_state(), so the
illegal transition is refused with -EINVAL before the socket state is
touched. The __inet_hash_connect() check is kept as a backstop.

The issue was reported by Manas, together with a self-contained userspace
reproducer; no kernel changes, debugger, tracing or packet injection are
needed to trigger it. It races an incoming SYN against shutdown() +
connect() on a listener, using interrupt timing (timerfd/epoll, a method
adapted from the kernelCTF CVE-2023-4622 write-up) to delay the CPU
processing the SYN on the lockless TCP_LISTEN path while the listener is
unhashed and briefly moved to TCP_SYN_SENT on another CPU. On a qemu VM
with at least 3 CPUs it reliably observes the former listener ending up in
TCP_SYN_RECV after connect() has returned -EINVAL. The fix was prepared
with the help of an AI coding assistant; it builds cleanly with no new
warnings and passes checkpatch.pl.

Tested against the reproducer in a 4-CPU virtme-ng VM: the unpatched
parent commit hits the bad state within a few thousand rounds (former
listener observed in TCP_SYN_RECV), while with this patch applied the
reproducer finds no hit over 500k+ rounds. The TCP selftests (the tcp_ao
suite, tcp_port_share, tcp_inq and tcp_mmap) pass on the patched kernel
with no new warnings.

Fixes: 8cc3aef0cb19 ("tcp: Do not allow buggy transitions between ehash and lhash2.")
Reported-by: Manas <manas@hacktron.ai>
Cc: stable@vger.kernel.org
---
 net/ipv4/tcp_ipv4.c | 10 ++++++++++
 net/ipv6/tcp_ipv6.c |  7 +++++++
 2 files changed, 17 insertions(+)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index c817120aa14807d5b0bcd513a48de67896db2655..caa6e528faceff7d8b1c78906b0e4479d2c05621 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -241,6 +241,16 @@ int tcp_v4_connect(struct sock *sk, struct sockaddr_unsized *uaddr, int addr_len
 	if (psp_sk_assoc(sk))
 		return -EINVAL;
 
+	/* Reject connect() on a socket that used to be a listener and was
+	 * then shutdown()-ed.  tcp_set_state(sk, TCP_SYN_SENT) below is done
+	 * before inet_hash_connect(), so the transition is briefly visible to
+	 * an in-flight SYN still being processed on the lockless listener
+	 * path.  __inet_hash_connect() rejects this transition as well, but
+	 * only after the premature state change has already happened.
+	 */
+	if (unlikely(inet_csk(sk)->unhashed_state == TCP_LISTEN))
+		return -EINVAL;
+
 	nexthop = daddr = usin->sin_addr.s_addr;
 	inet_opt = rcu_dereference_protected(inet->inet_opt,
 					     lockdep_sock_is_held(sk));
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 4ffb91952f6cde1110c06d7cd0c28985d66421a0..a124cfc74ad002a6898a9b1635dbb24588d7b5f1 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -156,6 +156,13 @@ static int tcp_v6_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 	if (psp_sk_assoc(sk))
 		return -EINVAL;
 
+	/* See the matching check in tcp_v4_connect(): bail out before the
+	 * premature tcp_set_state(sk, TCP_SYN_SENT) for a socket that used to
+	 * be a listener and was then shutdown()-ed.
+	 */
+	if (unlikely(inet_csk(sk)->unhashed_state == TCP_LISTEN))
+		return -EINVAL;
+
 	fl6 = &inet_sk(sk)->cork.fl.u.ip6;
 	memset(fl6, 0, sizeof(*fl6));
 
-- 
2.53.0

