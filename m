Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760483;
	b=ftIsf2d2NJDewpr0qRO0b8KuHgud/ZRfT5izk7Tp3AcvV+QNlVaDmUGU5OXi9dvrQ4EZ
	 54iMskD4qtmMErDBAvSVc8IKBxovpt/ZG3H5cL/eiOXxsiWk+Sk1+EUk7y7RSpv+KyUpZ
	 gwTL/8nmd1Cn5Ixj8dhXQG+hD3A0ZK5zPIIosCyUpQ7th7HCK2lH1phUveK/pN+RDPaXC
	 0kx2Er03qJ0NDKIy4i/qyQwv62zVNy9h1o79DFfb7z5mk0Ka+U8hlmw7FTsPozu7AFx0P
	 RAhzH0/L+h+ne8CNHN265VXMIHqiEwyGv0J6YpOgtLVLzRzEy2KPBM60pLEqjWnUT2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LXuk1wPDxY1/fRQgmceoWuAVGlUYMzCwC5vbkMoGcOY=;
	b=GUeNxrxEVFtPgb2wXIaKZiAElUQBwwEsBM0YifiDVsxfvCxu07M5hP0Ddr+LM2vayOlx
	 vDdmh03aBvrPrtqjL8Y+ZOUq+vuYR7cwApg71mDPEq6bx/K/7MCx8SnDOraQYEv/J37CY
	 MwGfGl1IbVH5Wqx13sveMEuyapGoiJJjmNUCKP+YUcr20u5uB8Tk4vRfkwtutDPxT1wLa
	 jJfS0kjrz0p1EqDU5s5egGSoIaJG2wcMV3T8AJajAulj8MrzLUdl0WiiOGY2kLtRGcU20
	 rOmD5m8oDZD71Ehwp1CaOiDA7MIeQcW93NhrUulOs73xkYHectCmiobJ5Qa8jegF9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BUJxc9N3;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A590606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A590606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BUJxc9N3
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0717e54b0so2265505ad.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760483; x=1797365283; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXuk1wPDxY1/fRQgmceoWuAVGlUYMzCwC5vbkMoGcOY=;
        b=BUJxc9N3dd9xOuVTtCr12xCLOmQ2XtXjhx6+WEJ3+c/rFXPzQr7PZyIhzBxhI7YPom
         adYixg6/QPBADprkjOFK+CZiNBj2xXNtjHU692fJMHJxKht4DqUdOb3c600/Ye2JNCYp
         0HEl/+dbgZQAiK064NjjBoeQEL+/BOD16yGeVqfL7v+erCcgiqDvAHOR922aSWFLYcsr
         6lTm18b4HmebbdgWo//pOSdVXv0rpvSX2VL3zIKuRYuXkFttwDqcx2DXLc0ysvsc//3p
         X9GGsGAurD/Ny46eqTq//dc3dawtwQn848UamibBiRmi7XMtWMTqGU67Sx79u12kUOmL
         VAXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760483; x=1797365283;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LXuk1wPDxY1/fRQgmceoWuAVGlUYMzCwC5vbkMoGcOY=;
        b=NAYuXQ2YKi9/CV2WQzQmhV+qQUrluZW3Ykta53iWUVwZXEVM6PcFRFTREzJuPZX/6R
         RvVLzDyKc1cc0FYa/m3OnpHzB0GRexJjcgcYBTkhda7y9gHi/XVOoS2+Z6AZanBNTEzu
         AUrxsrnee45hBfb7pzTnKv2/nrGhposHJccOe36f+if/wKXVdAwaS/A5cDHKx0vtbPQ3
         dvaDqEJXEghed4lVcFdv2d3zIbt9i3mq5iz+yGo9u3/wU7mXOzqgjCQV13rVoWbpWaKQ
         N66nAWaS5J8plVVMHFt/qFqs23cyQ5YPT8YpHxKThdzkfLdRHWvUIoxULhl6l98nqo5m
         KjgA==
X-Gm-Message-State: AB4q+uG02hynkWYYWpWIy8jeqeU3jO8yaWlVY2n1opRVy69WlqOQUgk6
	LNfyE+NHku5KuWHt4kGsz0Ipx3+5BJKTPOH7IqZQCOVgzKdB7cEK8b4++FZn50lmJNzPQ80I3Fu
	B2iDakguvJj6u3ZkTmX4aLaSJaW4pKlJgG3wo1dKZxwvV5zlzMwzEvbZeJJwspK5BvHIHBroEbS
	XzCAFp0HMu0y+jT79eMys9jj3P9DmfkFwMjvIQ2IpdCe6EaE3/e5vy
X-Received: from pjzz5.prod.google.com ([2002:a17:90b:58e5:b0:3b4:936:6113])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3905:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b86f3869cfmr722527a91.54.1796760482371;
 Tue, 08 Dec 2026 12:08:02 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:57 -0800
