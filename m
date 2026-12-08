Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744208;
	b=Hv5MJ7RbFxcYiDp/LtTq9h99UqucAVs3gbFaMFn4Z4h0PaJl6RkRKIGJ4QCuDQTneC1Y
	 cTbN4cQNLW8fPQRo2QiOwYOLfgLTESs/aNv1xy8+v81lfrf7d7YVSRh8+bPRtvjBpBO8Q
	 weyjqTcssz3sBrL/kXcT9j0HmMJ5DmiDoeHi0VEF7i4QiIFi1zg6SAknOqsCTu2mRcE90
	 0Og7tAMHxorLEy03hSGq3r+SkdTYdwRuEPTNR+EplAfxYCQ2wIGw3KSxGlMxBtQL0pnYQ
	 D/pzRX60IvYcyUqHPoomXyhqQsCqh/goC/vV1tp5Brq6bqRWP3usoat+9SoNVcATWCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YkvYaft48sDpPSPTr+jyiRrf6myDgjfxcVVpk00rP4s=;
	b=tgDTQdyxbgSItsgFqEFGffUhFYbUctRDNYRhVkVMDfNagyfUVfmPSpFvaszHLOuqntQB
	 I8bXNwBZpp+jXj834on9gvwdTKeXG/TNM5NWgllx5fky9/+8kCg+WU/ihy80I2S2+EaYS
	 ufF8/hdPYdITsTn5g8yVMb4lzmIf4HVHSXu8HLJorXZ3sbzJLlJX7LQdBvlyCWIuK0DwS
	 2QnqJQptX3z7Mr/cOknigswYxJFGP5MzjTfboKSl/0/xEMABY0KeivdqP4IhNyzZnvAYi
	 joaM5U1nSGaFQhr0gB51bYCv1P9GUmuuO/wnPRp/Y/4CceyQgj+3ghFSEM9T9f60pmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDyz2OWG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020DE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDyz2OWG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BF91F00A07;
	Tue,  8 Dec 2026 15:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744207;
	bh=YkvYaft48sDpPSPTr+jyiRrf6myDgjfxcVVpk00rP4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nDyz2OWGRRLtuARqrOYoqQM9YnTmeP0ZDFetnlDdyNaSe4PBWN8yKIYlctxMRbqCd
	 dbAwXt6BnCjB20efXAoweekDgvyJH3dTdWbesIJz+Teda3frbtm7Wkbm3lcGXm3NxW
	 Ril5Z5nV16H1u16gGutvK/hua/FkO2jJuWu9l/Hk/GZlhLA7o8Xknob2zuUDYfNzy0
	 H0tsxz9duUlNHX8C/nAgMM4Mg6tVXHbNrZ7LkP0VO8t+QAbivxOV2CGRBGRtFHWN70
	 2AI+w/tZ7aAjy+7R/OvrFRBdyKqpSo+xOrgUye+ALIWcIalmbQsuMnDv8JwfxG72pp
	 avYfwyfSUbDSg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/3] tcp: drain the queues of a listen() that fails
Date: Tue,  8 Dec 2026 10:36:43 -0500
Message-ID: <20261208153620.2625472-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208153620.2625472-1-sashal@kernel.org>
References: <2026120745-refreeze-unclothed-99c7@gregkh>
 <20261208153620.2625472-1-sashal@kernel.org>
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
index d5531bcc7e4f4..6bb009e1e78ce 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1417,8 +1417,8 @@ int inet_csk_listen_start(struct sock *sk)
 
 	/* There is race window here: we announce ourselves listening,
 	 * but this transition is still not validated by get_port().
-	 * It is OK, because this socket enters to hash table only
-	 * after validation is complete.
+	 * This socket enters to hash table only after validation is
+	 * complete, but reqs of an earlier listen() may queue children.
 	 */
 	bound = !!icsk->icsk_bind_hash;
 	inet_sk_state_store(sk, TCP_LISTEN);
@@ -1442,9 +1442,13 @@ int inet_csk_listen_start(struct sock *sk)
 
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
 
-- 
2.53.0

