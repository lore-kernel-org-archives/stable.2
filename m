Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609084;
	b=Ugrf5aE0L2+gGfrReRWjSjqQ4zNMsKvGacVEFc5J/eH+zAAux+2NAz0fgs6RxScN4EYI
	 SBoeyFbwjjtsNs8mBuGJ2SuXXvH0VP7vD92NTEjgzMW29Jld4GeOUWLkV+zaVck6o5zin
	 LIbj83NNmeyZaRzk2jqtXThg2Ad1WTpLZkte3cd3MNNqZtGzrpsOnYGhnjSIQGg8gc0AV
	 kkQz5zxEJDZZg5W5bSwkBXdqTVZBh7tqFGLkz2fceR4A45uXszyMIEkKs47skK/UPVMTV
	 7pwrYsgt3sKrYLKLjeImaZLrFdOjd5H3nOyRPkI5HFxvZkTG7DaenBeH/0X6HfCYFiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3eLwRzE0eEhI39zEAsjyq3bZJ3cDMEwQ0Ob12CuifRE=;
	b=xLaXePzjAKtU4KLfWrYEk28/SplD7BEV+bknbe9+pArRthFm2Kha+lY7B/n4+Tqji3s3
	 mP5tYeehk/z6c2eQL+uRIEww9bX8wYvF0yeVddRoAU1xKu6q49aW8T3+b3C9rBAoYuE+U
	 67KvlY67FxjxF9NQ6aEgO6m2DNfkUXUzVITdm3Pl3yNAS1g/qUQKcKqvp9WpB/ItCr7R3
	 wKbSpQYXnxKigTs2q4B3Xd/eRlJDzR4xx3rp/BWkUSMcmZC0DqTaJaO0iPLFEYr/hYzD9
	 rgtePC8ygrLT4jriA3Rvn5bfkGXNg+FweFFwhhjYDT4v61bQ3H66FVuRvl7e4i0KBfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMRDnsmG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11015606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMRDnsmG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB8E1F000DB;
	Fri, 18 Dec 2026 15:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609083;
	bh=3eLwRzE0eEhI39zEAsjyq3bZJ3cDMEwQ0Ob12CuifRE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OMRDnsmGPGhOXhA09Pcpv4ETyXYy9JMorioi1QTpubps/Xq5I3YqmSGmAEUkzg+gy
	 /zkYR8BIC5eD9ZQqB3Zy0vnAy3ifKs2rDNareUKaKO+5tTHFU0Ab4tn2Ako3ZyCDUp
	 2j1CO72+nFnLHWrKUN3hWV1xn50XBJsCVFChY9G8bs3gR8lNxxJSoGaZneSdfWngQc
	 Wf2PvQ3W5gYdfpGo0ydi3MakO0ITgnV9SbhxsaHo1IuVZubg9JL1pU39kRs8ADZAiv
	 c/jZ1oPcjR/tsws14xZgZk4Henh2n4Jf52evRfJRuNVATLj6dqPAf102weKDT90Peo
	 vRxuhvcG4espg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mptcp: limit an orphan probing a zero window
Date: Fri, 18 Dec 2026 10:51:21 -0500
Message-ID: <20261218132951.2919477-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121657-suburb-unlisted-341e@gregkh>
References: <2026121657-suburb-unlisted-341e@gregkh>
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

[ Upstream commit 0d3e282cfc3542f17a6e5dc1726a3ceca358a90e ]

Since the previous commit, an orphan with data to send is kept while
the peer acks something, at least the window probes: a peer keeping its
window closed, e.g. not reading, could then keep the orphan forever.

TCP limits this for its orphans: tcp_probe_timer() aborts them instead
of probing again after the max interval. The subflows of an MPTCP orphan
are not orphaned: they probe again then, and back off once more, up to
tcp_retries2. So check if TCP would have aborted them, when the close
timeout expires. Same with data in flight, when the peer has shrunk its
window to zero: tcp_retransmit_timer() only aborts orphans then.

Two corner cases needing non-default settings are not covered, which is
fine: an idle subflow refreshed by keepalives still keeps the orphan
when the stale detection is disabled, and tcp_orphan_retries is ignored.

This was found by an AI code review agent, while reviewing the previous
commit. With its reproducer and a long pause, the orphan was kept until
the end of the pause. It is now reset as TCP does, respecting
tcp_retries2.

Note for the backports: this patch is needed with the previous one, and
before v6.15, tcp_rto_max() can be replaced by TCP_RTO_MAX.

Fixes: e16163b6e2b7 ("mptcp: refactor shutdown and close")
Cc: stable@vger.kernel.org
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-3-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Replaced tcp_rto_max(ssk) with TCP_RTO_MAX because the helper is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 1e260eb29cb11..4bd587e9ab050 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2638,6 +2638,32 @@ static bool mptcp_close_tout_expired(const struct sock *sk)
 		  inet_csk(sk)->icsk_mtup.probe_timestamp + TCP_TIMEWAIT_LEN);
 }
 
+/* Would TCP abort this subflow if it were an orphan probing a zero window? */
+static bool mptcp_subflow_probe_timed_out(struct sock *ssk)
+{
+	u8 retries2 = READ_ONCE(sock_net(ssk)->ipv4.sysctl_tcp_retries2);
+	struct inet_connection_sock *icsk = inet_csk(ssk);
+	const struct tcp_sock *tp = tcp_sk(ssk);
+	unsigned long limit;
+	bool slow, ret;
+	u64 when;
+
+	slow = lock_sock_fast_nested(ssk);
+	limit = TCP_RTO_MAX;
+	if (tp->packets_out) {
+		ret = !tp->snd_wnd && icsk->icsk_rto >= limit;
+	} else {
+		if (icsk->icsk_backoff < retries2)
+			limit *= 2;
+		/* a shift of 32 already exceeds the limit */
+		when = (u64)icsk->icsk_rto << min_t(u8, icsk->icsk_backoff, 32);
+		ret = tcp_send_head(ssk) && when >= limit;
+	}
+	unlock_sock_fast(ssk, slow);
+
+	return ret;
+}
+
 /* Before its DATA_FIN, keep an orphan while a subflow can send its data */
 static bool mptcp_orphan_keep(struct sock *sk)
 {
@@ -2653,7 +2679,8 @@ static bool mptcp_orphan_keep(struct sock *sk)
 		/* a live peer acks at least the probes, every TCP_RTO_MAX */
 		if (__mptcp_subflow_active(subflow) &&
 		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
-		    2 * TCP_RTO_MAX)
+		    2 * TCP_RTO_MAX &&
+		    !mptcp_subflow_probe_timed_out(ssk))
 			return true;
 	}
 
-- 
2.53.0

