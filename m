Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760478;
	b=xoPxVp+sb6t20bswhU0LWMPfLYRuP8c0LmHh6Cafhr2HeTaYCFWnlbXAq5PmvYHBbXbl
	 7HHjTgT3spxLAdXJI131NkGW0o7eoXf98A8ZdbYAiZPNefIsr/bwi2Mz8NiRHNfl+9OzS
	 UcbT9tAXRxwbC1W0eGofxefubUciNQNFB6U1HFQ3/BMIrBfeA60nGjhrMuQRzJuFUHT5P
	 g16gsf2d/WfJOpi2GxDZJWn7FigT7L4N35NAIrohBoRx5VJ7PC3u1HSWPrTcUBZ8XYY9m
	 i62BEFPgXNqqAzXYPl4wOAp63mNV97usanMkuRfI07gJ+Cw4xHu/45klfb6UpUKHnFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tS2GwgsETeTQS64Lxl8dS69zcWs+F+UOzGL3gzy28E0=;
	b=RPCP7BAsXdX/lwOuNSlsF5CQ3J5kHNJN3ZFNOgHP2XVtr9DyydWZ0CxI3dNCLxJN/bfv
	 D7lYhc2Wu7mijVvDiP8S/EmDjD6eyyAvfgilxHR6zVU8xubb28m8bIjN0CAH7YRjT6D9B
	 NjxycpayoQBUvW3THV7BlaJ7AiLOp5AB2//67mtdO5A+0+2BFEZTvCAoZzVzGN8ufYjPc
	 fxgX5jJE4LIh1uJ7GpPQhEbNcpH0JfdQXbOGy/MZ6bPDBGLIIHRRp45wIQjYh7aDrmvm0
	 R1CSEN3TsxMEUpXJmt51aVyuPLc8QTky4nWG5D9S//z3Irm8bwsAAe2+5f3E05c3CGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nBwj+lyc;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0E8606A33A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0E8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nBwj+lyc
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so131137a91.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760477; x=1797365277; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tS2GwgsETeTQS64Lxl8dS69zcWs+F+UOzGL3gzy28E0=;
        b=nBwj+lyc9R38P9vfWtJd+Pnu/jyVMslbRPVL0K+mb6obsQPqzPTUr85xex8Smgk62e
         rwoI9Kr4rdZUwic/Bj6esnPE+zE2VoH8kteNKWUjMtiFCkLgmS68fCthxkE78gc5vpXg
         AewK86aMhcOhQRn/Dav+ztibY1lONIGogIV1i3NdHznR+z8xWSDD6noudRPDTrP12kgA
         itBQlD5OqnTWuryELOIlEnTxtST+E11R7zIn5YSXlENfAF7bdL+h2NzHMFb46ZDSbvoc
         t8nMnH63z1Pwf2ZFt3QjHUxGztnYDuKXbC7WZl5s7bu/f0/QxdUbG8I/NkF4yZdHWNVw
         RV0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760477; x=1797365277;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tS2GwgsETeTQS64Lxl8dS69zcWs+F+UOzGL3gzy28E0=;
        b=clOrufw+IR+ZZeXTQyNUfOlLqfRMrhrrdWw7w5oVLqMP73GA1Xfmxzv5MqkuHGGlDa
         927J1c3pOpdcrhNQ9/ZLcxYc2+WCpfwnO6mmyj4k+7kY/U4QLmB8PWbiAzW+068qulbe
         h/P1R1JPz9FPkdJhgHJ6Na1JPwZt+LNPgab8e8TiPXZ+EzayvHDpdtrPNWyUzAesyFuV
         eSD6nJJdGaMnYh59kFKOoASrItysE4Y66kXtppR2TTDveqKuRO5o2J3ryOSAwZgv4+sQ
         gGfeJw9YcTJIUnohvpD4BpfasycynqZT4eH1bdSZyopi3zsQ1nz66vvzCRCc4wVRbB9+
         H2Ww==
X-Gm-Message-State: AB4q+uG/y8JxdSRMIDGz/er7UaUZJjloOqnNhRrkoXkxnaoENWC3ZWpw
	utZ1lFh+NECkfSES3ZL4lPQbG4Q6MCnfI/mAHEfRr5/VDkWHUCnN63QFlqFa7o5JnJsXBIye2Zu
	NP2R44BMK0wry/XtTo176JsFSYflhjAuGOmDazTZYaUCTVsfAOhdlAgKkkcYIiuZCeVDo3XQfLy
	6qmmN/HexwiUJfgsqZdLX4vVVNpow7sPUGnJt4DSjTSPC0EukeTQrw
