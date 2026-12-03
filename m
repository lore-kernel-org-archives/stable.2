Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322190;
	b=VZQIdDeZSTjL1dGsdeja3QMJOqKcjqRzE8U5Cu1j2xOQ2JbEb2wgT40XdSusmeqNn1M0
	 t2RqhxC2YC7pJB9jA/S8AAntrsapqjwaL1WVe18sDgHH8w0rkTVU/+ta1J1z6AWkLYbMv
	 YgwPzjrLvdApwQGNjZBVNEiR4lnLQSaMX7Xud/KWC0SHYTKTqKtPsfpKejt+5JZ+RMOq9
	 uoo6iU7A+MjxYfZDl6ul47KWXlaziWidu5RSzUpVH/5VLDh6NRR/bt2MaiZwiNKzmMtqm
	 /PmdHEAWM3VHDZhFJQD1g5DvyyHbjtxQAkt6yBtpyoxnGXGgmTd/m6dySYgB1t0OT9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=dmqTTL+KuiBrV8RmBMmqQfTqi/CnUwf6U/JSrUe1llc=;
	b=H+blQJ907rVYxhl4sTWT3gHlxjZSHVCeeRJKq8FaQH52LYaQptnNJgla6bYqcFK4lyI7
	 9UxIfz7WJIOLsVnoOPt/9v9XKckSzn0SxNiNHYmwd/MyV8LzdetAx8Ll1FBRd23U5hQYL
	 jfUkgRCn/nFdSpIHVa5A7wkT9Ic2pm2KMnuXbYHlfnHOuJ1lfm6pwsFUDOFhwqexvLs0n
	 pGUJXpiNLobiHiDDSK/aBRt/g/PSOE8hK5ziRJ5g1CsLIv5CYblDGaYijGGePJsNyUR5p
	 6+DYRkCphcQWmotrFQIDfojAuQAdf7WjCyl9UxwTpIxJ2H8//JXSg8NSMqVNItffojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--joshwash.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f7lrVYZq;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E589606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 18:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E589606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--joshwash.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f7lrVYZq
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-47cfa971c9eso1928872fac.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322189; x=1796926989; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dmqTTL+KuiBrV8RmBMmqQfTqi/CnUwf6U/JSrUe1llc=;
        b=f7lrVYZqWqMktdSsSForAMndQJ+Sqnr3L9eE+czNy21Mie3PMoesTI5O9jvzm2NxeZ
         U8mXu5ssrMwesbWCsXGyPePG/bsGuXWte9HIkYw31pqr1Ma9PmhecfprvmBQkAWgYrcM
         +zB42UMUenPw5MEFSzt8N14omGrhh0FEeDtJV0fWLWo/8cuNtoQML1umEBNsE1XI07pu
         XvXJMhAIJSp9SrZe0QcvGAVcc5YFv5BoevVho3NIYWrVOxawvYB8W2pfNQ01/SW/+It5
         wQK+kCujtRso2azistUVgV88a1bQqk/7NR43NnE3ihPDzmdgJDsjfP0lhn4k8KaLnqkR
         bxRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322189; x=1796926989;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dmqTTL+KuiBrV8RmBMmqQfTqi/CnUwf6U/JSrUe1llc=;
        b=Da7Zaf5qRjx7w5KquQPd+BTsAoL7lA/XUUB//B79lsGTMpA0ZGEeUHAUqHMq2ZHRI7
         zxNWwLvE25jospWm/xfZ+xqD4ajr9gGs1ECekIVU/3yqxCZdD3CRHAwBZaxGWbJ/ixyH
         MPrbi0kEX+c0TRwlrq1Mb4zeC3hUWfMl2O70ItVJrbA5FhMYWSeSBKTFBIONsuAwyKP/
         MMUov7lcic5tA9WS9jBC84/D1Aq/LtKFfL91+SZ2l6NcN4WYurf88bl7/aXanT8ZxSEc
         hzT75zHFEnpjYI5N6Hu3gNCinr7Rf25tKU3LA9ZULHo4TNUqvScn8nww6dNGBLAWlXhC
         uSRw==
