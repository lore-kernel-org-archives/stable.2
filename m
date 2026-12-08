Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747312;
	b=2tWKwJRMErexxiMFBxIyhXRPBbHZJyqQcRNZoBusLnebuvSJnYYAzTFghuzPvBFhgmvv
	 Xwn4eHau8/+a96hJifJneM8bRcOmm3D1v5VphC0YJfo8P7AHZCDa4SoCSp/CUFto6Vt4v
	 TwaHk8kxFGV56awq7XrJvRfi89T5Y5Hc+CSnilBb0RHeZxEPInf1fYLxU86zxFmi3Wq97
	 azGDudfUTkkIszsulrXlvdN6nvLFMf2Q9k2Taoolo90NJejoql40yMBWTup9qBvT+HoUv
	 aK3S1ybo0V8p4taNnihdsP9gc8rbvGiHKl7JGIkq6IDC/lEs8V5zarLMHjNonvLYgWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/Zk6nM3TVSDQ+JybaqGM8j5yCYWF9P/s053Um9X/Tgw=;
	b=diqDaXpfxUgUNzTiyStPjv5W8OutuhhJoqGpF6oiJaJj1XV/O+uYPDjx42PZBj7MFofe
	 jgeWrohMx1hpKmVs6vT8j0X12le0LDT0EoaZnMv6xcjg0nwqD65ndrD0C29GqVQGCgGJk
	 U6cM3kUY47dNJnOE5MGSRGYQPSGq659qjXyWfFdWvFBpO9AW+Skg5zc2bj/hBeMRy0dWa
	 BCPytZhato++hf0bCbtqKUO6NV4noPv+GnNstVAQrgKBbYtxiO2FImKmFOklnwZE3MEve
	 gzlMH90TMZATFw625YPcDVUPH9U9J4XothtVisK+laiVbT6zdkUnntGaCWQsXA9Wj8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jv7x2ao8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BB6606A334
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jv7x2ao8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3871F00936;
	Tue,  8 Dec 2026 16:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747311;
	bh=/Zk6nM3TVSDQ+JybaqGM8j5yCYWF9P/s053Um9X/Tgw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jv7x2ao8OtIMS7NYCK/dfK9kfJKPAlSuee1ocZ2i67fip2wZcpSIY/4t1YnseRHUe
	 T9Xve6y2gB4gS3jORJENxzuUkwh8i9in5p+xJc2Fk4BBhHTKNjYarXCErech5e+fDG
	 WkOfupfapnCRSn5588pUDRnVG0vvQ15d5jTKc/Gws0PnTkKjk7TYoWDWoNoPMbeWZ0
	 wrTHnvPt2hMFVBMELZzJVjaDDynLChcatJ1bXQUo054qhDntgfOHdg1jy61lYgPY+a
	 QMTmDl9nI8OMvbHLw71ULWMAhIKDA8XEvwnLjb50lHHXwYbN8dOIkB6WrlTmi7wF8z
	 e7R7gPQeCHJNQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] net: initialize sk_peer_lock in cloned sockets
Date: Tue,  8 Dec 2026 11:28:29 -0500
Message-ID: <20261208162758.2851691-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120720-tropics-obtain-4b11@gregkh>
References: <2026120720-tropics-obtain-4b11@gregkh>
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
index dd69056ba2738..698f51d86a9df 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2353,6 +2353,7 @@ struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
 	}
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 	bh_lock_sock(newsk);
 	newsk->sk_backlog.head	= newsk->sk_backlog.tail = NULL;
 	newsk->sk_backlog.len = 0;
-- 
2.53.0

