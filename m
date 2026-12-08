Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760498;
	b=lZ1bgvMDKnYjNfCSjM7CuMpSQJYUotBEySK9KsFSkw4Nm5pe7J/s04sUb/zPVui4ok87
	 b7MZ6ToGWkZn+KSbsQgEMGu38TkPsyXq0gamxeQez2XopPns0b6MtZELCLpbNiiLLC/Vt
	 ARocNc7huBIu+ikjNVNttPy9qCaESttUvTLG45zg7sJhqe/ZbxOc5VJzqoRXm68/ACJbE
	 mftfwZdD7ynGf2Ay0dROIH15+m+BbDZqhzREz1UPs+nHDRRhO0nvrCuzmZqsgIDyf0Zp+
	 YSbpNj1iVAcLbtn76/c0A4GfuhcAO1Gvx0tlyd36kdUneMxJxS4ZQnl2ZSlpbK0Eccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=q+sMJB1V/upvVdcmxCVf6/B0yg0g/Zf2yL6SCDuqEMQ=;
	b=ddH9xoOgoHuRujy6mfkaCj47+67VB5n1FYbAP0xndMpj7vcfKKLRl1g+RANFQ822BuDn
	 3PnGuXUNZtoONL+vDsx6vCeSpqzdeZ7oSB3XITWki8EdEnn8WXv9CAIfjua3r51DYX+hp
	 KRnwW3DzrDWY+JXjY9xzRplRuP1uMEdbWl+Pa6pXjShpWbtsQ1Y+0tw0SgH+TsG9ChuDJ
	 3ZuQyeljsQa8f7GUoDghMHWSofovwN5j/N5gUU/dw1BdFY8EL/ETpsCfkL/hRODXCAwEj
	 21UvhOQZwsQs9i6JXWGwRyjYiQyH4qxeYVDaXJpmYXIrsAf8TjFcgI8rqKKH3WR/riA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FoNzedlT;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D248606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D248606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FoNzedlT
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso99403a12.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760498; x=1797365298; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+sMJB1V/upvVdcmxCVf6/B0yg0g/Zf2yL6SCDuqEMQ=;
        b=FoNzedlTfYirBFnkyfkx9Dw8MpmTlE4ngsOK4vAnHOXNJ5DRqsPnV1PRiFpFsDn59O
         VfXNLK53CEm7N7ktuLvw6S/gPb0DCAHfOsqalKTVPZLltQ0DOzZ8vbAtV653PkN2HyI5
         TP5zrvX2bphDl/KfYgZBpuLixzQLMfSlSfVfe/tuV66JTq08NYUiWlgNvTaIqFD/Urtg
         GJAMUgUt206fo3jjCX69QWpSCNy6BK8SrDzyeY3ZfSKbNNJQhSWXhJ+RbGrstuSC45Od
         WUO/xCl9ImCfj+Slth26wHGJKq7qb6QfQ78ija3IcowCtxrVi6t9uplr8AV34ti1Qnll
         /8xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760498; x=1797365298;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q+sMJB1V/upvVdcmxCVf6/B0yg0g/Zf2yL6SCDuqEMQ=;
        b=aSj0X+9uknKrS0vxBYc5qG5ECS2h/WguCa6rrWagvwJY0xMb+bNqMk77TgdvwiMwfz
         X9xf/7HD5K6039Ya4oOUTiQJlgM8+U04f9S+6gaecWauPm+m+tGaR20JYkpONybM+vCs
         6NiyXPFGahxFe5zMDbA4Onn3h6IlFbR0v6nd0X0CVDnyVIzNXsao9BFmu31f4DY+ZJXf
         N/LozE8/ogToqATmBie1Y6H/RecHVvHxgEmEoE28pET5J7iGOhbhxTcj60byrk6zGMYv
         1PUZg7vdTYofV0lYK4t/73h7D/hOPZRxtUYIY4eB3i/bhZxaidqJ34/D5clV1F+4MZok
         7MVA==
X-Gm-Message-State: APuU4Z8FIHcuNsBtQ9Xe/R18BtTYDT7mkxl5HYHxsDuIyAFs3dNsPW77
	veW6QzuM94h3dDCMu7IeEl9M5IGAAvrQtTJkVaUYO35R1FJMqNRs1k1EbIentbgWnrATt4WV0Up
	IIcullB47hcOd0VhDK3+kUa9djJlTi1ziqPO5lAskoQY8hVBurQs4md+xl+461cYkbDG0B9J6pY
	SybJVQQ8uWg3uWW0VLgxzr8eYMJTPfBq816DmFRqFHPAz7q2RBcYk4
X-Received: from pgbm10-n2.prod.google.com ([2002:a05:6a02:618a:20b0:ce1:6302:cec8])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6372:45b3:b0:3e2:2b76:bf40 with SMTP id adf61e73a8af0-41c5b1e6dc2mr343406637.26.1796760497673;
 Tue, 08 Dec 2026 12:08:17 -0800 (PST)
Date: Tue,  8 Dec 2026 12:08:07 -0800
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
Message-ID: <20261208200808.1472894-4-treapking@google.com>
Subject: [PATCH 6.1.y 3/3] gve: Fix link flap after ethtool ops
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
[ Pin-yen: no ctrl_ops or gve_queues_start(); check link status in
  gve_open() and hold rtnl_lock() for the service task's link update ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
---
 drivers/net/ethernet/google/gve/gve_main.c | 54 ++++++++++++++--------
 1 file changed, 36 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index f5df568eae0a..8ac72912b50e 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -987,6 +987,34 @@ static int gve_reset_recovery(struct gve_priv *priv, bool was_up);
 static void gve_turndown(struct gve_priv *priv);
 static void gve_turnup(struct gve_priv *priv);
 
+static void gve_handle_link_status(struct gve_priv *priv, bool link_status)
+{
+	ASSERT_RTNL();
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
 static int gve_open(struct net_device *dev)
 {
 	struct gve_priv *priv = netdev_priv(dev);
@@ -1028,7 +1056,7 @@ static int gve_open(struct net_device *dev)
 			  round_jiffies(jiffies +
 				msecs_to_jiffies(priv->stats_report_timer_period)));
 
-	gve_turnup(priv);
+	gve_turnup_and_check_status(priv);
 	queue_work(priv->gve_wq, &priv->service_task);
 	priv->interface_up_cnt++;
 	return 0;
@@ -1396,23 +1424,6 @@ void gve_handle_report_stats(struct gve_priv *priv)
 	spin_unlock_bh(&priv->stats_lock);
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
 /* Handle NIC status register changes, reset requests and report stats */
 static void gve_service_task(struct work_struct *work)
 {
@@ -1423,7 +1434,14 @@ static void gve_service_task(struct work_struct *work)
 	gve_handle_status(priv, status);
 
 	gve_handle_reset(priv);
+
+	/* Serialize with the synchronous link status updates, which all run
+	 * under rtnl_lock.
+	 */
+	rtnl_lock();
+	status = ioread32be(&priv->reg_bar0->device_status);
 	gve_handle_link_status(priv, GVE_DEVICE_STATUS_LINK_STATUS_MASK & status);
+	rtnl_unlock();
 }
 
 static int gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
-- 
2.56.1.987.g2ec0ab4260-goog

