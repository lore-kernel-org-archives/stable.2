Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797086480;
	b=EPsCy+kxY4zPBsJEsrPgV0JDNv3FcFoH/JPKijk2ycS7d51m10buLhRlGLMb0UeicciB
	 6YxHj0HktFw7wEPIoZHDnh3u5pGtBVdhbRJ+LTUFIYniyAhZRae5hPf6A2s3+DSu+HYx6
	 dh1YTTFZkGCDIf157Ph+rxRSB/yMsdNiBS7xc7BcrgQeL6Psp72YcWcJsOmwpBsKrY/Ne
	 gG+qTCkMRR8jcfoHsN1za6QEBNNzTZImCEyodC02O53zp9aP4p1xjYmsq8XXx19PV0Bwr
	 8hVcqNqt29rS9wTatZ64WcTwypO9aOKEkWF7t40YczgJWXgJ5DdumKFQucv2lvFdUww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B3HsJgtG+DvakasieLEM38RQ5xVztwz5vGyBgYqYRKc=;
	b=ZHqdKHpd4Fx2SW2o0QaTe0xfZ3kK4d2TUik2r07fuu8E0jqbAxeJEQeCCJlqpnKTzjd1
	 9GulNaIBFJ7GH98EQiUKUuv1LSjUnVNhPNn88YhXpC8VxSDv1CJ3n9LUuS1j+e1BubWBI
	 Zl1W+952nZ9+wJpv5cxh04xiJdpi2tHaKi/vq+da0sZr21/Ugm/uFuMuRRwMt61p4xw0H
	 eonBJuYdvzfbFvqMi7ubt/vLy7z5b3BgLlHntokG6sXbF3rcNPM7AwL4oGjHNnbNf3y8n
	 y8Ij81VQH/yQI11DLvdXwhzSbX99JTzGRs7Z0VOGJO1i5FDNFFwVyk69w2UpEK1RqTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/9/nn06";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2BC606A689;
	Sat, 12 Dec 2026 14:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/9/nn06
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797086480;
	b=ZHYd5yujrWlz0UdXKG7OWJSFk3OroVL9NoY69w9pkP8mvyvS2bHTtoyOic4iCJJArQAn
	 2vbJtO5ZSBPYu/3Hl1SyUazninZG95k5e9Oq7VWxNqYrPKhuJzCO2rY69OhPtN8L/NiJ5
	 aQcN6rYw+0Ql6loTHRNeHBUwYsUdpC1F/ZXFbHiH3/gsIgdBDiMYXiQB9d9UxVK9s+hHE
	 ZNAwwb+ZZ+9lwrqdmt9y8LW9FgshmpyR2GJO2HMKXaQasZIIOmM5qEWhAbcDokmPe0rao
	 dDUov8ZrYVgsV+11j38gSWa1pxbb2aCqwhXK2rD0uw+z0TfY8RY/VSk2s2ikBmsuzLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797086480;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B3HsJgtG+DvakasieLEM38RQ5xVztwz5vGyBgYqYRKc=;
	b=2fJ1eqyYG8zGzMQX7d0PHgqdVmjHVPchhcSq+QQ4X2L5m+hkswWwK9nySFt46CaGHFGe
	 7Vt/59Ck/N8KdPvc2n5H+i0Z+bTlRnzQEfEdi0ulaWkn29w8VriV01qOui2BBfmWMfYm6
	 UjEf/qUoREmrwdZ59uONeE50MZvHK/Pkn0xJwo6ZKNqtMTDbqbli9kCIAhtznb/tpnQur
	 hbDcytaJDE+Nh+lr7mZVTgsGdNADkjSBVCiGoRA71EXpyhxGWkpDch144HcX03L2cM8Rs
	 pb1WGCpK32c1uYaBueNta0+JN+xhf1W10cbb1i2Y4rfQzFcC9WQaAzPoYhATL7Ak7fA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 92A421F01565;
	Sat, 12 Dec 2026 14:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086480;
	bh=B3HsJgtG+DvakasieLEM38RQ5xVztwz5vGyBgYqYRKc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C/9/nn06wxJSvaMSrJYnG5TiX/O1g/zvXZtJ+D+NPn0sDkhngBZ2SIcfWQHQrhGyZ
	 0254totA52bRfMhEPwcEKuNHEwAmUMilZ7Ojke55019ikp0NBPlPd0uEKViF7HWiZx
	 P1OHKgC2yTcmFeZmkUug5ZScz0ef+LK+8Xhog5TMij2oMv46+DxGXN2RXfBcQYWfMr
	 TD1Ns3yYA7g3lFgT1Pz9K/ax7iyrCY7Xijm6NOsoHaXhAJ803WvYbiMyMiD2MYhbQm
	 aYtfdtrwhaHKvojoacYbccrn2bq9wHtwbEFdrkv7hr8SS+vhG9gMPpyb0Ru327qHt7
	 LvLKpdTZtR2Bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1BA8452F1D;
	Sat, 12 Dec 2026 14:41:18 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 23:41:17 +0900
