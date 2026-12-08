Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745047;
	b=LgFS6qX7stQOaHB8AynPJ6DkWowiMxHzTEeekPWrcVfJpLvqbqlk9xmNEdEVL+CKVA3f
	 emWBu0Z6K/6PBNzyieX26zH8wZU4RmNZOOXXxsKfRItnc4DSi+eeXXYamdXJ8yPOR2MwL
	 6XMM9ulaBAKuBj7A78D7CAjrnPTb6Dazv0Exyh2rR2RBHSgj/io+EiCVUqmsNWWxMKYIq
	 GL6iuEp9rYNBoT9QwIxRo7VmPlj/8u2TomZH6kXSsUhMJubFlx4nezS3OIJ1hIWp9JowF
	 WrCMg78g4bxEfaMfuTnsg+6zRcspgDzabiUeIjFM6EaoSLp7OGiMHignPTYeBFXFd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hHOJWiRPtPXj6mxtx6coqYRvKBzH5h7ZteQXv/jOQ0A=;
	b=fsHuQY3QeNfVs5Pr9ocGb3FC4Q8/BklT7TeYfqjKXmOVg6YUJClTvIE1x4LTses65pOw
	 TbSq/hjrhn6kQWSr4bqLwGI/dtZnxCCMSBu6bGn06ODK8H/0WWuZz669YT77Fl1w8dTQZ
	 G26htsuVdj3fepe1+Krs7TiESW+iTsDD0tciu9tcW0T2h0VDKVR5nQfRRiyabMRCCCcol
	 RjaWAksmupkwTzMUQZ4gl44rY8aBln8YIPkNjgRtXUdgFHz1FTfro1nhmcYwJeL7EYhmG
	 iARc9oj/J9fI1s4RZtgT/j3lKExI64zVc/xx+EKqzoznmrpTv82bNc6ICajD773B1yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guCPee3U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A30606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guCPee3U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C75E1F00A07;
	Tue,  8 Dec 2026 15:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745046;
	bh=hHOJWiRPtPXj6mxtx6coqYRvKBzH5h7ZteQXv/jOQ0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=guCPee3U5JEgkZuUAEefi4qW73Qg9ellc4pZrBRIx0VHy8URxvDBhWrd6c1Z7jzkg
	 tVOhrRV5QWvX7rP/8O7JMNIfNIYK0YYsLZsrFOXBNHC8p6NucNtbK5iNlC1Gt1Jmt1
	 XCj/VU5ZcZo3L4NwBox+EmjiVoe0DXDRhNnKmyVmWgVJy2kL9vtDwr3FRa9R9qYc2r
	 VzU7+QyNcgb2WW9lQ0mzWM37IMgXwyAgxcZ9Q18d0IK4o60R0sMO1b23bUTgFeUuQ5
	 8DnQrg7kqw0CDaHPPHyOUTGIMDGNp0+lPlFGcLc4khJDPG3t5rxcQt0hDYVO5OB7Dp
	 fnTN68STftFww==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/3] tcp: drain the queues of a listen() that fails
Date: Tue,  8 Dec 2026 10:50:43 -0500
Message-ID: <20261208155015.2713103-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208155015.2713103-1-sashal@kernel.org>
References: <2026120745-wackiness-moisten-c469@gregkh>
 <20261208155015.2713103-1-sashal@kernel.org>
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
index b2d7459b9879e..2dbc60df9c2c6 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1441,8 +1441,8 @@ int inet_csk_listen_start(struct sock *sk)
 
 	/* There is race window here: we announce ourselves listening,
 	 * but this transition is still not validated by get_port().
-	 * It is OK, because this socket enters to hash table only
-	 * after validation is complete.
+	 * This socket enters to hash table only after validation is
+	 * complete, but reqs of an earlier listen() may queue children.
 	 */
 	bound = !!icsk->icsk_bind_hash;
 	inet_sk_state_store(sk, TCP_LISTEN);
@@ -1466,9 +1466,13 @@ int inet_csk_listen_start(struct sock *sk)
 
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

