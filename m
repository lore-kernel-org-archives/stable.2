Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760489;
	b=uYfRM4hgYvklAFcDRLi8pqn6Zr85ctv/JRxpN4uX+cP79jMnE5xyxukT6KTnqxdCzwUg
	 Vvif9YdmmRXwj1Ji05eiJUxK3IpRe2BV93eV6aqFLfYVb1nvhmOQ092rBDbkJYMN/JPFb
	 JEb2EzW4OkK1BznQB/ZA1N8i1/1FU+NhfApqu6/fb98K88Jha4Vy5ucjyste9+aOoeOWG
	 NQzABT7RsQyq66w5PVJzgJexH2rOaNVrHSSnmyjjwTceQ06Bh/BRfGIP22J/VwBNojm5s
	 3F8wACRzpniH14hP93uN6wE9B+EQ9WXZ9VU/Xx8WPXWLSxG5CNO3uS109ukne2L1edg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=68dNx9gLuvA9eyZIN9L9Qu0Yu0znK951yX81C00vLWg=;
	b=nuLepNs7AFyu22VDxhlEnsBRnL8Jj4HyAQHKrhf+2TKI3vnJzEWzlyBoKThHRrIY4oF6
	 b5HfphG9GCO1cLEdsVPcaFpWotYBnTYdCIxH6/zSKiEB5T2HDGp5tS22FaObHwI58GsGx
	 se7C6/1kVoYNZ1iwZD8Q5PWaUDsUA91IB2+yilxb0OTOQe1AMWXJ8qTwuqA8q6krjTkRF
	 G81EUf8BN2SLtU2RigFqGdWeAQ8yq/CkXXr8sWHNRDLPlWMsQ2CXwKTQIRMnOeOrSz2Wf
	 PSFUxJFHcsy+71yTMYifwH0Bi/Wmds5GKkINrypLtqI5AzLpAqNbkFdQ8rqm08Zq4Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--treapking.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jlYYkV4A;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FB2606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FB2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--treapking.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jlYYkV4A
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so2948775ad.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760488; x=1797365288; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=68dNx9gLuvA9eyZIN9L9Qu0Yu0znK951yX81C00vLWg=;
        b=jlYYkV4AQzzRlIZwO5JJDjX68pPrIbHdossPmVM6x6tVUmyuhJgEFZhhVs1RkDchCh
         mRG5VckeOvtub2ev8y316nghFqjddINfqmafEAC2EDLwdvHmF01ycEGFU6Gqpx6JEFlC
         bP3KusmmGyYiLAE9dYsh58BELZFBj+8KYF81qADQ9Ky0cg10y5rg1pUbvlZK4arL3r+U
         nBcIiyoxFc2GZBw+POfm4kM4bHZyz6yUNmhXsAjD0Iv5qK3jo0hFwQ2RCxair7HogdqP
         YBFlfuXvu73ygAVwpm8uZhl8dTos2Vyyo2t9/smG7i957o4i2gWqu2N3QNSv72Gvd2hx
         qtrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760488; x=1797365288;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=68dNx9gLuvA9eyZIN9L9Qu0Yu0znK951yX81C00vLWg=;
        b=IiptBub6mH5dervxZdzYU0HU5ZpptLH4scedwzjR6Rj2Kru5rw56b4BVYUlpHMeMrt
         OWDuWo5gXgBKGJ2+0TkQyFEco7Ams7FuPSaIhFUhAKBYnv30Yb5myfGCOj+vs4qZFRwr
         a6PE0lAs1xRAr7Cca5tuvxERTqVehpi0IxOztAiLjeFbosD1wJWTJoMVsE0f/jq8NQE1
         C6CRLFOQHUR14bIOSNds72uqjJDNY5k7SeV80MN+mTUpF9c7h0fCST79cxe3gRXny5YS
         hgvPXZ3dD3KmZ3Nm3eMI11HKLg63UHwKmLwcENTWZ546DWeVZRbzcC/+Gws1jwkoidEe
         y2NQ==
X-Gm-Message-State: AB4q+uGPrpbD1jaHHe0Hoh9OKr5M6WdBLvTw9Cu+YHZuVnxCk6UPtoXB
	9aubITBxzSKL/S92VxN068d4rteoxCeQiWSxULgZnPXOoyO86cyTbx61sRk1x9CDdjV7CEKxGrc
	iKSr0i4sV5B3VtnRhR4KFAserR2odlx93b/hDXSmdjzMnXBjvOQTVBSJ1Gxm+YkYN1aF6zxrYpr
	q70DW+ap/sP4VJwkhQemeyQ+nQSaTKLzRoTFliHY6iQTFNF9CvVviI
X-Received: from plgk5.prod.google.com ([2002:a17:902:ce05:b0:2f3:ab95:5ec0])
 (user=treapking job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ccd0:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f42c42f4f4mr3228025ad.20.1796760487562;
 Tue, 08 Dec 2026 12:08:07 -0800 (PST)
Date: Tue,  8 Dec 2026 12:07:59 -0800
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
Message-ID: <20261208200800.1472249-4-treapking@google.com>
Subject: [PATCH 6.6.y 3/3] gve: Fix link flap after ethtool ops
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
index 6258eccff052..97677e1a02ae 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1344,6 +1344,34 @@ static void gve_drain_page_cache(struct gve_priv *priv)
 		page_frag_cache_drain(&priv->rx[i].page_cache);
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
 static int gve_open(struct net_device *dev)
 {
 	struct gve_priv *priv = netdev_priv(dev);
@@ -1394,7 +1422,7 @@ static int gve_open(struct net_device *dev)
 			  round_jiffies(jiffies +
 				msecs_to_jiffies(priv->stats_report_timer_period)));
 
-	gve_turnup(priv);
+	gve_turnup_and_check_status(priv);
 	queue_work(priv->gve_wq, &priv->service_task);
 	priv->interface_up_cnt++;
 	return 0;
@@ -1511,23 +1539,6 @@ static int gve_add_xdp_queues(struct gve_priv *priv)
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
@@ -2083,7 +2094,14 @@ static void gve_service_task(struct work_struct *work)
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

