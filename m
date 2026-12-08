Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745515;
	b=CThK1C3U7NFDJ9jdAel9wlv0Xz9JIkn1m05I3KksRsUzl1phgMDEzYjlkyLOOqIgwJgK
	 p86Rafi000X5bo4b/VsyxsKT7ZKUdSG+N0sXC+MNEZgGj1o7+ctxa9UutIDBIQeZuS42M
	 FpHCqKcz/VvIzGiKdYLs4ew9cQ5R//W+4PT/4ODJR99oVT+o3+K8DuREgjvtYFh1qCqNx
	 RReOatwwpCh+Ktz4xqWl2Ah6su3SsFtyJEKoiqQ8XdVdJrYil/2jcFXJnQj5IsjPtAqUr
	 qZgr6ZK/n3SAZf5oBrdgRB1SwUNizP7DE84nXxxEM5Yd0rZwIpT2RpuD4ksXI0TzvXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UxoNUoQlAHu1tdWYLAfnkbVlCiD87fjPNsajwUBVViU=;
	b=LeR6a5AvRAGJHSissCVixRPjCPpvjmzJeGtjlE0KSbXf04qr995jctAaSLwpKKizgfW1
	 CyndW6hT6QmN5rWAfqRS3/0tzz3FTdnvFZ0kZfnlhjinMphtCxCgeU1q/KXBDpYemcI0+
	 i8qO/OEUxV9SdUSzAM+8xTMDraLX4jNNoAc+A6UnhkJard8ktTzhjoJw/DPsUaiikGeTc
	 C/iiCb3vU4ko3W96UYFnbRWNXo+wcAo8AgzROVUb+hzIdQB2gnC2Q5yyMCgIwPq3VAOEj
	 RS5y7NKZXIvJcO1lnB260ZR48CRrXcSy6jPkDi9zKbvCaw+UZXHeAgYWMVhXFlP8iKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g9XQN3/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB3E606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9XQN3/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08EAE1F00A04;
	Tue,  8 Dec 2026 15:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745514;
	bh=UxoNUoQlAHu1tdWYLAfnkbVlCiD87fjPNsajwUBVViU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g9XQN3/193lMwDtdlCGX1X36UsPRrM0y2cg7YyUAnnDkeaeNRHo7ZX/v3kXo02TZ2
	 mPYNTmmxeTuG/pmP97DP0sNDzNFZDIAynwOvrF01JW0ElZIlKtf4ZuEejhnRSW/N7N
	 JhMybOmAM9hxEV85lwF/xSSOZ9DRYzghpU/g+VLytE5WLSDEDGO/jXRA7xiOL7vdPr
	 6ra9g3Rl9cPx2vdR85ei67KE0z/sFn0yrIoCrrMq7ON+/HO0nyJ110HIYCPT2xMQCz
	 ooLgx8IC4/vVq9LbwNXxEsoUPCxX5iA50a2WjuJcR56ZBXzPAfkOXJ5sETLhLh0fin
	 CZ5sj+SfO937w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/3] tcp: drain the queues of a listen() that fails
Date: Tue,  8 Dec 2026 10:58:30 -0500
Message-ID: <20261208155809.2727611-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208155809.2727611-1-sashal@kernel.org>
References: <2026120746-stroller-luckiness-e8b6@gregkh>
 <20261208155809.2727611-1-sashal@kernel.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 90fecf4749729166fc823ffe101d27e595cb5fde ]

If listen() fails on a TCP socket that has listened before, the sockets
of connections from the earlier listen() can leak, together with their
network namespace.

inet_csk_listen_start() sets TCP_LISTEN before it calls get_port() and
hash(), and its error path sets TCP_CLOSE again, then purges the Fast
Open RST queue since commit 342e62fd34c2 ("tcp: purge Fast Open RST
queue when listen() fails"), but not the accept queue. Pending request
socks outlive an earlier listen() and still point to the socket, so in
TCP_LISTEN, inet_csk_reqsk_queue_add() adds them to the accept queue,
with their new child. These entries, and the sockets that they hold,
are never freed, since close() drains this queue only in TCP_LISTEN and
the next listen() stores NULL in rskq_accept_head.

The fix used here is to call inet_csk_listen_stop() after the error path
sets TCP_CLOSE, which also purges the RST queue, except for an MPTCP
subflow, which needs mptcp_subflow_queue_clean() first: only its RST
queue is purged here, and mptcp_listen() has to drain its accept queue,
which is done in the next patch, "mptcp: drain the queues of a listen()
that fails".

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
run as an unprivileged user: listen() failing with EADDRINUSE in a loop,
while the connections of an earlier listen() complete. Without this
patch, sockets were leaked, and network namespaces too when each round
was in its own one, without any message from the kernel:

  result: request socks: 10000 made, 2535 left. Sockets: 33373 made, 5070 left
  [...]
  result: namespaces: 1000 made, 694 taken down, 306 left

Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comments. Commit message: how the issue was found, and its
  symptoms. On top of commit 342e62fd34c2, with a Fixes tag for the
  accept queue. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-1-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_connection_sock.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 58b92bafc1dc8..93f28ac299f28 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1346,8 +1346,8 @@ int inet_csk_listen_start(struct sock *sk)
 
 	/* There is race window here: we announce ourselves listening,
 	 * but this transition is still not validated by get_port().
-	 * It is OK, because this socket enters to hash table only
-	 * after validation is complete.
+	 * This socket enters to hash table only after validation is
+	 * complete, but reqs of an earlier listen() may queue children.
 	 */
 	bound = !!icsk->icsk_bind_hash;
 	inet_sk_state_store(sk, TCP_LISTEN);
@@ -1371,9 +1371,13 @@ int inet_csk_listen_start(struct sock *sk)
 
 	/* A Fast Open child accepted before a previous shutdown() of this
 	 * listener might have queued its request in rskq_rst_head while
-	 * we were transiently in TCP_LISTEN state.
+	 * we were transiently in TCP_LISTEN state. The accept queue of an
+	 * MPTCP subflow is drained by mptcp_listen().
 	 */
-	reqsk_fastopen_purge_rst(&icsk->icsk_accept_queue);
+	if (sk_is_mptcp(sk))
+		reqsk_fastopen_purge_rst(&icsk->icsk_accept_queue);
+	else
+		inet_csk_listen_stop(sk);
 	return err;
 }
 EXPORT_SYMBOL_GPL(inet_csk_listen_start);
-- 
2.53.0

