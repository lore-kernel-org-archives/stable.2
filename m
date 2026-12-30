Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619373;
	b=GZs/7Lt4zOfzuq8u0PRzPJdlWtEsFRtSiAAF62LiLeMf4fofmeOzPjNZ90n2mcJMo/W+
	 ImGyIeGBJsw6GkEpZsnkCHQLSwrNBozI0LY391XqdLxRFFfbcUszaOm6v5jDd/dhGMrmt
	 3nWhSQKzdQXcJiNn8wRPuhmAHSbRqVeNQc/1RvKPdZotuoCiSUKKTC4l2x3xVGTs4Hfgt
	 nhwsGufKJnAFDNmxSVntzAczMU8LvZ9g3WGHc6IwceW1hehoOTODI91yGL0yYtURpgkm1
	 LAqcqpbvF8cwUYJ41iWPCw2LtsL/PnwIe2+FiZknbcsth5foQdoGfEtgRSmAUEwu5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
	b=Px4BIY0FA09KZGWNSCL8CpsXK5iEMDtQspCnWjSndGW9d7kJ6JQRDdd4dLkBaQUjCciU
	 hahsxokalMfq2QVdc4CvplLces6UisDkdZrS0mfGHMPNwvq/aWNP1m0oqY540H2OiE7SS
	 Xu+c1eajFVg3IdKgyLpyoTGYY07VnHryROzaFeA4CL2Bn7Z6vMCaUrgE/TaX3rSgbGvTG
	 urJj8CabgUaberMndDrihm9KfXPnEo1n6vv/FxvrF0iyfHDMJjmGpupNRltsXx/Swl0MG
	 LCy0HvJiczFIxza++TuCvfG+6DSeHkohoAzMXnwAcOyyV6KPHJm4zhmFn7oih7LhS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/Lq/vkf";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9AA606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/Lq/vkf
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so3226623a91.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619372; x=1799224172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
        b=y/Lq/vkf2uuB2/4QPuNkfPsu73bFyvTJgxiXm4Ed0mhWwe7ZXj84rw5auFBZjClu38
         6NbPC5EQVjb2H8Vf3XYQI4tjXrGlIHTmaPBRw2vUPF0euJi0lhQcez4D2K1/pbKgICoX
         7L9B2J55vM0hWC5rl0E5TxdD19kZXbqE/3Rb2n9nXR8tGeP1Ht2L5HWN3d3cuxJCpG0M
         SlPU5VL8pYvi3tA0GuDyPSUI6JaJTLCBefX1WXzIHmTBI37F46ObC3E6BhVpIKyZb6pY
         h56wUy9DqZyG3cVJEoxMfoitxsZji9lGY/kKw2Og6XIugM8Bt5p3CBI2PsedihakzaxC
         pEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619372; x=1799224172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZjhVRrvdQ0WYGZ5YUZkRV1NPGrBKHDgHJnzgOw9t3I=;
        b=nPjjXryjMZf67jt3VwScupwDlrajkaW/Az9x9fxZsSp6hBOxsklr/9mM9ygEQWvSkX
         b2Yl5v56UnoI22etOQJBv1Hl7ODvGwj15nYOC8bicH5CW+jdduroBZszy664yYISAF5T
         y5P9mwawq/7zkN9Ek5gXBu8SPGuLPHaT+DvR6BAtup3BCLxXesyLjah+WJPk8b75q8Hg
         2LAYaUuYO+QWVgTGNz99vhy5EgCWf7WT7QS2PdD2u6OEfrud+mZln/f1JSFWuaAB7yoC
         MCHCLVPclLP+NBGQHJSf9fxLty0HAGjzK7+6dkl5TXpQAG94/asy52LXayAzjepM52Ee
         A+RQ==
X-Forwarded-Encrypted: i=1; AL+hErE4x3EW4mBiLBTh93uS+dWQxjOxNytH58oXPQWqvLovAC6Pnb5mcds1r4iIxp14b6xPsLoLQXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvYMzv+ziPQp2+7hAne6wO1R3n6WpdSaG887WdehxO0dqhi2VB
	12BzQA/rHMk+Gg0P8O9OKCkurKWz2h/TiR0Q2voX/fHO7Zey/SuXM61lae9uaFYrzr8=
X-Gm-Gg: AZFdTZdDar4DHYVKvYVxS1OEQTX1pMHAIEislz1Gn9RLhluPiv18Am0tsGIZxd2sNgZ
	7uvZz0WBgHAgFmNtuVmqzFo+kfoLFJ6UTr08kVauVfsHn0l9+uAQAksf6xFXM+8s76LqXar04lX
	bMfzpZeXcuWUK89c7Tsrst2vGKr7lkHUlSUpHG2J9c6rfVDBIg5U9BlLgxNWwmZ4gxFeNj2Hecu
	r7BXqK5jZ3TGcRq9UZOfRdoKFoJnGR1KfqZveKNKVKCJdKmKzrIQdQ0a5L0ZxUGm9aRhlKQSCR5
	gwKTjb2r+cismoCP4ChsuAEhbiZGp013s42FWGss8UWRI9dgZ0Vqgcldim/vXQLJgULnSjsziNJ
	DCZwfecAPcIVC0PhBPwDMCczSLANdg/oOy5tXGR0HSi/wet5efy4NQJJYaHqPTr5RlKgpLZ5CWm
	d6ugTwv1n0+1F60ajpbBBKKgKhlzxbGd5xeYU2CWyxj6enoFWZkoLvz2Ao43hoUpfgeD2JjAU/2
	WrPQv+2VR3oJ4S+PrubrPJCc7ZVz0cLUaUZ63GDrpS+tYV/EM7cpDOcZisSlyMaTP84IWMatT72
	HUd6KVFePmdl3X4rqF/LGzvCehBEsjeDy/H53RXmlpCXsMvveX+WjvC104VhlUIvxH6FmOumAno
	bGnbHgidD