X-Received: from pjrn21.prod.google.com ([2002:a17:90a:b815:b0:3b4:1c0c:6864])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3a45:b0:39e:4c80:f67b with SMTP id 98e67ed59e1d1-3b86f329219mr635942a91.26.1796760476375;
 Tue, 08 Dec 2026 12:07:56 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:51 -0800
In-Reply-To: <20261208200752.1471802-1-treapking@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208200752.1471802-1-treapking@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208200752.1471802-2-treapking@google.com>
Subject: [PATCH 6.12.y 1/2] gve: Fix backward stats when interface goes down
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
[ Pin-yen: no netdev_stat_ops, drop the gve_get_base_stats() part; also
  fold XDP TX ring stats in gve_free_xdp_rings() ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
---
 drivers/net/ethernet/google/gve/gve.h      |  2 +
 drivers/net/ethernet/google/gve/gve_main.c | 84 +++++++++++++++++-----
 2 files changed, 68 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 3e768c64a577..d00bde8546e6 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -805,11 +805,13 @@ struct gve_priv {
 	/* Protects the priv->tx/priv->rx arrays, the in-place rewrite of
 	 * priv->rx[idx] and the queue counts against stats readers that do
 	 * not hold the netdev instance lock.
+	 * Also protects base_net_stats.
 	 */
 	spinlock_t stats_lock;
 	unsigned long service_task_flags;
 	unsigned long state_flags;
 
+	struct rtnl_link_stats64 base_net_stats;
 	struct gve_stats_report *stats_report;
 	u64 stats_report_len;
 	dma_addr_t stats_report_bus; /* dma address for the stats report */
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index a620dc6bc52e..34e1e421cef8 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -104,16 +104,44 @@ static netdev_tx_t gve_start_xmit(struct sk_buff *skb, struct net_device *dev)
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
@@ -127,19 +155,18 @@ static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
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
-	}
+	if (priv->tx)
+		gve_add_tx_ring_range_stats(priv, 0, gve_num_tx_queues(priv),
+					    &s->tx_packets, &s->tx_bytes);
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
 
@@ -1075,7 +1102,21 @@ static void gve_free_xdp_rings(struct gve_priv *priv)
 	cfg.num_rings = priv->num_xdp_queues;
 
 	if (priv->tx) {
+		int end = cfg.start_idx + cfg.num_rings;
+		int i;
+
 		gve_tx_stop_rings(priv, cfg.start_idx, cfg.num_rings);
+
+		spin_lock_bh(&priv->stats_lock);
+		gve_add_tx_ring_range_stats(priv, cfg.start_idx, end,
+					    &priv->base_net_stats.tx_packets,
+					    &priv->base_net_stats.tx_bytes);
+		for (i = cfg.start_idx; i < end; i++) {
+			priv->tx[i].pkt_done = 0;
+			priv->tx[i].bytes_done = 0;
+		}
+		spin_unlock_bh(&priv->stats_lock);
+
 		gve_tx_free_rings_gqi(priv, &cfg);
 	}
 }
@@ -1349,6 +1390,8 @@ static void gve_queues_mem_remove(struct gve_priv *priv)
 	gve_get_curr_alloc_cfgs(priv, &tx_alloc_cfg, &rx_alloc_cfg);
 
 	spin_lock_bh(&priv->stats_lock);
+	gve_get_ring_stats(priv, &priv->base_net_stats);
+
 	priv->tx = NULL;
 	priv->rx = NULL;
 	spin_unlock_bh(&priv->stats_lock);
@@ -2480,9 +2523,14 @@ static int gve_rx_queue_stop(struct net_device *dev, void *per_q_mem, int idx)
 
 	gve_per_q_mem = (struct gve_rx_ring *)per_q_mem;
 	spin_lock_bh(&priv->stats_lock);
+	priv->base_net_stats.rx_packets += priv->rx[idx].rpackets;
+	priv->base_net_stats.rx_bytes += priv->rx[idx].rbytes;
 	*gve_per_q_mem = priv->rx[idx];
 	memset(&priv->rx[idx], 0, sizeof(priv->rx[idx]));
 	spin_unlock_bh(&priv->stats_lock);
+
+	gve_per_q_mem->rpackets = 0;
+	gve_per_q_mem->rbytes = 0;
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

