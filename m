Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130328;
	b=xFNJHbIzPirlYebUxHIsLPfy3srfQmMW7bp09jet8pOuBMNQyxPtJBeOA3PoUMPLXC8s
	 KCdSXSbc9E8fZWHTTvq4wJbynPQ2prZvexGUqG6zLLi0eKsZPF91DKPFpjqhW72tnzOEU
	 V3kOAM8yUsEWAA61q4w6gqzykq+Imkl0GODXXPUvxxDTTFdLkk0ZtnEKISmnwo28tBe9m
	 O73w+V2LQA2L+BScz6Px8G6kCAuhnrrZpXFo/xPl4RoCuV+9K3tevWkQb5VQ94lDhyVzp
	 iB5i8APYoU9eJdwzmz/6DjPEpIDaphrWVdJrMiBx7fEncBF1QxtnigxUzBlRjnAhVmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130328;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VSwSM2ugHjKybZhtwIi5zEqleWNZX7i74gjAzKMxkKc=;
	b=DeThWng2g68gIK8+7hnzrdXhgGaqiDBaaJ4OFFKJrqCJVtRK8RhonfRU8+jPlJRSBPoy
	 BBUBdlOvL3KzXeaqptKTULxqY0MWK+AmBAegq2MY6IJjsBaJZoqwYW4CfJ2nkbGGhCKed
	 m8H523Yoyh6LCRjwQgrtbcoBytyR1vTJGe1O5TdSN0t2dOWSUNBDFJavEuFElZK+cmlFU
	 qAyg58KTioZKL8uvE0+XoFTOAbe5REkjLa4PL4yN4bFKNRzNnOv6kZZ8INEEqZTmGw7/s
	 zOlGqspH4PQbUsh7sexpS0WWyjRdWXzuWhlEBOTJE23cRSL3kWxHSq0WcUlo3++oVRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UWTR1TxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12246606A31A;
	Tue,  1 Dec 2026 13:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12246606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UWTR1TxJ
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1965D2020B9;
	Tue, 01 Dec 2026 14:05:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VSwSM2ugHjKybZhtwIi5zEqleWNZX7i74gjAzKMxkKc=;
	b=UWTR1TxJZQh6lZXxY/H6ZKRGwmBwAbnZqxhXLnYYVKzLSQlEuWw9ANt9av8+RiEW/Y8xEG
	sB3ZaFj6HO1RVFc/PUn7OxxjlFG8VzIB262AXa26UdBKu8oX/PvIcPjwa64TdzPhpKHwoD
	VwsAEfWebECGpvLATtA+Rn/Hckr4wH7sl4peLajg5pqe9phuoEXNCwhpfIP1WT6Ilo0G6k
	QjlOHWI7IQQ087GxuFPIVUoGcn05KWtuic2N+HOzpeA/GjyXSwS1bvTks3vhRUJiThD2lr
	gjd7t/iCxN9tO6ftPWOBnfCT3KEWUrd4qFwk9df39u+pFbLegXY0IwwDOrhOvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VSwSM2ugHjKybZhtwIi5zEqleWNZX7i74gjAzKMxkKc=;
	b=Ik1NhWmjp/NwL2n5DfbSURLfyKjKI6ApBV752R6uJUfdycxpK5Foy8MbV1oIpjEPLAdzYa
	dH0Hsclw385lbprm7iM6ViaCVw+RQDEDZAedgm7uqsdAgP1mT+t/rNM8dWYCJSIw59AfEQ
	ndvsl93oZVWth9f8xDrCQiDSoR80MReyiwNmRtJWuGHjSgL2EA5PdQr8Pj+cfjypc8oKoO
	NXyN94gMt+2Y2+UHoTcJwcMZaYX9W0CGXg/zavg78h2CxHdcqDEgZa/oNpZrv3LSvA2rw2
	/IO+MYRKNRZUYFVpx3BPRHzHft/NMLLrK/jQ4MoYn7rVjr3cpzs+JZLFOCEv4A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796130322; a=rsa-sha256;
	cv=none;
	b=Elqtosrytx90Fo1BdkX8vGMDs81htd1iaw9xTBFcLtldMcovMqFpG7+GW6lUPVVfBy73Mw
	iNoqVG0c7FalO/eg5WxShBtOCCDNbRXWz0AXPK4+NCzEdIhlyYcDjBpy4P8cjclibRh91f
	o7wRBo2cBTlniKTSanE6f2dwlxpLqC9zXIHo9PKatp6BZyfY1ODergY5VSKxxcadpP0cLQ
	tdiKZg5rnEDzD628Tw/H2vvqa6j9L27LNaaQse31NyGpF5XOUcNivSy6x062qYf70RbWr1
	VelYcz5PMmrrt5WqIdrAypBuiL7ybTauN6DykIUHlC7L0ruYu8cMGYY2hZpkuw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	stable@vger.kernel.org,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 5/9] can: gs_usb: fix hardware timestamp state for mixed channels
