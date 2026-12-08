Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747527;
	b=whAD/RMuORzA26P+iJ9GVHdF1RoCkLke/lYy/bMFYAMFmbwij8L/9k5uSreX3ytTBSWa
	 azM+WVfZCy5Z1UcmKgq8pyu4h0P7NqJB1iC0JzJ+t6yJS20YI8uzxb8tV31V5YlrHVmaa
	 2HuE9/TBOvnYIpMzoDPjPo6eOstcjbXQ5If9OYh6fzvY2j+YQRom9hmJWBngpFbQx0wnD
	 3Mkc7ljq5pDah763aCIa35mb7tR5bEQphdZkUPU3f7S9c4sVqW8husFmkpn24VIBt6uXO
	 Ylz5p9+2vtgnCshbCh83NP7VSU33SIwxfAgcDSb3INB2doLymVXqvBOkd/0R2Sr25PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QWzd/Vgz3g2J1Qp2tfmU7GzmRg1PwgbzVp7DVbSGnJk=;
	b=b9DUEE5Kc1QNuSOu/rZberfyK7Zo8Be91G4kyVwgXLMxa7oVvmIhKnlYZ5JegBVZbZRg
	 LDodGMJbXrr80ULBIXdkebNF3ucTpANxvyQzBkMIwtQrCJ91Qj16h65Av7cUZ6PbqGkcL
	 2NMy48ovDUKgUUILB+yxEhM2E5ul/+Yc6kzrZQlhimkSucFxQPdyvAgom3K6ryLK2V7qF
	 wCOuVG8enQBAvWqGVAeSe6IFPzPLpwuyT8kQuOm7WXd9uC91+wT5o0BaHHIxylfj5QP/O
	 xFXeu8jgCbNPupVfSoxzmUbpLJH3YRJB0BhYjf7/mXuWbUK6xSyUJqzJ01Ai9Jrs7BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XerPvgnd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EB1606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XerPvgnd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348B61F00A10;
	Tue,  8 Dec 2026 16:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747527;
	bh=QWzd/Vgz3g2J1Qp2tfmU7GzmRg1PwgbzVp7DVbSGnJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XerPvgndwoSbgjpSx+WEqKtgVRc7Uo98OKPS0bNas7Kggt5azyDjY+XPLPxw91iql
	 /neXIWxHZ7KOL4Fi2PXZQvDqDfXVbogQeSLc4DM3UZM/Iy33EsyY4XQDYzbgyfhcj0
	 yXNN8XCWWWjchx0lrP19vUJWhzuABAdLpcBvdKNxBEbEU2BoGgbyUSB4L9FDyka9HX
	 zW4EBdXTJrgAwglGmRJgkKbzvnIxniLAzVW1xkDELKvyVWr/36GCWx8SkyYDH8ggXo
	 3k5mrt5fi+R9MjjRsZkorUQft8t7IK3yYDeWwA+OV9VZezkbKBsNluN8JHOrD9I/r+
	 zLYesJf35v85w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] net: initialize sk_peer_lock in cloned sockets
Date: Tue,  8 Dec 2026 11:32:04 -0500
Message-ID: <20261208163142.2878946-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120721-acts-empower-2223@gregkh>
References: <2026120721-acts-empower-2223@gregkh>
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
[ sashal: Adapted the sk_clone() hunk to sk_clone_lock(), where bh_lock_sock() is unconditional. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index 90d0c50f83e26..7c7dd844a1bfa 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2273,6 +2273,7 @@ struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
 	}
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 	bh_lock_sock(newsk);
 	newsk->sk_backlog.head	= newsk->sk_backlog.tail = NULL;
 	newsk->sk_backlog.len = 0;
-- 
2.53.0