X-Received: by 2002:a17:90a:d2d0:b0:3bc:74d:bab5 with SMTP id 98e67ed59e1d1-3bc074dbc70mr13989137a91.60.1798619371480;
        Wed, 30 Dec 2026 00:29:31 -0800 (PST)
Received: from localhost.localdomain ([182.69.132.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm42059416a91.13.2026.12.30.00.29.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:29:31 -0800 (PST)
From: Arnav Garg <gargarnav2007@gmail.com>
To: sgarzare@osdev.it,
	bobbyeshleman@meta.com
Cc: mhal@rbox.co,
	decui@microsoft.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stable@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-hyperv@vger.kernel.org
Subject: [PATCH net] vsock: drop the transport of a failed connect() in listen()
Date: Wed, 30 Dec 2026 13:59:15 +0530
Message-ID: <20261230082915.47911-1-gargarnav2007@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
its transport. listen() is fine with that, so you can end up with a
listener that has vsk->transport and vsk->trans set.

The virtio receive path doesn't expect that. It skips the transport check
for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
struct hvsock, so a loopback connection to the listener takes tx_lock on
top of hvsock::vm_srv_id. That starts with the local port, so the lock
looks taken and the CPU gets stuck. Any local user can hang the guest.

Drop the old transport in listen(), same as connect() already does when it
switches to a different one. listen() after a failed connect() still works.

Fixes: c0cfa2d8a788 ("vsock: add multi-transports support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Arnav Garg <gargarnav2007@gmail.com>
---
I hit this on a plain Ubuntu 24.04 VM on Azure (7.0.0-1027-azure). One CPU
gets stuck in __pv_queued_spin_lock_slowpath(), under
virtio_transport_recv_pkt(), and about 30 seconds later the VM is off the
network. hv_sock and vsock_loopback weren't loaded beforehand, opening an
AF_VSOCK socket as a normal user pulled both in.

I haven't run the fix on Hyper-V yet, only on mainline, with a small fake
G2H transport that copies struct hvsock and hv_sock's init/connect. The
crash is gone there, vsock_test over loopback gives the same results as
before, and KASAN and lockdep are quiet. VMCI looks like it has the same
problem, but that's just from reading the code.

Michal's "vsock: enforce no-transport invariant for TCP_LISTEN sockets"
from September would have closed this too. This one is smaller, and doesn't
break listen() after a failed connect().

I used Claude for a lot of this (finding it, the patch, testing). I have a
reproducer and will send it to the maintainers off-list.

 net/vmw_vsock/af_vsock.c | 51 +++++++++++++++++++++++++---------------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 4d37980..6455707 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -575,6 +575,27 @@ static void vsock_deassign_transport(struct vsock_sock *vsk)
 	vsk->transport = NULL;
 }
 
+/* Drop the transport left by an earlier connect() so the socket can be reused.
+ * The binding is kept. Must be called with the sock lock held.
+ */
+static void vsock_drop_transport(struct vsock_sock *vsk)
+{
+	struct sock *sk = sk_vsock(vsk);
+
+	if (!vsk->transport)
+		return;
+
+	vsk->transport->release(vsk);
+	vsock_deassign_transport(vsk);
+
+	/* transport's release() and destruct() can touch some socket state,
+	 * let's reset these fields to have a clean state.
+	 */
+	sock_reset_flag(sk, SOCK_DONE);
+	sk->sk_state = TCP_CLOSE;
+	WRITE_ONCE(vsk->peer_shutdown, 0);
+}
+
 /* Assign a transport to a socket and call the .init transport callback.
  *
  * Note: for connection oriented socket this must be called when vsk->remote_addr
@@ -663,25 +684,11 @@ int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk)
 	 */
 	mutex_unlock(&vsock_register_mutex);
 
-	if (vsk->transport) {
-		/* transport->release() must be called with sock lock acquired.
-		 * This path can only be taken during vsock_connect(), where we
-		 * have already held the sock lock. In the other cases, this
-		 * function is called on a new socket which is not assigned to
-		 * any transport.
-		 */
-		vsk->transport->release(vsk);
-		vsock_deassign_transport(vsk);
-
-		/* transport's release() and destruct() can touch some socket
-		 * state, since we are reassigning the socket to a new transport
-		 * during vsock_connect(), let's reset these fields to have a
-		 * clean state.
-		 */
-		sock_reset_flag(sk, SOCK_DONE);
-		sk->sk_state = TCP_CLOSE;
-		WRITE_ONCE(vsk->peer_shutdown, 0);
-	}
+	/* This path can only be taken during vsock_connect(), where we have
+	 * already held the sock lock. In the other cases, this function is
+	 * called on a new socket which is not assigned to any transport.
+	 */
+	vsock_drop_transport(vsk);
 
 	if (sk->sk_type == SOCK_SEQPACKET) {
 		if (!new_transport->seqpacket_allow ||
@@ -1994,6 +2001,12 @@ static int vsock_listen(struct socket *sock, int backlog)
 		goto out;
 	}
 
+	/* A failed connect() leaves its transport assigned. Listeners must not
+	 * have one: packets for them can arrive from any transport, which would
+	 * then misinterpret vsk->trans.
+	 */
+	vsock_drop_transport(vsk);
+
 	sk->sk_max_ack_backlog = backlog;
 	sk->sk_state = TCP_LISTEN;
 
-- 
2.50.1 (Apple Git-155)