Subject: [PATCH v11 3/6] usb: gadget: gadgetfs: fix ep0 setup_abort
 tracking and reporting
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
Message-Id: <20261212-gadgetfs-ep0-v11-3-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
In-Reply-To: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797086475; l=8967;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=gBnQTe+kw4LNe1smt1Qk4C5KrfWUHbQYLWZ1YZnbLoI=;
 b=Tog18PwJx2+jmXv6znmPJLWHFvxnODXZIRH3Kwy4DdH+bD3jozUN4nIlg6dJhZsZmBDNPvZpU
 k+BBH0PzjLJDubLQd5Zgxy6CtQqwIPDtGedHkgdWgI7qId4nOCHJgZq
X-Developer-Key: i=kayano050408@gmail.com; a=ed25519;
 pk=DtAI52kU3F0sVbAiS4n+5b4UKMnVF398eKHlj3H9KBY=
X-Endpoint-Received: by B4 Relay for
 kayano050408@gmail.com/20261106-gadgetfs-gmail with auth_id=1433
X-Original-From: Jing Lin <kayano050408@gmail.com>
Reply-To: kayano050408@gmail.com
Content-Transfer-Encoding: 7bit

From: Jing Lin <kayano050408@gmail.com>

Several ep0 state transitions lose setup_abort notifications or leave
dev->state stuck in STATE_DEV_SETUP:

1. ep0_poll() clears dev->setup_abort when reporting EPOLLHUP, so the
   following ep0_read() or ep0_write() never sees -EIDRM.

2. gadgetfs_disconnect() sets dev->state to STATE_DEV_UNCONNECTED before
   calling next_event(GADGETFS_DISCONNECT), skipping the STATE_DEV_SETUP
   check that sets dev->setup_abort.

3. gadgetfs_setup() skips setting dev->setup_abort on early returns,
   leaves an uncollected GADGETFS_SETUP event queued when a non-delegated
   request supersedes it, and leaves dev->state in STATE_DEV_SETUP when
   aborting an active delegated transfer so in-kernel responses are not
   queued.

4. ep0_read() sleeping on event delivery wakes only on dev->ev_next and
   jumps straight to scan: without re-checking setup_abort or dev->state,
   which can consume a subsequent GADGETFS_SETUP event while setup_abort
   remains set.

Report EPOLLHUP in ep0_poll() without clearing setup_abort, consume
setup_abort via ep0_check_abort() in ep0_read() and ep0_write()
(including after waking from the ep0_read() event wait), update
dev->state after next_event() in gadgetfs_disconnect(), and discard any
stale GADGETFS_SETUP event and record setup_abort at the start of
gadgetfs_setup().

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Jing Lin <kayano050408@gmail.com>
---
 drivers/usb/gadget/legacy/inode.c | 114 +++++++++++++++++++++++++-------------
 1 file changed, 75 insertions(+), 39 deletions(-)

diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
index 024bae89f..daeb3bb7b 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -1076,6 +1076,23 @@ static int queue_ep0_req(struct dev_data *dev, bool process_ctx)
 	return ret;
 }
 
