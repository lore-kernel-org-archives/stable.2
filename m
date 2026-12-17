Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540988;
	b=NAWFZ9L7KWAFxn5II8N+qo7NIQUCZNSd7V7DxHwMMKyT7PD18Dg/Lr1Lju+ogiQwCsKj
	 j9B2FVQFUSivYG2/lKZDcrAxOrKdjQZyejot110OACmg978VaPX9htgpca7L7pNOcmxLy
	 l6sUbTfJkfCqjwzRRupd5R5yuLFxt3+QlogF0ZC6qiw+oQilTEnnu8DyGFaHZkFD68lNh
	 HublQyox5+BjzxgApLR/wB24oQy9xObinkcne492Wkrg5MqsiQzRNIzm/DrpMtKbVfIMa
	 uVF/be9QvMZ8JxmjSMEZi5aWq5UFSdnE/8mVJF8ZYK2t38Fg7//NvcJwqML1KsZJZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540988;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NjUaSRKg8VCn9BKGh5gr14eTlLtV+UIJbXd0ecr8HbA=;
	b=TUIwkYj3LWypK/gDd1wGbh9VnxmP7b/N2mkf5VWlcZePw9kqm3mR4ZOqcarZoYpJQQAY
	 CaBsYY8hE17E/3zQWta7FAcMwoUfHnhMfUAQ5OX5KDqFnZ6v67tUr7LqmQqeR4alKEEbJ
	 AYCabAf58EW6ujSfb+D6D5isbcGwGYtGbmZML0G1kZ1y9MT/aINzuD1GEnMmjoPC/H/Zl
	 9SDtlcZ6C7U/7VMRbseUHf5KUwudsM7D+HYyT6RQJD3t0DLoqmj9q7zJbN+DhcvM0JTRw
	 CWGtg0oTq7EcJeZCs8Jy2JyUNQpsOL9sfS/kjpKOiIvEpnAy4Axv6HpmSpWsTRI+FiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKukguh3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059C9606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKukguh3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF17D1F000D9;
	Thu, 17 Dec 2026 20:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540987;
	bh=NjUaSRKg8VCn9BKGh5gr14eTlLtV+UIJbXd0ecr8HbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mKukguh3BgzWQwuIvovrSjCbYk+RdMQEayIhkWxUS/3T8JHkG0Ngn8OTOWtkzYzHi
	 Kq/yon3sn7jNGFihbTTBJDE2l71LaWz6/oEKGgsVT+85fdYK7SWTQmJB3eQBlkmx6X
	 SuPUVJ3dCjm9+hTlydJFUc5o4RQksDO0HOH4D7QiyRLt6VzILgTZzVqQ2CjcS9P418
	 +2vDyTbDwb0LFhwKUQv82baLgW49VsYB2S0g2VDdZO+L/sBL0C7IzE67blOydO6uKJ
	 qsdnQX5qohlTuBCFIyhR0P3dMSMYYbqNEaw6mHMI3f61g8n566M/MbPkxxpjv7tDmk
	 MlQZA83nwrjFg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mptcp: count orphans as TCP does
Date: Thu, 17 Dec 2026 15:56:24 -0500
Message-ID: <20261217204939.4005308-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121635-aroma-corrosive-4324@gregkh>
References: <2026121635-aroma-corrosive-4324@gregkh>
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

From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>

[ Upstream commit 8d0127f2d6f4e1e9c72649e76bde3953516bb163 ]

The MPTCP sockets orphaned by close() were not counted in
tcp_orphan_count, contrary to TCP: tcp_max_orphans did not limit them,
and they were not visible in /proc/net/sockstat.

This is all the more needed since commit "mptcp: keep an orphan while it
can send its data": an orphan can then be kept longer than its close
timeout, e.g., as Sashiko noticed, by a peer acking the data at the TCP
level only, without moving the DATA_ACK.

Count them, and as TCP does, reset an orphan when there are too many
orphans, or when TCP uses too much memory: at close(), and when its
close timeout expires while it is kept to send its data. This is similar
to what tcp_out_of_resources() does from the TCP timers, without the
stricter limit for the stalled orphans. These resets are counted in
TCPAbortOnMemory, not in a new MPTCP counter: the MPTCP orphans now
share the TCP orphan count and limits.

This has been found by a review agent, and validated with a script
closing 8 connections whose peer doesn't read, with tcp_max_orphans set
to 4: the MPTCP orphans were all kept, without being counted, while
other orphans were reset. Now, only 5 or 6 are kept, vs 4 or 5 with TCP,
which also checks the limit from the timers of its orphans.

Fixes: e16163b6e2b7 ("mptcp: refactor shutdown and close")
Cc: stable@vger.kernel.org
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-4-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Adjusted context for the missing mptcp_subflow_probe_timed_out() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 24 ++++++++++++++++++++++--
 net/mptcp/protocol.h |  1 +
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 085e3b7ee81ee..a6561ed7bb517 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2700,6 +2700,16 @@ static bool mptcp_close_tout_expired(const struct sock *sk)
 		  inet_csk(sk)->icsk_mtup.probe_timestamp + mptcp_close_timeout(sk));
 }
 
+/* As TCP orphans: limited in number and memory */
+static bool mptcp_orphan_oom(struct sock *sk)
+{
+	if (!tcp_check_oom(sk, 0))
+		return false;
+
+	NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPABORTONMEMORY);
+	return true;
+}
+
 /* Before its DATA_FIN, keep an orphan while a subflow can send its data */
 static bool mptcp_orphan_keep(struct sock *sk)
 {
@@ -2716,7 +2726,7 @@ static bool mptcp_orphan_keep(struct sock *sk)
 		if (__mptcp_subflow_active(subflow) &&
 		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
 		    2 * TCP_RTO_MAX)
-			return true;
+			return !mptcp_orphan_oom(sk);
 	}
 
 	return false;
@@ -3258,6 +3268,9 @@ static void __mptcp_destroy_sock(struct sock *sk)
 	sk_stream_kill_queues(sk);
 	xfrm_sk_free_policy(sk);
 
+	if (test_and_clear_bit(MPTCP_ORPHAN_COUNTED, &msk->flags))
+		tcp_orphan_count_dec();
+
 	sock_put(sk);
 }
 
@@ -3347,8 +3360,15 @@ bool __mptcp_close(struct sock *sk, long timeout)
 	/* all the subflows are closed, only timeout can change the msk
 	 * state, let's not keep resources busy for no reasons
 	 */
-	if (subflows_alive == 0)
+	if (subflows_alive == 0) {
 		mptcp_set_state(sk, TCP_CLOSE);
+	} else if (sk->sk_state != TCP_CLOSE) {
+		/* as TCP orphans: counted, and limited */
+		tcp_orphan_count_inc();
+		set_bit(MPTCP_ORPHAN_COUNTED, &msk->flags);
+		if (mptcp_orphan_oom(sk))
+			mptcp_do_fastclose(sk);
+	}
 
 	sock_hold(sk);
 	pr_debug("msk=%p state=%d\n", sk, sk->sk_state);
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index e715b46c2c812..f0c3b0cc1a8a9 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -117,6 +117,7 @@
 #define MPTCP_FALLBACK_DONE	2
 #define MPTCP_WORK_CLOSE_SUBFLOW 3
 #define MPTCP_RTX_ENABLED	4
+#define MPTCP_ORPHAN_COUNTED	5
 
 /* MPTCP socket release cb flags */
 #define MPTCP_PUSH_PENDING	1
-- 
2.53.0