In-Reply-To: <20261208200800.1472249-1-treapking@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208200800.1472249-1-treapking@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208200800.1472249-2-treapking@google.com>
Subject: [PATCH 6.6.y 1/3] gve: Fix race between stats query and queue reconfig
From: Pin-yen Lin <treapking@google.com>
To: stable@vger.kernel.org
Cc: kuba@kernel.org, hramamurthy@google.com, joshwash@google.com, 
	Pin-yen Lin <treapking@google.com>, Debarghya Kundu <debarghyak@google.com>
Content-Type: text/plain; charset="UTF-8"

[ Upstream commit 7de69da15088ac2add08eb2b5f5c0a79fd461c1e ]

Fix a concurrency bug where network statistics queries race with queue
reconfiguration or interface teardown, causing a Use-After-Free (UAF) or
NULL pointer dereference.

Currently, statistics queries access priv->tx and priv->rx without
locking. When an interface is brought down or reconfigured,
gve_queues_mem_remove() frees these arrays. A concurrent stats query
can dereference freed queue structures and crash the kernel.

This issue was discovered and actually triggered by the
drivers/net/stats.py selftest. When an interface was brought down,
querying per-queue statistics via Netlink caused a kernel NULL pointer
dereference in gve_get_rx_queue_stats():

  BUG: kernel NULL pointer dereference, address: 00000000000000a0
  RIP: 0010:gve_get_rx_queue_stats+0x17/0x50 [gve]
  Call Trace:
   <TASK>
   netdev_stat_queue_sum+0x11c/0x250
   netdev_nl_stats_by_netdev+0x21b/0x2d0
   netdev_nl_qstats_get_dumpit+0xd2/0x220
   genl_dumpit+0x32/0x90
   netlink_dump+0x1d2/0x450
   __netlink_dump_start+0x1db/0x2a0
   genl_family_rcv_msg_dumpit+0x9b/0x100
   ...

The per-queue stats callbacks run under the netdev instance lock, so
this NULL dereference is not a race; it happens on any query while the
interface is down.

Additionally, concurrent stats queries during queue reconfiguration can
race with gve_queues_mem_remove(), causing a Use-After-Free.
This affects gve_get_stats(), which does not hold the instance lock.
gve_handle_report_stats() also runs without it; it is stopped before
queue teardown, but can still read priv->rx[idx] while the single-queue
restart path rewrites it.

Fix this by introducing stats_lock to serialize stats queries against
queue teardown. In gve_queues_mem_remove(), queue pointers are set to
NULL under stats_lock before freeing. Stats readers acquire the lock
and verify pointers are non-NULL before reading counters.
The per-queue stats callbacks already run under the instance lock, but
take stats_lock as well for consistency.
The single-queue restart path also rewrites priv->rx[idx] in place, so
gve_rx_queue_stop() and gve_rx_queue_start() do those writes under
stats_lock as well.

This change was tested using the DQO RDA queue format.

Cc: stable@vger.kernel.org
Fixes: f5cedc84a30d ("gve: Add transmit and receive support")
Fixes: 2e5e0932dff5 ("gve: add support for basic queue stats")
Co-developed-by: Debarghya Kundu <debarghyak@google.com>
Signed-off-by: Debarghya Kundu <debarghyak@google.com>
Signed-off-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
Link: https://patch.msgid.link/20261109182036.2910559-2-hramamurthy@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Pin-yen: no gve_queues_mem_remove() or per-queue stats; lock the
  priv->tx/rx updates in gve_alloc_rings() and gve_free_rings() ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
---
 drivers/net/ethernet/google/gve/gve.h      |  4 ++
 drivers/net/ethernet/google/gve/gve_main.c | 43 +++++++++++++++++-----
 2 files changed, 37 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 84fb3deca21f..45ea3e2c8dd4 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -708,6 +708,10 @@ struct gve_priv {
 	struct workqueue_struct *gve_wq;
 	struct work_struct service_task;
 	struct work_struct stats_report_task;
+	/* Protects the priv->tx/priv->rx arrays against stats readers that
+	 * do not hold rtnl_lock.
+	 */
+	spinlock_t stats_lock;
 	unsigned long service_task_flags;
 	unsigned long state_flags;
 
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 5f966f0a049d..d339ea23a2f8 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -97,6 +97,7 @@ static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 	int num_tx_queues;
 	int ring;
 
+	spin_lock_bh(&priv->stats_lock);
 	num_tx_queues = gve_num_tx_queues(priv);
 	if (priv->rx) {
 		for (ring = 0; ring < priv->rx_cfg.num_queues; ring++) {
@@ -124,6 +125,7 @@ static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 			s->tx_bytes += bytes;
 		}
 	}
+	spin_unlock_bh(&priv->stats_lock);
 }
 
 static int gve_alloc_counter_array(struct gve_priv *priv)