+/*
+ * Consume a pending setup abort and report it to userspace.  Called with
+ * dev->lock held.  Return to the connected state so that the next event
+ * read is not misdirected into the control data path, without overwriting
+ * a state that disconnect or unbind already changed.
+ */
+static bool ep0_check_abort(struct dev_data *dev)
+{
+	if (!dev->setup_abort)
+		return false;
+
+	dev->setup_abort = 0;
+	if (dev->state == STATE_DEV_SETUP)
+		dev->state = STATE_DEV_CONNECTED;
+	return true;
+}
+
 static ssize_t
 ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 {
@@ -1090,8 +1107,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 	}
 
 	/* report fd mode change before acting on it */
-	if (dev->setup_abort) {
-		dev->setup_abort = 0;
+	if (ep0_check_abort(dev)) {
 		retval = -EIDRM;
 		goto done;
 	}
@@ -1230,10 +1246,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 
 		/* wait for events */
 		retval = wait_event_interruptible (dev->wait,
-				dev->ev_next != 0);
+				dev->ev_next != 0 || dev->setup_abort);
 		if (retval < 0)
 			return retval;
 		spin_lock_irq (&dev->lock);
+		if (ep0_check_abort(dev)) {
+			retval = -EIDRM;
+			goto done;
+		}
+		state = dev->state;
+		if (state == STATE_DEV_SETUP) {
+			retval = -ECANCELED;
+			goto done;
+		}
 		goto scan;
 	}
 
@@ -1242,11 +1267,29 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 	return retval;
 }
 