X-Forwarded-Encrypted: i=1; AL+hErELXURBy5NYpf0Q874Mw4QIEkiL7usN/J2UfA4KKT5EN30bseFlmHIXfRLjo0CchLon7ATv5rU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uctfcCh4HwZD77OAeTLPSDpBMEHGXgSZMychw2sw+ZR35ug0g
	m5EHGu+FS5qJDc8e/cJAdA18dB4N5bUT3eBl4HBOSa00P/fqbslwFN4pxEZGzHN8clidO4w2RLU
	USlktmf5df2iLgQ==
X-Received: from jarw16.prod.google.com ([2002:a02:cf90:0:b0:620:1989:fc1c])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4df2:b0:71a:e0db:7131 with SMTP id 006d021491bc7-71bdf76f422mr2166668eaf.63.1796322189071;
 Thu, 03 Dec 2026 10:23:09 -0800 (PST)
Date: Thu,  3 Dec 2026 10:23:05 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203182305.3688004-1-joshwash@google.com>
Subject: [PATCH net] gve: Move XPS configurations to preserve user settings
From: Joshua Washington <joshwash@google.com>
To: netdev@vger.kernel.org
Cc: Joshua Washington <joshwash@google.com>, Harshitha Ramamurthy <hramamurthy@google.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jordan Rhee <jordanrhee@google.com>, Willem de Bruijn <willemb@google.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Matt Olson <maolson@google.com>, 
	Ankit Garg <nktgrg@google.com>, Amaan Cheval <amaan.cheval@gmail.com>, 
	David Awogbemila <awogbemila@google.com>, Catherine Sullivan <csully@google.com>, 
	Eugene Lee <eugenehlee@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Eugene Lee <eugenehlee@google.com>

User XPS settings are lost when the GVE driver performs a soft reset
because the driver overrides the user XPS settings with the default
mappings.

Remove default XPS configuration when the driver performs a soft reset
and configure default XPS mappings only during driver initialization and
when the TX queue count is adjusted.

Store the CPU affinity mask assigned to each notify block in
gve_setup_notify_blocks() and reuse it when configuring XPS rather than
duplicating the CPU affinity calculation logic.

This issue was hit on GCE VMs when modifying queue counts or ring
parameters with custom XPS mappings, and the fix was tested on GCE gVNIC
VMs using both GQI and DQO queue formats.

Fixes: 4edf8249bcd1 ("gve: Add netif_set_xps_queue call")
Cc: stable@vger.kernel.org
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Eugene Lee <eugenehlee@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
 drivers/net/ethernet/google/gve/gve.h       |  1 +
 drivers/net/ethernet/google/gve/gve_main.c  | 42 +++++++++++++++++++--
 drivers/net/ethernet/google/gve/gve_utils.c |  4 --
 3 files changed, 39 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 143d8cd595aa..6180434d5776 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -673,6 +673,7 @@ struct gve_notify_block {
 	struct gve_priv *priv;
 	struct gve_tx_ring *tx; /* tx rings on this block */
 	struct gve_rx_ring *rx; /* rx rings on this block */
+	const struct cpumask *affinity_mask;
 	u32 irq;
 	bool irq_requested;
 };
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 35cf0f06a0f2..074ccbbf449c 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -624,8 +624,8 @@ static int gve_setup_notify_blocks(struct gve_priv *priv)
 		}
 		block->irq = priv->msix_vectors[msix_idx].vector;
 		block->irq_requested = true;
