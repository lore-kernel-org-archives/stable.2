Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760471;
	b=DE4W8p7JAX5DzTJckYSOSXd78dwoiXn9IMzVdSzIAg52IjAyfifMYh1IIdYZLcasD8xe
	 xp7IEOXs/DjqwxbUlgJ4huBdCS0/6CXWUPgRasI1Oay05RvA5jDy6b3TqAhJH9HvAI5wI
	 OfSsI9iRUqAWJfI8H40oUJZHowQQufJqQ1Zyx9gQ3zQu0HadXyJ2RdtdVCkZOi1L+ljMI
	 mOLlhlTOKRuZpX4S/6zsYh4l4L8dMNxVnuMeOnE5hqU8Jkx7R22NBGBp9FxAqw4WIXs52
	 tZnBGSySqoNyCFj1i/gTL8dwkoRJzdw845LKTSKOIjluA0wmTef2eqRUmg6qpFSNPow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GGncJMjDsiqE8Cdts3iYvYJV4wgrdL/bhJhCQClNuYA=;
	b=fmyGGmmOaI3aCIYPt0G/NDoL5Co8xMnWScOK8QTjoY4OxU666gxOChuOcP6GpVukwmOp
	 RX/naoBEJDvg68TM0ahcVgt6+GPeVrafdbqYnB2Cc2rWPuL+iDI5ay97dz+sGJdCG8Exk
	 B6RqdpQ4XKuQOh7od4oTBiA1iqFlLJM1kRaBuIbyk7dkEzugFQezpw56tL+zrxyJRr9K8
	 +JMskde2pffMCGu4RrRekpakayei01tB+b32ts1y9J0qu4GpsHKt9wHn447gtRlNxUz9X
	 T6BXKRGAK9+n/hsqrXPfRhrWxWNPwj7LCEwXywqCyroyUftxlMQdsq3NMvYGvgO6YUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O9qhSQTN;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADB1606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O9qhSQTN
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so141963a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760471; x=1797365271; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGncJMjDsiqE8Cdts3iYvYJV4wgrdL/bhJhCQClNuYA=;
        b=O9qhSQTN2EoZL5+h09cPIbu2LnOL7Xh4Yj637nDVhd2G+tpEmOdSWOHop1abDyDTGg
         Xp1LMr7M+zTTPuV1Rj6a3f3KAOs4jXKJr/P/bMnptz6qCO6xGJtm74D7ka6uZgFZ7ms4
         DKLIMp8AfFq4VhF+sjV9qWayos6oJ64mwUhpSh16kKaQ2yOoPab082R5vrQSHabH3gQ2
         kPeSPdK46FuW8PG8dNcah7R2j+orkjg60AMjyRMpLmNSPJagEh5pucMONtza3FXEZpBZ
         WoRSZ0gqKJM8hAd1FdLuwzz7tF8LVLr4CzYNjeoLm2y+UlbUJbqbn+tVmuVCxHL6P8uZ
         EQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760471; x=1797365271;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGncJMjDsiqE8Cdts3iYvYJV4wgrdL/bhJhCQClNuYA=;
        b=27AWeCSR1eJMesitS4yJRC+cWjU9BDc8eR/LQEFtdyK1zjxNuW7TjhdJqKJJWlKhbC
         RJiOGPbmHKB10nwXlhCrnWQOZ6ic8/dSHg7qM9H/bue1tn82zldwlCbhnu6crlpnChI3
         lLboxPhyCGWIG2Bi8X9KiDKG/6eaNrHrbdp6DaSfCHpQJUa1Awa2A09jSkinyNYWAaF7
         Tcc1FLZUa4P7Du+wk4lRvFVcPc+AtJd053oBkJF3K03EXf1VivVfWlEoBXWOkYkYbeVp
         35mfQwMZEI0CQW7jeptUP29hLi9kGi+iksP3Bz3mq2HYnBs1H9lr11c9OBv1e7R2yPjS
         rQzg==
X-Gm-Message-State: AB4q+uGVjnDhaqg15C1el6avphvQHv0t7/AXkBBK4O5SRK5wMGQ89kMn
	WA767FuA9noF6nmZyQMEy9j5LQRTTa+zR9fMVt+gw56jo6FVzipSgCabWTYyp+6KTzOzBgYyMjT
	uAcDADw6TogOjhPCuJkZCCVy1FLVU+1+XeoySHSqsfbWH2zCsVkA4ZoHlGD9JdBy1jXpekeWO3B
	6gqaCzKnTpTTnNDprMcBvn2SftO6sPsibNxvX7vJq0OWyg4QddGRyh
X-Received: from pjvv3.prod.google.com ([2002:a17:90b:5883:b0:3b7:f37b:efa3])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:57ed:b0:3b4:409:f173 with SMTP id 98e67ed59e1d1-3b86f0efd8cmr762253a91.5.1796760470191;
 Tue, 08 Dec 2026 12:07:50 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:39 -0800
In-Reply-To: <20261208200740.1470989-1-treapking@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208200740.1470989-1-treapking@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208200740.1470989-2-treapking@google.com>
Subject: [PATCH 6.18.y 1/2] gve: Fix backward stats when interface goes down
 or configuration is adjusted
