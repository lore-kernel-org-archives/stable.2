Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358084;
	b=fsr4sVblVdXW6XX6ukAnHasCcUaF7gKupSTVv6u3Iu6fnJ4/OutB2RgYeYdD8DwMVBXH
	 RkVgrGDYe4dMX9RRAgiUX9nJea3Vl4t7Q/swqR/UJVFGpMLOe8sie79C4m3I1NLSyWq2c
	 y06rsNo9vHAWn1Vdc+d6l7xd7O3EFUtlIvBWzHCswi6Scknin8fGtFTks0vs/h9NVf844
	 uCtPdOl+lUbUMsFyJLOmMbi0hLFsMXMZdZeZSrhZP6A7jAC+IKSwjtnZEk/Hb+6/8hSLO
	 YZqGDRWD2WJfckLvdwD8c4LrIzY8BqeEKjbQZ6D7XbVCrZjdORx7aGoVJbKx6NFMStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/H6FFGGZLGspprJJo0sda6NpR9Z70zUDaTc6xVNNnmo=;
	b=LSQR48dzf2VFu5DaeUw8owGC1fh2kJ6M5ROZvcueMi+Va5oLUTIN04/ku6r1QXyPEFbS
	 wuRa/KwCjhgtAGD2xuXX4gUwpOY35mj6GRedeky8QWybnYzj07BZ1JvYfXLRFtP5WBUpC
	 sgYiQ1ZhCrNb+qXWcvOAZVA47WsPDjGc6lv/SlAK0y+3/IbjcWK+T1hD2XCFTPZSZa2mx
	 84lTV9AwKmtO85xBlSwUdTzvuI5bpsbp21DHl1TlHs7SwMPaMgl6/GyT02JZeBEMUHpa6
	 r+qA1IalnGBsG7rZ81OP6XoTXOmKuxdeQRwTreGFAMmmtrtcVhiUImC1J5D6p7ss7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGahNlAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF85A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGahNlAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12461F01567;
	Tue, 15 Dec 2026 18:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358083;
	bh=/H6FFGGZLGspprJJo0sda6NpR9Z70zUDaTc6xVNNnmo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fGahNlAVnHdprOr7sAj7Hfzb8EaXpCBIvjfz0TxEVqaeW/RzEm8xZfo1FX9OxzWBf
	 7lMe1CeVMOkKEnNpcQKfGn/D62SI1KS/O/6z8j3DP5v7w7J3z5MkZ+KtEntEVrMl5x
	 4jPgqgQWYDgZ6laU9/Bdd5VXQhsZi//eppYW6fpHVjkzE9a2kd6oTppqKA2KYDcbnc
	 BhmrH2aq7D4oNhTFrjYNzxL7zP2IwfUu0Tsupyvb5F5dU1ubCOsuLAuqOFji/+rIis
	 hCW+pGwdiCpbMbwHE0XEWXn3wVn7iIYYxhNGo2/0SUNO6z7yRnCocCR63iVFwBwlJp
	 FeykPTgvOB/Jw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dominik Maier <dmnk@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] udp: only quit inuse scan early on identical SO_REUSEPORT sockets
Date: Tue, 15 Dec 2026 13:08:01 -0500
Message-ID: <20261215180731.1303536-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121506-tapioca-broadly-7570@gregkh>
References: <2026121506-tapioca-broadly-7570@gregkh>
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
[ sashal: Inlined the udp_sk_reuseport_match() checks in both port scans to fit the existing control flow. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/udp.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 618a2d3c4d6cd..b4cb500b8eb74 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -157,7 +157,12 @@ static int udp_lib_lport_inuse(struct net *net, __u16 num,
 			if (sk2->sk_reuseport && sk->sk_reuseport &&
 			    !rcu_access_pointer(sk->sk_reuseport_cb) &&
 			    uid_eq(uid, sock_i_uid(sk2))) {
-				if (!bitmap)
+				if (!bitmap &&
+				    sk2->sk_family == sk->sk_family &&
+				    ipv6_only_sock(sk2) == ipv6_only_sock(sk) &&
+				    sk2->sk_bound_dev_if == sk->sk_bound_dev_if &&
+				    sk2->sk_reuse == sk->sk_reuse &&
+				    inet_rcv_saddr_equal(sk, sk2, false))
 					return 0;
 			} else {
 				if (!bitmap)
@@ -194,10 +199,17 @@ static int udp_lib_lport_inuse2(struct net *net, __u16 num,
 			if (sk2->sk_reuseport && sk->sk_reuseport &&
 			    !rcu_access_pointer(sk->sk_reuseport_cb) &&
 			    uid_eq(uid, sock_i_uid(sk2))) {
-				res = 0;
-			} else {
-				res = 1;
+				if (sk2->sk_family == sk->sk_family &&
+				    ipv6_only_sock(sk2) == ipv6_only_sock(sk) &&
+				    sk2->sk_bound_dev_if == sk->sk_bound_dev_if &&
+				    sk2->sk_reuse == sk->sk_reuse &&
+				    inet_rcv_saddr_equal(sk, sk2, false)) {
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

