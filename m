Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649332;
	b=EA9NNmItWNztxwsAiRSaQpQCFSaj9R9s7V6Ty2ylBK6hdb4ZRaInXGAd/sy13HNGCabl
	 4OuHcvc9fEWTnTae+HYg3yvSZhs8sFKC7qvTItkDLMTj55mGTTJ1Mf4KyHxg7U3QXPmO0
	 TzyJPlNnpq7XrSlWAP1iNSbieyLSMUUKDf7RQvFLml7PbaHkFy0VlsHbldX8MUIwjeAf+
	 ZVSf40AjVLWOeTNvoU6Ikd9VJKar1dtPB/wa+81OV8nT7JYcxyl88j8KRpY2W6Wggjon6
	 t/LtZPl2CHCPF7iGS5fmzvdc0Frx30WkLFVO8ROuGHiS3vAORa4Dim+8D21wj+YnLAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649332;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0HK+PYX226XdGdEpgBaG4WPnAJ8eYho7hd8/FH84bvM=;
	b=KrURtokCFcWQQAkkkjjYvHwMGePT/f23F4D4le4qmkbG/l7e9Z+w1KGzDPlNtqQAsQ9u
	 FnFNTT+ger+tS76WeuPFs6vwLu00Krslk2QHoxrulRyXC/p7lfTsqRTDYdwH4MJ244XQf
	 wjg+E8AHRmkmJ6eH/kwaIFReLm7NZUvsswuZCvJz3zD6xD4PM0xWlu5zSOvYNXzZQ6jvR
	 pdMg4mb4OQtRf+TQVrzwZgMbCxhzMti7tmDb06Jt0sLhOiUS/OrP/iMofnDqVl+vpm51K
	 CteC+M2vQ4hUp6/+jBeYcaOnpVrE+eBEfFvTrODoi+2gBRSQEzxfEIt+s2jLt9+Xymw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GRv6t7Go;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C69606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GRv6t7Go
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41B1C1F00936;
	Mon,  7 Dec 2026 13:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649332;
	bh=0HK+PYX226XdGdEpgBaG4WPnAJ8eYho7hd8/FH84bvM=;
	h=Subject:To:Cc:From:Date;
	b=GRv6t7Go79xeflRctInc0+hRlj+CvCCbvhr8k+uSnmWxmThHK0ed9Hj6rfmOUb0tJ
	 h/kNbvOz3ZfR/2kfo153nfwYVDqD/U13igVEnSUeqZYBZqlW3EgJzWuvsJI8cDMJOC
	 d3CWw4SCk3ODOPDV/yoZ6s+tqa8L5csKEwkoiyhA=
Subject: FAILED: patch "[PATCH] net: initialize sk_peer_lock in cloned sockets" failed to apply to 6.12-stable tree
To: bsdhenrymartin@gmail.com,edumazet@kernel.org,kuba@kernel.org,kuniyu@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:15:20 +0900
Message-ID: <2026120719-exposure-useable-9d6e@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x ff73a2bb558f1279aa7d9c83285f93d2d644e558
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120719-exposure-useable-9d6e@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

