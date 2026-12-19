Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680806;
	b=M/rpcDA0NVstmB5Xb7e38Qv9sNpfzXIOWU+yX0JTCOjvWQtc1rnPg89FMJnmAvAx8Ur+
	 7yRKRODi2OKTP1z8Tz89AaxcROTt3hrMGPP/vtru62E+6a9hvXVQLQxp3Ark8YQFKpCv8
	 aI8dml5SO1pLWBnQa/cFwsAXw1dpDtd5u+gzMCeB/77C+lKtFdnGLQZ912O5fr5jOzDdh
	 Di+kDALDBdKaqc9U3QVzOG/pmZsxnDpS0c8yj9b1eK5NaV+3/6ejXMJHo2EM37xPHzJBI
	 tsEKLr4FHOUcoeVuE3dY0UO350VjMw7wAaZeWbljOpbRd+TZUGJdibtVHQeOOFIOG+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XQMjvKbT6U5NB4ybt7JR3zBD6M3+cb1UIOxJU8VjSxI=;
	b=oN4NnrmYhheoz0u5yDAMxWCDNewW4cBcF1t3bpTkQ59H0kxowKQyOFnaf787Oi8Y984C
	 IcgQoyjT+hKuT9hLF5EBuZ+vEuxWov6XIH9hRuCUMVhcDmOdUDgE3OOT9SKu8Zx0KrsoC
	 TcgXMSYSVeNoJRPywmBKz0LcSZtes7KzMMl+dJn9OraD2PcpIO7LuAfza6G8f1JLWm2JW
	 8BGk/dG7FcI+TwM6cxVrlckfu7oBzvtgTyGa3TazAH3A3prwtLeHFxQ1talTBs9h7WYhE
	 QmuP+I0kRnWyexuXR4nCb27lhOBUVmcDsc1HN+AxAK9R56bKiDnOuQ/p6QHyQ+MgXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOYGIowt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390DC606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 11:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOYGIowt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35AE91F000D9;
	Sat, 19 Dec 2026 11:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680805;
	bh=XQMjvKbT6U5NB4ybt7JR3zBD6M3+cb1UIOxJU8VjSxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DOYGIowt1ffRP/zB4PKc4GLJ3+rX3h4XZnjmoYBA3nhZggLwyS/+k4/I0LGFCTLDY
	 AESGMiBYQj38sNc/19RULWrKpQ8BvtOw/dZwQM2lWYFvaXV1tV45Rn9QSZhH2CctyF
	 A+0E4pKdNkh8pMdZWFG2QeNDAAiIefjYfNVZHFgg//MiHsbOoqqo8iCg899Em6aP/d
	 gefGxgFbEJEf1QJozLkpdR2nVX24xv8uQTocbs2a5nexMUi/thlNgq4fPoCNBL8213
	 UANlCSsY0ju1nUzogZV74Mh40usEFTv5fuPaxdoElyCLn2vmgIOuARt1QFz6kP+sTm
	 myOHPHdxlaj1w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mptcp: limit an orphan probing a zero window
Date: Sat, 19 Dec 2026 06:46:44 -0500
Message-ID: <20261218210645.3411183-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121658-flaccid-kooky-b8ad@gregkh>
References: <2026121658-flaccid-kooky-b8ad@gregkh>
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
[ sashal: Replaced tcp_rto_max(ssk) with TCP_RTO_MAX because tcp_rto_max() is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 9e8bcfafe4157..14e73c3002a50 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2646,6 +2646,32 @@ static bool mptcp_close_tout_expired(const struct sock *sk)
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
@@ -2661,7 +2687,8 @@ static bool mptcp_orphan_keep(struct sock *sk)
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

