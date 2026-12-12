Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067994;
	b=WFOz9VirCFmnGXR8/t2ce1N4ZWVEhxNh5EBN+GTI/UdBwmrzlpf6CkbfgKxY1Tu4MfG2
	 UvOJH229OM00laHKAKrRMWHrWrRF4f5Oe+jEOgL99ud4GcWHBdWxjxMH5Z/Hy3h6heAnI
	 UxmbbsrZl6YqH87gqZyesyZD7Hz4OsEIv0udZ2uufgkD64CdYtRhk5/u6hCU0U63WDJ5f
	 tG31189uQWQOdMyYSnIJKzpVOfoWysno3yjEbdrlf9BFbZ8CRd5/6VNzUXtHruDtHVSk8
	 rZuCyEb7965/mvtPypV5tfyA6c31KfpdoIYc9Jfcmc072dyBUG3No63BzOfKsoaLJyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067994;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SMckUd0q47Z0aR/AqvJXLKSoMfRAKm+I5jZ0IrSKDtk=;
	b=wldKPTs7gJTLK3dSmb1wrWFcRxRwfz+aT3R1rP02YB0u9VQuzDF8d0R4jTtWVbzMdSxM
	 +lhoZSU2T0If+hOWFayM9ig2hvwCwjlMh43UjdNs6R6Xnhjvr3oQvXmguREulCi+KjG94
	 /VrKNwXjaeie2NDZjPmKAWjTy9JKhYBVk9j5eKuqpHA/oeiMRJRMmQAJTZ41t/HnlLBhK
	 wHZ37/oLmwQtNC6eSMNKc1oYjkHAxqzjN4ZPnL+h7xhgmyozZmznR8DHwtyw/CANQXjXI
	 L/Mpfd/Jg5ZStiaTv45P825SFruGAbl2iGPD3xqddgITLPNY8QGgsd4DOssKGCuN0Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb0xQ3c0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2D0606A335;
	Sat, 12 Dec 2026 09:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb0xQ3c0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067994;
	b=edxvSLOSJS2iV+ZtmMcATA9W7J/nCi9cOBYpFtKzTsySDOKAhS2AXJTUyyHo0F51BpTY
	 GHhIxt78aJd4sXCj0aw2bV4GWQVf8hlgFeqqsd337lW0Ao0V2dqhVMN03N8vjaX/rc4nj
	 95ey1exbsXSrJjks2JkLqN6h9mSpASWPug7iFPS4PdTVwz8LkC2LHqPb4POKdZIxfxSrz
	 OfnjMdliFDV7JZXr3CFx6fWrYGBCz9Q/hq0YJqQiiemh7PjeeqjNczX2u5a0hS5YhAPZM
	 Hh09aMbEEfvdGPCb45GheQA78J54P8YRPiI5eiclx+CXEzXbuoTtSYXoH78JoIBXs0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067994;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SMckUd0q47Z0aR/AqvJXLKSoMfRAKm+I5jZ0IrSKDtk=;
	b=pxG/8ULRir50CPt46HehVSuCknSvqbizd7NIqAcumZDLy6TQsZy1XNWYGCOR9E6gUhVu
	 iKh/6Z8jLY1dI3qKJXaEHygP7+5EJ9FkyZgwXM232sgE5xrOWkbXVpgjHv0D85n4yRrDW
	 IoRtomGAeXPOHMq1Nb3vcO2Rfohma/m+blA5SVqRp2qgj4HpDeGsbnqGlcYe7gESWxoO3
	 MaMqRDZzPx77f+AnBtHZyDfy12HIyH/Xo0gbIerEKbLl1e3jQu9blTaK2zYzd0WSlTkKB
	 WYJjsb22ox6McTaM3q0dkYrmcOzDYzvmBj9VXaBpor9sO4/DGJ5Op+hx0jtDX5NTmGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2A8A1F01564;
	Sat, 12 Dec 2026 09:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067994;
	bh=SMckUd0q47Z0aR/AqvJXLKSoMfRAKm+I5jZ0IrSKDtk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Pb0xQ3c02V0swDb4QgB/ZugQU/0+SUM7lnm9ySguLyYcb1O+GSl3Bb1hi2Cft5Rvo
	 Py8ZaK4bwNtga7v2ivfTgSxwVA4pzrslOwJnEGr4FLk9qZs598gjjvx7OXr8y+PhWZ
	 3jcmgC3C+VjIFWcMQ+IuTj1cUthGLxlNTe9DxP8q4/m7cr99LposAap+1zoX0G12h8
	 sbE1/3t5mxyxhr2701pp9pTkBJlDALlVhODN9N46Ho4qb1Hd/IYgowJ5n6gppfd62t
	 dE7PS7cvCTQ1ohAeB7JgzvTx6R/NYaDtec5bXuwvQFRNDSrLEhso4MVGTk5HdVZq5E
	 IfHH0T3iQ3Tuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C71152DA6;
	Sat, 12 Dec 2026 09:33:13 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:33:11 +0100