From: Pin-yen Lin <treapking@google.com>
To: stable@vger.kernel.org
Cc: kuba@kernel.org, hramamurthy@google.com, joshwash@google.com, 
	Debarghya Kundu <debarghyak@google.com>, Pin-yen Lin <treapking@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Debarghya Kundu <debarghyak@google.com>

[ Upstream commit 6752dfc316b94ce02998a79509df62a3aba51d1c ]

gve_get_base_stats() sets all the stats to 0, so the stats go backwards
when interface goes down or configuration is adjusted.
ndo_get_stats64 has the same problem, since gve_get_stats() only sums
the live rings, which are freed when the interface goes down.

This issue was discovered and actually triggered by the
drivers/net/stats.py selftest (check_down test case). Bringing down the
interface caused statistics counters to reset to 0, triggering selftest
assertion failures because netdevice stats must not go backwards.

Fix this by persisting baseline stats across queue teardown in
gve_queues_mem_remove() and single-queue stop in gve_rx_queue_stop().
The baseline is reported by both ndo_get_stats64 and
gve_get_base_stats().

Also report the live XDP TX ring counters in gve_get_base_stats(), as
those rings are not exposed as netdev queues.

This change was tested using the DQO RDA queue format.

Cc: stable@vger.kernel.org
Fixes: f5cedc84a30d ("gve: Add transmit and receive support")
Fixes: 2e5e0932dff5 ("gve: add support for basic queue stats")
Signed-off-by: Debarghya Kundu <debarghyak@google.com>
Co-developed-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
Link: https://patch.msgid.link/20261109182036.2910559-3-hramamurthy@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Pin-yen: context conflicts only, code change unchanged ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
---
 drivers/net/ethernet/google/gve/gve.h      |   7 ++
 drivers/net/ethernet/google/gve/gve_main.c | 125 +++++++++++++++++----
 2 files changed, 110 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 3cf082cf8ab1..a52e0e7588bd 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -792,6 +792,10 @@ struct gve_ptp {
 	struct gve_priv *priv;
 };
 
