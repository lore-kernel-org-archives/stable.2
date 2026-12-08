Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746728;
	b=Xe+k47mk4rQSaJUvu77Vl8XgWJ4ZWs4RfIeBJb4DftZG/sj8qWH1F5CphBWvWoJG2T4A
	 GKMeodLt0gx29vzfc8BLbYRuZzSLy+IWj7m8KUb30LUzIkxWEvA9iBYhnAE/vpCaURkKr
	 6GkIK/pbykmJ0VCaULhGp008k3vzYvCfmc7Ayb20XRuCAFB3IRo3hWBy5+Uryo5LquGO7
	 sKpx8ekv3jzvpGPt6eIytJBU/MVkWSflbUSfBK6GbqGgHDu6wsLzmoz38nrVPtQH1nKCS
	 uzpX3so+YIEJQ46B+3ku+bvfO/2rzxxFh6EwseDyBbSXNINaMylqtxu7k/iIEOr23dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ylOCbKZvo2CMOFsi7o+X4BGEbhmI0pm8Xpr6+nAXbRs=;
	b=CIVP5YK4ptfo7nIwR6Mng9nH1YCgZhvjbUe6OhTTc2vLnZU25E8GFVGAEZNwdnWvW4eI
	 NCn9A80OX6mAStCeGXx+cn7aOg4f62PP/kyL5THYWTFJ8btstUM9nLIHcbdVc/Z2Qg0rs
	 U2gIbvstZ2rvvq8eaIcsqPU552RBQqeHvSqk8RCqbJJePqy8Hjmtekm0DE80U9YzYeIcE
	 xS7QC0rf4umGJbfoJFsD3w9XKRsp/7l8Bbwc51g+tWHCA3RAuP/YEOlS4V4iu6kIGvm1f
	 62X3TnPkG1qvswOWlWlMDhvJFMcnwpRhr3L2/UAiP5kwtF4dGAuD1khyhbEnlKPtYeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mq9yABia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24BF606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mq9yABia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3CEC1F00936;
	Tue,  8 Dec 2026 16:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746728;
	bh=ylOCbKZvo2CMOFsi7o+X4BGEbhmI0pm8Xpr6+nAXbRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mq9yABiaqZJIHoZBJlHtU28S7reHSZmFcVqItneAAumcxNciwGd287j4Ii06+a1ed
	 U90J8UzMqvOLguEKanj9fjWIKMtp4DGwCQHu9W284FuQ02rZp8W1yIOhzMKdMy3aLM
	 J3lJBAkk1aGADKIBa8oxHaWhvzuev8DDkXBSZ7d+jzoDQOd+JhToqNZGUENMdX7cWD
	 BoSc80jBaSv4wyfWGaL0OR6pXCitxz7zA8kmBdV5bPlVfBvPX6vXW2T0hOwDMtQWXD
	 p0ScEA+Dm0QQ7K6r8lNUm6Vopavouhrph6qo1y9w8SZn/EjmbqvdLHLyfIL6U1X/QT
	 0KcufrUyl7nEA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] net: Add sk_clone().
Date: Tue,  8 Dec 2026 11:18:45 -0500
Message-ID: <20261208161839.2787250-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120719-roundup-stardom-8db5@gregkh>
References: <2026120719-roundup-stardom-8db5@gregkh>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 151b98d10ef7c3174465e409b99d8762e7e8de60 ]

sctp_accept() will use sk_clone_lock(), but it will be called
with the parent socket locked, and sctp_migrate() acquires the
child lock later.

Let's add no lock version of sk_clone_lock().

Note that lockdep complains if we simply use bh_lock_sock_nested().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/20251023231751.4168390-5-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: ff73a2bb558f ("net: initialize sk_peer_lock in cloned sockets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/sock.h |  7 ++++++-
 net/core/sock.c    | 24 ++++++++++++++++--------
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/include/net/sock.h b/include/net/sock.h
index 58b4f8af8ff73..930ba8370a469 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -1814,7 +1814,12 @@ void sk_free(struct sock *sk);
 void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp);
 void sk_net_refcnt_upgrade(struct sock *sk);
 void sk_destruct(struct sock *sk);
-struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority);
+struct sock *sk_clone(const struct sock *sk, const gfp_t priority, bool lock);
+
+static inline struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
+{
+	return sk_clone(sk, priority, true);
+}
 
 struct sk_buff *sock_wmalloc(struct sock *sk, unsigned long size, int force,
 			     gfp_t priority);
diff --git a/net/core/sock.c b/net/core/sock.c
index ccf0aa630326e..e050f8244c5f7 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2454,13 +2454,16 @@ static void sk_init_common(struct sock *sk)
 }
 
 /**
- *	sk_clone_lock - clone a socket, and lock its clone
- *	@sk: the socket to clone
- *	@priority: for allocation (%GFP_KERNEL, %GFP_ATOMIC, etc)
+ * sk_clone - clone a socket
+ * @sk: the socket to clone
+ * @priority: for allocation (%GFP_KERNEL, %GFP_ATOMIC, etc)
+ * @lock: if true, lock the cloned sk
  *
- *	Caller must unlock socket even in error path (bh_unlock_sock(newsk))
+ * If @lock is true, the clone is locked by bh_lock_sock(), and
+ * caller must unlock socket even in error path by bh_unlock_sock().
  */
-struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
+struct sock *sk_clone(const struct sock *sk, const gfp_t priority,
+		      bool lock)
 {
 	struct proto *prot = READ_ONCE(sk->sk_prot);
 	struct sk_filter *filter;
@@ -2495,9 +2498,13 @@ struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
 		__netns_tracker_alloc(sock_net(newsk), &newsk->ns_tracker,
 				      false, priority);
 	}
+
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
-	bh_lock_sock(newsk);
+
+	if (lock)
+		bh_lock_sock(newsk);
+
 	newsk->sk_backlog.head	= newsk->sk_backlog.tail = NULL;
 	newsk->sk_backlog.len = 0;
 
@@ -2589,12 +2596,13 @@ struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
 	 * destructor and make plain sk_free()
 	 */
 	newsk->sk_destruct = NULL;
-	bh_unlock_sock(newsk);
+	if (lock)
+		bh_unlock_sock(newsk);
 	sk_free(newsk);
 	newsk = NULL;
 	goto out;
 }
-EXPORT_SYMBOL_GPL(sk_clone_lock);
+EXPORT_SYMBOL_GPL(sk_clone);
 
 static u32 sk_dst_gso_max_size(struct sock *sk, const struct net_device *dev)
 {
-- 
2.53.0

