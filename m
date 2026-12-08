Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754381;
	b=l2dcfHTRgNU5EzrVdu+TxTlkGqQUFZakULvz4pooSFFfRzp7fcgf/2Lj/u0nZ0EQ3QgD
	 DCJxB2nHY50i6pAWcCT6teYRDgQWLIlWcIoZeVYCwF7qf2NO2PWIA66ECALpxZ4uLa2Eb
	 6zi6VjAHFn7UCpksMwu19pYyCEe8QYVnEKEDuMGGR7R3WD/n0iSpOYNOyrQbuB5JhGuoR
	 js+mTcmaOpmLdDqQrqQ2awGguqnoGXnw2bzBb9aEBnKWVPrBn7Q49SESYcMxz/4bmeOBE
	 7DyqHIzpONGSpBECVb43HJ6VkLg1dy6B19bK3pWqpRdWxzJ8yeoJlUjXHU2Dutx9PkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pQIAdpbKdMBd2ozRlKupq+6v/9qepkj5sSNUoGQqNRI=;
	b=seMXBwYCAIXhqVEO24rSv8kIfYgyyG48XJHXy0MD7bdmEufIzR8gK6my/4xjlUsUAdgp
	 qA3cg/BjBmqhIO0ju/Nk5ZB+yU0lW/LfT3KCFBizxXt4vwwRtsYSUKKWpyXPMQL/LkOV0
	 VVBjMdGOwC6T0abZHBzABBRcTbBdi/wNotHMnjGcR4nFywpLt8Kiycchj9aa5SVQPrIN1
	 PQ9wP1bYOp85/ThEjMVdlF3J76FJLNJvxGUJ4qBUu3KnzsIBtr800Ilm09GQPzUZKDEZW
	 EGmjNBgjrtQ67gLxE9uAylGd0bpHyTtrNa6I2mcvxE0ObLANXcxuZlZeAEV4ippXvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izaOJIvb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A62606A685
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izaOJIvb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45E91F00936;
	Tue,  8 Dec 2026 18:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754381;
	bh=pQIAdpbKdMBd2ozRlKupq+6v/9qepkj5sSNUoGQqNRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=izaOJIvbfaAz5MhuxvAinZf/K1+NO4wD7GbWxOwEsFSGXrcWdmfdv8rKKtaoDuTjF
	 nuu/+4R4MwFHlRXazOqCfVrbfbIEVmSE6kf1lpCfToMV+2++rePH264RbX9HHlA9VR
	 BCiR9aqcGOjPjTl9r83bpdYRFIW4zFGxX7L/IQndF7jP8aRGC5WxgQeflWtHJaaGsq
	 wM2WccuEw/DJorH12F7XmmRoZH5UeV9Oxkja8J4B3L9Hd42OmS3xllZQfC2+vXO9tA
	 GhmG4lY8aRHMaMg3Ho+3A2Olf1dhb6ViOhduCGoGsuDizNgPUb9o3qrZhl1iQifIno
	 yMFNAAOYELq/A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] ipv4: use check_net()
Date: Tue,  8 Dec 2026 13:26:18 -0500
Message-ID: <20261208182611.3355102-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120821-duffel-stallion-a850@gregkh>
References: <2026120821-duffel-stallion-a850@gregkh>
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
index 3621cdb9e431c..ed4ebae379cb1 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -307,13 +307,13 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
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
index df3310bba8cff..22c80d0a6b50e 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -919,7 +919,7 @@ static void tcp_metrics_flush_all(struct net *net)
 		pp = &hb->chain;
 		for (tm = deref_locked(*pp); tm; tm = deref_locked(*pp)) {
 			match = net ? net_eq(tm_net(tm), net) :
-				!refcount_read(&tm_net(tm)->ns.count);
+				!check_net(tm_net(tm));
 			if (match) {
 				rcu_assign_pointer(*pp, tm->tcpm_next);
 				kfree_rcu(tm, rcu_head);
-- 
2.53.0

