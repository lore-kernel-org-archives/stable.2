Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649335;
	b=G2gmq1PUrcUsMjIVsU+/v3lomtO8yb6fXmXHPXMX2fyA3bbERJyJ77wuNw/g5snoiPjs
	 6+ekhitkaH8x2LOqjHaWju+tb3cGahVj5eyePdGFZSSxdmQ7gDjoLrUUnxp6vm9kvyB2L
	 bxW1vqWQqu834WI28YZGFghmTbl5CtDgHDOrXqr3rZscXzwMscUqWso0zbZb+kXzKAqWN
	 BxFEAOoXD9u1G/PhHGVrRO4WJFOkI9VPrSxQAdY+GJLu5qwLiNp1Er0B5T8SfSMWREUI+
	 D2SrpUnkDLFFnQeWmmENLXDyHgXwm6jOAnqILEPFXmn7QFHl/BRg6IaoTdAGWMWStCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649335;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4jogzui069zdbttMvMyiV+3MMlApyFLaNVNB+RbfT1A=;
	b=WEkiIyqYGYPsx2OHSq7zQ1zISw+ueYdMA+7cdbRlRPM+bSHbSnrO8YqjtF0IMf+RLT4x
	 laLvS23PJa2aYzLxomCP8toxEaadmNtN7LrYn2Ze64drSCuDkAD8kGrS0a2kzxsTJk6J/
	 cCYnzJnrnpFwOmjvXJtOP+mFzKjGSXNCwK9DtweV/ojzZ8yNNsdqMPz7pIiVbHFJOqny2
	 uq2gUFCcgqi6jbmzfEZ6AcGojpUs7AkXxUSAODztIHN7Mw6l4QKrwydmqWDaJ5jp5eJ9P
	 nFF+wjabsmKt+It65V+iR/o8ezMzkszVcMAeL/Mh+Q2rFKe3LB1eeN602BdrtO9dPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdAEtGRr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DC3606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdAEtGRr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C5331F00936;
	Mon,  7 Dec 2026 13:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649335;
	bh=4jogzui069zdbttMvMyiV+3MMlApyFLaNVNB+RbfT1A=;
	h=Subject:To:Cc:From:Date;
	b=YdAEtGRrwzxGSMHhzv0nkaAQOct0/NrJ2iuzMHf5VqGzTE06k2qy5ra13uPOY96U7
	 ZKPbzDlUXEt6Y44uL1ngjQeQOKzRcI2X6YhNwgapGySclpiIIoD75JzK/gzE5IWjRL
	 4KS97rMAnLVLTiZITPng8N4585pMkskeH4wuDaTg=
Subject: FAILED: patch "[PATCH] net: initialize sk_peer_lock in cloned sockets" failed to apply to 6.1-stable tree
To: bsdhenrymartin@gmail.com,edumazet@kernel.org,kuba@kernel.org,kuniyu@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:15:21 +0900
Message-ID: <2026120721-acts-empower-2223@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x ff73a2bb558f1279aa7d9c83285f93d2d644e558
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120721-acts-empower-2223@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

