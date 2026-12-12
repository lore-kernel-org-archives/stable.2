Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797086480;
	b=oAI96B1L9V4kCqfYtQIKcYJ53JJCuLlV7a+0F+oHLuU6pHq1/DcweY/FNgYWUL7XTE2k
	 EPPSUfJt3//J628ZBAPYsuVmvj1oOYkcS0cnV8Ff7ykT9Pjq2jvc8eg2oZD/B43z6WOhF
	 H98oWElRP6NTKRdJPr7gVlWZ92IoOU6AVWaIxMGN2h9RGR3QSp9pJGC3z0x3xFcHexDX8
	 SHrcDzQK2j1KIDU2eOS+1w/vdRk3+zqa5GJCM3MjiUpZfG4UstW8kT8/DvS8JAHdvFM+e
	 fSiuFfrNAD987Py5D/XgIPtxAxGjNmHDG8L4AklJzdB3jV8HprOSkF3UYZdbLf8cRPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IQoqbL6aBoRDawIb3UkEvpVkUZmNvzqKH7oDnyfLWto=;
	b=bWO8sJ8O9MqgWbdm2V7ipLMmoeBiDYziAevm0vDsRjrUqWXSKDKYGS+oU7y56DxmCuT3
	 zP7Psrtky/3gZu+5hgk/tcrneNz5fMiptUw3m6KQ/zEr0tI8CyzDkB+ltqtcLui88xLZ0
	 p+mqtgSF4WhejNYE3AyWNpzK5FgcKtpUotqwttOi+QnrrtCWSdai+kPlTt2FOiiVwSTSl
	 WbyoQQfhHdW+JsXGzPjEzyi6SmdscyAz+nAMM5sX1QQ7qqivedVZEKvdwV9/3klaAGM8y
	 EEtNuajP1qQlLYho3qEvDbWuvVf0iSvEWoUSVBmoJJBzlibZh1ieHWOBJ3QJZVGI0fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9BVgs+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C109606A684;
	Sat, 12 Dec 2026 14:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9BVgs+C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797086479;
	b=nocQYcx5cSHn0Q1lF/RPgZqmOa7xKRL/ztfe/YrLSLrmiJTWMYEl37HbIBQLaiDfF67o
	 158d06IWjaW/p3mAq3MulXSyeFpPHlWKjd8mJJu3VBOz3xiS0TxNghHY3A9bN2Jd3bVSL
	 uSzNcNLjuE8JF8zMW/WjwZlrRhS+j0jCq1jFRDx5hMNo8HoKQPfdJwA+6+jAD5YZwjvES
	 B9P5d99eYHd5rnmyi/FfJadRwTO788cAczKtSltt5voVtPKR5J6+TwpT5qRZCg7uHVEjj
	 n0ExVPtcu3aKxqYPW23MScKjaSu22FRGLMSht4AhM2DOwOZ6qs5Z6kDdBmxhUlvk5+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797086479;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IQoqbL6aBoRDawIb3UkEvpVkUZmNvzqKH7oDnyfLWto=;
	b=h5yk7E7XXx3mBuqLdpfSXp7sD6bDZnR3oq/QK6mB1pHCwuHaIDQdVZE7L+BP66hx+QCc
	 pzWPllfyUp0v1m73bHjHug8yITshsrMjTJWYlc3tZ/Pm0iPXToj6ySaXQsBzMBstL6W8E
	 qM/BhPCop6S0PawSUgD+vFKbzEOgRHQgiTf9f0koARAnOZkGVCPk4spHQMXsDwxwvf0wQ
	 yGw+MoByph/Px01apYiPQ6FkVvfQEthBzu8RJzgRb2rlpstbgG/F4Ki7ESQBk6y776wop
	 ma8kQ/LyKcB0TYcc1Y+aODJCSa/U1wEvPm0mjedWYDKQLD72fVY1Jm1rLXc+LTa6bLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27ADC1F01562;
	Sat, 12 Dec 2026 14:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086479;
	bh=IQoqbL6aBoRDawIb3UkEvpVkUZmNvzqKH7oDnyfLWto=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T9BVgs+CbXC5TvyqqfemI9Jrd2P0Zje/MBBkaA+r0sqA9CZE2+VGw+q66IH/tG1NA
	 X2FH3NQHrx7IJliXBWkNyX4/Sm5R6dIoU7owpL+8F1SKZ8LC2xg1dGSaIKMh48SrTN
	 4CKjtBXEO3pONcqHuiXiUiytt4sexqKlXwwVXeJzx4S5jA0nb5B7kPsKDxI5Sorvtw
	 QkL8XieC/08oH234E/mOhL/zMG2U5Aig2QqKV8i+TzgqxM3iWUT2dzm4HZ6tZI4ote
	 Z4s9tcJP07WbNv2W1GZdQ3M4gVSRwY/nutGoIy5/dfH4zz1FHAyLBcWM/8GHXwxZle
	 7qBe5dF6jt04w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A860F52F11;
	Sat, 12 Dec 2026 14:41:17 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 23:41:15 +0900
