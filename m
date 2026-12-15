Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360286;
	b=DXQ2mRvnNenuP5uDby/Wg/Rdd6To2/n+uBHAqI5ePiLd11cceqEFr5M2ciaZrG3q/pBW
	 LqXyuRAMzusNEr3aiSNymm3dQp3RlXocb4MCvo07Br9aumDBWyyb6J3OKIe8p+2QJb2AN
	 qEadyPcjrSx/ylQLQLZQKg9OGjPABJ9cGl6s7JXG8V/Tzgb0LAzmJs+OqMFk/NUYgDLzL
	 nJqYeGtOYO2ivQPFfv2r/ZMLWBA/oIscjl/dwAvPQ1eYkvdt5SZ1KcWgAPQi4HjB0ms27
	 oDOQGUdX7z4Q9LmsOsMSdlce5re3Yg8wxZk9RPJC0LpAWIxKQ3P41H29+zhJOi3MkCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WJkAEP6Cb8I1ezi7UuV4I/78q28Bqz52SG8FQgIGFj8=;
	b=cYaS5OhZXyiB9gBq0+AtDOEbNxA1P0UHAELwkKsHqVfTWYS7HjmEi+wUAvgzojm5Stt8
	 dQUMY4eWZRKfl6wwUqgLBC6AKCPcPm5Yb1HgT0OgB23dcu/44REF3NWn2Dj+QO3oHzx4O
	 rPj7SlnE5h1T99RNrJMMU+paTneCnKWtfrfJohPyctOoUals3Txyj7Idji7Vx3TnED2+M
	 ANui4vxpd+A2e9XpG631/tqp+pzxSZW2N0C/lECFOTCBNwrIF8zo6hqSmUNCITzG9fYAz
	 Hi5t4hwvwtMj/0506yuT0ud0K0SumIZR8kQDrDcvtmPPcl/5eD4atFuhpLAJEgDCXWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gM5JFB+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E3E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gM5JFB+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56CCA1F00936;
	Tue, 15 Dec 2026 18:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360285;
	bh=WJkAEP6Cb8I1ezi7UuV4I/78q28Bqz52SG8FQgIGFj8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gM5JFB+Qu9piLOGDtXSdHbLS4M1CS3kHT0zo+KOloUq0Fp2z7bZGz77K7wCKr2WW/
	 SM90lyAEiBeZj5GcJ1WVWxrvZo75e4TNSSJXdewUfnA84AQtgWA6rpGFRlrTPs4wVK
	 5DGfKDd253v06k41ShkJcXoqdbkTMHB/YnmvmZ6XxVHkiHenrrfm5Z5R58CHztTkPN
	 DRs+uO0i7nCmg3Mn/pxdJwMWC0BTbAqfuW0po1KF0sn1yXxUFiQwDbxQ7yWA9Vi5Z1
	 2jU85L+gT0gRF/+tLkSvbMZDZ1uq6gny/jRYZp4EVKMvYsNsVviJGmKwrQkg7criFC
	 v3uYgLhwSMabQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] can: raw: use a private mutex instead of lock_sock()
Date: Tue, 15 Dec 2026 13:44:44 -0500
Message-ID: <20261215184425.1422875-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-theft-bonfire-9a1c@gregkh>
References: <2026121502-theft-bonfire-9a1c@gregkh>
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

From: Oliver Hartkopp <socketcan@hartkopp.net>

[ Upstream commit f7c5b6e1968449bf4c9ca7f25b1d70b385c313e3 ]

