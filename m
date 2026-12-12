Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094142;
	b=gN7I43wGHwDVfvO0GXUOjp0pIU8xFrepvba+fZzY8V4IbdtqIbycsPUy92rnU9rjQzAn
	 HX/BdaCLZ393b4OyvEscUMIIPPbHRuAosIn+JIvDB+kim3kM8yDjYe02XIzP8EyRiHq0Y
	 w9MNDc9fz6fL4Fue37lAWjH+Amv/fJsuRSMZXfb1KhyX3KuIJ3RhstYp7MS8IOpeQ6+Fh
	 PPjrBoG0U5U30eFg7RAJHotqb6OVz3rnm61+3VUExnL9cTMBEjENK0MnlJg4vpqz1x5Sh
	 C0QvO2LzFaeX/JgJZJ+nP2DUn3CDMqHzYYJ4Ovt2Mgq7pqqr3pGPUVRhvjuptZF7WfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094142;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=BNWCux5SPMihg7oYg8Of80t5Gyg+oKYkR1ZHCsfLiFU=;
	b=0gO0YySX9Xrjicdw+KMQ7J7iP5swVWeiPY4HvhSTckRmpO5het8izgdXl+S0nlWGZ0/j
	 COzb9sZJbtQZILs2Zn0x2uY0iXAI9ytINB4rI1isW13AUq+iJrHTAl47kPnUgw1qXpo0/
	 /rRHA+icy6/eLwBXYxcA4LYq8kzzCfkbJWKA0J48uNI+x0C7YvtDaPUNaKYJoWL3hmGX8
	 ZKeAApM8EB1B0s4ZfA7anZZ1HxZZ1K4xkXN4DFj+7HRhOTdIKXV0dT2uZ2PTv6qSy8K0e
	 VmZjn0xDfofbXBLqm1aM9xiNfYoewHDqEXUmKxRkWm/yOfrv26X/mKIJA/1JnadmsxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVehH4bh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3F8606A31A;
	Sat, 12 Dec 2026 16:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVehH4bh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797094141;
	b=OhD5GalviudEbsHjhrO/UHblsbla4McEHdVILmxQ/R8q3ph5/0Q866HpeiG3wSy0VOHj
	 UlqfFt6Af1GKwxlYXnBtfsVjarj06GTFiHN7RwcLT3Lv/r+Z08S0M+qFg5DYREpv7/mdE
	 ZRunBHvwzccE1KC9SeaSGlLK2c+c2z/8u69NmZ7IlLdnbRrSSt39hveS3+0Jl9mdFuSTa
	 w9jfGnRVOFtDfqLm4od9Jy9HHbZ9P5WILD/xNmTMrjf51OC8dypi/NOIyf+PbB+lTF9Te
	 jEvwD0H2+yXgLMw6tBS3+vyRIBOn5j9TH+j483U3ga4AHIcs8+GXY/uiv9upo3oVh1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797094141;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BNWCux5SPMihg7oYg8Of80t5Gyg+oKYkR1ZHCsfLiFU=;
	b=UW89vbo+5M3+jdmKhPPQ+9lq8rl7EfaUl4RgqSZOWxp9xD/QDnXyvtEuoMN0NFv9D/wM
	 iJ7cSwpl6SVsKcZQSsOU0zWuoJG/PlxaQ2rilphbejVAsXMRuBYjuP+ol7PVIQ2RdBinV
	 Ol3TuEdH0BJGzhEG9SKouKzQ3z1ABvItWcoDB62nJCkzhyqi8+rCQoXyvIcrnIE5Rl+Pn
	 2auOOUzJFCaBe15A5/sTRjzRtkKD0iZ7UsKmmBgeXB26/0zxM1aXqJKqJE6oWWFIYxw40
	 Uicq+lVUM40iMgt2eNCgYG5SLDA9pi3vf/H6NWBItYc8mpNo0l6o4U3bz8AHq08tPzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C8131F00936;
	Sat, 12 Dec 2026 16:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094141;
	bh=BNWCux5SPMihg7oYg8Of80t5Gyg+oKYkR1ZHCsfLiFU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CVehH4bhaGZ65/NPx13na0hTj/IFANnWxAD4oXmdaGTzKhZ8aO6A61ext78iizMtQ
	 1Tvap6OZEpusIsitskd52VgbyrxUb7UIwIj3qnMC9isocYk4CBPXHEdhvFJxf17m5Y
	 RxQGVQZocc0jT3iaPcNT/7C8D8LOc3H6juB7JyuoCQ/4l7y88GXQHyjFrN1le7f9QP
	 KkOQItYl777Phie5BpaHQduz5xDxhHVgjCpQ+fig+I+LAq77CiRN8d4MdpCwZeqOM2
	 kx7zkllibziL6KcS6AHaavINRZTq26zymZY3zYz2PLomrDPLAXUXfnMbe2oo+bhgCw
	 3ya60DiMGPKyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E19B652F85;
	Sat, 12 Dec 2026 16:49:00 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 16:46:29 +0000
