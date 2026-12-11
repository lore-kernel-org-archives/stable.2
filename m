Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979983;
	b=pFt1331fQQGXDKWLAKZ5n6iUqv4wqYw9ra5xfivmsfqMuxMen+dkUStjZnPbU0kpIP2b
	 jO7lJrzMUYUNzqx24wtx1jdGO/OyYd7c47VM1jbdC/0t0+IuuxZk9OhGn4+7So85EPGzQ
	 7Hlrw976xtLVpqgxugodqmYxiMJtbZPTyWzxeiriW7g+WxrcVXRl16PdfImHjgUuo3Ab6
	 LsRJaedfp9Fy3mG7i2mUW5c2Cxh9EXDv2oy5yIHRDu9RwxFtNHl1DJ1bRYTLJ0gGspBG2
	 DsJnfpO2CiHG65r9/G4079sYXW0d4BH4P0alJ7Caf6VstVU5piHOGY/UPPHtd/E4+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979983;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OfuUO5XkeaFneaTFQn5gVflJk3e7Ot//YIKY5fbTSo4=;
	b=42PC3Bg9/WEVI493/AI9HL6aPiywGSk8e7sM2pJs07VBdIZD+/TONaz7QR9kyXMVu0nP
	 UDc4JfQ3jVHyfbU+94fevvFB62ffHsqvV+m2o3Uor0HUyRtHoI6M5ns8dv+CtSRiyVGxS
	 eiB054wTr05W/rsLDyhzgJW6Vl/dAR7hWQV2x3g/gHpUZ4K8vvQuORubgp59SMx9tsLyv
	 eOcY9wDBzAjA0GcCjSPnL2lX8D7TMFVm4Ma4B6r/oYlI8VTiQTF4w+vVtvMVAdi/ekdE/
	 bMmaZOC+PPTZijDSZY2jexfi0LP6plC3bVG7k72ceepJkxNvgij/GD36gfZEGU3rwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=aaqpDm8a;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4279606A696;
	Fri, 11 Dec 2026 09:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4279606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=aaqpDm8a
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796979973; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=OfuUO5XkeaFneaTFQn5gVflJk3e7Ot//YIKY5fbTSo4=;
	b=aaqpDm8a8JhUv2KwL9uI8asXMn+trgo/fGm9K6grvXekaOdwJgri4fS5yJhsD1ojDcEZF9PKYhlZoyw7ZzFPHtVDTvDtO08YI50vmumML8aA5gBmHVXtT/BwcoUvIqz99l1v6JuF0FpYyl3yYaIR4nBH9QSKrbBtfPMu0JJWag4=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436364|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00121819-0.000471185-0.998311;FP=648337080929927184|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLYcNYl_1796979972;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLYcNYl_1796979972 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 17:06:13 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: mkl@pengutronix.de
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	guozh23@xiaopeng.com,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org
Subject: [PATCH] can: kvaser_usb: reject TX acknowledges for idle contexts
Date: Fri, 11 Dec 2026 17:06:12 +0800
Message-ID: <20261211090612.1807248-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Liu Chao <liuc63@xiaopeng.com>

Both acknowledge handlers pick their context from an id the device puts in
the message:

        context = &priv->tx_contexts[tid % dev->max_tx_urbs];

and then read priv->can.echo_skb[context->echo_index] before anything
checks that the context is in flight.  An idle context keeps
echo_index == dev->max_tx_urbs, which is one past the last echo_skb slot
allocated by alloc_candev(), so an acknowledge carrying an id that was
never submitted reads a pointer past the end of the device private area,
and writes the hardware timestamp through it when it is not NULL.

can_get_echo_skb() does reject the out of range index, but the direct
dereference happens first.  Drop such acknowledges instead of using them.

Fixes: 8a52e5a0361f ("can: kvaser_usb: leaf: Add hardware timestamp support to leaf based devices")
Fixes: d920dd289ee5 ("can: kvaser_usb: hydra: Set hardware timestamp on transmitted packets")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

---
 drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c | 8 ++++++++
 drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c  | 7 +++++++
 2 files changed, 15 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied; the spurious-acknowledge path requires a misbehaving
USB adapter and was not exercised at runtime.
diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
index 687911d..558ec6f 100644
--- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
+++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
@@ -1213,6 +1213,14 @@ static void kvaser_usb_hydra_tx_acknowledge(const struct kvaser_usb *dev,
 
 	spin_lock_irqsave(&priv->tx_contexts_lock, irq_flags);
 
+	if (context->echo_index == dev->max_tx_urbs) {
+		spin_unlock_irqrestore(&priv->tx_contexts_lock, irq_flags);
+		dev_err_ratelimited(&dev->intf->dev,
+				    "Spurious TX acknowledge (transid %u)\n",
+				    transid);
+		return;
+	}
+
 	skb = priv->can.echo_skb[context->echo_index];
 	if (skb)
 		skb_hwtstamps(skb)->hwtstamp = kvaser_usb_hydra_ktime_from_cmd(dev->cfg, cmd);
diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c b/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
index 909d0e9..97fa0d7 100644
--- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
+++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
@@ -1069,6 +1069,13 @@ static void kvaser_usb_leaf_tx_acknowledge(const struct kvaser_usb *dev,
 
 	spin_lock_irqsave(&priv->tx_contexts_lock, flags);
 
+	if (context->echo_index == dev->max_tx_urbs) {
+		spin_unlock_irqrestore(&priv->tx_contexts_lock, flags);
+		dev_err_ratelimited(&dev->intf->dev,
+				    "Spurious TX acknowledge (tid %u)\n", tid);
+		return;
+	}
+
 	skb = priv->can.echo_skb[context->echo_index];
 	if (skb)
 		skb_hwtstamps(skb)->hwtstamp = hwtstamp;
-- 
2.43.0

