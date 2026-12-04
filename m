Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410216;
	b=k5oshXi0O1YeesVg1tQ+bduvLM/X7f8NY/NVlYta+lyFxsqvIfG5TDAOpu3ti4Tj5QRn
	 lQiR68II/QUUPaVJSTAnO6ejBaRAnuLa7YLbIUZbacBFNIFsFL8eP7e5utvR3tPvtEwtD
	 JW18Wyy5BseCMQkNYyJiEzapmnmw7iQRRGYdXF4XjWF7ngxNYLKKHAFwak7o56WIGxwwq
	 busYGeDVtSyxQzC5SKugBD49JUF+T2F/WWU3LkVd8VbFa6NfXSVK/dTQb4g9bKkyBXkLb
	 vodRonoP0JmWvNXV8AkhSZdCBspsL+MFYLVPxg0GINUmQ0Bz0Kz3aUvbVbvkLe0pFlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410216;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FfRI3pEfXkPYHhxJC74B68Ulvx6r+ZLGvKpMMJ6hODM=;
	b=l7CREFpeEmLOqOuMJ7WZYFDrsFoWemjZFlM2CJiu6IIccRH4z1R/qPyE2z2SKQQrfbFe
	 3IlVae92zHkzp7r8GVeTYrWWE9ZSwxlYqL8SJezMWkdtb2DfXZU16nEie4/0ZRkTm0ns2
	 YNh6LeJdIgIVPxiTpbXyTWqYUAHg11bkuNfo5DGCrN9byDvaeeaXH2NwzI9dSThBuQs7Z
	 CN4O871C5ehLQbpXgwOGs4w9MU5AyA025oy1eAtSnteAVsTM/4ft9gZU+UIVQ2zO5uxiv
	 nz0pem89L4erHrZG/hmNhdVdqe7CH4uDwxJ7qpgnK52UFzBXrJ7OjHPUZ1Jiipl+oDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHNeYEXZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BC2606A335;
	Fri,  4 Dec 2026 18:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHNeYEXZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796410215;
	b=doJBhvkF3pcrUzWC3okxlf6dVyGHqNri2+rZdEldGFr3eb5lYwHe5dCB0THF8rdTACLi
	 TMnmTirdU9wEvEMyT+6W2u8VjBFWWO7ftT3o8/eoiQ514rY2jTg89oaknpR3VqGwsc8Al
	 IXNC7L2pn0YneQQe3zvKHJ8JX3UqdRuJWuSOisnItjPRGfAecv91f0FkniMVRqNnzyH2c
	 WRxMEacnLQ1NfwA0xhQdvlSHilQMaoeSVMnZKhpC4Mf0eYWqQKFsmovfJwRca4EShkarC
	 4Y34MnH17rmfXIo9K2wlyQtlajUD5H4hYz004IKFQ+6Lx/DGy9mJ5S7wKpzfdUbKcog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796410215;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FfRI3pEfXkPYHhxJC74B68Ulvx6r+ZLGvKpMMJ6hODM=;
	b=z3jm01qinCKOUS2WSDFzv3kroQVvJE5IzmkIaUtm9g19xoPTTQffeLHFu1mGf3KVYICk
	 /pXscUTIjCxSoIGTmgzcOzUv53gmYSyMl4s/OqvyD4pPKpwyRtGM9mv+4k8WjbW9RtSCv
	 choAYlxeZr9CtCu9LCrpw0cNL5ZuJ2dF3UjZzxWUdeuFXECG5fVcLqBEtLq4JKz+rTQpZ
	 hwVh1djYVvT2VtUklpqeNqHsDx4e8gWLWaAYMwZreciSAW0+bSpIW2m+2ZzH/4+KUTNjs
	 Q5pJONftqWbg0atgEYBaQN3Uebwyi1wleIbNxzR0j2EM27gAknnvjHhP7ExQ25Kb1zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B1301F00936;
	Fri,  4 Dec 2026 18:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796410215;
	bh=FfRI3pEfXkPYHhxJC74B68Ulvx6r+ZLGvKpMMJ6hODM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dHNeYEXZFVrqiLs83bbznIukFKmiz/j8kMFTETX64CkNGXF3wCELqhugQeVoGdTJ9
	 lthqgteBuo1vHXyxDDjZUXcp2VVS64re4l1etTR4CQ6kIVOMELcUjwboPOeg7Tsrzi
	 90regzH5K2qrL1jSwSVWmB7BJAUO1gE3LyR8Mw67LddW0wi9+7wyoecoct7SmypvW+
	 cA6bzFSwo5v3jAe2N3mTsXMeZrqKEsrDKE1DGsk4u+QKM5ANZiAe6HGdLLdBjD3sjX
	 hxlHUKVs5l3q/+4vvsKwQQ0ZiYE0aJHblhI9o65gy+2Ptc9P4HuGqYVKhj/iagKUTq
	 WwzA04J/QExgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9ECD44DC26;
	Fri,  4 Dec 2026 18:50:14 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 04 Dec 2026 18:48:08 +0000
Subject: [PATCH 6.6.y] wireguard: device: use exit_rtnl callback instead of
 manual rtnl_lock in pre_exit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-wg-exitrtnl-66-v1-1-3cd293142574@certik.com>
