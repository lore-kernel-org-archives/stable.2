Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754837;
	b=Ydf/QDdTmuu4QsnLvRQ2Y1zv+y4hbZ+DqFBMNUbDtQIC7ofiTRth0yIAEQ6ZuzsJJD9i
	 f9XInTLF47zCzvtifa/bfNm1y3IBFJUMHX40kNEoxNEk+r3K6RDOLS9aT9kxjBWhvGSQ/
	 SdUTN819nAqDVlGZgMnpPM8NfRdWQjEND7r5HqaJmj6yuKWilD9yi7sT1Tw8HIX/35EFy
	 NIXFDf1aIuhdkResHpu/I1MyfIfOkeO+IlrDbXqSeVAcG+iaoOcANWWv+a/+uy5Fj3y+i
	 jN52jY/Ga+mReY6Rq5dPJOz11hEgc8FJjZQ+zPOd3biTk+5UEwkup/8VAey8klozRWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R0F9X1i1iGRjFl6ByUZjoccc1kes9XgpbtcIl4YHpPs=;
	b=TraV+N/zLhPypqz9Wi2NWcyYd91ZRObSq7TJ7sVg0mb5KvjZBOCj+vxnOcWhP14Msx7r
	 Mf6xFXzTGX9MBHOuLUa5djOUo48pb/kcfGv9nIQTGhMFZPtz+xT9jSUoCzQT0fL/0o1sP
	 fAMSjtc1Jw+0zHFIDXimya728OajpnOPsSRkuS0G/WMNQSxegLq5u7QQrdu14KQfbmeZt
	 FcJ3ks4jC1tFuQiPiCiy8EF1gcLPBd/uYjrQccJfgDX3PNEfzoDEUO6ylRnv1jhJcg9WX
	 Z2xJNcvH7/7CdxnUHoR/UIcAXySDn8D+SM671TypdVLnN+a9pW/FehUFtbMu7fXGReA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXxy1DKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F2B606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXxy1DKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56641F0092B;
	Tue,  8 Dec 2026 18:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754837;
	bh=R0F9X1i1iGRjFl6ByUZjoccc1kes9XgpbtcIl4YHpPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SXxy1DKr0cKuuf4R0J1KuRXLUxPWjB0LKygBTwFC36jtKVGG8LYDjNI8VksfAxIoG
	 UnaNmu3RBI/txXC5K5w6CK7Izl27yWYT98G5lo6c32ZkrdKEMOUt1wO79qMUBI3bIj
	 qboJbXN7dNfMZELjhPD+Wld88nucHysOSG6qZM+GZinF0olJr2YnEc9gmDoYHgLtS/
	 3VJRgNf52xZYVabUurYUorjiQ/xQrHSx+RdSDi3IKFoWCB0pkgTF19Okf6axI43GpG
	 Z6QgXnKLuCpMBXRKBVWyyxLxtYhIsvhGyiLY+D69YXyG3GwUBoD8N8Bvzbj0YNZ4hk
	 rfbLc/+ipOnaw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mptcp: pm: don't let listeners pin their netns
Date: Tue,  8 Dec 2026 13:33:55 -0500
Message-ID: <20261208183334.3360900-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120831-unluckily-cost-3c46@gregkh>
References: <2026120831-unluckily-cost-3c46@gregkh>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 724ee40d2dda521f5d558e8905d2a5d503042602 ]

For a "signal" endpoint with a port, the in-kernel path manager creates a
listening MPTCP socket with sock_create_kern(). This socket is released
when the endpoint is deleted or, failing that, by pm_nl_exit_net() when the
network namespace is dismantled.

The MPTCP socket itself holds no reference on the namespace. But its first
subflow is created by mptcp_subflow_create_socket(), which always calls
sk_net_refcnt_upgrade(). So the namespace cannot be dismantled before
the listener is released, and the listener is not released before the
namespace is dismantled: unless somebody deletes the endpoint, both stay
around for ever once the last process of the namespace is gone.

  unshare -Urn sh -c 'ip link set lo up;
                      ip mptcp endpoint add 127.0.0.1 port 4321 signal'

leaks a namespace, with everything it contains, each time it is run. It
remains charged to the user's max_net_namespaces limit.

Only take the reference if the MPTCP socket has one. A listening TCP
socket has no timer of its own, and request sockets of a dead namespace are
taken care of by inet_twsk_purge().

The sockets cloned from that listener for incoming MP_JOIN requests do
need the reference, for their timers, but inherit sk_net_refcnt == 0. Take
it when they are created, with __sk_net_refcnt_upgrade(), from the
previous commit, as this is done in atomic context, and drop the
connection request if the namespace is already going away.

The TCP listener of such an endpoint is now a plain kernel socket, like
the MPTCP socket it belongs to: it is not counted in "sockets: used" in
/proc/net/sockstat any more, and its destruction is not broadcast to the
listeners of the SKNLGRP_INET*_TCP_DESTROY sock_diag groups.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
the command above, run 1000 times by an unprivileged user. Without this
patch, all the network namespaces were leaked:

  result: 1000 network namespaces made, 0 taken down, 1000 are left

Fixes: 1729cf186d8a ("mptcp: create the listening socket for new port")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
[ Use __sk_net_refcnt_upgrade(), from the previous commit, instead of an
  open-coded copy of sk_net_refcnt_upgrade(), with maybe_get_net() like
  rds_tcp_tune(). Shorter comments, and describe the condition: any
  kernel msk. Commit message: how the issue was found, and its
  symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-8-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Used inline namespace reference and socket count updates in place of sk_net_refcnt_upgrade(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/subflow.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 034bc4186dc8d..03319e795beee 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -803,6 +803,19 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 
 		tcp_rsk(req)->drop_req = false;
 
+		/* Children of a kernel listener need a netns ref for their timers */
+		if (unlikely(!child->sk_net_refcnt)) {
+			struct net *net = sock_net(child);
+
+			if (!maybe_get_net(net)) {
+				subflow_add_reset_reason(skb, MPTCP_RST_EUNSPEC);
+				goto dispose_child;
+			}
+			child->sk_net_refcnt = 1;
+			netns_tracker_alloc(net, &child->ns_tracker, GFP_ATOMIC);
+			sock_inuse_add(net, 1);
+		}
+
 		/* we need to fallback on ctx allocation failure and on pre-reqs
 		 * checking above. In the latter scenario we additionally need
 		 * to reset the context to non MPTCP status.
@@ -1688,10 +1701,13 @@ int mptcp_subflow_create_socket(struct sock *sk, unsigned short family,
 
 	/* kernel sockets do not by default acquire net ref, but TCP timer
 	 * needs it.
+	 * Not for a kernel msk, e.g. a PM listener: it would pin the netns.
 	 */
-	sf->sk->sk_net_refcnt = 1;
-	get_net_track(net, &sf->sk->ns_tracker, GFP_KERNEL);
-	sock_inuse_add(net, 1);
+	if (sk->sk_net_refcnt) {
+		sf->sk->sk_net_refcnt = 1;
+		get_net_track(net, &sf->sk->ns_tracker, GFP_KERNEL);
+		sock_inuse_add(net, 1);
+	}
 	err = tcp_set_ulp(sf->sk, "mptcp");
 	release_sock(sf->sk);
 
-- 
2.53.0

