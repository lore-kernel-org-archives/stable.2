Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357896;
	b=BXwcBaBRiXZstHCd7ocNROoIyq49Wp03ebe/y/k08lxE4MMSBQ+c65RP91CFePMtuIlA
	 xHB509dSBM7EQC439BQv2VuYzfK9waELdm/00pcl+1rUYNWpMciN/VHbCUtuGdSOTFSd+
	 2EfN/FpuKD252Br1duTKkZtTBhXom56gYfns87QboeqUmSmpDix5zetDWf5/IuXf8k8Dn
	 WKlybx0lqaYm5PnemcM9fywsvB8Gd4+V3e5TlOJA64GeAF1MHPPgubRtJwm8MUR1vZv6m
	 /wEvq6Pb/iE6M0RbvsfRwHHhjKlnh4gKTMBrxdTBq6Vezm2+B6lPYeBb5dkqViGi5NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/DDe7CkKf9x14r46+3vW+JjDOfCx1bRQNQebr6AFAhs=;
	b=KzVN4aMECu1Y5Gl1/n+w3ayeDxUawb7nOdhsPrMsfoOwioIpPZecqeZ7HRqJm30nr8GV
	 wQRjv75AZ6YC4v/V2csfWGUg3TkZi1GIyjUHj6S1wWTYIQoEmoAzKEXyyAhloWUu/FBBb
	 KsoyWplqd7e1UufVEOtR51i2xnkGLTbyUITLwhWlKP+FNziTlPT3NghPYwd7ZgurTtUKw
	 PW9vGBOc1ADSb3BtX8etLVlkV7xnwc10X33YJq6p//smmC2yNhDaX7sPZ96lRB/JDuCJy
	 +eUCIjcYuVGcYPFisJ37bIlqBu4SyKaY7uJcjrNo1lyIYf65sCVLfwiRhdF9A5jr2hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/B8FZi7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC71606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/B8FZi7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717601F00936;
	Tue, 15 Dec 2026 18:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357896;
	bh=/DDe7CkKf9x14r46+3vW+JjDOfCx1bRQNQebr6AFAhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T/B8FZi7+sbj95iy8sPFGl48uKm+Rm2Elei92aWjgcIli59zgqn7rw28EAuAFWsEl
	 xn4/yjDaghpeGcS+SqoG3Gr1ZKvYxDERw3Z2AP/Y29n/KVOu/xwkvIMCQcEuz6GZ4L
	 auEuw7HtfhpjDKgBT4Dq1seqIuLH5PQFEYZgnWh32wpmIXxInUNRAT0P4q7lzfBWJ3
	 rJ5uZHf3+1R7wgPDKYaPFpSqIoTDdSGl6Gwf93TLIFT/XjfCz0jhRLWudwS5WD3lCm
	 v/maw1UsMOPz6ozOENEKSYihpEGyCcTFv3sjXmmqpQZTTaeLVbpwbhBao4I56RoKbZ
	 GW8ytqGKpQ5TA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dominik Maier <dmnk@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] udp: only quit inuse scan early on identical SO_REUSEPORT sockets
Date: Tue, 15 Dec 2026 13:04:54 -0500
Message-ID: <20261215180410.1287211-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121505-wrecking-thigh-72f4@gregkh>
References: <2026121505-wrecking-thigh-72f4@gregkh>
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
[ sashal: Inlined the five checks from udp_sk_reuseport_match() in both port scans. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/udp.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 3dc52429d852f..e34d7abc14efb 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -159,7 +159,12 @@ static int udp_lib_lport_inuse(struct net *net, __u16 num,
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
@@ -196,10 +201,17 @@ static int udp_lib_lport_inuse2(struct net *net, __u16 num,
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

