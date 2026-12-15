Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360965;
	b=aBiDEBGsyQn9L8+gsZlY+RQU9BI8E6YiDg1s21K1jVl8R7FrQLTf7qn/6t9glPuQYbmC
	 uGJScCLG0Udk+jist8uYxRgUQJQgvu5hTrWv+FYDLapKnfuCzbg8+bnvkSlPZUEHidSqP
	 oYqzzgXpIxIKiDSp9sEIOYj+Le8HVcGbOjxrsiGDJ90U/w6ruxE7W4ff1S95E9cDqekd2
	 V/5yM30DrRi05A/RLeD4cKJB1vQnm4644zIeZuLyzj/2WSOaVme98gscupqkwiVvOe0Cw
	 PuofTUM2hXpBUqEMLd6rukcGkIAmVZJ/PJbcM94FtUs9oJJNGLRtQhrSO1H7Ku8yE8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PkwfeT64PH+JZEoL9Tw//fOig/ncIUtjUZOyXI+XUeE=;
	b=5T1jM49uW2IZOM086xQpOqsi/ufkj07lcK/+71O03Y9vgel3IA9ABHLCQDRkXs3+X2xY
	 rK9Ys4fjmZ+4X4ev2+9meZGYS7F+I2qkMfFCZS8TbUHRud5nHcOFI35YxtBkVinWwXQeD
	 60aND4OVZOz6C3p3e+H0/MJfwVt65BjSCcoQn8f0FsIaTKOQXRc8SCwLmJUKnZy+pAAZ7
	 4e2bx/hTH1lFE30L0GP7tKuTVIQlM/VcG7FZJcFux8FVRpX9nBn9piBdxHdgmfVriE/vF
	 fbBELTFcUcLN2nwyDQS6ty9/S9XVBY7IWLHWUkMl/zPFJjP2vPdslczTfxJ5+xt7N1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lr64ID8Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8568606A32C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lr64ID8Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102421F01567;
	Tue, 15 Dec 2026 18:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360965;
	bh=PkwfeT64PH+JZEoL9Tw//fOig/ncIUtjUZOyXI+XUeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lr64ID8ZES4jJA4HiojEOjNruMoO3Zy+QRjwLezqzQFEaVASeWWV2djMazgKfZJTj
	 IV2ooiWeV1ttenlvKHyDdBoU+tKGglSqQqg4SdF4OBNFojM338ZsYVhYSBTQX+Knax
	 VM9AHDZ7fIJ7tzBISfcuTsfPpid3cAajAOMGC2ualU/ziWjin8x9ravoyKY9JGDq5i
	 +TASOwrkYXaTy34OFqRuXK5c7+Y5NJRGu6wQn+tmH+acOV7Vg+DyUWryAs60MsfkQF
	 OYrnxvG/1AxBCvFcnIyIBSfzNBlcfpCmO2bZI7zyLshKwZ/ovkxo0bpWkdcOR6lk2q
	 mlAArtf0VDCnQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] can: bcm: do not remove the procfs entry in bcm_notify()
Date: Tue, 15 Dec 2026 13:56:04 -0500
Message-ID: <20261215185529.1507899-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121540-yearly-tank-7fb7@gregkh>
References: <2026121540-yearly-tank-7fb7@gregkh>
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
[ sashal: Kept the existing sprintf() with %lu to match the return type of sock_i_ino(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/can/bcm.c | 33 +++++++++++++++------------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/net/can/bcm.c b/net/can/bcm.c
index 9b41ae181a130..6a1e70a72e7ff 100644
--- a/net/can/bcm.c
+++ b/net/can/bcm.c
@@ -218,13 +218,18 @@ static int bcm_proc_show(struct seq_file *m, void *v)
 	struct net *net = m->private;
 	struct sock *sk = (struct sock *)pde_data(m->file->f_inode);
 	struct bcm_sock *bo = bcm_sk(sk);
+	int ifindex = READ_ONCE(bo->ifindex);
 	struct bcm_op *op;
 
 	seq_printf(m, ">>> socket %pK", sk->sk_socket);
 	seq_printf(m, " / sk %pK", sk);
 	seq_printf(m, " / bo %pK", bo);
 	seq_printf(m, " / dropped %lu", bo->dropped_usr_msgs);
-	seq_printf(m, " / bound %s", bcm_proc_getifname(net, ifname, bo->ifindex));
+	if (READ_ONCE(bo->bound))
+		seq_printf(m, " / bound %s",
+			   bcm_proc_getifname(net, ifname, ifindex));
+	else
+		seq_puts(m, " / unbound");
 	seq_printf(m, " <<<\n");
 
 	rcu_read_lock();
@@ -1855,19 +1860,9 @@ static void bcm_notify(struct bcm_sock *bo, unsigned long msg,
 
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
 
@@ -1881,7 +1876,8 @@ static void bcm_notify(struct bcm_sock *bo, unsigned long msg,
 		break;
 
 	case NETDEV_DOWN:
-		if (bo->bound && bo->ifindex == dev->ifindex) {
+		if (READ_ONCE(bo->bound) &&
+		    READ_ONCE(bo->ifindex) == dev->ifindex) {
 			sk->sk_err = ENETDOWN;
 			if (!sock_flag(sk, SOCK_DEAD))
 				sk_error_report(sk);
@@ -2002,7 +1998,7 @@ static int bcm_release(struct socket *sock)
 	/* remove device reference */
 	if (bo->bound) {
 		WRITE_ONCE(bo->bound, 0);
-		bo->ifindex = 0;
+		WRITE_ONCE(bo->ifindex, 0);
 	}
 
 	mutex_unlock(&bo->conf_lock);
@@ -2050,16 +2046,17 @@ static int bcm_connect(struct socket *sock, struct sockaddr *uaddr, int len,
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
 		/* unique socket address as filename */
 		sprintf(bo->procname, "%lu", sock_i_ino(sk));
 		bo->bcm_proc_read = proc_create_net_single(bo->procname, 0644,
-- 
2.53.0

