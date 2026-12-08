Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753781;
	b=hd2IBbmTV98KB3lJXvoWKUgUZl3yf4f+flpyX3kBO5+vdu1g443C9FOof/fUdNbic1wX
	 XGdyINKf9NbegIYBC+81cLSavNW6GdZwKm97E/YEpC500dz8nAWWZKmCE61DN5wp0x3cN
	 yEmDuoJ793161KJP8cEs4+6KkGy1hs32iWrL8WxAR1loBmXULK6dc9urRSB3wMTXaxoVU
	 xXY9doqN+5TRIrbrW4R8QOH4WwT9Wzkf2ymWEcta/iLDw9+fiO5SwYN8wLJyuluD8JC0c
	 c5CayBoRXYKUo+++wMz7wvfnIDKh2m7tDCrN+TCpeLRClSfcdC4cZDv1Al5Z/2oqKog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7w8CQ3orTxYtX/wPkagnAYd6NRq9iIz5BEOd+g4stH0=;
	b=dtxLiOAQ9BUccOq4XbS68j6trJDB55eZkFI4/pwSlCGsUcPK4zSqy0KGKaXlurTe7YUU
	 Zj2oXz82QB65CGQuGO38Ab1tm6MsJDzcwy/xHFqxS4UtOaqajRF2t6kEDNchl36r6IbMO
	 boRBg1SYjW9u8TLJjRQTCBIfCwkn0XweiNVDNWOzGCdfLk8E0298qU55we3u3KuFedRJp
	 xsJABhRAfLDi66bCZcCEDBj9LVvbI9CvqX2ZVLGL2nn4jWixo63xfEzcfbMvlm86aXO8P
	 sgQBfECrOFLhwB2B1m93g1L5PKVVctG5ZF8CNvZAG36AQ2WvqnVMPfziBeb4iMPCAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlzi8a+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B29606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlzi8a+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397451F0092B;
	Tue,  8 Dec 2026 18:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753780;
	bh=7w8CQ3orTxYtX/wPkagnAYd6NRq9iIz5BEOd+g4stH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mlzi8a+QM7TkSuAwzVV0QwosQPe0WhtshGpQbYv524EiDMmgEDLEXc923iKRR9M2d
	 jCmxNYd1sC5fCWo+NpJAMhIpz6wQpwwH2Qs5lPJOF8onnGcZnM1SZoT6HD70p4kYqh
	 ebvIi6/bWVfZ4wS2BU3wHi/imc38pmZQ9wE5EwRfz1wgBISIc8Me8SbXU6OP77MgAI
	 KmpcwKRXinXfCNrchGqZXTk3YGE2vhvN60BZBsa8GsyyNrrBCsvz1tPl7mj6MXtPSI
	 eFsGKIM+o7d8sx5DVan35e9IUtcvIlJjGLUaQRbhNpXfj1Y6ObmmBberCPqFTw7MOP
	 OuEqw07wt1A1Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] ipv4: use check_net()
Date: Tue,  8 Dec 2026 13:16:17 -0500
Message-ID: <20261208181609.3325209-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120820-heroism-resupply-5e7e@gregkh>
References: <2026120820-heroism-resupply-5e7e@gregkh>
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
index 0bc921ccb9986..b4aa6fcea0313 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -323,13 +323,13 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 					     TCPF_NEW_SYN_RECV))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count))
+			if (check_net(sock_net(sk)))
 				continue;
 
 			if (unlikely(!refcount_inc_not_zero_acquire(&sk->sk_refcnt)))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count)) {
+			if (check_net(sock_net(sk))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index 52bbbd3f83bfd..2e71788047dd9 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -925,7 +925,7 @@ static void tcp_metrics_flush_all(struct net *net)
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

