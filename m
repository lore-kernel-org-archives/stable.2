Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754024;
	b=1omyRelQhSk2k9jT0to50Wnl0A5P6Jt6Szxt+IH9nePhQcy7mkedIo1zfXfAIIfYxvQ7
	 CCwh51VoE/MVAdm0pqnDiwVkQDge9aIYy7rMc4+QV753nn7yI+5cG2/pPtnLVhyMNBjpn
	 6GvaR8oznvPjb/xbAp3Ha183De3obei0RVFqCU1YmFopH041D4ohMbX/sEe0ym30h3Ft4
	 5KD5U36Xk0fXEFyK5kgRTkzYdQDKU3o7qp7XalQqBQ3CTJjTNPImkAAhPuxBA6wt+DXZG
	 +4gpG3GaQzZWHi51rCOVUSoovtWkcVQFmE/kWeWgCNVa0wQFe32Sy05tahYHShcisNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BocHbGech5tRHA8f9UVt46FkemVnJ5kk/RM/+w8yTiM=;
	b=Em2Ju57jfmWRW3u6tYd557R1pdNjonTVexIxhj9B0cUO0kC6rYiHJDwdqr5VvsSRBQ6J
	 K9m+/Ng0roPDhBmHSFtrAC9wID5NoWCqY6lW0tfpoB+CXUUto0UhIplZsxSSH8sybtF5l
	 zZ2eYelS3qCiEeKUmgotYV6sPuoZshAtzOqkWPNScQQcRa4Ien6MKki3YaTmoyp9SmEC8
	 okA2RHabhG56wOGa0vwlWjrfortpT9aaWRSKQXPLPoXojGJS60HsUoz4w10XS08fbmHPG
	 2wEANmLmGB8LXCyWBELaog75GJBUks7pv6imUIBSOwLTCFp30OeDnvK1vMHQvxnZBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYtw7bDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0A1606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYtw7bDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AE481F00936;
	Tue,  8 Dec 2026 18:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754023;
	bh=BocHbGech5tRHA8f9UVt46FkemVnJ5kk/RM/+w8yTiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OYtw7bDHeRrLPOMG+Ciej84Ac0Jun79tdI56O2aRZh4pMwWZcPCWArsMf7Xw0cCBM
	 GzFm3tIcWsOes5OHRyKjVRHLBEpdaKDHU+Ea/0/huMmcnyZY6IiBHwJCNQ5PV/TGBK
	 nJpdm01xzdG4ygjGWbckOjzuRoEDfhuxcWed7i/mUwmXbXb8tbzbXq6cIL7WxCOPe4
	 aUXZWGCo7jp8JckrMVg4cRQqqnJ04kxD5bHcs7veQ+ND04oh2qwRQnwGBAXpZPBNAI
	 7W4FwZQ6drR9if4uTKG2grUWFCQmD0uyw1kyQhuz04Ec+SlVAvJeQX499cne71Fxp+
	 9hHQILdg7vGYw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] ipv4: use check_net()
Date: Tue,  8 Dec 2026 13:20:21 -0500
Message-ID: <20261208182014.3343368-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120820-jaunt-ebay-4742@gregkh>
References: <2026120820-jaunt-ebay-4742@gregkh>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit f12021e68a13f4f867b8d55212254f1f83f75e00 ]

Don't directly acess the namespace count. There's even a dedicated
helper for this.

Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Stable-dep-of: 780a1d2de86a ("inet: reject unhashed sockets during timewait purge")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_timewait_sock.c | 4 ++--
 net/ipv4/tcp_metrics.c        | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index 79d04f14e0edf..fc961ca4c7c2b 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -304,13 +304,13 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 					     TCPF_NEW_SYN_RECV))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count))
+			if (check_net(sock_net(sk)))
 				continue;
 
 			if (unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count)) {
+			if (check_net(sock_net(sk))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index 3d5a7d046a782..92341b2326099 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -921,7 +921,7 @@ static void tcp_metrics_flush_all(struct net *net)
 		spin_lock_bh(&tcp_metrics_lock);
 		for (tm = deref_locked(*pp); tm; tm = deref_locked(*pp)) {
 			match = net ? net_eq(tm_net(tm), net) :
-				!refcount_read(&tm_net(tm)->ns.count);
+				!check_net(tm_net(tm));
 			if (match) {
 				rcu_assign_pointer(*pp, tm->tcpm_next);
 				kfree_rcu(tm, rcu_head);
-- 
2.53.0

