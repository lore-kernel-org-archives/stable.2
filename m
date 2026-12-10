Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920159;
	b=i97dghM9ytzvUvVfbJSxEJmlEeK/S9Bg+7T1JG2qAOjKWWwaapWtI/Fb6MIBwcZhZzB3
	 HqctxPmujJUN5dDNAU/3hcHuAR4/pgkFmDfG5tTw/unB8NiP8L8i5e467/pnQ8DKaUovP
	 ijwAZBgpnieJFo9ecPBWwZ9zfJKQ6NvzV0h5YDb+s1l8XCjAd43cOLtp6QQu9PS/gohBR
	 pK3KOPtWJoUdy08MuJqNugBSSzLV99879B2hSR9uKrdktl/UEGGWCb81TMLB3DTNXrUdP
	 GHfbJNR1s5O80/AqlWUDpoNBr2gcT51BTHkjXhjnUT9jA6+4MyxYBBK1wFuON+YgO3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zsEjqNMNweXeBJ7q5s1TtuKjEeLDz1KEn+PFmuNHhTg=;
	b=4FyWyzEnKd5gzib+W0kc5AKSFh1OXWRsCwzwbklnCAgWBDxYV7tCpPKBSSvsoRpJJFNb
	 4ZOxsFUaiUQ5Q61F7pPcZueSH7qiu+EE+02reDGMQ5gVoMPRhdFzqZ5h1nYYbf1HBpJst
	 /PmSc63vwLuVBWkZaLQ0jNIkGuRYmYmwpiXtr0qVlZxMfEUDcvVQXmipEftd/wB09gG93
	 I7TangwZn+JAMd2QL6WtKFcVMdUKvDBkKDfe34KLvi98e1yt0JrCXSROaKGn6ev/yzsXK
	 kOrFpwx84R2iEu4sIe/NhyDYI8I0uFqDoXur2yij1jaOusc4qWVysPnJWVBblQsjxKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6EndOzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D55606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6EndOzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE4E1F00A06;
	Thu, 10 Dec 2026 16:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920159;
	bh=zsEjqNMNweXeBJ7q5s1TtuKjEeLDz1KEn+PFmuNHhTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O6EndOzO5hJxAaJqEjmft9GSW1K1QPKvvS78EVFs+gdDXosem0+H5+UgXiOURKPnz
	 ZojYM01KwBH1a/L+nTIR1jE3ZurCi+xq5tWrsru74SRaaXhL7+BjlqhJSWyB6swpnz
	 nvlLY/Z43e5JoX/oc8hBPRMVM7VGe9EcVA2xfuctkY21F7Uj+teG9+LGN3/zMY04Hx
	 Fi4L/bqRlM4EXXq/y2DPt7nUwfJQ6JfM5GlHRIsyWBJlyv6///XkN05Zw0G43HUGdU
	 8bRVCeamNFzF/UuKEofup9DnlgAIK8geHyB+1XOSlA9Gl50U2efB+JeiegIUNh4uuI
	 vnTugE1O2tlpA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mptcp: drain the queues of a listen() that fails
Date: Thu, 10 Dec 2026 11:29:17 -0500
Message-ID: <20261210162801.3632622-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121045-sacred-sway-d631@gregkh>
References: <2026121045-sacred-sway-d631@gregkh>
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

[ Upstream commit 767e6df884410553d22b576302e9b79487978645 ]

Sockets and their network namespace can leak, if a handshake completes
while listen() fails on an MPTCP socket that has listened before.

mptcp_listen() passes the first subflow through __inet_listen_sk() to
inet_csk_listen_start(), which sets TCP_LISTEN, then calls get_port()
and hash(), and sets TCP_CLOSE again if either fails. Until then the
subflow is in TCP_LISTEN, so a request sock of a previous listen() that
still points to it can get a new child and be added to the subflow's
accept queue. But neither close() nor the next listen() frees what is
queued, and the earlier commit "tcp: drain the queues of a listen() that
fails" only purges the RST queue of an MPTCP subflow, which needs
mptcp_subflow_queue_clean() before a drain.

The fix used here is to call mptcp_subflow_queue_clean() and then
inet_csk_listen_stop() on the subflow in mptcp_listen(), if
__inet_listen_sk() returns an error with the subflow in TCP_CLOSE.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer of the previous commit, modified to use MPTCP
sockets, on both sides. Without this patch, sockets were leaked, and
network namespaces too when each round was in its own one, without any
message from the kernel:

  result: request socks: 10000 made, 1151 left. Sockets: 64982 made, 5755 left
  [...]
  result: namespaces: 1000 made, 923 taken down, 77 left

Fixes: 76e2a55d1625 ("mptcp: better msk-level shutdown.")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Add a Fixes tag. Commit message: how the issue was
  found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-2-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Reacquired the subflow lock on listen failure because inet_listen() releases it before returning, unlike __inet_listen_sk(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 0696bce2744ad..fdb862227f4a4 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4065,6 +4065,17 @@ static int mptcp_listen(struct socket *sock, int backlog)
 	sock_set_flag(sk, SOCK_RCU_FREE);
 
 	err = ssock->ops->listen(ssock, backlog);
+	if (err) {
+		struct sock *ssk = ssock->sk;
+
+		lock_sock_nested(ssk, SINGLE_DEPTH_NESTING);
+		if (ssk->sk_state == TCP_CLOSE) {
+			/* inet_csk_listen_start() leaves this drain to MPTCP */
+			mptcp_subflow_queue_clean(sk, ssk);
+			inet_csk_listen_stop(ssk);
+		}
+		release_sock(ssk);
+	}
 	inet_sk_state_store(sk, inet_sk_state_load(ssock->sk));
 	if (!err)
 		mptcp_copy_inaddrs(sk, ssock->sk);
-- 
2.53.0