-		irq_set_affinity_and_hint(block->irq,
-					  cpumask_of(cur_cpu));
+		block->affinity_mask = cpumask_of(cur_cpu);
+		irq_set_affinity_and_hint(block->irq, block->affinity_mask);
 
 		cur_cpu = cpumask_next(cur_cpu, node_mask);
 		/* Wrap once CPUs in the node have been exhausted, or when
@@ -1935,6 +1935,27 @@ int gve_adjust_config(struct gve_priv *priv,
 	return 0;
 }
 
+static void gve_set_xps_mapping(struct gve_priv *priv, int old_num_tx,
+				int new_num_tx)
+{
+	struct gve_notify_block *block;
+	int ntfy_idx;
+	int i;
+
+	/* Clear XPS mappings for removed queues in case the queue count was
+	 * reduced while the interface is down.
+	 */
+	for (i = new_num_tx; i < old_num_tx; i++)
+		netif_set_xps_queue(priv->dev, cpu_none_mask, i);
+
+	for (i = old_num_tx; i < new_num_tx; i++) {
+		ntfy_idx = gve_tx_idx_to_ntfy(priv, i);
+		block = &priv->ntfy_blocks[ntfy_idx];
+
+		netif_set_xps_queue(priv->dev, block->affinity_mask, i);
+	}
+}
+
 int gve_adjust_queues(struct gve_priv *priv,
 		      struct gve_rx_queue_config new_rx_config,
 		      struct gve_tx_queue_config new_tx_config,
@@ -1942,6 +1963,7 @@ int gve_adjust_queues(struct gve_priv *priv,
 {
 	struct gve_tx_alloc_rings_cfg tx_alloc_cfg = {0};
 	struct gve_rx_alloc_rings_cfg rx_alloc_cfg = {0};
+	u16 old_num_tx = priv->tx_cfg.num_queues;
 	int err;
 
 	gve_get_curr_alloc_cfgs(priv, &tx_alloc_cfg, &rx_alloc_cfg);
@@ -1954,7 +1976,10 @@ int gve_adjust_queues(struct gve_priv *priv,
 
 	if (netif_running(priv->dev)) {
 		err = gve_adjust_config(priv, &tx_alloc_cfg, &rx_alloc_cfg);
-		return err;
+		if (err)
+			return err;
+
+		goto config_xps;
 	}
 	/* Set the config for the next up. */
 	if (reset_rss) {
@@ -1965,6 +1990,11 @@ int gve_adjust_queues(struct gve_priv *priv,
 	priv->tx_cfg = new_tx_config;
 	priv->rx_cfg = new_rx_config;
 
+config_xps:
+	/* Update default XPS mappings for added or removed TX queues
+	 * while preserving custom XPS mappings of existing TX queues.
+	 */
+	gve_set_xps_mapping(priv, old_num_tx, priv->tx_cfg.num_queues);
 	return 0;
 }
 
@@ -3085,9 +3115,10 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (!gve_is_gqi(priv) && !gve_is_qpl(priv))
 		dev->netmem_tx = NETMEM_TX_DMA;
 
+	gve_set_xps_mapping(priv, 0, priv->tx_cfg.num_queues);
 	err = register_netdev(dev);
 	if (err)
-		goto abort_teardown_device;
+		goto abort_clear_xps;
 
 	dev_info(&pdev->dev, "GVE version %s\n", gve_version_str);
 	dev_info(&pdev->dev, "GVE queue format %d\n", (int)priv->queue_format);
@@ -3095,6 +3126,9 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	queue_work(priv->gve_wq, &priv->service_task);
 	return 0;
 
+abort_clear_xps:
+	gve_set_xps_mapping(priv, priv->tx_cfg.num_queues, 0);
+
 abort_teardown_device:
 	disable_work_sync(&priv->service_task);
 	gve_teardown_device(priv);
diff --git a/drivers/net/ethernet/google/gve/gve_utils.c b/drivers/net/ethernet/google/gve/gve_utils.c
index 930555ac8fe9..2750c8c18fbe 100644
--- a/drivers/net/ethernet/google/gve/gve_utils.c
+++ b/drivers/net/ethernet/google/gve/gve_utils.c
@@ -26,16 +26,12 @@ void gve_tx_remove_from_block(struct gve_priv *priv, int queue_idx)
 
 void gve_tx_add_to_block(struct gve_priv *priv, int queue_idx)
 {
-	unsigned int active_cpus = min_t(int, priv->num_ntfy_blks / 2,
-					 num_online_cpus());
 	int ntfy_idx = gve_tx_idx_to_ntfy(priv, queue_idx);
 	struct gve_notify_block *block = &priv->ntfy_blocks[ntfy_idx];
 	struct gve_tx_ring *tx = &priv->tx[queue_idx];
 
 	block->tx = tx;
 	tx->ntfy_id = ntfy_idx;
-	netif_set_xps_queue(priv->dev, get_cpu_mask(ntfy_idx % active_cpus),
-			    queue_idx);
 }
 
 bool gve_rx_was_added_to_block(struct gve_priv *priv, int queue_idx)

base-commit: c1c39137dcc3134010566ff29a81c93124efa539
-- 
2.56.1.915.g69d5ec7298-goog

