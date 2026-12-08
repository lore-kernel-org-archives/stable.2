Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760194;
	b=CciwqKNFPyE06/QitmbDgXOOBqOjUrzMXdI8+cei0UtY9yuBXmQ3FMPeUmIfG2iffbDC
	 83IIJlUJyGS54pJlbCJaSPL3enrMkmzrAFQmKnr4MJwenQFmiCed+5PfFC3X+1hfasY6A
	 oPIMlqCYYSCIrahHIDs9gs9Mwp0Fx5giqaeCSEkm46md4IOvYLw4DQECkMVailPwfo9Y8
	 Wo5RRUATU4Yp3FM29JaiJAHgJqczGf2m8nGtMx5AY4tj2Wzp1Jk+YS+LEJJpnGFPN/MiV
	 2/Gz+VWg7Hudk2BzUuLdegdQMliEe7Ye9U7qa5WMXuJ9mFyDURl9PEJsfgOHObtPIWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XURUH/M3Cm+0E/bYNHHs7UwQw03IKN0YZCzGyf4H2KY=;
	b=bBwBVSKE4zOOf0QW+RgjNxTwtt20uP+vpMKaU1bJuaUBsgT5+jhRDiD9BAfe9dugQgFZ
	 Dw3NRQJtAujxrGzJRet5PrJ4q1ILZWfz2FQRs0khV5dhm3x5CJhXG4xx5QrXWFSJdYqZy
	 qRA53Oi9gqT6KLrHsdCUoDjtc387n9rCAgH4+hSo31rWxuxIz64uy8NiLL0pj+KkbNBH5
	 6WGKYaG9l5S0Qwf2s7nUMVNAP4ClCjuIaRc9cG6EgssrpjYSfSKtzZXctIQKhFqabpP4N
	 TZLkkmzONDWCPnQGmAUrLHtDzLE855G3VSj8p88qsZFje6pDWNUkM2sEnqW+u7e9eug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C6YYeEk8;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3DC606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3DC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C6YYeEk8
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so1721985ad.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760193; x=1797364993; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XURUH/M3Cm+0E/bYNHHs7UwQw03IKN0YZCzGyf4H2KY=;
        b=C6YYeEk8GnL5p3TxEdGG6+mLFuNoCFNVeDmbHgtz2fn/ed0t0NO9426lGNEHC+8p9B
         lLKmvvV2rlgWVDZYU15YmGwXyBY8X7WrX3KDst1d1WLQ2vt2wBPykLHK/+2voF3wmZna
         dM43JFdy2oc9Q3XUWvmW3V40JpSuuSPwyjslxz/FoaisHwKuL92hZR+ILRyz2pZCzFzH
         zqBTlfaNmmw44hY5eurmo51YPfn0KSpT171xxjmIot+hfXzoa3fOzUx5pPhoGgl7iLqj
         GWQlmcQPURASwkGV2/SQwOCc5XsOsaPNwLU7ZPXaqygqHzjEarUh/gKp0tfiU1tTMjo+
         exIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760193; x=1797364993;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XURUH/M3Cm+0E/bYNHHs7UwQw03IKN0YZCzGyf4H2KY=;
        b=ilgELB+R2vWuZYgG9cF9XZEgGgtgcvUpiagPNj/KDxzpWzBz9sw2qCtkoZtP984XD8
         Maz8pH8W6s62qoWPKIL61XKzhiHwYx04EHzqjMgEFtmYNhWYoWsUL37BKb9xw8ngZ7qZ
         ePcAqd//kzyxGS8x6sJljC1sTzP7eHWa3FqxIv3H+0Q2EIQqHMQ3JHMr7X9iH86EpWsh
         PpiPh8C8iXIMic2Bfiv2KlmJJAS/rQWBMC/o0rikDyiJgABy9RQYvo6r612ElatpszRR
         La9SRBUbL+7wCSx2j++/lGIiM+1Xx0z4Kxrn1wFOpyZtMBbXOFzM5uG5k/woj+z5CJoE
         2TgA==
X-Gm-Message-State: AB4q+uE7WFEYm+jjaO8WaxDTtKmLCKPcq6M90lxMdxfa0AxoKfbwX7iy
	KKBbA8r/8OIh6FjfZvkE3fqCN2Dorct60CxOnzM4tL+/zc5vBugWMBFfEDNbKYe50HMIFMK9dm3
	2d15ueaJmR1SXfs6kt6XeqmttizGZDnMHffiV6FQnDujJlcBOTrSviSgRvt4hKRZT6pdjGOUZhr
	1YBOkLFuytFJzSTR5XI2cYbgP5yPCIY6TeGRl6dawOrjO7jUFjp3YC
X-Received: from pfvx22.prod.google.com ([2002:a05:6a00:2716:b0:8e2:9760:1720])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2f0f:b0:3b5:32db:11b with SMTP id 98e67ed59e1d1-3b86f6ce7e6mr624887a91.22.1796760192817;
 Tue, 08 Dec 2026 12:03:12 -0800 (PST)
Date: Tue,  8 Dec 2026 12:02:33 -0800
In-Reply-To: <2026112552-alone-savior-3936@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026112552-alone-savior-3936@gregkh>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208200233.1459239-1-treapking@google.com>
Subject: [PATCH 7.3.y] gve: Fix link flap after ethtool ops
From: Pin-yen Lin <treapking@google.com>
To: stable@vger.kernel.org
Cc: kuba@kernel.org, hramamurthy@google.com, joshwash@google.com, 
	Pin-yen Lin <treapking@google.com>
Content-Type: text/plain; charset="UTF-8"