Subject: [PATCH 6.6.y] net: usb: ipheth: fix carrier_work UAF on disconnect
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
Message-Id: <20261212-iphwq-66-v1-1-d9736d638845@certik.com>
X-B4-Tracking: v=1; b=H4sIAGR6HWsC/zWMywrCMBAAf6Xs2VQTcSn+ivSQx8asSFKT+qL03
 00UjzMMs0ChzFTg2C2Q6cGFU6wgNx3YoOOZBLvKoHYKpZJK8BSeN4Eo9n5QB6dJ+gGh5lMmz6/
 v6gTYY/+G8afL3VzIzm3TQqMLCZN1tKGpQtHNKV1F89v/Htb1Ayx6nPecAAAA
X-Change-ID: 20261212-iphwq-66-3f825dae1f86
To: stable@vger.kernel.org
Cc: doruk@0sec.ai, kuba@kernel.org, netdev@vger.kernel.org, 
 linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797093988; l=6621;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=KdF79yo7OEPca487f61SZ2tb1RBwDFA4TP6pbvrwpN4=;
 b=sSEHjTRSblZeCaXkONLf3xkWF2bI5yDotqc1+QWq06CSH3mgaS4ALolig9MDqDfypQSZhB4hw
 ta9kGwxpKcbB/6DQW+36siAaXpJlaKO1cx/oxi4z3svgSYC0QXDSJuL
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Doruk Tan Ozturk <doruk@0sec.ai>

commit fde39b8a521780391fb4e5bda2c0aa4928947f12 upstream.

ipheth_sndbulk_callback() re-arms the carrier-check work on any
non-zero URB status:

	else
		schedule_delayed_work(&dev->carrier_work, 0);

Nothing ties that to the interface being up, so the work can be armed
again after ipheth_close() has already drained it, and stay armed
until the netdev whose private area embeds it is freed.

On unplug with a TX URB in flight, ipheth_disconnect() drains the work
through unregister_netdev() -> ipheth_close() ->
cancel_delayed_work_sync() and only then calls ipheth_kill_urbs().
usb_kill_urb() completes the in-flight TX URB with -ENOENT, so
ipheth_sndbulk_callback() runs after the drain and re-arms
carrier_work.

The same completion also re-arms the work if the interface is only
brought down while a TX URB is in flight, and
ipheth_carrier_check_work() then keeps re-queueing itself once a
second. unregister_netdev() does not call ipheth_close() for an
already-down interface, so nothing drains it on the later unplug
either.

In both cases free_netdev() frees the netdev while carrier_work is
still pending, and ipheth_carrier_check_work() dereferences freed
memory.

Tie the work to the interface state instead of chasing the completion:
disable it in ipheth_close() and enable it in ipheth_open(), so a
schedule_delayed_work() from the URB completion is a no-op whenever
the interface is not up. disable_delayed_work_sync() also waits for a
running instance, so it fully replaces the cancel_delayed_work_sync()
it takes the place of. The work starts out disabled in ipheth_probe()
so the enable/disable counts balance from the first open.

Reproduced under KASAN on linux-next (next-20260731) with dummy_hcd and
raw-gadget standing in for the device, driving the second path above (the
interface is already down, so unregister_netdev() does not call
ipheth_close()): 15 of 15 unpatched boots report a slab-use-after-free in
__run_timers(), freed by ipheth_disconnect() and re-armed from
ipheth_sndbulk_callback() via queue_delayed_work_on(). The
same trigger on a kernel differing only by this patch reports 0 of 15,
and the carrier check still functions across open/close cycles.