Date: Tue,  1 Dec 2026 14:02:59 +0100
Message-ID: <20261201130450.2195418-6-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201130450.2195418-1-mkl@pengutronix.de>
References: <20261201130450.2195418-1-mkl@pengutronix.de>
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

From: Shuangpeng Bai <shuangpeng.kernel@gmail.com>

For hardware timestamping, the driver manages the infrastructure
(cyclecounter/timecounter) for the entire USB interface, for now assuming
that all channels share a common time base, even though each channel
individually indicates support for hardware timestamping via the
GS_CAN_FEATURE_HW_TIMESTAMP flag.

Currently both the initialization and shutdown of the HW timestamping
infrastructure are tied to the flags of the first channel opened
respectively last channel closed.

If the first channel opened doesn't have the timestamping feature, but the
second does, gs_usb_timestamp_init() never runs. This leads to a NULL
pointer dereference in timecounter_cyc2time() in URB completion for the
second channel.

If the first channel opens has the timestamping feature, but the last one
closing doesn't, gs_usb_timestamp_stop() is not called, but parent is
freed. This leads to a use-after-free in the still scheduled worker.

This patch also reworks the locking around timecounter/cyclecounter. There
are competing requirements:

- the struct cyclecounter::read callback uses a sleeping USB control
  transfer
- the updates during timecounter_read() must be atomic
- timecounter_cyc2time() is used from URB completion callback, which
  run in BH or even IRQ context

To fix this issue, let timecounter_cyc2time() works on a snapshot of struct
cyclecounter/struct timecounter. Serialize the update of the snapshot with
a sequence counter. Update the snapshot after the timecounter_init() and in
the worker after timecounter_read().

Keep the initialization of the HW timestamping infrastructure in
gs_usb_timestamp_init(), and move initial time init and the initial
scheduling of the delayed worker into gs_usb_timestamp_start().

Initialize the HW timestamping infrastructure in gs_usb_probe() using
gs_usb_timestamp_init() if at least one channel has the
GS_CAN_FEATURE_HW_TIMESTAMP flag set.

Start and sync the timestamping infrastructure when opening the first
channel of a device that supports HW timestamps and stop it if the last
channel closes.

Reported-by: Shuangpeng Bai <shuangpeng.kernel@gmail.com>
Closes: https://sashiko.dev/#/bug/linux-b39360f9-6cd8-4f47-83bb-f0f78331f308
Closes: https://sashiko.dev/#/bug/linux-5f8ecd4e-344e-4ceb-9b46-886f4942a5f6
Fixes: 5886e4d5ecec ("can: gs_usb: fix time stamp counter initialization")
Cc: stable@vger.kernel.org
Cc: Shuangpeng Bai <shuangpeng.kernel@gmail.com>
Cc: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Shuangpeng Bai <shuangpeng.kernel@gmail.com>
Co-developed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Link: https://patch.msgid.link/20261201-gs_usb-fixes-v13-5-f28c5cf468da@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 87 +++++++++++++++++++++++++-----------
 1 file changed, 61 insertions(+), 26 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 06bf0580b3aa..cfb9d89df3b7 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -324,19 +324,29 @@ struct gs_can {
 	atomic_t active_tx_urbs;
 };
 
