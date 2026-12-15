Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360620;
	b=URfhHYX33w1VgN4q2eA0CANVjV4ZBBrLWFebYE/bFlkyrTpJ77B8buNM+FiIOJUv0Rbw
	 fZU4pUXmoflQOeT+JJMYso9DWsek7szq50NscDeuDmcXTvvQnpVLEMzvV884n6sh76XkG
	 zIU8g2+F2zGi1zl1RWO+5IiT53Ar7l1a3SCAjDzyCyE4vCwq9Sm77Ivy+957KKPZB5Ica
	 t3tDeZp/J8rjkk4j+0y5V5pIxqwHpBznQYZJdoBsAl4g7OKAhwF0G+GfhrU/0/3rWYaP0
	 5ENsFbZZDz+rAa4LHNeyytlm2fZJ50fvOs4gflZgHwUN29wLAcmROkPswZPm3FypcLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mOldzRSDG0/CEQdDGFqoHzJu8+3khCo4Bf87rvPFsP8=;
	b=CctwRUyjDjeFg+VDYOaiqyu7fnVuyDJeLmHo0H1l9hWhd3OZ9RA035G1ocNI7BupmgjT
	 7MCvstmr6sBO4p9c+JdUptI60r0OYFOzaDJxLtj+0Us0h26sIZrTFYKk2rHcwZJkqR0HX
	 hsOG8lV+thnyuoG7/zaMZe5pkrbBz8/+PbzCjJucZ2O7yE5eAYnFveXQvlA0JqH42QOUu
	 7cPUZKNDlP+nNf+nm7AJqYWDDK7wcIEWqp2CCWLKQ345tJK4FERsxwtJNuCgwsWXo4W+A
	 fz28qW2Cfh5JEspJYHbtadAOoPuXvYoMpvAD1ifIQW1zzWQShu+EuEPu4tFlTzTo+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5P+FFOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42084606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5P+FFOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935731F01566;
	Tue, 15 Dec 2026 18:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360620;
	bh=mOldzRSDG0/CEQdDGFqoHzJu8+3khCo4Bf87rvPFsP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I5P+FFOCKuBn5aCKA4u5Qv4BU15e01lOkLpNZTXogNKzGlwCl/TchwuFNJb2Uddn3
	 o/qL/ZlKwWTLGZww3qRuPVR7mXmzz/lP6htRGn4kRTJ9cVpCuEqCH4FB8ZRZHek6X/
	 9eQ7OZ0G93S3Ghk87lF5KTzH+c+0o8eJW8lGJDyo8hBTt3MgYjI8u4DOLUbfr1rKPW
	 PlusDEDI0hjjjWXdnS8hr7Zcx/Qp0xUm7KaX0i/EAbKcSQHZY0uUIhY7LUazTcGNzv
	 j3rQw2K72XZ6jhJfh9vsE4GuzEREwjdn1ZjrXg4WUT4fiuy3gELXSQqI0RwJfS9oQk
	 9Gfzlpt4DWhRw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] can: raw: use a private mutex instead of lock_sock()
