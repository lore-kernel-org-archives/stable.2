Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340442;
	b=SGHu3aXtiqMkEKfckC93eoV1lZ30hfhGwWTgsLOEsQSbnJ+2GqKZNRHug3ACmvH0flTC
	 /+9V/xNmye+aDYmCyWDKTGxOKjG4R09enl2xYHfSqkROUGMf+l80zk0G18xIQno0E+rRj
	 iNerLbSEGnIprg22i4K43SHFDJz0CRmiaq77R1S6mIGnC8mET6pOInHlbp7cm1y5kItvI
	 F7d7qeR96TesAIbTPvlbrxl8AkADWfRvfiig6OcJGSTwfFOXWEfFI0jbf4d5zeEfP/2xD
	 xdKYfvVOcv/Xel9SfIu9SrX4B+uxMdJ+eC48qmO1I29XNUuKwu7GCQt3z8bc+eh5vqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340442;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7K+c8dUn2P4Jo2nwIC/D6QULwJQNAa2hcniOnrBqsVg=;
	b=UyLbN5bMlw96PpECQWYyH08DRu3MZ+oxkpjiFtBOyaF1uL49Zc15/+7uNZIHQjl6Jr5X
	 j86dcuThKGqVAQwkMKZzJ8JPUCFbesTN7pdNiTWTwZDTDN4Yp1u53rWlpXBgmp+YSod6+
	 w3lLkawPfHYiNf1dWuboMwM2qiiP17PgQRZwXw34UXB1EXXfktIJMP4ZcFgOCZzBZDfHW
	 T9Q49iEL9LnJ3SgNZzqog3mfX2cgjFJu+kz6cPQ5Q3MPBN9RciwMotV/pu6Q6M4Kh34lC
	 xAJmIyAPOugaiiGcUNvR95fnegfVoWMB6wgWgd+gJD8SN/xTn4hNDf7BWFKy51X1x9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hMLPehmX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2530E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hMLPehmX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60A2D1F01565;
	Tue, 15 Dec 2026 13:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340442;
	bh=7K+c8dUn2P4Jo2nwIC/D6QULwJQNAa2hcniOnrBqsVg=;
	h=Subject:To:Cc:From:Date;
	b=hMLPehmX2/zP8IuPIsWbllBojSzboO27Qji4A7fJLo5Ek7Bbz/iGVuz83uinYVjoC
	 /bjj9yw4dk+qk7uB+PFfpsxXy1Tk5SGAFj2V8noOJHIUobAUV2dxFoD81CmBHGSR7d
	 ReMtjas8H5kGvzQ9dUs34nXQzgNUsVInU53bWz3k=
Subject: FAILED: patch "[PATCH] udp: only quit inuse scan early on identical SO_REUSEPORT" failed to apply to 6.6-stable tree
To: dmnk@google.com,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:08:06 +0100
Message-ID: <2026121506-tapioca-broadly-7570@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x d77700039d09479f81f0bc8b73002af8ec95d3f7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121506-tapioca-broadly-7570@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d77700039d09479f81f0bc8b73002af8ec95d3f7 Mon Sep 17 00:00:00 2001
From: Dominik Maier <dmnk@google.com>
Date: Thu, 19 Nov 2026 20:21:42 +0100
Subject: [PATCH] udp: only quit inuse scan early on identical SO_REUSEPORT
 sockets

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

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 2e5562f353f8..d784faf939c3 100644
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

