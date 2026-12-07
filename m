Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649330;
	b=KHnaYylJmds2yIgoPi5UllcHE0RYT3IZSpjKmELVQemcwe22MVCKIsYbZBR/G1JGtj/N
	 lQV00vLUKCubyzN1ZEh7WhAix5R6XX7AC0Rx4WVUmJhZERmP06fotcKj/PRI4qBfOGJ27
	 GsgEadNxNIqSkDp/USEtQ2qp5EzU5Z6toM/KHhzOFfJG0yeYVq/GbGSDssCU2T9Jd4YGv
	 3Mk9x59CiR0nYQFiDNZP+oL60HJwy6r9JVNBlTz+m0Fg+rB7rk+iyhTh0tI1BdUZXGtF3
	 YsgizB1pzoHdFdL3siNiV8kBty72eXpU/e8lWMBkm9+b1zTP3yDjjsc5XzyIj1jRgIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649330;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m8Kth10BPqMH0Tv4tmX1TpJQf2sfaUkl2xT1FojG5b8=;
	b=2QTAhaQsEz2Ec1CHMt3VX/5Ckm2w1qRdIJW1FgfmP+iHbsikcG3Vb71CBQ+wbjwBOFmW
	 AhVm27291CUZJLQL8D9srYnOYh2Mz9uE9nX7fZnS+90vZImyUHIpOtLTIzuerpPAoJmqS
	 pKcAEAURtSWO39H8MYH2AGZzRqgGTZ2irKbA1rdNIssHxj85UbJ2HrJudGAwQuTXberGT
	 eX8mtxq4nqN2NU0q6MnJZZKRFRjVE/PUBJrc4l5E/bwEkOzWOMxnJNmQwwp2tPsGbjeDf
	 plMF8RWVpo7HR6H6EzRJJpWbMI2+/ssKBiq4jc3YWdNNZyNZwMFVuxFUULNaPhVN+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OsVBoSTG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4AD606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OsVBoSTG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CBE01F0093B;
	Mon,  7 Dec 2026 13:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649330;
	bh=m8Kth10BPqMH0Tv4tmX1TpJQf2sfaUkl2xT1FojG5b8=;
	h=Subject:To:Cc:From:Date;
	b=OsVBoSTGJNVGekD1xXK/h/06ffbRXR+MwgYmmRSRItnwx54kIdaU2FJGwPZLs21+G
	 Fw+wm0z0aXNtnSSd2KG18ROliKpOMyTXH53EsXMOADv4n4qlEK8wUBL/s/G51z0uiT
	 g+WJrPnQs0gQp+sxNuhoqMOb8OpymI6XmrZdbDsk=
Subject: FAILED: patch "[PATCH] net: initialize sk_peer_lock in cloned sockets" failed to apply to 6.6-stable tree
To: bsdhenrymartin@gmail.com,edumazet@kernel.org,kuba@kernel.org,kuniyu@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:15:20 +0900
Message-ID: <2026120720-tropics-obtain-4b11@gregkh>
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
git cherry-pick -x ff73a2bb558f1279aa7d9c83285f93d2d644e558
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120720-tropics-obtain-4b11@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ff73a2bb558f1279aa7d9c83285f93d2d644e558 Mon Sep 17 00:00:00 2001
From: Henry Martin <bsdhenrymartin@gmail.com>
Date: Wed, 18 Nov 2026 18:17:52 +0800
Subject: [PATCH] net: initialize sk_peer_lock in cloned sockets

sock_copy() clones a struct sock with two memcpys that both include
sk_peer_lock.  sk_clone() re-initializes sk_lock, but nothing resets
sk_peer_lock, so a clone created while the parent's sk_peer_lock is held
inherits the lock in the locked state.

The first getsockopt(SO_PEERCRED) on such a child spins forever in
queued_spin_lock_slowpath().  spin_lock() disables preemption, so the
task never schedules and its CPU stops reporting quiescent states; RCU
grace periods then stop and callers of synchronize_rcu(), such as
expand_files() from accept(), hang.

Initialize sk_peer_lock explicitly for the clone.

This issue was discovered by Tencent CodeBuddy Security.

Fixes: 35306eb23814 ("af_unix: fix races in sk_peer_pid and sk_peer_cred accesses")
Cc: stable@vger.kernel.org
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261118101752.1989502-1-bsdhenrymartin@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

diff --git a/net/core/sock.c b/net/core/sock.c
index 74a00a5e2d11..5675053625e6 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2547,6 +2547,7 @@ struct sock *sk_clone(const struct sock *sk, const gfp_t priority,
 
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 
 	if (lock)
 		bh_lock_sock(newsk);

