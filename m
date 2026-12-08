Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746729;
	b=eb71Q69YPhCvWz3Hw3/5IR0uUMqpZRMiAKkRybsdtyChB2BMXk0MBKoNnrGg9j7vSFDm
	 CPZTVvTlwIJVjsh7NIBviEfwQb1SxEnN+TYO9d9sD8GnKMuc0icDhC4lJTmeQ05wSS+cI
	 Xl4413tJCBHAA5JGIRLq4O/SNhovm8dJVPCMLhK20W2+D2jiVKizeT3hIqSDe5YFFkYGo
	 0zsYvFw+M/9GomfB3W/ivZdnw/m229vOzz3KjwDsM6fS6k3GZK+MO4yE+fSUf9SdmS+Om
	 xN0LKTnwneMm7gqnracb5IKDi8wLj14P3xZJF8e4TubxwI7W5a7YQN6Dw0yT/ZJQqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uLtlO+7LIwsevm6HNjGtFj+EzbeZLy29yuhGgQHanBI=;
	b=wjpodYp167Q+CWxlPJHrpxWBQ9d3l1DqWbIhijgljnBQjAUaZGFwt44Fezh1b/GxxbF/
	 YlIYwqxIMVC4N78Yar/EW6DiNoRJA8X6FhXAmNPu33kM0eUcG+y/sL5s1cl3F+qbYAlcT
	 ek1P64PGpfEQnyat2SFuqhV4L7DgHfaLaoAOr3+nFba0XTvtljqHfJ3sqLAdB+aPjYZy5
	 vxBdfVyNE+xvI4yX5FN12sFVNrCSrqKziXeCpWm+BJF17dsG2jHWlKy5qeJ73gBkOQu9O
	 tKw7jFQguQHKBD0fIl2yKAEZCagiZSQUHcMknvpB8Ef+5PVG6b5Ro6oJHv5bsIiL1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD+sqZPq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B55606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD+sqZPq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17861F0092B;
	Tue,  8 Dec 2026 16:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746729;
	bh=uLtlO+7LIwsevm6HNjGtFj+EzbeZLy29yuhGgQHanBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JD+sqZPqMwbYeraSOO894jzySKXfRbIXPaKDmwi8IBN2lv8dl9Akzp7xIiTf17iMO
	 g2RD4KpmieP1v2zqFcXMFPMtEmDdbT56+k5jG0pcoDEgl0mANWcyerA9iG47kJkjMO
	 246WzCs+5WgXApjt+0WompoXmJjkoc7tXEIz4i2Xe4ENQAsaZN/7DCeVvbXflnNlPd
	 zlNxXfkfA+k4QgeV1HniTWIYpSACsVnOY/tkR2G6ho+tPgY9q5cs82mu45J4/Pxbqr
	 YNcPEHDkklx/xGEVUBUq+/VTMkYXK5SF1xF/vESwE1eJfiNaXiI0P+g152wRioybSP
	 tZj40lyxGeQeA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] net: initialize sk_peer_lock in cloned sockets
Date: Tue,  8 Dec 2026 11:18:46 -0500
Message-ID: <20261208161839.2787250-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208161839.2787250-1-sashal@kernel.org>
References: <2026120719-roundup-stardom-8db5@gregkh>
 <20261208161839.2787250-1-sashal@kernel.org>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

[ Upstream commit ff73a2bb558f1279aa7d9c83285f93d2d644e558 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index e050f8244c5f7..6e570cdee60fe 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2501,6 +2501,7 @@ struct sock *sk_clone(const struct sock *sk, const gfp_t priority,
 
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 
 	if (lock)
 		bh_lock_sock(newsk);
-- 
2.53.0