+struct gve_ring_err_stats {
+	u64 rx_alloc_fails;
+};
+
 struct gve_priv {
 	struct net_device *dev;
 	struct gve_tx_ring *tx; /* array of tx_cfg.num_queues */
@@ -880,11 +884,14 @@ struct gve_priv {
 	/* Protects the priv->tx/priv->rx arrays, the in-place rewrite of
 	 * priv->rx[idx] and the queue counts against stats readers that do
 	 * not hold the netdev instance lock.
+	 * Also protects base_net_stats and base_ring_err_stats.
 	 */
 	spinlock_t stats_lock;
 	unsigned long service_task_flags;
 	unsigned long state_flags;
 
+	struct gve_ring_err_stats base_ring_err_stats;
+	struct rtnl_link_stats64 base_net_stats;
 	struct gve_stats_report *stats_report;
 	u64 stats_report_len;
 	dma_addr_t stats_report_bus; /* dma address for the stats report */
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index a0ec68806111..86bb3d46ffe8 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -105,16 +105,44 @@ static netdev_tx_t gve_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		return gve_tx_dqo(skb, dev);
 }
 
-static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
+static void gve_add_base_stats(struct gve_priv *priv,
+			       struct rtnl_link_stats64 *s)
+{
+	struct rtnl_link_stats64 *base_stats = &priv->base_net_stats;
+
+	s->rx_packets += base_stats->rx_packets;
+	s->rx_bytes += base_stats->rx_bytes;
+	s->tx_packets += base_stats->tx_packets;
+	s->tx_bytes += base_stats->tx_bytes;
+}
+
+static void gve_add_tx_ring_range_stats(struct gve_priv *priv, int start_ring,
+					int end_ring, u64 *packets, u64 *bytes)
+{
+	int ring;
+
+	for (ring = start_ring; ring < end_ring; ring++) {
+		struct gve_tx_ring *tx = &priv->tx[ring];
+		unsigned int start;
+		u64 pkts, byts;
+
+		do {
+			start = u64_stats_fetch_begin(&tx->statss);
+			pkts = tx->pkt_done;
+			byts = tx->bytes_done;
+		} while (u64_stats_fetch_retry(&tx->statss, start));
+		*packets += pkts;
+		*bytes += byts;
+	}
+}
+
+static void gve_get_ring_stats(struct gve_priv *priv,
+			       struct rtnl_link_stats64 *s)
 {
-	struct gve_priv *priv = netdev_priv(dev);
 	unsigned int start;
 	u64 packets, bytes;
-	int num_tx_queues;
 	int ring;
 
-	spin_lock_bh(&priv->stats_lock);
-	num_tx_queues = gve_num_tx_queues(priv);
 	if (priv->rx) {
 		for (ring = 0; ring < priv->rx_cfg.num_queues; ring++) {
 			do {
@@ -128,19 +156,41 @@ static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 			s->rx_bytes += bytes;
 		}
 	}
-	if (priv->tx) {
-		for (ring = 0; ring < num_tx_queues; ring++) {
-			do {
-				start =
-				  u64_stats_fetch_begin(&priv->tx[ring].statss);
-				packets = priv->tx[ring].pkt_done;
-				bytes = priv->tx[ring].bytes_done;
-			} while (u64_stats_fetch_retry(&priv->tx[ring].statss,
-						       start));
-			s->tx_packets += packets;
-			s->tx_bytes += bytes;
-		}
+	if (priv->tx)
+		gve_add_tx_ring_range_stats(priv, 0, gve_num_tx_queues(priv),
+					    &s->tx_packets, &s->tx_bytes);
+}
+
+static void gve_get_ring_err_stats(struct gve_priv *priv,
+				   struct gve_ring_err_stats *err_stats)
+{
+	int ring;
+
+	if (!priv->rx)
+		return;
+
+	for (ring = 0; ring < priv->rx_cfg.num_queues; ring++) {
+		struct gve_rx_ring *rx = &priv->rx[ring];
+		unsigned int start;
+		u64 rx_alloc_fails;
+
+		do {
+			start = u64_stats_fetch_begin(&rx->statss);
+			rx_alloc_fails = rx->rx_skb_alloc_fail +
+					 rx->rx_buf_alloc_fail;
+		} while (u64_stats_fetch_retry(&rx->statss, start));
+
+		err_stats->rx_alloc_fails += rx_alloc_fails;
 	}
+}
+
+static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
+{
+	struct gve_priv *priv = netdev_priv(dev);
+
+	spin_lock_bh(&priv->stats_lock);
+	gve_get_ring_stats(priv, s);
+	gve_add_base_stats(priv, s);
 	spin_unlock_bh(&priv->stats_lock);
 }
 
@@ -1347,6 +1397,9 @@ static void gve_queues_mem_remove(struct gve_priv *priv)
 	gve_get_curr_alloc_cfgs(priv, &tx_alloc_cfg, &rx_alloc_cfg);
 
 	spin_lock_bh(&priv->stats_lock);
+	gve_get_ring_stats(priv, &priv->base_net_stats);
+	gve_get_ring_err_stats(priv, &priv->base_ring_err_stats);
+
 	priv->tx = NULL;
 	priv->rx = NULL;
 	spin_unlock_bh(&priv->stats_lock);
@@ -2618,9 +2671,19 @@ static int gve_rx_queue_stop(struct net_device *dev, void *per_q_mem, int idx)
 
 	gve_per_q_mem = (struct gve_rx_ring *)per_q_mem;
 	spin_lock_bh(&priv->stats_lock);
+	priv->base_net_stats.rx_packets += priv->rx[idx].rpackets;
+	priv->base_net_stats.rx_bytes += priv->rx[idx].rbytes;
+	priv->base_ring_err_stats.rx_alloc_fails +=
+		priv->rx[idx].rx_skb_alloc_fail +
+		priv->rx[idx].rx_buf_alloc_fail;
 	*gve_per_q_mem = priv->rx[idx];
 	memset(&priv->rx[idx], 0, sizeof(priv->rx[idx]));
 	spin_unlock_bh(&priv->stats_lock);
+
+	gve_per_q_mem->rpackets = 0;
+	gve_per_q_mem->rbytes = 0;
+	gve_per_q_mem->rx_skb_alloc_fail = 0;
+	gve_per_q_mem->rx_buf_alloc_fail = 0;
 	return 0;
 }
 
@@ -2778,12 +2841,30 @@ static void gve_get_base_stats(struct net_device *dev,
 			       struct netdev_queue_stats_rx *rx,
 			       struct netdev_queue_stats_tx *tx)
 {
-	rx->packets = 0;
-	rx->bytes = 0;
-	rx->alloc_fail = 0;
+	const struct gve_ring_err_stats *base_err_stats;
+	const struct rtnl_link_stats64 *base_stats;
+	struct gve_priv *priv;
 
-	tx->packets = 0;
-	tx->bytes = 0;
+	priv = netdev_priv(dev);
+	base_stats = &priv->base_net_stats;
+	base_err_stats = &priv->base_ring_err_stats;
+
+	spin_lock_bh(&priv->stats_lock);
+	rx->packets = base_stats->rx_packets;
+	rx->bytes = base_stats->rx_bytes;
+	rx->alloc_fail = base_err_stats->rx_alloc_fails;
+
+	tx->packets = base_stats->tx_packets;
+	tx->bytes = base_stats->tx_bytes;
+	/* XDP TX rings are not exposed as netdev queues, so report their live
+	 * counters here to keep the device totals consistent with
+	 * ndo_get_stats64.
+	 */
+	if (priv->tx)
+		gve_add_tx_ring_range_stats(priv, priv->tx_cfg.num_queues,
+					    gve_num_tx_queues(priv),
+					    &tx->packets, &tx->bytes);
+	spin_unlock_bh(&priv->stats_lock);
 }
 
 static const struct netdev_stat_ops gve_stat_ops = {
-- 
2.56.1.987.g2ec0ab4260-goog

