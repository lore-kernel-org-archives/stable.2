Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357109;
	b=2mVQOxVh82BGM4bqDjdQyue5TmS91h7SryekqqiylcPQc3AlcegrGhV45BpjxP76X6Ru
	 aLvEKgC9jYtlQmWE05gSlLj9TO9uhSLZp7qESdNskfWeVWnEHifnlrOLa+WEwriLfqCet
	 iherR1sWr+S3+qVmLNkwXh5tjtMj8/Tk5vhh53JIrC1P8IK5VAJetfK5AM5yZxy2eIClx
	 uJkZh1Auuhp/1cl27/R61thpOWadZIFH821iL1STvBAy9nLPeR+t/pJLEq2pkqGq7g2gD
	 wwPrXOqdryLEG0KH7JYvgmmZCdM9sjAf3Sv2a9QPyFYodDWvm7OQj6APIyhcjCgc6kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357109;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=k1WCrZzuSGZuE4SXTXy5Eojll0Wi7rO8jY0CBKIQhrQ=;
	b=KS8DIkjMVizV1nRUSmyIQKvZPV50jZn3wpPKBowm1EJoCHPT4A3Fn9EKwPftqQkCHcpi
	 I/HQrMWvsklPce+D9AvPQIoeLiKTlMH6xo/jp4Q70CsW92siDKfUOr72RbFoGcbgD+gWw
	 DdBgog6HBFaVzi7j2DkdfuiUFJMVXzcs1wh4VssmDpWMm7FvvbQIkFOilJ4qGPWf4rWSh
	 i9IqQphm29zrQVGx6RVFHFDFPCXNMH2u5wcvqd9KGUlXhkC06ijrvBnSfC7da1yfYL1fl
	 A6fdthVmeyQMlxe6GJ0Rf7HiRxpGS+RLVK8IOeKa2+3rB4FDxJIAdWvHM606njM2wog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bojfR/IS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D12B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bojfR/IS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3367F1F01565;
	Tue, 15 Dec 2026 17:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357108;
	bh=k1WCrZzuSGZuE4SXTXy5Eojll0Wi7rO8jY0CBKIQhrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bojfR/ISlJvfV0hgTv5wv9riga+H/omTKbVR0x+wD7GKwurGFdj8E/qa82uYEhIeu
	 vTVNTmTpH3QR46CAwAeRHSXOVpKHVJr+mAkpsaBRy0S3DwkQ5AJMSo7hj/V50avtDL
	 wDkuUd8dtYOdJcBUOf66/oMgSMoZMTC+snMwAn/blayeOm2IMd9FKErcAwUmsnkxjf
	 oyOZiWz3ZgBM+I41FkKTiomuTpm4gNObAzGzLCi4u3PobVPs89+wI+L6+hKZtaitjq
	 MMlnuDiN3RG6ALin+HgJOH2R/kXZ8gsrE+jmqZFaANklE8pb51HgtVpxOYA7Hw+RDg
	 mFAe0Q4Gml//g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dominik Maier <dmnk@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] udp: only quit inuse scan early on identical SO_REUSEPORT sockets
Date: Tue, 15 Dec 2026 12:51:46 -0500
Message-ID: <20261215175119.1240731-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215175119.1240731-1-sashal@kernel.org>
References: <2026121504-tableware-shadow-1881@gregkh>
 <20261215175119.1240731-1-sashal@kernel.org>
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

From: Dominik Maier <dmnk@google.com>

[ Upstream commit d77700039d09479f81f0bc8b73002af8ec95d3f7 ]

Commit df560056d960 ("udp: inuse checks can quit early for reuseport")
optimized udp_lib_lport_inuse() and udp_lib_lport_inuse2() to return 0
immediately upon encountering the first same-UID SO_REUSEPORT socket
that matches under wildcard conflict rules.

