Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599974;
	b=izKkEJhfF+Kgw30VDWMOJJIaJEdDdxuE6eWLxVRq/ggF+U8J+2EZ3nnMI6rnixGEW0Rh
	 bAwUz45d2LkMti1EDeM2NCxw7A7ZyXKn+TEXwZVRUxra7hKeb45rCvnRBE0EZYC5pPQxu
	 xEy7wPdCkdEhulHTCYI3vAXM++fBLtof0rJ/NyKCJV2fVCs6RKsH+lxo9o9Djm3gu0WDS
	 3J9HZwpc3HynVLgO1jazYQF7xMGrNpF2hk0EUlv/5rQWswt5RmwOB2ObYgyubeLYNbGKB
	 x0acZrtC2f5yvo7sQtqOVCZSQwOzTITzODa56LQATJs+/91zW5rFvNnVUHWubGZv2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W3c1v7RxL1z9i2/mu6IDBrUtjgahmxEib+8v87FYErs=;
	b=QQWZUNdWr/gM0lBvVLCWLVy2VctFCqE5n7bKveFtJFAHJdXcRydnuBBlKNyUfwRAwFji
	 61iuTg61M1zyrhnJx59wOlAl6py0QQ7lgUeov+w7w+QlrOwG9WfVDOLKztLUqWLGVL6Ec
	 424/AOgjq/x9r7Otx8oG2nQLJZxjLWZRGfmt2CX9xP139rVSkbZ7AvRy21AJpcf+6jNFV
	 uNdJQUnRsh1XntJQJ5+Etuv1VfQ7Q6YTa1YUPGzjlFQbhBlpVsiiCHGP9QqUOnV/UAq7j
	 WMKQYcGxgpVAO81dqC4nAkCX0T6QxuzF8emX/9RjORdfinqFt4lKnnweXktrPXEmpRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYzRAKET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA5C606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYzRAKET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04EE1F000DD;
	Fri, 18 Dec 2026 13:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599974;
	bh=W3c1v7RxL1z9i2/mu6IDBrUtjgahmxEib+8v87FYErs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fYzRAKETMoUzRJzdgDHw1BBppp4dXxSUH9o11cJIGH93m4T+wnDQ7555McoY+k8Na
	 bZkKiUvBzsSQwFwe7vZF5/yIilWAbdScd13wYy20vKJUVv3eEZ2DyGxISHdbTIzStD
	 nCI5doVtKb6cbc5FyOtNqLIBtvesgN3O5aOSpowtzjAnnWa2sU+aJUkA3Eg5+91Cz0
	 86Sl7S2Cxw5vmIu0ssRqHtsM2zVyR1cxEKw6/z0bZGYSPtQegOOfFSwDfftshKNyFY
	 JLX/9i7ndfqHvaUBs2Isn60NM4CEdJjE5eGsFX1dtli/DnBh8m0g4caM/TynlDymv7
	 wiJE1wDAv3mLg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mptcp: limit an orphan probing a zero window
Date: Fri, 18 Dec 2026 08:19:32 -0500
Message-ID: <20261218125517.2839779-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121656-connected-onshore-3180@gregkh>
References: <2026121656-connected-onshore-3180@gregkh>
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
[ sashal: Inlined the helper into mptcp_orphan_keep() using TCP_RTO_MAX instead of the unavailable tcp_rto_max(ssk). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 085e3b7ee81ee..fe2cf3bc0dfba 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2715,8 +2715,31 @@ static bool mptcp_orphan_keep(struct sock *sk)
 		/* a live peer acks at least the probes, every TCP_RTO_MAX */
 		if (__mptcp_subflow_active(subflow) &&
 		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
-		    2 * TCP_RTO_MAX)
-			return true;
+		    2 * TCP_RTO_MAX) {
+			u8 retries2 = READ_ONCE(sock_net(ssk)->ipv4.sysctl_tcp_retries2);
+			struct inet_connection_sock *icsk = inet_csk(ssk);
+			const struct tcp_sock *tp = tcp_sk(ssk);
+			unsigned long limit;
+			bool slow, timed_out;
+			u64 when;
+
+			/* Would TCP abort an orphan probing a zero window here? */
+			slow = lock_sock_fast_nested(ssk);
+			limit = TCP_RTO_MAX;
+			if (tp->packets_out) {
+				timed_out = !tp->snd_wnd && icsk->icsk_rto >= limit;
+			} else {
+				if (icsk->icsk_backoff < retries2)
+					limit *= 2;
+				/* a shift of 32 already exceeds the limit */
+				when = (u64)icsk->icsk_rto << min_t(u8, icsk->icsk_backoff, 32);
+				timed_out = tcp_send_head(ssk) && when >= limit;
+			}
+			unlock_sock_fast(ssk, slow);
+
+			if (!timed_out)
+				return true;
+		}
 	}
 
 	return false;
-- 
2.53.0

