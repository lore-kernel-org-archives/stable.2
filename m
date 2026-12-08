Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760481;
	b=mcoOevHohsq9qar/bh370YkraBlktYNLbG0ySk5znNmuARjc9aHi0isXtlldzVdbI9hx
	 Z8X2LBaJIksnex9kRTFs9MjIbQhGVJjYAH3qjWNnrTtcZrPEGbztIyfivFgvPOhzU4rhv
	 jYkI/ijpYKhiCUPtCWVFLr2z8SgpWFiHlBQR0RzxsvrUd+dLi4CZMWiYBQcZpfzu/wY6C
	 FTqIuHP2KdW18zkLjW2QbhmO6iflQmgLw4WnNJc5V5zT+72KEaM8ofvQxUmOGbHpxkmpk
	 ex63ZonyxrGI2nvTy6Aq1kZNhxaSWgrEvrsaHF9mZDkABt2/jBD3ii80wi8/8IEwgcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=f+UaemKT0aGimlKhnGehhBP3/tTkEquZdWe4ayYyqF8=;
	b=ajNoLTnX88lO6JQjcdYZbLkRO7NSg46xCC2Fm8reF0RwP3y490VQ7qPmNemzW90Y1Yi9
	 preNc2o0JtHERd3jThZdIlteU8Qu5OJqKCOTJ9bazb7P4cNFkB+57Hlun36I0QKzsMjx7
	 pCQda+ptof041I+pUpVB3KgedpLWdiii2VVhBK4KZvskw44ABCo6t2ZC/LCTTwXGXjCGw
	 HTfS8m3YocI0iH/xRRWQWyeZs22OF0nyElKG8hjea++QncrcRRdzVO4ufn+3ouh0wz8Ko
	 dHgHy5vTT3yjcJlGtPbr068fwC5zDPoeY5YcGoJlXhrKZUbQx7LeHjMsdV111y6Ybog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UDcm0u8k;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0363A606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0363A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UDcm0u8k
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ab8b4887d4so56914b6e.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760480; x=1797365280; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UaemKT0aGimlKhnGehhBP3/tTkEquZdWe4ayYyqF8=;
        b=UDcm0u8kr8QRljnp2stkKi8O8SyUeSA6TDuMK31xf0EJbNuctSnX+RqadncWUACsfZ
         GLqkgZVdkH3+4kS6eTeJjjXxCmMBABRD6rPk66JomDYxGXNwk8PS548jhEgo+UpyUGZR
         mVDN6FYWBexjWmn4jCVImEeOQoIBpo2wB3XYWajrcTpQ+aTTDitjknkx9ZaYpIKCC2Gc
         McQVcHyGwe1jZfQVP4DmKIofkH0fnBFdaBEXDa+hwYzJGMIJDyekXPi446wsutdWf+Cx
         xDbTruuuc/xdp5oP5krFUJftpgYQN5XGz6o7FjGdEQYWKvAO6wwSZOhO9I1Ho3jcDwFz
         N7fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760480; x=1797365280;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+UaemKT0aGimlKhnGehhBP3/tTkEquZdWe4ayYyqF8=;
        b=HLfz78cUTWQzJ0DC0EK9opP40uGj/Drtr4HMIttgPHZPZ3Rs5t0GBC4G5tJL1Hn/ga
         NGrOqtR5vq/gF+9B4czQlSbhGZKoXDEc9nHgNMJFIjNckihqK046yYLLHoRvqrjUW90p
         VxY3NNPSeNoHp4g9VW8Km59CC55bzfRPrkiPeEbwIstj8DElU17VHaaUi2EwGQR7yQYa
         C/lA/ujeothK/XjtjOz88qNZvToSqCuzS58n5cC43H3zKekMTVDs7B7UjZwKls6m1RPE
         WFBEP31t+U/azuyKixq6lWqzZfazMEry0P4POZpRX2pvAjsXEAIe6p6pw75gglV6wKgu
         bI2g==
X-Gm-Message-State: APuU4Z9OtKF0w54sg+Bf1nNjx74GLTwho+vmeRxSP5TDgiGYWDad5UOH
	ehKCdAwXzTN+4ukkWS9VZpGxxhs7DYOEOGL0Qg2jwG4gmivMoB/Uj8jRbq9GfAPrO5rifgLIidA
	QE+U5d0MWinxl4rS+KWKXkq/X2se8XCYUXTWS1MkVpDD70np79ulGaAFiMW93XGtV3eYRhqr7dC
	7XmP3rLxGL+uGZU7qq9kOxEO3LFxfQ1mbasBmPKKDvxXJqdieejcX4
X-Received: from ilmz1.prod.google.com ([2002:a92:da01:0:b0:53d:20f2:6884])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c124:b0:4e4:86b1:f7a0 with SMTP id 5614622812f47-57f93f66ca3mr328111b6e.53.1796760479571;
 Tue, 08 Dec 2026 12:07:59 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:52 -0800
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
Message-ID: <20261208200752.1471802-3-treapking@google.com>
Subject: [PATCH 6.12.y 2/2] gve: Fix link flap after ethtool ops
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
[ Pin-yen: no ctrl_ops or instance lock; read device_status directly and
  hold rtnl_lock() for the service task's link update ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
---
 drivers/net/ethernet/google/gve/gve_main.c | 63 ++++++++++++----------
 1 file changed, 36 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 34e1e421cef8..892bed5000a2 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1399,6 +1399,34 @@ static void gve_queues_mem_remove(struct gve_priv *priv)
 	gve_queues_mem_free(priv, &tx_alloc_cfg, &rx_alloc_cfg);
 }
 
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
 /* The passed-in queue memory is stored into priv and the queues are made live.
  * No memory is allocated. Passed-in memory is freed on errors.
  */
@@ -1460,7 +1488,7 @@ static int gve_queues_start(struct gve_priv *priv,
 			  round_jiffies(jiffies +
 				msecs_to_jiffies(priv->stats_report_timer_period)));
 
-	gve_turnup(priv);
+	gve_turnup_and_check_status(priv);
 	queue_work(priv->gve_wq, &priv->service_task);
 	priv->interface_up_cnt++;
 	return 0;
@@ -1603,23 +1631,6 @@ static int gve_add_xdp_queues(struct gve_priv *priv)
 	return err;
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
 static int gve_set_xdp(struct gve_priv *priv, struct bpf_prog *prog,
 		       struct netlink_ext_ack *extack)
 {
@@ -2015,15 +2026,6 @@ static void gve_turnup(struct gve_priv *priv)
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
@@ -2285,7 +2287,14 @@ static void gve_service_task(struct work_struct *work)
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
 
 static void gve_set_netdev_xdp_features(struct gve_priv *priv)
-- 
2.56.1.987.g2ec0ab4260-goog