[ Upstream commit b1a53c452457d003909ea5a55fb8190012dac947 ]

When modifying device features via ethtool, GVE causes a short link-down
after the ethtool command completes, which can break scripts that use
the network interface right after the ethtool command.

This issue was discovered and actually triggered by the
drivers/net/ping.py selftest. Modifying checksum offload features via
ethtool caused a transient carrier drop ("Lost carrier", DHCP lease lost),
causing the immediate ping invocation to fail.

Fix it by calling gve_turnup_and_check_status() in gve_queues_start()
instead of deferring the link status update to the service task, so the
carrier status is updated synchronously before returning to userspace.

Take netdev_lock() around the link status update in gve_service_task(),
so that it is serialized with the synchronous update. All other callers
of gve_handle_link_status() already hold the instance lock.
Still queue the service task after the synchronous update, so that a
reset requested while the service task was disabled during gve_reset()
or suspend is handled once the queues come back up.

This change was tested using the DQO RDA queue format.

Cc: stable@vger.kernel.org
Fixes: 3b7cc73628ff ("gve: Use link status register to report link status")
Signed-off-by: Pin-yen Lin <treapking@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
Link: https://patch.msgid.link/20261109182036.2910559-5-hramamurthy@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Pin-yen: no ctrl_ops; read device_status directly and hold netdev_lock()
  for the service task's link update ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
---
 drivers/net/ethernet/google/gve/gve_main.c | 64 +++++++++++++---------
 1 file changed, 37 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index cef8b2cfaac9..58782963f125 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -19,6 +19,7 @@
 #include <linux/workqueue.h>
 #include <linux/utsname.h>
 #include <linux/version.h>
+#include <net/netdev_lock.h>
 #include <net/netdev_queues.h>
 #include <net/sch_generic.h>
 #include <net/xdp_sock_drv.h>
@@ -1450,6 +1451,34 @@ static void gve_queues_mem_remove(struct gve_priv *priv)
 	gve_queues_mem_free(priv, &tx_alloc_cfg, &rx_alloc_cfg);
 }
 
+static void gve_handle_link_status(struct gve_priv *priv, bool link_status)
+{
+	netdev_assert_locked(priv->dev);
+
+	if (!gve_get_napi_enabled(priv))
+		return;
+
+	if (link_status == netif_carrier_ok(priv->dev))
+		return;
+
+	if (link_status) {
+		netdev_info(priv->dev, "Device link is up.\n");
+		netif_carrier_on(priv->dev);
+	} else {
+		netdev_info(priv->dev, "Device link is down.\n");
+		netif_carrier_off(priv->dev);
+	}
+}
+
+static void gve_turnup_and_check_status(struct gve_priv *priv)
+{
+	u32 status;
+
+	gve_turnup(priv);
+	status = ioread32be(&priv->reg_bar0->device_status);
+	gve_handle_link_status(priv, GVE_DEVICE_STATUS_LINK_STATUS_MASK & status);
+}
+
 /* The passed-in queue memory is stored into priv and the queues are made live.
  * No memory is allocated. Passed-in memory is freed on errors.
  */
@@ -1514,7 +1543,7 @@ static int gve_queues_start(struct gve_priv *priv,
 			  round_jiffies(jiffies +
 				msecs_to_jiffies(priv->stats_report_timer_period)));
 
-	gve_turnup(priv);
+	gve_turnup_and_check_status(priv);
 	queue_work(priv->gve_wq, &priv->service_task);
 	priv->interface_up_cnt++;
 	return 0;
@@ -1607,23 +1636,6 @@ static int gve_close(struct net_device *dev)
 	return 0;
 }
 
-static void gve_handle_link_status(struct gve_priv *priv, bool link_status)
-{
-	if (!gve_get_napi_enabled(priv))
-		return;
-
-	if (link_status == netif_carrier_ok(priv->dev))
-		return;
-
-	if (link_status) {
-		netdev_info(priv->dev, "Device link is up.\n");
-		netif_carrier_on(priv->dev);
-	} else {
-		netdev_info(priv->dev, "Device link is down.\n");
-		netif_carrier_off(priv->dev);
-	}
-}
-
 static int gve_configure_rings_xdp(struct gve_priv *priv,
 				   u16 num_xdp_rings)
 {
@@ -2104,15 +2116,6 @@ static void gve_turnup(struct gve_priv *priv)
 	gve_set_napi_enabled(priv);
 }
 
-static void gve_turnup_and_check_status(struct gve_priv *priv)
-{
-	u32 status;
-
-	gve_turnup(priv);
-	status = ioread32be(&priv->reg_bar0->device_status);
-	gve_handle_link_status(priv, GVE_DEVICE_STATUS_LINK_STATUS_MASK & status);
-}
-
 static struct gve_notify_block *gve_get_tx_notify_block(struct gve_priv *priv,
 							unsigned int txqueue)
 {
@@ -2441,7 +2444,14 @@ static void gve_service_task(struct work_struct *work)
 	gve_handle_status(priv, status);
 
 	gve_handle_reset(priv);
+
+	/* Serialize with the synchronous link status updates, which all run
+	 * under the netdev instance lock.
+	 */
+	netdev_lock(priv->dev);
+	status = ioread32be(&priv->reg_bar0->device_status);
 	gve_handle_link_status(priv, GVE_DEVICE_STATUS_LINK_STATUS_MASK & status);
+	netdev_unlock(priv->dev);
 }
 
 static void gve_set_netdev_xdp_features(struct gve_priv *priv)
-- 
2.56.1.987.g2ec0ab4260-goog