Subject: [PATCH v11 1/6] usb: gadget: gadgetfs: fix ep0 request lifetime on
 unbind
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
Message-Id: <20261212-gadgetfs-ep0-v11-1-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
In-Reply-To: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797086475; l=10806;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=Zp6liZCczfho1Kd2vmXoLfyk+HvO0+Ij7957W0orfcs=;
 b=2CbWHdBfGJ4w2XFTIV5YIafFqzsTqgYz6LU8KQKVWaPsZpZvVtxRvlLMBtUUQooQs5XgBmCr5
 yIKzT5ROBP8A7UzthBg9+uMXWFEoFOaplMg540PljEj3Gbq49bBwXcG
X-Developer-Key: i=kayano050408@gmail.com; a=ed25519;
 pk=DtAI52kU3F0sVbAiS4n+5b4UKMnVF398eKHlj3H9KBY=
X-Endpoint-Received: by B4 Relay for
 kayano050408@gmail.com/20261106-gadgetfs-gmail with auth_id=1433
X-Original-From: Jing Lin <kayano050408@gmail.com>
Reply-To: kayano050408@gmail.com
Content-Transfer-Encoding: 7bit

From: Jing Lin <kayano050408@gmail.com>

gadgetfs_unbind() frees the preallocated ep0 request after disconnecting
the gadget, assuming that no I/O remains active.

With controllers such as dummy_hcd, disconnecting does not necessarily
drain ep0, so a delayed userspace response can leave dev->req queued
when it is freed.  This triggers the warning in dummy_free_request() and
a use-after-free when dummy_udc_stop() subsequently drains the endpoint
queue.

Complete all ep0 requests through ep0_complete(), using
dev->setup_out_pending to distinguish delegated control-OUT data stages,
and submit them through a shared queue_ep0_req() helper that tracks
dev->ep0_req_queued under dev->lock and wakes dev->wait whenever the
flag clears.  Track dynamically allocated ep0 buffers separately in
dev->ep0_req_buf so clean_req() never frees descriptor storage inside
dev->buf.

In gadgetfs_unbind(), tear down non-ep0 endpoints first, then dequeue
any active ep0 request and wait under dev->lock with
wait_event_lock_irq() for completion to finish before freeing dev->req.

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Reported-by: syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c73e1942197af9f54ca3
Cc: stable@vger.kernel.org
Signed-off-by: Jing Lin <kayano050408@gmail.com>
---
 drivers/usb/gadget/legacy/inode.c | 181 ++++++++++++++++++++++++--------------
 1 file changed, 117 insertions(+), 64 deletions(-)

diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
index cc059a6ee..f2047e9c0 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -135,11 +135,14 @@ struct dev_data {
 	unsigned			usermode_setup : 1,
 					setup_in : 1,
 					setup_can_stall : 1,
+					setup_out_pending : 1,
 					setup_out_ready : 1,
 					setup_out_error : 1,
 					setup_abort : 1,
-					gadget_registered : 1;
+					gadget_registered : 1,
+					ep0_req_queued : 1;
 	unsigned			setup_wLength;
+	void				*ep0_req_buf;
 
 	/* the rest is basically write-once */
 	struct usb_config_descriptor	*config, *hs_config;
@@ -984,38 +987,42 @@ static inline void ep0_readable (struct dev_data *dev)
 	kill_fasync (&dev->fasync, SIGIO, POLL_IN);
 }
 
