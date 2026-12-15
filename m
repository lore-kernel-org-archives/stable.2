Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360739;
	b=D/xhMx6ju7ne2AlqSBwSUy25xf8xs6l8XhtCexmx/YsgRtF+0mqLxcaDUYunfL2FrppY
	 ES2kMdlhGR7gJLonPvf7kRuA6sCURR0Sf2Aex6S8LeUvlbPCaGbfuea7PdlJByVa1lRXv
	 keRIn1JS8Ct6gRGRu9MSYJjVQ3BXNqyozcGBowgj64INBEsGOejX5FGn/l+vf2m9Nla1s
	 MW+pWyRmjXJQ/Wd0DvLTFbjbaFpM+2TfjTtukjapLGMXa1XxKOTFkz1wMsntdCXBR4jKx
	 /CezVbFCE8anxrXzi0U0ugg1oTE2dqdFlNIOElDKujaDzJr9gRbtWZLkJohMeImOBAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C0RfPTjy+ju2ZEWPup4NE3SIp2RKUeI+BNzULVLbsXE=;
	b=Ih141lmc7xy/U1cU8MD5DKRHvAnZKGL7uhonPwXVIEHV5Vzb0tFUTnUgrcKa8ckFt9ZQ
	 WF61UjxQXjH3n2ZylaC37KT4CMtKr3AXOvF9ID1HA46wQoL3twj+VOWLxaWx6wPb7ryW7
	 GxSwlDUPMiIwjZ/ifzv25Ya67w+vaQ4bI1pxrIvX8egXiR5Gn7VJ4/DFL5ATi7/9RY3HP
	 1D+bop2WVxQUO8a/jJZtAHLwlAtFBLPms9ohIkIiMSzNEOquikqZvdpV5V+Aw7qNFyMKP
	 5VkfDbL+TarlLMGt7tbkHs7rOWBiSO7rrdgpBTmd1xVmO478l/jpFYa1amgTivCJmSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVyOBUDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E648606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVyOBUDa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ED401F01564;
	Tue, 15 Dec 2026 18:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360739;
	bh=C0RfPTjy+ju2ZEWPup4NE3SIp2RKUeI+BNzULVLbsXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PVyOBUDazUViGuv85gX20a+5HTNurkpDTNMO1jvXCgsf90kYwymFX66oMmY59kZFk
	 /HUlm67VZURa14KnmnIrn75l9AD39zwAUct/tFLwQhejp1jxRBdoGdKfamZ1se1Sv9
	 1qnlT2EjTXwUxXiER9V1YvvkcI48SxffBhg3/68S+SbCH4vJjwatANyaBz8Z7Uq46b
	 hjcTiChnPZ2XbT7c6zLTKNar3l6D0YKYzpiFb+LiBcDeJKLO0S/V3EQ1BnLFOPX5OE
	 XaAOP55F7u3QMpFYVTIMqLWo8ZwARC71wW0IXk674Xgzmmywsv6QsPmDg0xns6Os3c
	 YSmGkatbRxI2w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] can: bcm: do not remove the procfs entry in bcm_notify()
Date: Tue, 15 Dec 2026 13:52:16 -0500
Message-ID: <20261215185130.1474666-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215185130.1474666-1-sashal@kernel.org>
References: <2026121539-epilepsy-shredder-613e@gregkh>
 <20261215185130.1474666-1-sashal@kernel.org>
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

[ Upstream commit 2caf66eca1bcbe77e47cd52e183bc65c25fa93b7 ]

bcm_notify() removes the procfs entry of a CAN_BCM socket that is bound
to a vanishing CAN device with remove_proc_entry() while holding RTNL.
remove_proc_entry() waits for all running readers of this entry. A
reader of /proc/net/can-bcm/<inode> that stalls in its copy to user
space, e.g. on a FUSE backed mapping, therefore blocks RTNL on the
unregistration or namespace change of the bound CAN device.

The entry has been removed in bcm_notify() so that a later
bcm_connect() of the unbound socket can register it again without a
"proc_dir_entry already registered" warning.

The CAN_BCM socket itself stays usable after a NETDEV_UNREGISTER:
bcm_notify() only unbinds it and reports ENODEV, so the application can
connect() the socket again, e.g. to a re-created CAN device. The name
of the procfs entry is the inode number of the socket, which does not
change until the socket is closed.

Keep the procfs entry until bcm_release() instead, which removes it
after the socket has left the notifier list and without holding RTNL.
bcm_connect() only creates the entry, if it does not exist yet.
bcm_proc_show() reports an unbound socket as "unbound" instead of
showing the cleared ifindex as "any".