raw_notify() takes lock_sock() of the sockets that are bound to a
vanishing CAN device while holding RTNL. Any path that holds the socket
lock while accessing user space can therefore block RTNL. Since
commit 43c973a0887d ("can: raw, isotp: copy socket options outside of
lock_sock()") the CAN_RAW specific socket options copy their values
outside of the socket lock, but the generic SOL_SOCKET options in
sk_setsockopt() and sk_getsockopt() still access user space under
sockopt_lock_sock(), e.g. for SO_ATTACH_FILTER, SO_LINGER or SO_TXTIME.
A stalled copy, e.g. on a FUSE backed mapping, then blocks raw_notify()
and RTNL on the unregistration or namespace change of the bound CAN
device.

CAN_RAW only uses lock_sock() to serialize its own state: the binding,
the filters and the CAN_RAW socket options. It does not use the socket
backlog, as raw_rcv() queues the frames directly to the socket.

Replace lock_sock() with the mutex conf_lock in struct raw_sock. The
generic socket options do not take this mutex, so they can not block
raw_notify() anymore. No user space access happens while the mutex is
held. The memory allocations for the CAN receivers in can_rx_register()
are still done under the mutex, as they have been under lock_sock()
before.

Sashiko suggested to hold not only the filter copy in raw_getsockopt()
under the new conf_lock mutex but to also protect ro->raw_vcid_opts.
This change will be addressed in a follow-up patch as it goes beyond a
simple lock replacement intended for stable.

Fixes: c18ce101f2e4 ("[CAN]: Add raw protocol")
Cc: stable@vger.kernel.org # depends on "can: raw, isotp: copy socket options outside of lock_sock()"
Tested-by: Oliver Hartkopp <socketcan@hartkopp.net>
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261120-can-bcmlock-memcg-v7-3-f6b84f5257b1@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
[ sashal: Applied locking changes directly in raw_setsockopt() because raw_setsockopt_locked() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/can/raw.c | 42 ++++++++++++++++++++++++------------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/net/can/raw.c b/net/can/raw.c
index fd9f71ee32e90..755c409314a31 100644
--- a/net/can/raw.c
+++ b/net/can/raw.c
@@ -103,6 +103,7 @@ struct raw_sock {
 	struct can_filter *filter; /* pointer to filter(s) */
 	can_err_mask_t err_mask;
 	struct uniqframe __percpu *uniq;
+	struct mutex conf_lock; /* protects bind, filters and err_mask */
 };
 
 static LIST_HEAD(raw_notifier_list);
@@ -313,7 +314,7 @@ static void raw_notify(struct raw_sock *ro, unsigned long msg,
 
 	/* Lockless fast path, ro->bind_dev covers a concurrent bind().
 	 * Read it before ro->dev, pairs with smp_store_release() in
-	 * raw_bind(). A stale ro->bind_dev only costs a lock_sock().
+	 * raw_bind(). A stale ro->bind_dev only costs a mutex_lock().
 	 */
 	bind_dev = smp_load_acquire(&ro->bind_dev);
 	if (READ_ONCE(ro->dev) != dev &&
@@ -322,9 +323,9 @@ static void raw_notify(struct raw_sock *ro, unsigned long msg,
 
 	switch (msg) {
 	case NETDEV_UNREGISTER:
-		lock_sock(sk);
+		mutex_lock(&ro->conf_lock);
 		if (ro->dev != dev) {
-			release_sock(sk);
+			mutex_unlock(&ro->conf_lock);
 			break;
 		}
 
@@ -345,7 +346,7 @@ static void raw_notify(struct raw_sock *ro, unsigned long msg,
 		sk->sk_err = ENODEV;
 		if (!sock_flag(sk, SOCK_DEAD))
 			sk_error_report(sk);
-		release_sock(sk);
+		mutex_unlock(&ro->conf_lock);
 		break;
 
 	case NETDEV_DOWN:
@@ -395,6 +396,7 @@ static int raw_init(struct sock *sk)
 	ro->ifindex          = 0;
 	ro->dev              = NULL;
 	ro->bind_dev         = NULL;
+	mutex_init(&ro->conf_lock);
 
 	/* set default filter to single entry dfilter */
 	ro->dfilter.can_id   = 0;
@@ -443,7 +445,7 @@ static int raw_release(struct socket *sock)
 	list_del(&ro->notifier);
 	spin_unlock(&raw_notifier_lock);
 
-	lock_sock(sk);
+	mutex_lock(&ro->conf_lock);
 
 	/* remove current filters & unregister
 	 * the tracked reference ro->dev keeps the device's receive lists
@@ -466,11 +468,11 @@ static int raw_release(struct socket *sock)
 	ro->dev = NULL;
 	ro->count = 0;
 
+	mutex_unlock(&ro->conf_lock);
+
 	sock_orphan(sk);
 	sock->sk = NULL;
 
-	release_sock(sk);
-
 	sock_put(sk);
 
 	return 0;
@@ -491,8 +493,8 @@ static int raw_bind(struct socket *sock, struct sockaddr *uaddr, int len)
 	if (addr->can_family != AF_CAN)
 		return -EINVAL;
 
-	/* lock_sock() serializes the binding with raw_notify() */
-	lock_sock(sk);
+	/* ro->conf_lock serializes the binding with raw_notify() */
+	mutex_lock(&ro->conf_lock);
 
 	if (ro->bound && addr->can_ifindex == ro->ifindex)
 		goto out;
@@ -572,7 +574,7 @@ static int raw_bind(struct socket *sock, struct sockaddr *uaddr, int len)
 			sk_error_report(sk);
 	}
 
-	release_sock(sk);
+	mutex_unlock(&ro->conf_lock);
 
 	return err;
 }
@@ -610,6 +612,10 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 	if (level != SOL_CAN_RAW)
 		return -EINVAL;
 
+	/* Copy the option values from user space before taking ro->conf_lock,
+	 * so a stalled copy can not block raw_notify() waiting for
+	 * ro->conf_lock under RTNL.
+	 */
 	switch (optname) {
 	case CAN_RAW_FILTER:
 		if (optlen % sizeof(struct can_filter) != 0)
@@ -630,11 +636,11 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 				return -EFAULT;
 		}
 
-		lock_sock(sk);
+		mutex_lock(&ro->conf_lock);
 
 		/* The reg_state check is only a shortcut: On a concurrent
 		 * unregistration or namespace change raw_notify() waits for
-		 * lock_sock() and removes the filters set here.
+		 * ro->conf_lock and removes the filters set here.
 		 */
 		dev = ro->dev;
 		if (ro->bound && dev &&
@@ -678,7 +684,7 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 		ro->count  = count;
 
  out_fil:
-		release_sock(sk);
+		mutex_unlock(&ro->conf_lock);
 
 		break;
 
@@ -691,7 +697,7 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 
 		err_mask &= CAN_ERR_MASK;
 
-		lock_sock(sk);
+		mutex_lock(&ro->conf_lock);
 
 		/* lockless shortcut, see CAN_RAW_FILTER */
 		dev = ro->dev;
@@ -719,7 +725,7 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 		ro->err_mask = err_mask;
 
  out_err:
-		release_sock(sk);
+		mutex_unlock(&ro->conf_lock);
 
 		break;
 
@@ -816,7 +822,7 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
 		int fsize = 0;
 		int err = 0;
 
-		lock_sock(sk);
+		mutex_lock(&ro->conf_lock);
 		if (ro->count > 0) {
 			fsize = ro->count * sizeof(struct can_filter);
 
@@ -827,7 +833,7 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
 			} else {
 				if (len > fsize)
 					len = fsize;
-				/* copy to user space after release_sock() */
+				/* copy to user space after mutex_unlock() */
 				filter = kmemdup(ro->filter, len, GFP_KERNEL);
 				if (!filter)
 					err = -ENOMEM;
@@ -835,7 +841,7 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
 		} else {
 			len = 0;
 		}
-		release_sock(sk);
+		mutex_unlock(&ro->conf_lock);
 
 		if (err == -ERANGE) {
 			if (put_user(fsize, optlen))
-- 
2.53.0