The reproducer needs an attached USB device that stops draining bulk OUT,
plus a link down and unplug, driven as root. It is not a privilege
boundary crossing and no exploit primitive was developed.

Found by 0sec (https://0sec.ai).

Fixes: bb1b40c7cb86 ("usbnet: ipheth: prevent TX queue timeouts when device not ready")
Cc: stable@vger.kernel.org
Signed-off-by: Doruk Tan Ozturk <doruk@0sec.ai>
Link: https://patch.msgid.link/20260802120602.42595-1-doruk@0sec.ai
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: serialize TX rearming with close on old workqueues ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.6.y has no disable_delayed_work()/enable_delayed_work(), so this
keeps upstream's open/close gate with a flag under a spinlock instead:
ipheth_close() clears it before cancel_delayed_work_sync(),
ipheth_open() sets it before arming the work, and the TX error path
only re-arms the work while it is set. The flag starts cleared in the
zeroed netdev allocation.

Tested on v6.6.164: W=1 builds of drivers/net/usb/ipheth.o with
CONFIG_USB_IPHETH=y, base vs patched, no new warnings. Base and patched
kernels boot under QEMU/KVM with the driver registered; no device was
attached, so the disconnect race itself was not reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/net/usb/ipheth.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/ipheth.c b/drivers/net/usb/ipheth.c
index a19789b571905..b181425acc9f2 100644
--- a/drivers/net/usb/ipheth.c
+++ b/drivers/net/usb/ipheth.c
@@ -113,6 +113,8 @@ struct ipheth_device {
 	u8 bulk_in;
 	u8 bulk_out;
 	struct delayed_work carrier_work;
+	spinlock_t carrier_lock; /* protects carrier_work_enabled */
+	bool carrier_work_enabled;
 	bool confirmed_pairing;
 	int (*rcvbulk_callback)(struct urb *urb);
 	size_t rx_buf_len;
@@ -339,6 +341,7 @@ static void ipheth_rcvbulk_callback(struct urb *urb)
 static void ipheth_sndbulk_callback(struct urb *urb)
 {
 	struct ipheth_device *dev;
+	unsigned long flags;
 	int status = urb->status;
 
 	dev = urb->context;
@@ -352,11 +355,14 @@ static void ipheth_sndbulk_callback(struct urb *urb)
 		dev_err(&dev->intf->dev, "%s: urb status: %d\n",
 		__func__, status);
 
-	if (status == 0)
+	if (status == 0) {
 		netif_wake_queue(dev->net);
-	else
-		// on URB error, trigger immediate poll
-		schedule_delayed_work(&dev->carrier_work, 0);
+	} else {
+		spin_lock_irqsave(&dev->carrier_lock, flags);
+		if (dev->carrier_work_enabled)
+			schedule_delayed_work(&dev->carrier_work, 0);
+		spin_unlock_irqrestore(&dev->carrier_lock, flags);
+	}
 }
 
 static int ipheth_carrier_set(struct ipheth_device *dev)
@@ -478,6 +484,7 @@ static int ipheth_open(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
 	struct usb_device *udev = dev->udev;
+	unsigned long flags;
 	int retval = 0;
 
 	usb_set_interface(udev, IPHETH_INTFNUM, IPHETH_ALT_INTFNUM);
@@ -490,6 +497,9 @@ static int ipheth_open(struct net_device *net)
 	if (retval)
 		return retval;
 
+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = true;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	schedule_delayed_work(&dev->carrier_work, IPHETH_CARRIER_CHECK_TIMEOUT);
 	return retval;
 }
@@ -497,8 +507,12 @@ static int ipheth_open(struct net_device *net)
 static int ipheth_close(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
+	unsigned long flags;
 
 	netif_stop_queue(net);
+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = false;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	cancel_delayed_work_sync(&dev->carrier_work);
 	return 0;
 }
@@ -632,6 +646,7 @@ static int ipheth_probe(struct usb_interface *intf,
 		dev->rcvbulk_callback = ipheth_rcvbulk_callback_ncm;
 	}
 
+	spin_lock_init(&dev->carrier_lock);
 	INIT_DELAYED_WORK(&dev->carrier_work, ipheth_carrier_check_work);
 
 	retval = ipheth_alloc_urbs(dev);

---
base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
change-id: 20261212-iphwq-66-3f825dae1f86

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


