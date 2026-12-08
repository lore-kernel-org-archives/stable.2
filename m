Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760473;
	b=HOURMmVMUYW1K33+wQIMlLeluk+R2Llr5JejSX16lJ+j2zQsGIJraEO6UOssFo9wkzjz
	 ecxJHw02uuDsgS5uH32e5CcyoNAjrOW55X66YZ8dIoxdOdVjthNkhLAU4ygLEnmFyDAQC
	 osYtfvXWXqriRUF4XMaiwHd3tn719p0axTlqSE1STilh1+eQ/pUWuen7Sb07bZEZO/bk4
	 /h7DbqzYlErNVOTgJz9kLzyMZ2OoPw31WWtsi+TIpjXOGZtFCS+EKbdnTJM6SvFntR8qB
	 zm++bcTgGPL5ssJDqp++6P6Ax24DvVw+oDuiMcnb6A7NNhdMNUeyyzO0WTyq5BhwAtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GGn2Zr+gcvH+aFa2pv4u2ZxOf6t2RLZEcClu8FZZ1NE=;
	b=NtIjS61UMXv8Ul9H6z+81v8RYRgCeo7fzqhC2i91HvIWRUtsYQMlof87PUx7ICLx/SsN
	 JaGIxh6qSmjS2Hn0z7A8qgL6qudDxC2kyC+g1z6vviReSd5Yr2rvXOaKhL3mILGR04YD8
	 Y+IJ0DMwpQYPMNkqAvcZmjNtatz5K56NcjWMVSU4XuMlV/xppSwr/Zn3Y6V0efGspeDsy
	 segbUhZBD91F0VMxzltgWKUnRdEU0RFyHJETLJcUqAiaCLn2BwGWPnXEhLcX/OI5BITrL
	 cIBB1J4QFv4fPqh4DioR4GPBVXgnLvJarHRD8OprLQNHiXDi/pfrsP0qUyL8pIwNUTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eEWRJh+x;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01D2606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eEWRJh+x
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so209696a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760472; x=1797365272; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGn2Zr+gcvH+aFa2pv4u2ZxOf6t2RLZEcClu8FZZ1NE=;
        b=eEWRJh+xGYERiUUkjLKHC1WJtvLaKxt99xcFtUxxy99acUHXRt9q4YM9uYAawkI9sR
         f9hzXlYuQQBZTSt3CgLar/3bO1s60IqJI4R565ZDQ74fODReMVmXLc6iVJYsVwLf1J6h
         HmF6iJ6GsA1RuDIrCsrMXuEksSB+ZqbjLhv3i2yJSNJEr3hwx2RS9eqPFCdEGq+nPHA6
         c/qPsO7pLleF1F5oKDA+gQIJtKFDgtvzjsroWMirJ+SKiQrgdiiiHo4IMMlhLHxKYiCD
         LH0mvp9o/p+BTUVKHuvhqZ54VHx4JKWbQORw2i8zG9q4g+yI4O6+qCRKG9yd1xCpgX84
         V7SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760472; x=1797365272;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGn2Zr+gcvH+aFa2pv4u2ZxOf6t2RLZEcClu8FZZ1NE=;
        b=hEQ8iI5m6GQxHkgWgkYM/rlFzn3MXKc8Nz1zdHfIU4Iji9faQPGkVCJrla+FRzaiJa
         t8kMtLbUPwBXmUAbQ/mf5+n2k71SafiaEel7lEO+IM4sBGuiR7jLCvp9BpWRKA81nFGi
         e+Gx9Ym7IKGMNgKKBBEnPUxup8/hDwuWIWhwRnLtDUZ0XydkuOYA2GqEL2Ne7jizE+lw
         XFPqYvnLXT+i7f8hPT5Lzw383WbnbwME2fO7BMN093u3WVUt+oewsu7CHJYIRzrbOGT5
         2Pdiwz2nTXqsuLG6CtCA4+/HIWLG7JejEVf0M/44wogrM/VOovKsBcMNvalqA/jIG89b
         Ds7Q==
X-Gm-Message-State: AB4q+uF+OTHtkNpOaYOtijZCTh9CuFH93kpFndLxjhlRm7CPdB1oChky
	AcMuQ2RV1trUlkVvWRn1iSbKyBr2xGhLLuBRzv3HsunYnnhPWNYkWy/qKciY9BVBe5LKueyeBdp
	G4vPLxHwiYfSJ1LknLklUTfKj+fVpUsTwrU5/KcDPtT8yFX/bgq98xHgcv3i/JeAj4uHvi2X7MZ
	Csj8oyHmFvklCOMrOd64FqPfNwpVBwgGA6v+3O7KeyvgV8bb7p5QQ0
X-Received: from pjbsw7.prod.google.com ([2002:a17:90b:2c87:b0:3b1:cec2:5b9])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b83:b0:3b6:2023:699f with SMTP id 98e67ed59e1d1-3b86f5563c8mr692882a91.59.1796760472033;
 Tue, 08 Dec 2026 12:07:52 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:40 -0800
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
Message-ID: <20261208200740.1470989-3-treapking@google.com>
Subject: [PATCH 6.18.y 2/2] gve: Fix link flap after ethtool ops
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
index 86bb3d46ffe8..e46e6590f192 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -18,6 +18,7 @@
 #include <linux/workqueue.h>
 #include <linux/utsname.h>
 #include <linux/version.h>
+#include <net/netdev_lock.h>
 #include <net/netdev_queues.h>
 #include <net/sch_generic.h>
 #include <net/xdp_sock_drv.h>
@@ -1407,6 +1408,34 @@ static void gve_queues_mem_remove(struct gve_priv *priv)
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
@@ -1469,7 +1498,7 @@ static int gve_queues_start(struct gve_priv *priv,
 			  round_jiffies(jiffies +
 				msecs_to_jiffies(priv->stats_report_timer_period)));
 
-	gve_turnup(priv);
+	gve_turnup_and_check_status(priv);
 	queue_work(priv->gve_wq, &priv->service_task);
 	priv->interface_up_cnt++;
 	return 0;
@@ -1562,23 +1591,6 @@ static int gve_close(struct net_device *dev)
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
@@ -2059,15 +2071,6 @@ static void gve_turnup(struct gve_priv *priv)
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
@@ -2410,7 +2413,14 @@ static void gve_service_task(struct work_struct *work)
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