-static void clean_req (struct usb_ep *ep, struct usb_request *req)
+static void clean_req(struct usb_request *req)
 {
-	struct dev_data		*dev = ep->driver_data;
+	struct dev_data		*dev = req->context;
 
-	if (req->buf != dev->rbuf) {
-		kfree(req->buf);
-		req->buf = dev->rbuf;
-	}
-	req->complete = epio_complete;
+	/*
+	 * req->buf may also point into dev->buf, which holds the
+	 * descriptors; only the buffer allocated for the request may be
+	 * freed here.
+	 */
+	kfree(dev->ep0_req_buf);
+	dev->ep0_req_buf = NULL;
+	req->buf = dev->rbuf;
+	dev->setup_out_pending = 0;
 	dev->setup_out_ready = 0;
 }
 
 static void ep0_complete (struct usb_ep *ep, struct usb_request *req)
 {
-	struct dev_data		*dev = ep->driver_data;
+	struct dev_data		*dev = req->context;
 	unsigned long		flags;
-	int			free = 1;
 
 	/* for control OUT, data must still get to userspace */
 	spin_lock_irqsave(&dev->lock, flags);
-	if (!dev->setup_in) {
+	if (dev->setup_out_pending) {
 		dev->setup_out_error = (req->status != 0);
-		if (!dev->setup_out_error)
-			free = 0;
+		if (dev->setup_out_error)
+			clean_req(req);
+		else
+			dev->setup_out_pending = 0;
 		dev->setup_out_ready = 1;
 		ep0_readable (dev);
+	} else {
+		clean_req(req);
 	}
-
-	/* clean up as appropriate */
-	if (free && req->buf != &dev->rbuf)
-		clean_req (ep, req);
-	req->complete = epio_complete;
+	dev->ep0_req_queued = 0;
+	wake_up(&dev->wait);
 	spin_unlock_irqrestore(&dev->lock, flags);
 }
 
@@ -1023,22 +1030,51 @@ static int setup_req (struct usb_ep *ep, struct usb_request *req, u16 len)
 {
 	struct dev_data	*dev = ep->driver_data;
 
-	if (dev->setup_out_ready) {
+	if (dev->setup_out_ready || dev->ep0_req_queued) {
 		DBG (dev, "ep0 request busy!\n");
 		return -EBUSY;
 	}
-	if (len > sizeof (dev->rbuf))
-		req->buf = kmalloc(len, GFP_ATOMIC);
-	if (req->buf == NULL) {
-		req->buf = dev->rbuf;
-		return -ENOMEM;
+	req->buf = dev->rbuf;
+	if (len > sizeof(dev->rbuf)) {
+		dev->ep0_req_buf = kmalloc(len, GFP_ATOMIC);
+		if (!dev->ep0_req_buf)
+			return -ENOMEM;
+		req->buf = dev->ep0_req_buf;
 	}
-	req->complete = ep0_complete;
 	req->length = len;
 	req->zero = 0;
 	return 0;
 }
 
+/* Called with dev->lock held. */
+static int queue_ep0_req(struct dev_data *dev, bool process_ctx)
+{
+	struct usb_ep		*ep = dev->gadget->ep0;
+	struct usb_request	*req = dev->req;
+	int			ret;
+
+	++dev->udc_usage;
+	dev->ep0_req_queued = 1;
+	if (process_ctx)
+		spin_unlock_irq(&dev->lock);
+	else
+		spin_unlock(&dev->lock);
+
+	ret = usb_ep_queue(ep, req, process_ctx ? GFP_KERNEL : GFP_ATOMIC);
+
+	if (process_ctx)
+		spin_lock_irq(&dev->lock);
+	else
+		spin_lock(&dev->lock);
+	--dev->udc_usage;
+	if (ret < 0) {
+		clean_req(req);
+		dev->ep0_req_queued = 0;
+		wake_up(&dev->wait);
+	}
+	return ret;
+}
+
 static ssize_t
 ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 {
@@ -1072,14 +1108,10 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			struct usb_ep		*ep = dev->gadget->ep0;
 			struct usb_request	*req = dev->req;
 
-			if ((retval = setup_req (ep, req, 0)) == 0) {
-				++dev->udc_usage;
-				spin_unlock_irq (&dev->lock);
-				retval = usb_ep_queue (ep, req, GFP_KERNEL);
-				spin_lock_irq (&dev->lock);
-				--dev->udc_usage;
-			}
+			retval = setup_req(ep, req, 0);
 			dev->state = STATE_DEV_CONNECTED;
+			if (retval == 0)
+				retval = queue_ep0_req(dev, true);
 
 			/* assume that was SET_CONFIGURATION */
 			if (dev->current_config) {
@@ -1127,7 +1159,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 					retval = len;
 				spin_lock_irq(&dev->lock);
 				--dev->udc_usage;
-				clean_req (dev->gadget->ep0, dev->req);
+				clean_req(dev->req);
 				/* NOTE userspace can't yet choose to stall */
 			}
 		}
@@ -1274,19 +1306,17 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 				spin_unlock_irq (&dev->lock);
 				if (copy_from_user (dev->req->buf, buf, len))
 					retval = -EFAULT;
-				else {
-					if (len < dev->setup_wLength)
-						dev->req->zero = 1;
-					retval = usb_ep_queue (
-						dev->gadget->ep0, dev->req,
-						GFP_KERNEL);
-				}
 				spin_lock_irq(&dev->lock);
 				--dev->udc_usage;
 				if (retval < 0) {
-					clean_req (dev->gadget->ep0, dev->req);
-				} else
-					retval = len;
+					clean_req(dev->req);
+				} else {
+					if (len < dev->setup_wLength)
+						dev->req->zero = 1;
+					retval = queue_ep0_req(dev, true);
+					if (retval == 0)
+						retval = len;
+				}
 
 				return retval;
 			}
@@ -1483,6 +1513,15 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 	}
 
 	spin_lock (&dev->lock);