However, a socket that matches under wildcard rules (or shares only a
relaxed subset of bind attributes) does not guarantee that the remaining
sockets in hslot->head or hslot2->head are conflict-free for the new
socket. Because IPv4 UDP sockets prepend to the head of the hash chain,
an unprivileged local user can bind a non-conflicting SO_REUSEPORT
socket (e.g., 127.0.0.2:PORT) ahead of another user's exclusive
127.0.0.1:PORT UDP listener, then bind 0.0.0.0:PORT (returning early on
127.0.0.2:PORT without reaching the exclusive listener), and finally
bind 127.0.0.1:PORT at the head of hslot2->head to intercept cross-UID
UDP datagrams.

Only take the O(1) early exit when sk and sk2 share the exact same
conflict domain (sk_family, ipv6_only_sock(), sk_bound_dev_if,
sk_reuse, and exact receive address via inet_rcv_saddr_equal() with
match_wildcard=false), and continue scanning the hash chain otherwise.
This preserves O(1) bind scaling for identical SO_REUSEPORT groups while
preventing cross-UID conflict checks from being skipped.

This issue was discovered with an AI-assisted code review tool (ARTIST)
and reproduced in QEMU/KVM on an unmodified v7.4-rc3 kernel without
kernel modifications or error injection; a standalone reproducer is
available on request. This revised exact-match fastpath patch was
compile-tested with -Werror and checked with checkpatch.pl --strict; it
has not yet been runtime-tested against the reproducer or kernel
selftests.

Fixes: df560056d960 ("udp: inuse checks can quit early for reuseport")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
Link: https://patch.msgid.link/20261119192142.2637952-1-dmnk@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/udp.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 25592d23cb3ed..5ddab3cf763ef 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -131,6 +131,15 @@ EXPORT_PER_CPU_SYMBOL_GPL(udp_memory_per_cpu_fw_alloc);
 #define MAX_UDP_PORTS 65536
 #define PORTS_PER_CHAIN (MAX_UDP_PORTS / UDP_HTABLE_SIZE_MIN_PERNET)
 
+static bool udp_sk_reuseport_match(struct sock *sk, struct sock *sk2)
+{
+	return sk2->sk_family == sk->sk_family &&
+	       ipv6_only_sock(sk2) == ipv6_only_sock(sk) &&
+	       sk2->sk_bound_dev_if == sk->sk_bound_dev_if &&
+	       sk2->sk_reuse == sk->sk_reuse &&
+	       inet_rcv_saddr_equal(sk, sk2, false);
+}
+
 static int udp_lib_lport_inuse(struct net *net, __u16 num,
 			       const struct udp_hslot *hslot,
 			       unsigned long *bitmap,
@@ -154,8 +163,11 @@ static int udp_lib_lport_inuse(struct net *net, __u16 num,
 			if (!bitmap) {
 				if (sk2->sk_reuseport && sk->sk_reuseport &&
 				    !rcu_access_pointer(sk->sk_reuseport_cb) &&
-				    uid_eq(uid, sk_uid(sk2)))
-					return 0;
+				    uid_eq(uid, sk_uid(sk2))) {
+					if (udp_sk_reuseport_match(sk, sk2))
+						return 0;
+					continue;
+				}
 				return 1;
 			}
 			__set_bit(udp_sk(sk2)->udp_port_hash >> log, bitmap);
@@ -188,10 +200,13 @@ static int udp_lib_lport_inuse2(struct net *net, __u16 num,
 			if (sk2->sk_reuseport && sk->sk_reuseport &&
 			    !rcu_access_pointer(sk->sk_reuseport_cb) &&
 			    uid_eq(uid, sk_uid(sk2))) {
-				res = 0;
-			} else {
-				res = 1;
+				if (udp_sk_reuseport_match(sk, sk2)) {
+					res = 0;
+					break;
+				}
+				continue;
 			}
+			res = 1;
 			break;
 		}
 	}
-- 
2.53.0

