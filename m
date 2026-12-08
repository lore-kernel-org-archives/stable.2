Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760495;
	b=ilYEE6ha9t5rLKegtuWtjed7ioVis7avayOSaVGVVvcO21DqCeic3ST36MDDeOvhDeSp
	 HAVWyI7EomgC1LpfTVn+jU2Lk7PCUjAzinpgzqWNDrKMh9IZVl0ttB1lMPnZEO6MaTCle
	 yTw9bMPmRkjvj4NpifL5ggCiHIcQ6WcrVKzl/Z35Jj8fClkXj5G+OH2AKDS9TvYmDuBca
	 rnOCFgJEcoG/rb/r2sSJoCasB6s5Q71WV46I0gYtQZEG80y1fLtFnFLKXJUtWPXzYGJuJ
	 hU2fTq7vFpYCLXMae4G0BTLiEaM2EiOE2v6eeSJzbxYH9iSH7nIczqi7voTxsCnjS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YcdebKrN8r1LofiDQEdZXBb3p3FZBHV/i0QiTnB9luE=;
	b=IXgwUOHq42bB3Kha7c5qWKbFxD5JyNywlqL55sWKkVx48kbWy+w4+eIAIYO2p6nzocwP
	 dDC3QP4veCU9QyNaADKTEbcKthsv8P8S0QeQWTArQ4SxKZ1i9hKm81onBnuAeDeh7eyLK
	 4/MOxUVtU5j8nW/2DRE+6PcJHkOs4ChVlVnS7+HxOcICFNCK742pjin5a3pzGsi0gL6QU
	 bXEYMxdpNKNI+CZo6n2P3t682VqBUQnq91aIQlRRInahWp9+No4C82SmQRjJ90opQmXwP
	 ZwKf3Yucn/8MJQz9wp+t+CUtegEd4vbbhXLVkkv48+/JoPsQCXkXe2maotkD9P/zCEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KcPBvG4p;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578E2606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KcPBvG4p
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so28886a91.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760495; x=1797365295; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcdebKrN8r1LofiDQEdZXBb3p3FZBHV/i0QiTnB9luE=;
        b=KcPBvG4p4MdUHbr0WDcfuX7CxdNNMzueRJGBSRe4gKF9pdNBIo/qL10Mw18jsjO9lz
         NMGtMFsHH6ANZ96B4pn/jf4XaTurIAzWIi6BKID4X+WNdT4S+TOwAuelSV1apIV6Dduk
         hwtcOTge6kp9QkEmRzIq0lH8JEOgDd/OmucjOu49DMKW2cHB8QmIN1AJJqbtovwAu8bp
         s2zkTJTPBrpErIudLnyka2xn+MnHb5QjBXA6eXJ4AzMgfZS8pFdwxQEg826IqQ8ExJGO
         aU5j3M3lIK5nlSHYXTlRxAkvr3T/OBwxbgDWK/FSvTVT93F8K5x+tYTxPI8/nsayysil
         5dpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760495; x=1797365295;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcdebKrN8r1LofiDQEdZXBb3p3FZBHV/i0QiTnB9luE=;
        b=DmtGblN8mMYplpcZGD/p5mJJe4bbIijfNfQfVZMZqmVtGSC7EA3rFBMmNfsZ2SPufi
         O3uypeqLLOYtePQpwkzbQAYJuR4otjloPbKd5exB4Dsf+KaXxuC/viHpTiBrtf+C7DzV
         rEkzzPuuEukix+kbVm8DDpZfRHaYPb18eT2Llndzx5Y1FEWiAcpuDsrQ1DgR1b6ZMDL2
         Z0HJ4uuYO3octsibBq65V2mkbQVv8SjxjShTPm/Go8LwHYQuT9/ehXeH3I4WmaI5DL9H
         JrdVs0msXhljJHLLbr7VNhBEOGpRUyvhgGX1Vk/g/pmE0iCn9uwQ+cHeZR3sTI4cf5Dv
         FNpg==
