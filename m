Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360667;
	b=rpFtPqAkJJrGlUBpxdI7m0VgAiAALS6Z+rItAhqURJ3VGoIH6aXaVh8jtZ0z0kjA9qqp
	 SZOInSClL3C4jZEqlVC+JPgI64bktnl+Ovo2gaYvbG5F76r3WrtgpJsw/0+opKYR7Dm14
	 eMNx0IR7CQW1WBBOZMxgFrkXzXS8zacs54bVMJR5cgwUVxE4a+NjWubzZPXj6ulHEwmm+
	 3TwEq4mztOwn7Qwwo5ghz3Ogv0z3/nsqqCmxhV6KP28JDZEsMokKphsPTf+qHMTv3q1tW
	 +Hx/EubM1FgITnrMzqtHEEojrEBfdpBEnjJkKryUhRDfxEemNThLUvyN+e7pU741XGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ojLXx52Si/CJvtCqPB68j8bSE4ogrZb+TiSFAWnlBO8=;
	b=OCQ7fS8LSGjTnw0Gg2JmBT5B3i82aZ8eB3mDnzYGGQpUQsmjSSX7DCfEasJxwm/LukGI
	 Q9fYF2hVs+r2IO3aa1VAJmTbpvyIdr7bced6Uqs97WYzV1r3k0eaNIQT8/BBaaPi3SncT
	 GSEcrx4CICsem+uAQmV82FtL5hDErxO53zhPKt3aEt3mn9yYcD8OxDfOIjEBQXTWf4DzB
	 uH4sZjnS19Wo5XlqtTOkv6TiQLAEwap4G1CZ1DT/TwwdareZGR11E39t9scMSKfcdRTHS
	 Y4uHwR+Vt9LHuft5QIxgB37z5NLG/84sewZQclk4yx/8PoF2p8INLqh2k9eo5NKj6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrW0EwYC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21959606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrW0EwYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322621F01569;
	Tue, 15 Dec 2026 18:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360666;
	bh=ojLXx52Si/CJvtCqPB68j8bSE4ogrZb+TiSFAWnlBO8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hrW0EwYCyrnVJf5oGjM5YO5PrdT6ya+nSSjHrEKrEuCFWujR2lPRvBIjc1pwA4vwg
	 obD0ekQRQq7pl1HxbDjJnYTrLgnQ77bQLNwic9pdpH5G+9Y11V4t2bLMBQ8yrNLJmV
	 06SbS3a+U7MBx+1I22XnWyFo5LpB52boLxvoBtecCGuoX9PgdtNUHrbNUqGx5kzX/X
	 jXWHeTCSg+8u0PS2v7VYs6Wj5JKQXfzV73hMQqppa1jYoKgW63GiRfXDBQznVlzlyY
	 EjaFLN0UCAgQVdpC01dQ9Jny1tvQwdGfgRFk94/FmP+dRHkrqORGkUSdW7qUyeCMRt
	 DotjxqiQ8GsDg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] can: bcm: use a private mutex instead of lock_sock()
Date: Tue, 15 Dec 2026 13:51:05 -0500
Message-ID: <20261215185035.1480825-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121532-moneyless-portly-5319@gregkh>
References: <2026121532-moneyless-portly-5319@gregkh>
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

[ Upstream commit bcea265a4c045c9119e5623d0959b27bb2a74340 ]

bcm_notify() takes lock_sock() of every CAN_BCM socket in the namespace
of a vanishing CAN device while holding RTNL. Any path that holds the
socket lock while accessing user space can therefore block RTNL. With
"can: bcm: copy the CAN frames outside of lock_sock()" the CAN frames
of bcm_sendmsg() are copied outside of the socket lock, but the generic
SOL_SOCKET options in sk_setsockopt() and sk_getsockopt() still access
user space under sockopt_lock_sock(), e.g. for SO_ATTACH_FILTER,
SO_LINGER or SO_TXTIME.

CAN_BCM only uses lock_sock() to serialize the binding and the bcm_op
lists. It does not use the socket backlog, as the BCM messages are
queued directly to the socket.

Replace lock_sock() with the mutex conf_lock in struct bcm_sock. The
generic socket options do not take this mutex, so they can not block
bcm_notify() anymore. No user space access happens while the mutex is
held. The memory allocations for the bcm_ops and the CAN receivers are
still done under the mutex, as they have been under lock_sock() before.

bcm_release() removes the procfs entry before taking the mutex, as
remove_proc_entry() waits for readers that may stall in their copy to
user space. The socket has already left the notifier list at this
point.