X-B4-Tracking: v=1; b=H4sIAOcKE2sC/1WNwQ6CMBBEf4Xs2cXSkD34K8ZDWxZYQ1rTFsUQ/
 t1WTx7nZebNDomjcIJLs0PkpyQJvoTu1ICbjZ8YZSgZtNLUadXja0LeJMfsFyRCYqOVsqPtrYY
 yekQeZfsKr0AttW+4/XBa7Z1drrJatCYx2mi8mytK7IccwoKVn/9P4Dg+td5/sagAAAA=
X-Change-ID: 20261204-wg-exitrtnl-66-6ea200bfb4b2
To: stable@vger.kernel.org
Cc: Shardul Bankar <shardul.b@mpiricsoftware.com>, Jason@zx2c4.com, 
 Jakub Kicinski <kuba@kernel.org>, wireguard@lists.zx2c4.com, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796410087; l=4092;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=QuEYMQyrlf7ecL6+AwtfoUAU6uP6sRPGKKodzgG3ei8=;
 b=NBXMcezb3viW4d/shV2FU8B9Mz3gKjK8a/2DI46Gf3wqHn2MgKmw7XzUa0/b1TZycJ+/W00j9
 G1uwA3l+qJ9AKrT/8UqFyAXJiXbUIysG89KzgXY4iRPkWmE3FzIsRWN
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Shardul Bankar <shardul.b@mpiricsoftware.com>

commit 60a25ef8dacb3566b1a8c4de00572a498e2a3bf9 upstream.

wg_netns_pre_exit() manually acquires rtnl_lock() inside the
pernet .pre_exit callback.  This causes a hung task when another
thread holds rtnl_mutex - the cleanup_net workqueue (or the
setup_net failure rollback path) blocks indefinitely in
wg_netns_pre_exit() waiting to acquire the lock.

Convert to .exit_rtnl, introduced in commit 7a60d91c690b ("net:
Add ->exit_rtnl() hook to struct pernet_operations."), where the
framework already holds RTNL and batches all callbacks under a
single rtnl_lock()/rtnl_unlock() pair, eliminating the contention
window.

The rcu_assign_pointer(wg->creating_net, NULL) is safe to move
from .pre_exit to .exit_rtnl (which runs after synchronize_rcu())
because all RCU readers of creating_net either use maybe_get_net()
- which returns NULL for a dying namespace with zero refcount - or
access net->user_ns which remains valid throughout the entire
ops_undo_list sequence.

Reported-by: syzbot+f2fbf7478a35a94c8b7c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?id=cb64c22a492202ca929e18262fdb8cb89e635c70
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
[ Jason: added __net_exit and __read_mostly annotations that were missing. ]
Fixes: 900575aa33a3 ("wireguard: device: avoid circular netns references")
Cc: stable@vger.kernel.org
Signed-off-by: Jason A. Donenfeld <Jason@zx2c4.com>
Link: https://patch.msgid.link/20260414153944.2742252-5-Jason@zx2c4.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: use the existing exit_batch_rtnl hook ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.12.y and 6.18.y already have this fix. 6.6.y has no exit_rtnl
pernet hook, so the cleanup runs from the existing exit_batch_rtnl
hook, which also runs after synchronize_rcu() with RTNL held, once
per namespace in the batch.

Tested on v6.6.163:
- x86_64 W=1 build of drivers/net/wireguard/device.o, base vs
  patched, no new warnings
- booted base and patched kernels under QEMU/KVM: the WireGuard
  built-in self-tests pass, and tracing shows the new hook running
  from cleanup_net() when a namespace that created a WireGuard
  device exits. I didn't run tools/testing/selftests/wireguard/
  netns.sh, and I don't have a reproducer for the RTNL hang itself.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/net/wireguard/device.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index deb9636b0ecf..8e259385258d 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -413,12 +413,11 @@ static struct rtnl_link_ops link_ops __read_mostly = {
 	.newlink		= wg_newlink,
 };
 
-static void wg_netns_pre_exit(struct net *net)
+static void __net_exit wg_netns_exit_rtnl(struct net *net)
 {
 	struct wg_device *wg;
 	struct wg_peer *peer;
 
-	rtnl_lock();
 	list_for_each_entry(wg, &device_list, device_list) {
 		if (rcu_access_pointer(wg->creating_net) == net) {
 			pr_debug("%s: Creating namespace exiting\n", wg->dev->name);
@@ -431,11 +430,19 @@ static void wg_netns_pre_exit(struct net *net)
 			mutex_unlock(&wg->device_update_lock);
 		}
 	}
-	rtnl_unlock();
 }
 
-static struct pernet_operations pernet_ops = {
-	.pre_exit = wg_netns_pre_exit
+static void __net_exit wg_netns_exit_batch_rtnl(struct list_head *net_exit_list,
+						struct list_head *dev_kill_list)
+{
+	struct net *net;
+
+	list_for_each_entry(net, net_exit_list, exit_list)
+		wg_netns_exit_rtnl(net);
+}
+
+static struct pernet_operations pernet_ops __read_mostly = {
+	.exit_batch_rtnl = wg_netns_exit_batch_rtnl
 };
 
 int __init wg_device_init(void)

---
base-commit: e2bb30811e063ce0db964484357973b855b06572
change-id: 20261204-wg-exitrtnl-66-6ea200bfb4b2

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