X-Gm-Message-State: AB4q+uGXlT4QdessTC+CrgNBJ/2ErGvs+M2Mzrqgc/miNsOx7Sa+o0AM
	vdfidzb02Jpct0QisAd3i4BrqOW0Sz/C7R9nBuLIuWGk1ItX8fo5poWpHvbI9d2ZIzVBKZOcbuU
	Yt1ijJxvMh2QrEaJGTmb8YoByLbyMWxBNYSbCW6ozNGdfiUwNc196DJkCogqGJMwyNpwjHAInL2
	4svjZqPMajiUOJlpo/OFcqCAhcUwnHE64yZIQnRMnSUYkpa7I9I37I
X-Received: from pfbdl7.prod.google.com ([2002:a05:6a00:4907:b0:8e3:2284:1496])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4acc:b0:3b4:1877:8d30 with SMTP id 98e67ed59e1d1-3b86f4f970cmr770491a91.62.1796760494430;
 Tue, 08 Dec 2026 12:08:14 -0800 (PST)
Date: Tue,  8 Dec 2026 12:08:06 -0800
In-Reply-To: <20261208200808.1472894-1-treapking@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208200808.1472894-1-treapking@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208200808.1472894-3-treapking@google.com>
Subject: [PATCH 6.1.y 2/3] gve: Fix backward stats when interface goes down or
 configuration is adjusted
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
[ Pin-yen: only the ndo_get_stats64 part applies; fold ring stats when
  clearing priv->tx/rx in gve_free_rings() ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
---
 drivers/net/ethernet/google/gve/gve.h      |  2 ++
 drivers/net/ethernet/google/gve/gve_main.c | 42 ++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 054334b9ad81..432def0bfb2c 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -570,11 +570,13 @@ struct gve_priv {
 	struct work_struct stats_report_task;
 	/* Protects the priv->tx/priv->rx arrays against stats readers that
 	 * do not hold rtnl_lock.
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
index fb84f6710c62..f5df568eae0a 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -40,6 +40,45 @@ static netdev_tx_t gve_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		return gve_tx_dqo(skb, dev);
 }
 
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
+static void gve_save_ring_stats(struct gve_priv *priv, int tx_start,
+				int tx_end, bool save_rx)
+{
+	struct rtnl_link_stats64 *base_stats = &priv->base_net_stats;
+	int ring;
+
+	if (priv->tx) {
+		for (ring = tx_start; ring < tx_end; ring++) {
+			struct gve_tx_ring *tx = &priv->tx[ring];
+
+			base_stats->tx_packets += tx->pkt_done;
+			base_stats->tx_bytes += tx->bytes_done;
+			tx->pkt_done = 0;
+			tx->bytes_done = 0;
+		}
+	}
+	if (save_rx && priv->rx) {
+		for (ring = 0; ring < priv->rx_cfg.num_queues; ring++) {
+			struct gve_rx_ring *rx = &priv->rx[ring];
+
+			base_stats->rx_packets += rx->rpackets;
+			base_stats->rx_bytes += rx->rbytes;
+			rx->rpackets = 0;
+			rx->rbytes = 0;
+		}
+	}
+}
+
 static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 {
 	struct gve_priv *priv = netdev_priv(dev);
@@ -74,6 +113,7 @@ static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 			s->tx_bytes += bytes;
 		}
 	}
+	gve_add_base_stats(priv, s);
 	spin_unlock_bh(&priv->stats_lock);
 }
 
@@ -765,6 +805,7 @@ static void gve_free_rings(struct gve_priv *priv)
 		gve_tx_free_rings(priv);
 		tx = priv->tx;
 		spin_lock_bh(&priv->stats_lock);
+		gve_save_ring_stats(priv, 0, priv->tx_cfg.num_queues, false);
 		priv->tx = NULL;
 		spin_unlock_bh(&priv->stats_lock);
 		kvfree(tx);
@@ -777,6 +818,7 @@ static void gve_free_rings(struct gve_priv *priv)
 		gve_rx_free_rings(priv);
 		rx = priv->rx;
 		spin_lock_bh(&priv->stats_lock);
+		gve_save_ring_stats(priv, 0, 0, true);
 		priv->rx = NULL;
 		spin_unlock_bh(&priv->stats_lock);
 		kvfree(rx);
-- 
2.56.1.987.g2ec0ab4260-goog