+enum gs_usb_parent_flags {
+	GS_USB_PARENT_FLAGS_HW_TIMESTAMP = BIT(0),
+};
+
+struct gs_usb_timer {
+	struct cyclecounter cc;
+	struct timecounter tc;
+};
+
 /* usb interface struct */
 struct gs_usb {
 	struct usb_anchor rx_submitted;
 	struct usb_device *udev;
 
 	/* time counter for hardware timestamps */
-	struct cyclecounter cc;
-	struct timecounter tc;
-	spinlock_t tc_lock; /* spinlock to guard access tc->cycle_last */
+	struct gs_usb_timer tc_active;
+	struct gs_usb_timer tc_snapshot;
+	seqlock_t tc_lock; /* seqlock to guard access tc_snapshot */
 	struct delayed_work timestamp;
 
 	unsigned int hf_size_rx;
 	u8 active_channels;
+	u8 flags;
 	u8 channel_cnt;
 
 	unsigned int pipe_in;
@@ -423,18 +433,13 @@ static inline int gs_usb_get_timestamp(const struct gs_usb *parent,
 	return 0;
 }
 
-static u64 gs_usb_timestamp_read(struct cyclecounter *cc) __must_hold(&dev->tc_lock)
+static u64 gs_usb_timestamp_read(struct cyclecounter *cc)
 {
-	struct gs_usb *parent = container_of(cc, struct gs_usb, cc);
+	struct gs_usb *parent = container_of(cc, struct gs_usb, tc_active.cc);
 	u32 timestamp = 0;
 	int err;
 
-	lockdep_assert_held(&parent->tc_lock);
-
-	/* drop lock for synchronous USB transfer */
-	spin_unlock_bh(&parent->tc_lock);
 	err = gs_usb_get_timestamp(parent, &timestamp);
-	spin_lock_bh(&parent->tc_lock);
 	if (err)
 		dev_err(&parent->udev->dev,
 			"Error %d while reading timestamp. HW timestamps may be inaccurate.",
@@ -443,15 +448,24 @@ static u64 gs_usb_timestamp_read(struct cyclecounter *cc) __must_hold(&dev->tc_l
 	return timestamp;
 }
 
+static void gs_usb_timestamp_do_snapshot(struct gs_usb *parent)
+{
+	unsigned long flags;
+
+	write_seqlock_irqsave(&parent->tc_lock, flags);
+	parent->tc_snapshot = parent->tc_active;
+	parent->tc_snapshot.tc.cc = &parent->tc_snapshot.cc;
+	write_sequnlock_irqrestore(&parent->tc_lock, flags);
+}
+
 static void gs_usb_timestamp_work(struct work_struct *work)
 {
 	struct delayed_work *delayed_work = to_delayed_work(work);
 	struct gs_usb *parent;
 
 	parent = container_of(delayed_work, struct gs_usb, timestamp);
-	spin_lock_bh(&parent->tc_lock);
-	timecounter_read(&parent->tc);
-	spin_unlock_bh(&parent->tc_lock);
+	timecounter_read(&parent->tc_active.tc);
+	gs_usb_timestamp_do_snapshot(parent);
 
 	schedule_delayed_work(&parent->timestamp,
 			      GS_USB_TIMESTAMP_WORK_DELAY_SEC * HZ);
@@ -461,31 +475,39 @@ static void gs_usb_skb_set_timestamp(struct gs_can *dev,
 				     struct sk_buff *skb, u32 timestamp)
 {
 	struct skb_shared_hwtstamps *hwtstamps = skb_hwtstamps(skb);
-	struct gs_usb *parent = dev->parent;
+	const struct gs_usb *parent = dev->parent;
+	unsigned int seq;
 	u64 ns;
 
-	spin_lock_bh(&parent->tc_lock);
-	ns = timecounter_cyc2time(&parent->tc, timestamp);
-	spin_unlock_bh(&parent->tc_lock);
+	do {
+		seq = read_seqbegin(&parent->tc_lock);
+		ns = timecounter_cyc2time(&parent->tc_snapshot.tc, timestamp);
+	} while (read_seqretry(&parent->tc_lock, seq));
 
 	hwtstamps->hwtstamp = ns_to_ktime(ns);
 }
 
 static void gs_usb_timestamp_init(struct gs_usb *parent)
 {
-	struct cyclecounter *cc = &parent->cc;
+	struct cyclecounter *cc = &parent->tc_active.cc;
 
 	cc->read = gs_usb_timestamp_read;
 	cc->mask = CYCLECOUNTER_MASK(32);
 	cc->shift = 32 - bits_per(NSEC_PER_SEC / GS_USB_TIMESTAMP_TIMER_HZ);
 	cc->mult = clocksource_hz2mult(GS_USB_TIMESTAMP_TIMER_HZ, cc->shift);
 
-	spin_lock_init(&parent->tc_lock);
-	spin_lock_bh(&parent->tc_lock);
-	timecounter_init(&parent->tc, &parent->cc, ktime_get_real_ns());
-	spin_unlock_bh(&parent->tc_lock);
+	seqlock_init(&parent->tc_lock);
 
 	INIT_DELAYED_WORK(&parent->timestamp, gs_usb_timestamp_work);
+
+	parent->flags |= GS_USB_PARENT_FLAGS_HW_TIMESTAMP;
+}
+
+static void gs_usb_timestamp_start(struct gs_usb *parent)
+{
+	timecounter_init(&parent->tc_active.tc, &parent->tc_active.cc, ktime_get_real_ns());
+	gs_usb_timestamp_do_snapshot(parent);
+
 	schedule_delayed_work(&parent->timestamp,
 			      GS_USB_TIMESTAMP_WORK_DELAY_SEC * HZ);
 }
@@ -989,9 +1011,12 @@ static int gs_can_open(struct net_device *netdev)
 
 	can_rx_offload_enable(&dev->offload);
 
+	/* rely on RTNL to serialize concurrent ifup/ifdown */
+	ASSERT_RTNL();
+
 	if (!parent->active_channels) {
-		if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
-			gs_usb_timestamp_init(parent);
+		if (parent->flags & GS_USB_PARENT_FLAGS_HW_TIMESTAMP)
+			gs_usb_timestamp_start(parent);
 
 		for (i = 0; i < GS_MAX_RX_URBS; i++) {
 			u8 *buf;
@@ -1106,7 +1131,7 @@ static int gs_can_open(struct net_device *netdev)
 	if (!parent->active_channels) {
 		usb_kill_anchored_urbs(&parent->rx_submitted);
 
-		if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+		if (parent->flags & GS_USB_PARENT_FLAGS_HW_TIMESTAMP)
 			gs_usb_timestamp_stop(parent);
 	}
 
@@ -1159,12 +1184,15 @@ static int gs_can_close(struct net_device *netdev)
 
 	netif_stop_queue(netdev);
 
+	/* rely on RTNL to serialize concurrent ifup/ifdown */
+	ASSERT_RTNL();
+
 	/* Stop polling */
 	parent->active_channels--;
 	if (!parent->active_channels) {
 		usb_kill_anchored_urbs(&parent->rx_submitted);
 
-		if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+		if (parent->flags & GS_USB_PARENT_FLAGS_HW_TIMESTAMP)
 			gs_usb_timestamp_stop(parent);
 	}
 
@@ -1523,6 +1551,7 @@ static int gs_usb_probe(struct usb_interface *intf,
 		.byte_order = cpu_to_le32(0x0000beef),
 	};
 	struct gs_device_config dconf;
+	bool hw_ts_supported = false;
 	unsigned int icount, i;
 	int rc;
 
@@ -1597,6 +1626,9 @@ static int gs_usb_probe(struct usb_interface *intf,
 		parent->canch[i] = dev;
 		parent->canch[i]->parent = parent;
 
+		if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+			hw_ts_supported = true;
+
 		/* set RX packet size based on FD and if hardware
 		 * timestamps are supported.
 		 */
@@ -1614,6 +1646,9 @@ static int gs_usb_probe(struct usb_interface *intf,
 		parent->hf_size_rx = max(parent->hf_size_rx, hf_size_rx);
 	}
 
+	if (hw_ts_supported)
+		gs_usb_timestamp_init(parent);
+
 	for (i = 0; i < icount; i++) {
 		struct gs_can *dev = parent->canch[i];
 
-- 
2.53.0