As bcm_proc_show() can now run while the socket is bound or unbound, it
reads bo->ifindex locklessly with READ_ONCE() and the writers use
WRITE_ONCE(). The NETDEV_DOWN handling in bcm_notify(), which runs
without lock_sock(), reads bo->bound and bo->ifindex with READ_ONCE()
as well. bo->ifindex is still only modified under lock_sock(). A
concurrent bind or unbind may show an intermediate state in the procfs
output, which is acceptable for this debug information.

Fixes: 76fe372ccb81 ("can: bcm: Remove proc entry when dev is unregistered.")
Cc: stable@vger.kernel.org
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261120-can-bcmlock-memcg-v7-2-f6b84f5257b1@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/can/bcm.c | 33 +++++++++++++++------------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/net/can/bcm.c b/net/can/bcm.c
index 7114210a7c30f..dc9e2890490ac 100644
--- a/net/can/bcm.c
+++ b/net/can/bcm.c
@@ -220,11 +220,16 @@ static int bcm_proc_show(struct seq_file *m, void *v)
 	struct net *net = m->private;
 	struct sock *sk = (struct sock *)pde_data(m->file->f_inode);
 	struct bcm_sock *bo = bcm_sk(sk);
+	int ifindex = READ_ONCE(bo->ifindex);
 	struct bcm_op *op;
 
 	seq_printf(m, ">>> sock inode %s", bo->procname);
 	seq_printf(m, " / dropped %lu", bo->dropped_usr_msgs);
-	seq_printf(m, " / bound %s", bcm_proc_getifname(net, ifname, bo->ifindex));
+	if (READ_ONCE(bo->bound))
+		seq_printf(m, " / bound %s",
+			   bcm_proc_getifname(net, ifname, ifindex));
+	else
+		seq_puts(m, " / unbound");
 	seq_printf(m, " <<<\n");
 
 	rcu_read_lock();
@@ -1867,19 +1872,9 @@ static void bcm_notify(struct bcm_sock *bo, unsigned long msg,
 
 		/* remove device reference, if this is our bound device */
 		if (bo->bound && bo->ifindex == dev->ifindex) {
-#if IS_ENABLED(CONFIG_PROC_FS)
-			if (sock_net(sk)->can.bcmproc_dir && bo->bcm_proc_read) {
-				remove_proc_entry(bo->procname, sock_net(sk)->can.bcmproc_dir);
-				bo->bcm_proc_read = NULL;
-			}
-#endif
-			/* Paired with the lockless fast-path check in
-			 * bcm_sendmsg(); bo->ifindex itself is only ever
-			 * accessed under lock_sock() so it needs no
-			 * annotation.
-			 */
+			/* pairs with the lockless check in bcm_sendmsg() */
 			WRITE_ONCE(bo->bound, 0);
-			bo->ifindex = 0;
+			WRITE_ONCE(bo->ifindex, 0);
 			notify_enodev = 1;
 		}
 
@@ -1893,7 +1888,8 @@ static void bcm_notify(struct bcm_sock *bo, unsigned long msg,
 		break;
 
 	case NETDEV_DOWN:
-		if (bo->bound && bo->ifindex == dev->ifindex) {
+		if (READ_ONCE(bo->bound) &&
+		    READ_ONCE(bo->ifindex) == dev->ifindex) {
 			sk->sk_err = ENETDOWN;
 			if (!sock_flag(sk, SOCK_DEAD))
 				sk_error_report(sk);
@@ -2014,7 +2010,7 @@ static int bcm_release(struct socket *sock)
 	/* remove device reference */
 	if (bo->bound) {
 		WRITE_ONCE(bo->bound, 0);
-		bo->ifindex = 0;
+		WRITE_ONCE(bo->ifindex, 0);
 	}
 
 	mutex_unlock(&bo->conf_lock);
@@ -2062,16 +2058,17 @@ static int bcm_connect(struct socket *sock, struct sockaddr_unsized *uaddr, int
 			goto fail;
 		}
 
-		bo->ifindex = dev->ifindex;
+		WRITE_ONCE(bo->ifindex, dev->ifindex);
 		dev_put(dev);
 
 	} else {
 		/* no interface reference for ifindex = 0 ('any' CAN device) */
-		bo->ifindex = 0;
+		WRITE_ONCE(bo->ifindex, 0);
 	}
 
 #if IS_ENABLED(CONFIG_PROC_FS)
-	if (net->can.bcmproc_dir) {
+	/* create the procfs entry once, it is removed in bcm_release() */
+	if (net->can.bcmproc_dir && !bo->bcm_proc_read) {
 		/* use unique socket inode number as filename */
 		snprintf(bo->procname, sizeof(bo->procname),
 			 "%llu", sock_i_ino(sk));
-- 
2.53.0

