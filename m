Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024259;
	b=z+j9uxBJciK1cXyJi729D+ZdROOiv0+EVIKPigt8b+9Lvzdt2GdcV1rzHlAAfkZU1vz4
	 ZKd0WhvsqSLJuy+oGMYwoooixmcM1tB3XsqiqqXHjXzLa3yw6XNnpPg7V+6F2XXKJ9DQb
	 JuaHnmsJ5XwFhLG09mN36sC07i1tv87jBcl7Zn09ir5Et8geRmdv7BHd+Ont68J6LQvt5
	 cjGYHexp3daK2HEFW46DDTdn+KBKvTar46yMxJKSXAbo/F3TPz8/QYmqISmAmMiRQEbsX
	 sKHskuCfXV/BOu43IvhWXCwUrWivgtg9AC/kQqYbz5NM+El6ySI9Kc08+zipXOrRO7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024259;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MkdPaBLJYIjKC7i+8kL5a5BniQJrfP1ZXikzfbi1GSE=;
	b=FLorwPsz5/gPdgTlYKmZm4oPkhog1G2MRRSCFYQrUOy1rdnM4lgGsLdB/U8KZWSGbXvK
	 1aJZl7eL9E5BbMS1QQfxq/CP06TlnSCsBpdclhPRI33/TGyynv4WDsAys0nrARmvmHZaZ
	 t52rsdVQe1IdKqPT/Wd3svwj50wiXh8X0/Amc/oVHAFCLHu8rJ9lcc2ecSArVLJEvqw3i
	 LZW+UTiSVi2ySRofmsSCC0RcEOJiAdzSbQkumAVtqMqprOXOhuJrHVddbC3/I6BoKesK6
	 F44m8UeRbZfuejJtnKrZxRRSy2D/KdJQQzCRBEkeBHsvVHhSQvsCaSX5MPbUrMcd9pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cKep1qJm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BFC606A32D;
	Mon, 30 Nov 2026 07:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cKep1qJm
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2A8B0202AA3;
	Mon, 30 Nov 2026 08:37:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MkdPaBLJYIjKC7i+8kL5a5BniQJrfP1ZXikzfbi1GSE=;
	b=cKep1qJmk2CjD546rsoSbSbqh1Kk20Srq8i02BbDjGiF6oGpo4vtF8YYRkOf8U7PcCbHds
	axX3DxkbzMAIvdmda0KNXbLdsGSybII5hHEUoHWeTftHhpsJHj7Bqx7ecGMxgOsBAjgv3M
	IGIIVq0GZQl/oH/i9E6Ce1mlPX53xMbMzsoXVL0Rx+9FYakNbBpYEgNaUuxVBDUqW4AWGG
	UiMS8mrBUSEV0WvwfojpDVrHoQCIwAnkxrgWm9fkvFEQSUgs0a/bF1948gl4X1YC2VegT5
	IW1GVd591wMsZQ3SAAHwEiDiQ13UQJ5qClC+XHX09O1nqWVZOL1jP4f0mfQ4wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MkdPaBLJYIjKC7i+8kL5a5BniQJrfP1ZXikzfbi1GSE=;
	b=bwn3hMZYkGqNUl/vaKjtGqvvtjJ/f2RuRz1rX3le0k+x59h8c60ew0N2+4SSkJhMoMLl0A
	ChLkvVLX3OKUgsOZAGcY7X8KG8ouTLu7nkSMrsXLHJL/28UzOYcCHmKM30x6STt1pJpXJJ
	qP/e1yuOlFE7Y9s6ywyeYOfvKaKmVjKmDyc+BFOnaoWO3n2FLHqTpEFD3CIsmEWEriYzJs
	ao3UpxGSdp1cjK9pkoR7MpgykcNqllp8lVoq7DdXnBhEcknkLjVsr6lGjXuH8KmoyoW3XD
	8YC0blk68Sj6zpS8jAhF0NIhPq1R2E6Jb5J6Nc9NJoggYCHl0BW4ttd0321CNQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024254; a=rsa-sha256;
	cv=none;
	b=XjgyHyhUfvRhp4yGz4nc9ORlxeuJNDKpQdt5znb9pWAKI4ZoVSokYSlaWFGMJlDJPf6LR5
	80pUyN6R4GambxtxQnKcp/G9bkm5H2ZDMupS+D/7PUXuOmbZCO3eIPCKcnDIh8+Vk6bxSE
	MpZCohWS/d69bNGaPBYSiaPBVOLt4ZtFFYTFTILPq5NYQjq5tgscJI+HVjKLDnDfdzpJ9u
	Hh1kZTIwN0Y/L4h1vccLl+34McshJQ70XVW3SqzeYEIuRCWzyAKQYFkYpoBRIv/kvkV/Kv
	mfRDO24p20PCyHg2Ar74fqfRK0uz2QQXbumnjt+PJG37U2eVhOhK9WeBMfwlXA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 08:37:16 +0100
Subject: [PATCH can-next v11 5/9] can: gs_usb: fix hardware timestamp state
 for mixed channels
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-gs_usb-fixes-v11-5-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Shuangpeng Bai <shuangpeng.kernel@gmail.com>, stable@vger.kernel.org, 
 Vadim Fedorenko <vadim.fedorenko@linux.dev>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=9383; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=u1s5MBOKXS4fjpZN84EJ12jw0RqqXeh69oWGpVOyN3Y=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmVd9W8XLPb8up90SOH/9u3Mk625u7Ta3kkZqnx6SWx
 VN/daSHdZSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiixYy/BW77NWwa+EMvxOZ
 Uxan/N5r0aaRX52+tkvdNtNd0NxzzUyG/w6GDBGLcg7lyXcZH2cU/ZQ1If+03rrJnGv/qUSn3ap
 4zQ0A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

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
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 87 +++++++++++++++++++++++++++++++-------------
 1 file changed, 61 insertions(+), 26 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 51c61eef98e7..df24027dc0c6 100644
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
@@ -988,9 +1010,12 @@ static int gs_can_open(struct net_device *netdev)
 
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
@@ -1105,7 +1130,7 @@ static int gs_can_open(struct net_device *netdev)
 	if (!parent->active_channels) {
 		usb_kill_anchored_urbs(&parent->rx_submitted);
 
-		if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+		if (parent->flags & GS_USB_PARENT_FLAGS_HW_TIMESTAMP)
 			gs_usb_timestamp_stop(parent);
 	}
 
@@ -1158,12 +1183,15 @@ static int gs_can_close(struct net_device *netdev)
 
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
 
@@ -1522,6 +1550,7 @@ static int gs_usb_probe(struct usb_interface *intf,
 		.byte_order = cpu_to_le32(0x0000beef),
 	};
 	struct gs_device_config dconf;
+	bool hw_ts_supported = false;
 	unsigned int icount, i;
 	int rc;
 
@@ -1596,6 +1625,9 @@ static int gs_usb_probe(struct usb_interface *intf,
 		parent->canch[i] = dev;
 		parent->canch[i]->parent = parent;
 
+		if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
+			hw_ts_supported = true;
+
 		/* set RX packet size based on FD and if hardware
 		 * timestamps are supported.
 		 */
@@ -1613,6 +1645,9 @@ static int gs_usb_probe(struct usb_interface *intf,
 		parent->hf_size_rx = max(parent->hf_size_rx, hf_size_rx);
 	}
 
+	if (hw_ts_supported)
+		gs_usb_timestamp_init(parent);
+
 	for (i = 0; i < icount; i++) {
 		struct gs_can *dev = parent->canch[i];
 

-- 
2.53.0

