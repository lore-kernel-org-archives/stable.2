Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390590;
	b=2zySe+PFdN11RvnxmwX5/xzK/0oq36lc/+LMxTU82+/ztLwrFsZVDfH1LCKJ5Nu7P1be
	 q9enKnxHOfNifpePVf6ssi2uh4odAoBKHU81ImjA0OTujszepMAhW1rJEoYL8g9kAejuq
	 SONmfrhoATBBHXwrg6LUMZJlGvry7H0GI1314AMIpLR3PafzZ4qpO5PKb1miubEQD7uwf
	 wMzQbRLesBpCfxu3ky1mXJGUEaKvvtn7ObFPvQ4P7P01aBSXvY4GB7Ip+f/LnhpSfVer5
	 xz4CXxVLlDyZgkEm5y7VwbTmutqllzZIX+P2RGE1le+aAIPQPbduOcn3lZjwGmkrR2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390590;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=85V1FOlWpCfo1G2pWhSJQ5NUWP7XYo3ofqv2jalNGjQ=;
	b=HW+z6SsgSWUdvQ+OnhzKGNkwqDM6AXGkuJbPQyhV4GpPNn9p/zGnGW1gQeTr6OTQIlru
	 MtyA9kBOy2hUneQNrM1CrULqsDFOIqyG95NcTkYOAX4sGfSWfJ1cYN7dtSuM8Sd/2O4nf
	 Y5uC/hvuOljaiydCmjHjF0H+mX3uEicd/efHCrj4odedklYCDuA0GV0CKQkjjcrb7Piz5
	 LAEeiTsID6dZruXFjjUlNulYMrNZiiYNkB1BN4JRlM2rDHArFmEbDNPgSG65Lxkstq37k
	 Gje87VrAtNr4X36T/hkeKAZQpwhVMVbWjcueYwXAj3hgio/2RZRyegMge/QOtwHoBMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XOngRR+b;
	arc=none smtp.remote-ip=115.124.28.5
Received: from out28-5.mail.aliyun.com (out28-5.mail.aliyun.com [115.124.28.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F34C606A31D;
	Wed, 16 Dec 2026 03:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F34C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XOngRR+b
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797390580; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=85V1FOlWpCfo1G2pWhSJQ5NUWP7XYo3ofqv2jalNGjQ=;
	b=XOngRR+bDleBev8DC6ksoJTBvAYz0NAVEckoSFjpqh+PzlM/CAi6+QyxkYIzzDb/bOPsQx2TavqLz+O5WvO4lHu+LvyPo7n7Tja4OPgNBdRpmzpzOqNLp97EqxXQM/HbjFnwJU9m5vUi1C4507Q9ljGhUWK0jMasKInHlJHcmCk=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0743714|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00124352-0.000374476-0.998382;FP=612303885931398288|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kOw1goO_1797390579;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kOw1goO_1797390579 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:09:39 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	fangxy@xiaopeng.com
Subject: [PATCH v3] can: kvaser_usb: reject TX acknowledges for idle contexts
Date: Wed, 16 Dec 2026 11:09:39 +0800
Message-ID: <20261216030939.283404-1-zhugl3@xiaopeng.com>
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

Both acknowledge handlers pick their context from an id the device puts in
the message:

        context = &priv->tx_contexts[tid % dev->max_tx_urbs];

and then read priv->can.echo_skb[context->echo_index] before anything
checks that the context is in flight. An idle context keeps
echo_index == dev->max_tx_urbs, which is one past the last echo_skb slot
allocated by alloc_candev(), so an acknowledge carrying an id that was
never submitted reads a pointer past the end of the device private area,
and writes the hardware timestamp through it when it is not NULL.

can_get_echo_skb() does reject the out of range index, but the direct
dereference happens first. Drop such acknowledges instead of using them.

Check the context under tx_contexts_lock, right before the echo slot is
read. The one shot failure handling on hydra and the bus-off restart
handling on leaf stay ahead of the echo handling, so that for a genuine
acknowledge the error frame is still queued before the echo and the
interface still leaves bus-off before the echo is delivered and the TX
queue is woken. A spurious acknowledge therefore still runs through those
two blocks, as every acknowledge did before this patch; they do not
touch the echo queue.

Fixes: 8a52e5a0361f ("can: kvaser_usb: leaf: Add hardware timestamp support to leaf based devices")
Fixes: d920dd289ee5 ("can: kvaser_usb: hydra: Set hardware timestamp on transmitted packets")
Cc: stable@vger.kernel.org
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c | 9 +++++++++
 drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c | 9 +++++++++
 2 files changed, 18 insertions(+)

Changes since v2:

 - The one shot failure handling (hydra) and the bus-off restart
   handling (leaf) are back in their original places, ahead of the echo
   handling, as in v1. v2 had moved both after it, which changed the
   order in which a genuine acknowledge delivers its error frame and
   its echo, and in which the interface leaves bus-off. A spurious
   acknowledge runs through those two blocks again, which is what every
   acknowledge did before this patch; neither block reads the echo
   queue.
 - The double blank line in the hydra handler is gone.

v2: https://lore.kernel.org/netdev/20261214082231.52693-1-zhugl3@xiaopeng.com/

Compiled in an x86-64 allmodconfig build (zero warnings). The sequence
of side effects of both handlers was recorded with a userspace model of
the baseline, v2 and v3 control flow for a genuine and for a spurious
acknowledge; the v3 sequence is the baseline sequence for a genuine
acknowledge. The USB device itself was not exercised at runtime.

diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
index 687911d764de..21b556e76eae 100644
@@ -1213,6 +1213,15 @@
 
 	spin_lock_irqsave(&priv->tx_contexts_lock, irq_flags);
 
+	/* An idle context acknowledges nothing that was sent */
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
index 909d0e919653..bb72b31ad366 100644
@@ -1069,6 +1069,15 @@
 
 	spin_lock_irqsave(&priv->tx_contexts_lock, flags);
 
+	/* An idle context acknowledges nothing that was sent */
+	if (context->echo_index == dev->max_tx_urbs) {
+		spin_unlock_irqrestore(&priv->tx_contexts_lock, flags);
+		dev_err_ratelimited(&dev->intf->dev,
+				    "Spurious TX acknowledge (tid %u)\n",
+				    tid);
+		return;
+	}
+
 	skb = priv->can.echo_skb[context->echo_index];
 	if (skb)
 		skb_hwtstamps(skb)->hwtstamp = hwtstamp;
-- 
2.43.0