@@ -839,13 +841,17 @@ static int gve_alloc_xdp_rings(struct gve_priv *priv)
 
 static int gve_alloc_rings(struct gve_priv *priv)
 {
+	struct gve_tx_ring *tx;
+	struct gve_rx_ring *rx;
 	int err;
 
 	/* Setup tx rings */
-	priv->tx = kvcalloc(priv->tx_cfg.max_queues, sizeof(*priv->tx),
-			    GFP_KERNEL);
-	if (!priv->tx)
+	tx = kvcalloc(priv->tx_cfg.max_queues, sizeof(*priv->tx), GFP_KERNEL);
+	if (!tx)
 		return -ENOMEM;
+	spin_lock_bh(&priv->stats_lock);
+	priv->tx = tx;
+	spin_unlock_bh(&priv->stats_lock);
 
 	if (gve_is_gqi(priv))
 		err = gve_tx_alloc_rings(priv, 0, gve_num_tx_queues(priv));
@@ -855,12 +861,14 @@ static int gve_alloc_rings(struct gve_priv *priv)
 		goto free_tx;
 
 	/* Setup rx rings */
-	priv->rx = kvcalloc(priv->rx_cfg.max_queues, sizeof(*priv->rx),
-			    GFP_KERNEL);
-	if (!priv->rx) {
+	rx = kvcalloc(priv->rx_cfg.max_queues, sizeof(*priv->rx), GFP_KERNEL);
+	if (!rx) {
 		err = -ENOMEM;
 		goto free_tx_queue;
 	}
+	spin_lock_bh(&priv->stats_lock);
+	priv->rx = rx;
+	spin_unlock_bh(&priv->stats_lock);
 
 	if (gve_is_gqi(priv))
 		err = gve_rx_alloc_rings(priv);
@@ -877,13 +885,17 @@ static int gve_alloc_rings(struct gve_priv *priv)
 	return 0;
 
 free_rx:
-	kvfree(priv->rx);
+	spin_lock_bh(&priv->stats_lock);
 	priv->rx = NULL;
+	spin_unlock_bh(&priv->stats_lock);
+	kvfree(rx);
 free_tx_queue:
 	gve_tx_free_rings(priv, 0, gve_num_tx_queues(priv));
 free_tx:
-	kvfree(priv->tx);
+	spin_lock_bh(&priv->stats_lock);
 	priv->tx = NULL;
+	spin_unlock_bh(&priv->stats_lock);
+	kvfree(tx);
 	return err;
 }
 
@@ -957,6 +969,8 @@ static void gve_free_xdp_rings(struct gve_priv *priv)
 static void gve_free_rings(struct gve_priv *priv)
 {
 	int num_tx_queues = gve_num_tx_queues(priv);
+	struct gve_tx_ring *tx;
+	struct gve_rx_ring *rx;
 	int ntfy_idx;
 	int i;
 
@@ -966,8 +980,11 @@ static void gve_free_rings(struct gve_priv *priv)
 			gve_remove_napi(priv, ntfy_idx);
 		}
 		gve_tx_free_rings(priv, 0, num_tx_queues);
-		kvfree(priv->tx);
+		tx = priv->tx;
+		spin_lock_bh(&priv->stats_lock);
 		priv->tx = NULL;
+		spin_unlock_bh(&priv->stats_lock);
+		kvfree(tx);
 	}
 	if (priv->rx) {
 		for (i = 0; i < priv->rx_cfg.num_queues; i++) {
@@ -975,8 +992,11 @@ static void gve_free_rings(struct gve_priv *priv)
 			gve_remove_napi(priv, ntfy_idx);
 		}
 		gve_rx_free_rings(priv);
-		kvfree(priv->rx);
+		rx = priv->rx;
+		spin_lock_bh(&priv->stats_lock);
 		priv->rx = NULL;
+		spin_unlock_bh(&priv->stats_lock);
+		kvfree(rx);
 	}
 }
 
@@ -1939,6 +1959,7 @@ void gve_handle_report_stats(struct gve_priv *priv)
 	if (!gve_get_report_stats(priv))
 		return;
 
+	spin_lock_bh(&priv->stats_lock);
 	be64_add_cpu(&priv->stats_report->written_count, 1);
 	/* tx stats */
 	if (priv->tx) {
@@ -2003,6 +2024,7 @@ void gve_handle_report_stats(struct gve_priv *priv)
 			};
 		}
 	}
+	spin_unlock_bh(&priv->stats_lock);
 }
 
 /* Handle NIC status register changes, reset requests and report stats */
@@ -2309,6 +2331,7 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	}
 	INIT_WORK(&priv->service_task, gve_service_task);
 	INIT_WORK(&priv->stats_report_task, gve_stats_report_task);
+	spin_lock_init(&priv->stats_lock);
 	priv->tx_cfg.max_queues = max_tx_queues;
 	priv->rx_cfg.max_queues = max_rx_queues;
 
-- 
2.56.1.987.g2ec0ab4260-goog