Subject: [PATCH net 2/3] net: mctp: i2c: prevent freeing embedded
 unlock_marker skb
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
Message-Id: <20261212-net-mctp-i2c-v1-2-2519d7c1b93d@microsoft.com>
References: <20261212-net-mctp-i2c-v1-0-2519d7c1b93d@microsoft.com>
In-Reply-To: <20261212-net-mctp-i2c-v1-0-2519d7c1b93d@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>, Simon Horman <horms@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067992; l=4013;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=iSm3prNkmbsRZwF1W3Sj6ft8hdKF33aKHVqjQzJMBc8=;
 b=2vkJIfra47FuG1NTx0KignYTvh+hbSHRPq48pAPcva/nvrCm0I2HA6kwhBTi8nCYJVuWI1W4T
 ABKY0B3tdpUCEbrUdkHnvaD9+ZRlynq8hRZuk9ziZbr7Nkw0W2UNDPM
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

mctp_i2c_release_flow() enqueues the embedded struct sk_buff
midev->unlock_marker onto midev->tx_queue to signal mctp_i2c_tx_thread()
to drop the I2C bus lock. If mctp_i2c_tx_thread() exits via
kthread_should_stop() while midev->unlock_marker is queued on
midev->tx_queue (or if mctp_i2c_release_flow() races with netdev
unregistration before netdev_wait_allrefs_any()), mctp_i2c_midev_free()
calls skb_queue_purge(&midev->tx_queue), passing the embedded non-slab
unlock_marker to kfree_skb().

Gate enqueueing unlock_marker on !midev->tx_stopped under
midev->tx_queue.lock (using spin_lock_irqsave() for consistency with
other tx_queue.lock callers), and atomically set midev->tx_stopped,
unlink unlock_marker, and splice remaining real SKBs out of
midev->tx_queue under midev->tx_queue.lock in mctp_i2c_midev_free().

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5). Compile-tested (W=1) and tested
against net/mctp KUnit tests (CONFIG_MCTP_TEST=y) on net/main, and
reproduced on an unpatched baseline and verified on an integration
kernel under 2-SMP qemu-system-arm (-M ast2600-evb,
CONFIG_PROVE_LOCKING=y; no physical MCTP-over-I2C endpoint hardware
attached) using a loadable test module blocking i2c_algorithm.xfer on a
SOM flow packet, invoking release_flow() to queue midev->unlock_marker,
and calling i2c_unregister_device() (triggering "refcount_t: underflow;
use-after-free" in skb_queue_purge_reason() on the unpatched baseline).

Fixes: f5b8abf9fc3d ("mctp i2c: MCTP I2C binding driver")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i2c.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
index 023e2f103b8e..cb92562ff673 100644
--- a/drivers/net/mctp/mctp-i2c.c
+++ b/drivers/net/mctp/mctp-i2c.c
@@ -73,6 +73,8 @@ struct mctp_i2c_dev {
 
 	/* A fake entry in our tx queue to perform an unlock operation */
 	struct sk_buff unlock_marker;
+	/* Protected by tx_queue.lock */
+	bool tx_stopped;
 
 	/* Spinlock protects i2c_lock_count, release_count, allow_rx */
 	spinlock_t lock;
@@ -703,15 +705,21 @@ static void mctp_i2c_release_flow(struct mctp_dev *mdev,
 	spin_unlock_irqrestore(&midev->lock, flags);
 
 	if (queue_release) {
+		bool queued = false;
+
 		/* Ensure we have a release operation queued, through the fake
-		 * marker skb
+		 * marker skb, unless mctp_i2c_midev_free() already drained
+		 * tx_queue.
 		 */
-		spin_lock(&midev->tx_queue.lock);
-		if (!midev->unlock_marker.next)
+		spin_lock_irqsave(&midev->tx_queue.lock, flags);
+		if (!midev->tx_stopped && !midev->unlock_marker.next) {
 			__skb_queue_tail(&midev->tx_queue,
 					 &midev->unlock_marker);
-		spin_unlock(&midev->tx_queue.lock);
-		wake_up(&midev->tx_wq);
+			queued = true;
+		}
+		spin_unlock_irqrestore(&midev->tx_queue.lock, flags);
+		if (queued)
+			wake_up(&midev->tx_wq);
 	}
 }
 
@@ -792,6 +800,7 @@ static struct mctp_i2c_dev *mctp_i2c_midev_init(struct net_device *dev,
 static void mctp_i2c_midev_free(struct mctp_i2c_dev *midev)
 {
 	struct mctp_i2c_client *mcli = midev->client;
+	struct sk_buff_head purge_q;
 	unsigned long flags;
 
 	if (midev->tx_thread) {
@@ -814,7 +823,15 @@ static void mctp_i2c_midev_free(struct mctp_i2c_dev *midev)
 	}
 	spin_unlock_irqrestore(&mcli->sel_lock, flags);
 
-	skb_queue_purge(&midev->tx_queue);
+	__skb_queue_head_init(&purge_q);
+	spin_lock_irqsave(&midev->tx_queue.lock, flags);
+	midev->tx_stopped = true;
+	if (midev->unlock_marker.next)
+		__skb_unlink(&midev->unlock_marker, &midev->tx_queue);
+	skb_queue_splice_init(&midev->tx_queue, &purge_q);
+	spin_unlock_irqrestore(&midev->tx_queue.lock, flags);
+
+	__skb_queue_purge(&purge_q);
 	put_device(&midev->adapter->dev);
 	put_device(&mcli->client->dev);
 }

-- 
Git-157)


