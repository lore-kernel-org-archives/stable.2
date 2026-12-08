Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760487;
	b=CaE5amycnj2emCl1iD/7c5Ws2d4MWzJExE81Uadbs8I5wowUZqRPYX0PM3PyXHey5Rqg
	 czmMaiMjj5pWqhtvENSaqYFBkQTGuBRmM5uYrOQwmXXURZHsFdRl0hyz46Odu1pTWIyvk
	 7ducop9/+PAo3LEbDaTD2Bxgh3FHzUoeq4RLZfekFCrvD0hBENLhkplcPaCHBf8mV9iwu
	 w5kO2bofs0F6pNGVeJCsx/9R0aHKETaQ6B8hwgcu+2EhtDlGiO/gP27RJda02UG+QxhVW
	 mfIWXJO70pE0gHk7eyrMezgeCOqSu3F0BE8gyONzpKHvvWv9AzdC+M8tA3qeBP61g9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nZ9/HR+Udmu4G2MpIyJ91Oqe6ySS/sgMAa1qP04fJLk=;
	b=YJzKgIAlFiItAVxedAt8b5L7bHbz+ZFoeOTKnLBWXt73XKg3sBpXg5SGQf8W0pjR57a8
	 /R39L/OuqfPVLPbR/Zmo6lbRnAKO51dx3RKRfv8sF4egaQLqdmj1K1eUR3uY8Kp2dhhph
	 EdK0oiwKGvi5eZCN/PO+fWEdJW1o/gRTKGrSdfy350GhdvHwgaF6O+tHmT0cJWvsRC31G
	 Fy5dW4IiK4Dkk+WbKwpOKW9ube8z5CUumGIhcK21SmjIbZCUvtSNFAolgiJm8koH50o99
	 Fj6DhD/CFiTtOjp9Fe2XN+oQv1rBwxp7BOHDcwHCoDiwlYuxxJbo75K0OMSUZ+aG2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m1HTYP4I;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F86606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m1HTYP4I
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86287b38a31so341741a34.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760486; x=1797365286; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZ9/HR+Udmu4G2MpIyJ91Oqe6ySS/sgMAa1qP04fJLk=;
        b=m1HTYP4IT50RcRlqLiRpkHg4xCRm71WUgTVh19UbkDFLXH8pKT26HujPbR8mRAIKhz
         mJm+GB2qW7IECaIHSTxq2EdQIWLDNiCD/aRyQEvy/KitEQ6QlDNr4QozynBTZpdaOHWq
         t7Ac42m/+plnuwf9YKO0bjLedlF6iXZB2CuvrVMrXSA/9IZkUukwlw+9ISJhIeW3aF3P
         SAz7l4FUN8OwXlAXwLIZ3Uy5VPjWp61N2k+GnJUtIS1SULq8ebu2Hio9yNF2YBcmuS8a
         mX/Na0UPYnOyBdWI3yNyYRC35kbyiQcqB/Wa2NvzR1bIkIrYu3AtzxmcBEdMnt9syhTo
         YWmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760486; x=1797365286;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nZ9/HR+Udmu4G2MpIyJ91Oqe6ySS/sgMAa1qP04fJLk=;
        b=vl6+eX0gCLHJwajQTWnjuPPnRMwwdCzghNfwCzCTk18zdypf4hUfbCVTGdMWJs0Qky
         iGWQoA3+wvypbj65DbmQIvH6rpyPqbAunenvx/eHyFNT3QU33lfEcbTasObmcHQejeXb
         td1tJ/28WL0HdQcvcVmjLTHgdraj+UyYVCrAm+J5TYBlS/IXgnWGs7k/KR/7LkP1EDVh
         Bb7fonIa8CkAqZKSg5HHY98vfvpz3rV5QtXQmIps+dzx+ZZqm7zjfyXHwgmSMNousZMe
         1clgGue8ArHpLfzrGVfubS/JQlg7saF7ywhNkSW6D5NO4iwKh8lYeSKDQVbDsrKpZXj0
         7llw==
X-Gm-Message-State: APuU4Z8c23/f0SEAmZKc2ZrEk/5QTdIKdomnul6kpCmVH58F5NYo1ZmP
	76gaZFACafHLha7UJOkxPwtGLVRndO4YQ9MfCaPaX07355ILEL4v3h2MI0V1PJWrkFIiPBWLWra
	6sMF89NvzYQqDDWtFlKOi86ELwa3MsCv6LYEnY6OqqrwuWp2T2kgLeca1hfAkb4DTR/hg4JoNF/
	dPf5SV+K/aVZ2kS+AjKdlAUuXYIcx3i4bxM6mcUE4MmSX0hbdQW18o
X-Received: from oicuk3-n1.prod.google.com ([2002:a05:6809:2803:10b0:539:5d2c:f2f2])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:180e:b0:57f:862a:d1a4 with SMTP id 5614622812f47-57f93e5c620mr430635b6e.46.1796760486074;
 Tue, 08 Dec 2026 12:08:06 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:58 -0800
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
Message-ID: <20261208200800.1472249-3-treapking@google.com>
Subject: [PATCH 6.6.y 2/3] gve: Fix backward stats when interface goes down or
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
  clearing priv->tx/rx in gve_free_rings() and in gve_free_xdp_rings() ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
---
 drivers/net/ethernet/google/gve/gve.h      |  2 +
 drivers/net/ethernet/google/gve/gve_main.c | 46 ++++++++++++++++++++++
 2 files changed, 48 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 45ea3e2c8dd4..5ba4d7b04bc0 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -710,11 +710,13 @@ struct gve_priv {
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
index d339ea23a2f8..6258eccff052 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -89,6 +89,45 @@ static netdev_tx_t gve_start_xmit(struct sk_buff *skb, struct net_device *dev)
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
@@ -125,6 +164,7 @@ static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 			s->tx_bytes += bytes;
 		}
 	}
+	gve_add_base_stats(priv, s);
 	spin_unlock_bh(&priv->stats_lock);
 }
 
@@ -963,6 +1003,10 @@ static void gve_free_xdp_rings(struct gve_priv *priv)
 			gve_remove_napi(priv, ntfy_idx);
 		}
 		gve_tx_free_rings(priv, start_id, priv->num_xdp_queues);
+		spin_lock_bh(&priv->stats_lock);
+		gve_save_ring_stats(priv, start_id,
+				    start_id + priv->num_xdp_queues, false);
+		spin_unlock_bh(&priv->stats_lock);
 	}
 }
 
@@ -982,6 +1026,7 @@ static void gve_free_rings(struct gve_priv *priv)
 		gve_tx_free_rings(priv, 0, num_tx_queues);
 		tx = priv->tx;
 		spin_lock_bh(&priv->stats_lock);
+		gve_save_ring_stats(priv, 0, num_tx_queues, false);
 		priv->tx = NULL;
 		spin_unlock_bh(&priv->stats_lock);
 		kvfree(tx);
@@ -994,6 +1039,7 @@ static void gve_free_rings(struct gve_priv *priv)
 		gve_rx_free_rings(priv);
 		rx = priv->rx;
 		spin_lock_bh(&priv->stats_lock);
+		gve_save_ring_stats(priv, 0, 0, true);
 		priv->rx = NULL;
 		spin_unlock_bh(&priv->stats_lock);
 		kvfree(rx);
-- 
2.56.1.987.g2ec0ab4260-goog

