Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747115;
	b=SYbPbXcJqeORIMaQDJjRZ7hz+YG7yVNpGD+ICVn6W57zDmj471Zn9K0cnNsjbhmTUVPO
	 IUCB7m9unQ2H0gPNWwoPdhBzL6roe4IPS2nBY77oyNg8NnvlHQzYKYzX11alArMbxwGp5
	 G7+W4gZcmjl94YtMoMFCagtnk4lNQ+96EDPdeiQa/2NH5nPhOgglbfsMfABadX7L9tMNh
	 d90J4TXT84GwJz+Pbxj2pkg/caSYebkTOZvilUd5FKkMBgSZH0DRv3Jszmlx0iy2bw9sQ
	 JSxEIg603DRgNy/O4F3e5oPnbYuIuGklB4K78RHeo/hy44m1opR086QzZCyb8WWF0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JwtLXGvChpi6Gvj7Qm4NkuS0YFKlLsJiZ7qWYoPd7lQ=;
	b=INv3JWpNIvPfD2jTlcyX5m+gWG0FrnFS9dGNuhZDcskRmu7QCFMWD1UotGWLZnck9/fc
	 AdGyYc/ZQ9ygKnDRwajL2TwrWlCAX+IrWplFovJwSC1veUlVGOt+QGfKBXBOkecWv6lAh
	 8k+TnCqIA+ZENxU5qfiSaE0qoduSgCEaun4MqJ70eSTRIv/mqb4xvq5hdfyRcBmlkU7cz
	 hF54we/Co6m9t5+qDXGG0X2zEHNFbVXkFrMdsEm+DFoDATCiziCsxP/LM4XACA7t8pnfo
	 t6WuGiqxKPiOsmWBxDDxVbiRjiT8xa2wbdS4Tmbyl483IDy7WfKG2NF0QfEVijqY3Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzoRSlnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF55606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzoRSlnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DD731F00936;
	Tue,  8 Dec 2026 16:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747115;
	bh=JwtLXGvChpi6Gvj7Qm4NkuS0YFKlLsJiZ7qWYoPd7lQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hzoRSlnPDEnhYwMmWydEqOSwHMhMDIUHw4FfN3JsOxmWbMu0CBUIi9+HWEICsolgk
	 jtJTmhubNs/8+ULm53hefw+XBDqd/OL+eCo09uCp1eLvf8L36UlLqLi09OzAokL6IR
	 tCvOBniAJHYE3yeZ8XzKUHbj24kFUzXfKYOlk/DI92eTfhE/2MowEk9f70k2+y+XYf
	 KAhm69sR6rqwS1ciqHl+KE4BQ+CN4+g4Kpe8PsRcDxIzyo9zV7S2PBOkTkMrjNPNKw
	 FBx0tnzLfZO2LKD4N9vfc7hteRLYeQ8y3rhzU4IsdTp+rOHl+xbsk4kBAmiUWXcUwC
	 FoWsZeBWIiUHg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] net: initialize sk_peer_lock in cloned sockets
Date: Tue,  8 Dec 2026 11:25:13 -0500
Message-ID: <20261208162450.2844964-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120719-exposure-useable-9d6e@gregkh>
References: <2026120719-exposure-useable-9d6e@gregkh>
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
[ sashal: Adjusted the insertion context from sk_clone() to sk_clone_lock(), which calls bh_lock_sock(newsk) unconditionally. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index 39be1b7243e94..fd313ad445ba7 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2437,6 +2437,7 @@ struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
 	}
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 	bh_lock_sock(newsk);
 	newsk->sk_backlog.head	= newsk->sk_backlog.tail = NULL;
 	newsk->sk_backlog.len = 0;
-- 
2.53.0

