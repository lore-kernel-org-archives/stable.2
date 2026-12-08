Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745995;
	b=D2Fn9yIPdUtOeKjgmLqtfyG5zbEft0wcx8mkKFC4A9oyMRqqqpW0bgdqRpKFVC8IFP8v
	 XQSCB4tYeN5B0qYQoppj8TX2LDQz9Yj7QkRBY40ztihm8ZLVEIQDxTb+PAeqNzzZxA7h1
	 rpJdiCB02nS7JozirW97BGS461gIs4r5jSa+0Senqd7u3BknYbfJcSBycrLXgKDM+zXCh
	 Z94G9JoijRaqkJuAml443U9T2clNZe1aSaEtdzPzikRm87nYLQd0JnGkrJj6/WiM38h33
	 SrUCdfSHCHE23DnEQk1+C0DUCcsIlOWHJAdj1axXiIXq0LoHrJLcC17nmY1yrD7SlPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TDkCVQ0rfaAs13mINTfiS7bguTKCuh66JA0xylJjxo4=;
	b=lqeOTzxG2sgEIaJDPhC7oa82ZeTIO/wFwYv7YnZCceFtB9hbKD1MtjX9XY5FmfBHb3jR
	 zwGPwSvPjlyCn4GwkwyHcbWnM49mafVCbn5lLQp34DZYu75kCQvBlOxrfhdnCCac5dI22
	 97GKphdFlLM+pTa5MRswkVXcGG5PlTSSKZL0sPovlrCP49K3Who/+qClAq6/jklEqZSQK
	 Rb8dUOtRrg/nTyVr9EEgXu1YIEEz5P4/RxIz7C5Q6eeYOf33KsWtuiO1YLEgiDGbsju3A
	 72NpjXSjHdXC12Ik+2V7/vRkOK5HhSDkJPAJ68216nCWk24/aSOlYP0W9tG5sqaXchg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bUCZLJg/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6690860A261A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUCZLJg/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50EF01F00A11;
	Tue,  8 Dec 2026 16:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745995;
	bh=TDkCVQ0rfaAs13mINTfiS7bguTKCuh66JA0xylJjxo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bUCZLJg/Zyu+Uw1qnMWwQgzh+971frJD+g8B4F9pdROUotMD+fA9yAb/AZu26iRYE
	 8x5T3dhm5MROBO27vCUTOgSQ1BxOgP/Fggmx1HAy7UHKI4p288DJafSyv/59yrsqH8
	 beiHZRMuah1qUjG6c9LiSMLBPd3WHcUDNR006qgYh8g2DRaaPVx0tEsjIO0sqy6SO6
	 3LMUJuv4vxc60B+JFIGmr1CiMPvoYSrewxef+fnfp9/KHRCaIBnbWvClZoiql8kKRy
	 xTTIdvA/rjDOOaHnt+2LFFWkDBLxl7vwAT+Yiz6G5ZY0yhwx7zaAR1f0p148F9LWXm
	 bMGY0iyMLbJMQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 3/3] tcp: drain the queues of a listen() that fails
Date: Tue,  8 Dec 2026 11:06:31 -0500
Message-ID: <20261208160607.2757280-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208160607.2757280-1-sashal@kernel.org>
References: <2026120747-prism-fondling-100c@gregkh>
 <20261208160607.2757280-1-sashal@kernel.org>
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
index 968023b55b9f3..2728303ff3395 100644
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