+	if (dev->ep0_req_queued) {
+		/*
+		 * An earlier ep0 request is still being submitted or
+		 * completing; leave ep0 unqueued so the controller NAKs
+		 * rather than reusing dev->req or halting the endpoint.
+		 */
+		spin_unlock(&dev->lock);
+		return w_length == 0 ? USB_GADGET_DELAYED_STATUS : 0;
+	}
 	dev->setup_abort = 0;
 	if (dev->state == STATE_DEV_UNCONNECTED) {
 		if (gadget_is_dualspeed(gadget)
@@ -1509,7 +1548,6 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 		dev->setup_abort = 1;
 
 	req->buf = dev->rbuf;
-	req->context = NULL;
 	switch (ctrl->bRequest) {
 
 	case USB_REQ_GET_DESCRIPTOR:
@@ -1626,16 +1664,10 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 				if (value < 0)
 					break;
 
-				++dev->udc_usage;
-				spin_unlock (&dev->lock);
-				value = usb_ep_queue (gadget->ep0, dev->req,
-							GFP_KERNEL);
-				spin_lock (&dev->lock);
-				--dev->udc_usage;
-				if (value < 0) {
-					clean_req (gadget->ep0, dev->req);
+				dev->setup_out_pending = 1;
+				value = queue_ep0_req(dev, false);
+				if (value < 0)
 					break;
-				}
 
 				/* we can't currently stall these */
 				dev->setup_can_stall = 0;
@@ -1664,20 +1696,17 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 		req->length = value;
 		req->zero = value < w_length;
 
-		++dev->udc_usage;
-		spin_unlock (&dev->lock);
-		value = usb_ep_queue (gadget->ep0, req, GFP_KERNEL);
-		spin_lock(&dev->lock);
-		--dev->udc_usage;
-		spin_unlock(&dev->lock);
+		value = queue_ep0_req(dev, false);
 		if (value < 0) {
 			DBG (dev, "ep_queue --> %d\n", value);
 			req->status = 0;
 		}
+		spin_unlock(&dev->lock);
 		return value;
 	}
 
 	/* device stalls when value < 0 */
+	req->buf = dev->rbuf;
 	spin_unlock (&dev->lock);
 	return value;
 }
@@ -1771,6 +1800,7 @@ static void
 gadgetfs_unbind (struct usb_gadget *gadget)
 {
 	struct dev_data		*dev = get_gadget_data (gadget);
+	struct usb_request	*req;
 
 	DBG (dev, "%s\n", __func__);
 
@@ -1784,12 +1814,32 @@ gadgetfs_unbind (struct usb_gadget *gadget)
 	spin_unlock_irq (&dev->lock);
 
 	destroy_ep_files (dev);
+
+	spin_lock_irq(&dev->lock);
+	req = dev->req;
+	dev->req = NULL;
+	if (req) {
+		if (dev->ep0_req_queued) {
+			spin_unlock_irq(&dev->lock);
+			usb_ep_dequeue(gadget->ep0, req);
+			spin_lock_irq(&dev->lock);
+			/*
+			 * usb_ep_dequeue() may return before the completion
+			 * routine runs; wait until completion finishes.
+			 */
+			wait_event_lock_irq(dev->wait, !dev->ep0_req_queued,
+					    dev->lock);
+		}
+		clean_req(req);
+	}
+	spin_unlock_irq(&dev->lock);
+
+	if (req)
+		usb_ep_free_request(gadget->ep0, req);
+
 	gadget->ep0->driver_data = NULL;
 	set_gadget_data (gadget, NULL);
 
-	/* we've already been disconnected ... no i/o is active */
-	if (dev->req)
-		usb_ep_free_request (gadget->ep0, dev->req);
 	DBG (dev, "%s done\n", __func__);
 	put_dev (dev);
 }
@@ -1819,14 +1869,17 @@ static int gadgetfs_bind(struct usb_gadget *gadget,
 	dev->req = usb_ep_alloc_request (gadget->ep0, GFP_KERNEL);
 	if (!dev->req)
 		goto enomem;
-	dev->req->context = NULL;
-	dev->req->complete = epio_complete;
+	dev->req->context = dev;
+	dev->req->complete = ep0_complete;
+	dev->req->buf = dev->rbuf;
 
 	if (activate_ep_files (dev) < 0)
 		goto enomem;
 
 	INFO (dev, "bound to %s driver\n", gadget->name);
 	spin_lock_irq(&dev->lock);
+	dev->ep0_req_queued = 0;
+	dev->setup_out_pending = 0;
 	dev->state = STATE_DEV_UNCONNECTED;
 	spin_unlock_irq(&dev->lock);
 	return 0;

-- 
Git-155)