+/* Called with dev->lock held.  Drop a queued event of @type, if any. */
+static void ep0_discard_event(struct dev_data *dev,
+			      enum usb_gadgetfs_event_type type)
+{
+	unsigned int			i;
+
+	for (i = 0; i != dev->ev_next; i++) {
+		if (dev->event[i].type != type)
+			continue;
+		DBG(dev, "discard old event[%d] %d\n", i, type);
+		dev->ev_next--;
+		if (i == dev->ev_next)
+			break;
+		/* indices start at zero, for simplicity */
+		memmove(&dev->event[i], &dev->event[i + 1],
+			sizeof(struct usb_gadgetfs_event) * (dev->ev_next - i));
+	}
+}
+
 static struct usb_gadgetfs_event *
 next_event (struct dev_data *dev, enum usb_gadgetfs_event_type type)
 {
 	struct usb_gadgetfs_event	*event;
-	unsigned			i;
 
 	switch (type) {
 	/* these events purge the queue */
@@ -1260,18 +1303,7 @@ next_event (struct dev_data *dev, enum usb_gadgetfs_event_type type)
 	case GADGETFS_SETUP:		/* previous request timed out */
 	case GADGETFS_SUSPEND:		/* same effect */
 		/* these events can't be repeated */
-		for (i = 0; i != dev->ev_next; i++) {
-			if (dev->event [i].type != type)
-				continue;
-			DBG(dev, "discard old event[%d] %d\n", i, type);
-			dev->ev_next--;
-			if (i == dev->ev_next)
-				break;
-			/* indices start at zero, for simplicity */
-			memmove (&dev->event [i], &dev->event [i + 1],
-				sizeof (struct usb_gadgetfs_event)
-					* (dev->ev_next - i));
-		}
+		ep0_discard_event(dev, type);
 		break;
 	default:
 		BUG ();
@@ -1291,8 +1323,7 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 	ssize_t			retval = -ESRCH;
 
 	/* report fd mode change before acting on it */
-	if (dev->setup_abort) {
-		dev->setup_abort = 0;
+	if (ep0_check_abort(dev)) {
 		retval = -EIDRM;
 
 	/* data and/or status stage for control request */
@@ -1314,15 +1345,9 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 				 * Reject the write if a new control request
 				 * arrived while dev->lock was dropped.
 				 */
-				if (dev->setup_generation != generation) {
+				if (ep0_check_abort(dev) ||
+				    dev->setup_generation != generation) {
 					kfree(kbuf);
-					dev->setup_abort = 0;
-					/*
-					 * Do not overwrite STATE_DEV_UNCONNECTED
-					 * or STATE_DEV_UNBOUND.
-					 */
-					if (dev->state == STATE_DEV_SETUP)
-						dev->state = STATE_DEV_CONNECTED;
 					return -EIDRM;
 				}
 				if (dev->state != STATE_DEV_SETUP) {
@@ -1418,9 +1443,8 @@ ep0_poll (struct file *fd, poll_table *wait)
 
 	spin_lock_irq(&dev->lock);
 
-	/* report fd mode change before acting on it */
+	/* report fd mode change without consuming it before read/write */
 	if (dev->setup_abort) {
-		dev->setup_abort = 0;
 		mask = EPOLLHUP;
 		goto out;
 	}
@@ -1533,6 +1557,24 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 	/* invalidate userspace copies started for an older control request */
 	dev->setup_generation++;
 
+	/*
+	 * If userspace has not collected a previous GADGETFS_SETUP event,
+	 * this SETUP supersedes it; drop it before any early return or
+	 * in-kernel handling so ep0_read() cannot enter STATE_DEV_SETUP
+	 * for an abandoned transfer.
+	 */
+	ep0_discard_event(dev, GADGETFS_SETUP);
+
+	/*
+	 * Record abort of an active delegated transfer and return to the
+	 * connected state before any early return or in-kernel response.
+	 */
+	if (dev->state == STATE_DEV_SETUP) {
+		dev->setup_abort = 1;
+		dev->state = STATE_DEV_CONNECTED;
+		ep0_readable(dev);
+	}
+
 	if (w_length > RBUF_SIZE) {
 		if (ctrl->bRequestType & USB_DIR_IN) {
 			/* Cast away the const, we are going to overwrite on purpose. */
@@ -1555,7 +1597,6 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 		spin_unlock(&dev->lock);
 		return w_length == 0 ? USB_GADGET_DELAYED_STATUS : 0;
 	}
-	dev->setup_abort = 0;
 	if (dev->state == STATE_DEV_UNCONNECTED) {
 		if (gadget_is_dualspeed(gadget)
 				&& gadget->speed == USB_SPEED_HIGH
@@ -1571,14 +1612,7 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 		event = next_event (dev, GADGETFS_CONNECT);
 		event->u.speed = gadget->speed;
 		ep0_readable (dev);
-
-	/* host may have given up waiting for response.  we can miss control
-	 * requests handled lower down (device/endpoint status and features);
-	 * then ep0_{read,write} will report the wrong status. controller
-	 * driver will have aborted pending i/o.
-	 */
-	} else if (dev->state == STATE_DEV_SETUP)
-		dev->setup_abort = 1;
+	}
 
 	req->buf = dev->rbuf;
 	switch (ctrl->bRequest) {
@@ -1929,12 +1963,13 @@ gadgetfs_disconnect (struct usb_gadget *gadget)
 	unsigned long		flags;
 
 	spin_lock_irqsave (&dev->lock, flags);
-	if (dev->state == STATE_DEV_UNCONNECTED)
+	if (dev->state == STATE_DEV_UNCONNECTED ||
+	    dev->state == STATE_DEV_UNBOUND)
 		goto exit;
-	dev->state = STATE_DEV_UNCONNECTED;
 
 	INFO (dev, "disconnected\n");
 	next_event (dev, GADGETFS_DISCONNECT);
+	dev->state = STATE_DEV_UNCONNECTED;
 	ep0_readable (dev);
 exit:
 	spin_unlock_irqrestore (&dev->lock, flags);
@@ -2137,6 +2172,7 @@ gadget_dev_open (struct inode *inode, struct file *fd)
 	spin_lock_irq(&dev->lock);
 	if (dev->state == STATE_DEV_DISABLED) {
 		dev->ev_next = 0;
+		dev->setup_abort = 0;
 		dev->state = STATE_DEV_OPENED;
 		fd->private_data = dev;
 		get_dev (dev);

-- 
Git-155)