Date: Tue, 15 Dec 2026 13:50:18 -0500
Message-ID: <20261215184952.1478615-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121503-lusty-tasting-785d@gregkh>
References: <2026121503-lusty-tasting-785d@gregkh>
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
[ sashal: Applied conf_lock separately in the filter and error mask cases because raw_setsockopt_locked() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/can/raw.c | 42 ++++++++++++++++++++++++------------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/net/can/raw.c b/net/can/raw.c
index 9138fbcd0027c..f8334b1e45ac1 100644
--- a/net/can/raw.c
+++ b/net/can/raw.c
@@ -99,6 +99,7 @@ struct raw_sock {
 	struct can_filter *filter; /* pointer to filter(s) */
 	can_err_mask_t err_mask;
 	struct uniqframe __percpu *uniq;
+	struct mutex conf_lock; /* protects bind, filters and err_mask */
 };
 
 static LIST_HEAD(raw_notifier_list);
@@ -290,7 +291,7 @@ static void raw_notify(struct raw_sock *ro, unsigned long msg,
 
 	/* Lockless fast path, ro->bind_dev covers a concurrent bind().
 	 * Read it before ro->dev, pairs with smp_store_release() in
-	 * raw_bind(). A stale ro->bind_dev only costs a lock_sock().
+	 * raw_bind(). A stale ro->bind_dev only costs a mutex_lock().
 	 */
 	bind_dev = smp_load_acquire(&ro->bind_dev);
 	if (READ_ONCE(ro->dev) != dev &&
@@ -299,9 +300,9 @@ static void raw_notify(struct raw_sock *ro, unsigned long msg,
 
 	switch (msg) {
 	case NETDEV_UNREGISTER:
-		lock_sock(sk);
+		mutex_lock(&ro->conf_lock);
 		if (ro->dev != dev) {
-			release_sock(sk);
+			mutex_unlock(&ro->conf_lock);
 			break;
 		}
 
@@ -322,7 +323,7 @@ static void raw_notify(struct raw_sock *ro, unsigned long msg,
 		sk->sk_err = ENODEV;
 		if (!sock_flag(sk, SOCK_DEAD))
 			sk_error_report(sk);
-		release_sock(sk);
+		mutex_unlock(&ro->conf_lock);
 		break;
 
 	case NETDEV_DOWN:
@@ -372,6 +373,7 @@ static int raw_init(struct sock *sk)
 	ro->ifindex          = 0;
 	ro->dev              = NULL;
 	ro->bind_dev         = NULL;
+	mutex_init(&ro->conf_lock);
 
 	/* set default filter to single entry dfilter */
 	ro->dfilter.can_id   = 0;
@@ -420,7 +422,7 @@ static int raw_release(struct socket *sock)
 	list_del(&ro->notifier);
 	spin_unlock(&raw_notifier_lock);
 
-	lock_sock(sk);
+	mutex_lock(&ro->conf_lock);
 
 	/* remove current filters & unregister
 	 * the tracked reference ro->dev keeps the device's receive lists
@@ -443,11 +445,11 @@ static int raw_release(struct socket *sock)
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
@@ -468,8 +470,8 @@ static int raw_bind(struct socket *sock, struct sockaddr *uaddr, int len)
 	if (addr->can_family != AF_CAN)
 		return -EINVAL;
 
-	/* lock_sock() serializes the binding with raw_notify() */
-	lock_sock(sk);
+	/* ro->conf_lock serializes the binding with raw_notify() */
+	mutex_lock(&ro->conf_lock);
 
 	if (ro->bound && addr->can_ifindex == ro->ifindex)
 		goto out;
@@ -550,7 +552,7 @@ static int raw_bind(struct socket *sock, struct sockaddr *uaddr, int len)
 			sk_error_report(sk);
 	}
 
-	release_sock(sk);
+	mutex_unlock(&ro->conf_lock);
 
 	return err;
 }
@@ -587,6 +589,10 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 	if (level != SOL_CAN_RAW)
 		return -EINVAL;
 
+	/* Copy the option values from user space before taking ro->conf_lock,
+	 * so a stalled copy can not block raw_notify() waiting for
+	 * ro->conf_lock under RTNL.
+	 */
 	switch (optname) {
 	case CAN_RAW_FILTER:
 		if (optlen % sizeof(struct can_filter) != 0)
@@ -607,11 +613,11 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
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
@@ -655,7 +661,7 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 		ro->count  = count;
 
  out_fil:
-		release_sock(sk);
+		mutex_unlock(&ro->conf_lock);
 
 		break;
 
@@ -668,7 +674,7 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 
 		err_mask &= CAN_ERR_MASK;
 
-		lock_sock(sk);
+		mutex_lock(&ro->conf_lock);
 
 		/* lockless shortcut, see CAN_RAW_FILTER */
 		dev = ro->dev;
@@ -696,7 +702,7 @@ static int raw_setsockopt(struct socket *sock, int level, int optname,
 		ro->err_mask = err_mask;
 
  out_err:
-		release_sock(sk);
+		mutex_unlock(&ro->conf_lock);
 
 		break;
 
@@ -780,7 +786,7 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
 		struct can_filter *filter = NULL;
 		int fsize = 0;
 
-		lock_sock(sk);
+		mutex_lock(&ro->conf_lock);
 		if (ro->count > 0) {
 			fsize = ro->count * sizeof(struct can_filter);
 
@@ -791,7 +797,7 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
 			} else {
 				if (len > fsize)
 					len = fsize;
-				/* copy to user space after release_sock() */
+				/* copy to user space after mutex_unlock() */
 				filter = kmemdup(ro->filter, len, GFP_KERNEL);
 				if (!filter)
 					err = -ENOMEM;
@@ -799,7 +805,7 @@ static int raw_getsockopt(struct socket *sock, int level, int optname,
 		} else {
 			len = 0;
 		}
-		release_sock(sk);
+		mutex_unlock(&ro->conf_lock);
 
 		if (err == -ERANGE) {
 			if (put_user(fsize, optlen))
-- 
2.53.0