Fixes: ffd980f976e7 ("[CAN]: Add broadcast manager (bcm) protocol")
Cc: stable@vger.kernel.org # depends on "can: bcm: copy the CAN frames outside of lock_sock()"
Tested-by: Oliver Hartkopp <socketcan@hartkopp.net>
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261120-can-bcmlock-memcg-v7-5-f6b84f5257b1@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
[ sashal: Removed the outdated lock_sock() reference from the bcm_notify() comment. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/can/bcm.c | 36 +++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/net/can/bcm.c b/net/can/bcm.c
index 17a631d53086a..5e9e2c99773d8 100644
--- a/net/can/bcm.c
+++ b/net/can/bcm.c
@@ -141,6 +141,7 @@ struct bcm_sock {
 	unsigned long dropped_usr_msgs;
 	struct proc_dir_entry *bcm_proc_read;
 	char procname [32]; /* inode number in decimal with \0 */
+	struct mutex conf_lock; /* protects bind and the bcm_op lists */
 };
 
 static LIST_HEAD(bcm_notifier_list);
@@ -1618,8 +1619,8 @@ static int bcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	if ((size - MHSIZ) % cfsiz)
 		return -EINVAL;
 
-	/* Copy the CAN frames from user space before lock_sock(), so a
-	 * stalled copy can not block bcm_notify() waiting for lock_sock()
+	/* Copy the CAN frames from user space before taking bo->conf_lock, so a
+	 * stalled copy can not block bcm_notify() waiting for bo->conf_lock
 	 * under RTNL. Only the frames the opcode handler reads are copied.
 	 * The handlers keep their checks and read the frames from fmsg.
 	 */
@@ -1659,12 +1660,12 @@ static int bcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	kv.iov_len = flen;
 	iov_iter_kvec(&fmsg.msg_iter, ITER_SOURCE, &kv, 1, flen);
 
-	lock_sock(sk);
+	mutex_lock(&bo->conf_lock);
 
-	/* Re-validate under the socket lock: a concurrent bcm_notify()
+	/* Re-validate under bo->conf_lock: a concurrent bcm_notify()
 	 * may have unbound this socket (device removal) after the
 	 * lockless fast-path check above. bo->ifindex is only ever
-	 * mutated under lock_sock(), so reading it here - instead of
+	 * mutated under bo->conf_lock, so reading it here - instead of
 	 * before taking the lock - guarantees it can't be observed
 	 * torn against bo->bound.
 	 */
@@ -1764,7 +1765,7 @@ static int bcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	}
 
 out_release:
-	release_sock(sk);
+	mutex_unlock(&bo->conf_lock);
 out_free:
 	if (frames != &sframe)
 		kvfree(frames);
@@ -1788,7 +1789,7 @@ static void bcm_notify(struct bcm_sock *bo, unsigned long msg,
 	switch (msg) {
 
 	case NETDEV_UNREGISTER:
-		lock_sock(sk);
+		mutex_lock(&bo->conf_lock);
 
 		/* rx_ops: remove device specific receive entries */
 		list_for_each_entry(op, &bo->rx_ops, list) {
@@ -1822,17 +1823,13 @@ static void bcm_notify(struct bcm_sock *bo, unsigned long msg,
 				bo->bcm_proc_read = NULL;
 			}
 #endif
-			/* Paired with the lockless fast-path check in
-			 * bcm_sendmsg(); bo->ifindex itself is only ever
-			 * accessed under lock_sock() so it needs no
-			 * annotation.
-			 */
+			/* pairs with the lockless check in bcm_sendmsg() */
 			WRITE_ONCE(bo->bound, 0);
 			bo->ifindex = 0;
 			notify_enodev = 1;
 		}
 
-		release_sock(sk);
+		mutex_unlock(&bo->conf_lock);
 
 		if (notify_enodev) {
 			sk->sk_err = ENODEV;
@@ -1884,6 +1881,7 @@ static int bcm_init(struct sock *sk)
 	bo->ifindex          = 0;
 	bo->dropped_usr_msgs = 0;
 	bo->bcm_proc_read    = NULL;
+	mutex_init(&bo->conf_lock);
 
 	INIT_LIST_HEAD(&bo->tx_ops);
 	INIT_LIST_HEAD(&bo->rx_ops);
@@ -1923,15 +1921,14 @@ static int bcm_release(struct socket *sock)
 	list_del(&bo->notifier);
 	spin_unlock(&bcm_notifier_lock);
 
-	/* bcm_notify() can not access this socket anymore */
-	lock_sock(sk);
-
 #if IS_ENABLED(CONFIG_PROC_FS)
 	/* remove procfs entry */
 	if (net->can.bcmproc_dir && bo->bcm_proc_read)
 		remove_proc_entry(bo->procname, net->can.bcmproc_dir);
 #endif /* CONFIG_PROC_FS */
 
+	mutex_lock(&bo->conf_lock);
+
 	list_for_each_entry_safe(op, next, &bo->tx_ops, list) {
 		list_del_rcu(&op->list);
 		bcm_remove_op(op);
@@ -1966,10 +1963,11 @@ static int bcm_release(struct socket *sock)
 		bo->ifindex = 0;
 	}
 
+	mutex_unlock(&bo->conf_lock);
+
 	sock_orphan(sk);
 	sock->sk = NULL;
 
-	release_sock(sk);
 	sock_put(sk);
 
 	return 0;
@@ -1987,7 +1985,7 @@ static int bcm_connect(struct socket *sock, struct sockaddr *uaddr, int len,
 	if (len < BCM_MIN_NAMELEN)
 		return -EINVAL;
 
-	lock_sock(sk);
+	mutex_lock(&bo->conf_lock);
 
 	if (bo->bound) {
 		ret = -EISCONN;
@@ -2037,7 +2035,7 @@ static int bcm_connect(struct socket *sock, struct sockaddr *uaddr, int len,
 	WRITE_ONCE(bo->bound, 1);
 
 fail:
-	release_sock(sk);
+	mutex_unlock(&bo->conf_lock);
 
 	return ret;
 }
-- 
2.53.0

