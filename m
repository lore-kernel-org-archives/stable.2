Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798162569;
	b=Ua1eBsUP238ykQI+rV7ki1QJ+6MHjG+YVw42f1gS4JV/rkqns7gsw0iDnFK50gHpXwYj
	 YmBolVwfb0wLZfc7GboRPapeld31N1Z5cG+CDo5+xHGEEMTqyqMIFOjGwITAj0rmcicHq
	 Bl7fCXc2Cme1huLNVdXG3xA1r0LxG+IxjcAgr4fdJyyG7wCwBEk8cwxYh2nORxAU2jAmC
	 JJ6dXyUFa9sQm7cEmMgVLlLzHl0Vunc5QkifjY5stC7grL0HDS+XChfMh34RTAc/SMfDJ
	 EEUd1TgTGjWcxqitpWmvgzaUunJwC6KLrWtwV4q9CinCGARKa2lfD2jXDxB6gqTUPhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162569;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rPpQiD9pg/MjA7sFSGsKbz1NM/ZPVTPAaxqFIjmMjCA=;
	b=YJSvIlkwvu6zrilRqkYb1Jq58sb0ZZaS7xYVpUF1lOlayquaNDJ2fMIMwaogrZNENpPa
	 L7ZJEinql/7Spe9BsuJhsU+AbWLtsKzri6mNTVSdgPgi9K0r3mJzFYegv89rJdQ8IRo4E
	 bAwGEBnTUYDDE1iJbvQDDJkIoUU3zuc/Fi01rTkleYlDrNuVkJkq+SNK9hvpL02UIKojA
	 h3EWteWE8nYmTmaLnCpc8TrJP97fMFr7m829eEZSCfgiB16fViLfaqVfNaJAMHjLxvVa9
	 l80/pTQbuQfOATbLkMd4H+VS4Uazh2SWI4B+v3ukqKucXossei8ffODIfia3REAq1Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQrwSfqq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A856C606A33C;
	Fri, 25 Dec 2026 01:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQrwSfqq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798162569;
	b=Xcxr1tIiWDuucwiEpqijVIULEedOKSldUPyzldw4C9OqFmbdASY49akjhKywEoL4KaXj
	 4D3EeIARylfD+9fAWtb5/mY5BiLLLj4A+W8TIP5HCKQhJKNuB20gKQc95R7uuufXVm8x1
	 6b+Jqo7K/M+DVh8YDD9Car2QJBDtwvnIs58SxomxGiVjhRUPNQoV1SyKHXevHEwM+RdeN
	 KWPgx6B6n9JioZc/XIbfhyYcwOLMKHswW8NNFatXd0qoqcaxNaytNMFnznGXNq6NbNmdI
	 ltabUag8OydflzABFeGcbCNy8pq31GXNbXTtb0RaoY5AoXxjgbD3o1mkgmHB34d3Cfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798162569;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rPpQiD9pg/MjA7sFSGsKbz1NM/ZPVTPAaxqFIjmMjCA=;
	b=xpCE/1HNBX24ZEL/FZAOpbW3LaD4s4eegaHQsoRYS5tCgUnoYlvCJhnTXc6uKstWZBMO
	 koncVSYfxq1jWFc4Q1bG2tMCAD4A0SltrBUYgSW6HSmCeuRnpsC280ESukGRj1Rv8idTR
	 qW+R5WRWPQTdcREq25sZmEKPju/n5NNTgWl6oSYgUPSURwuAZk6tsALlJzz7BqcPORCMW
	 tzfw9lp//r40POb7DLq7q8/wpKrfeAWI1cVhJpTRsygY+stuLW3ZgpkH2eZQMSvwbQX82
	 v/LDqL16gR5KvSofb4ZuJdlgAFRkhJgz9iZQyHdXHZQjf0eJfBvbuYXElh8a4lj+S/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79A2C1F000DB;
	Fri, 25 Dec 2026 01:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162569;
	bh=rPpQiD9pg/MjA7sFSGsKbz1NM/ZPVTPAaxqFIjmMjCA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OQrwSfqqp8v9UOq+XjJQR/b+H7G8ACa3hkBROk1YC2ECQ0DDoPmsTGHVCWR59aIz7
	 EobGgVXB3sOXLH8HUh7x9Bo4C3bVhxerIupLAQWs3fK4W9X7lmEbnHxQWeNqqri+eZ
	 ozuC3Djlg8cgM6t1s1JUaXjxmAONaybIKrCTdULr/2Q3w17WCvtPOGdPoQsi1OTxeR
	 L48+NIrF/2F9HZt3+0fZH8UoYY3e/7KE1PcH060Yyv4bEgzQ4s7RCQ7QTnekJ6sXJC
	 wBtOLI6jp0N2zm1nTZzSKtApufc8o3jkG5WFzGSPE8xH0zHiLVIMiFHE11MUyVbp/M
	 JMtlzRZjImViQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05A8E5778E;
	Fri, 25 Dec 2026 01:36:07 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 10:35:36 +0900
Subject: [PATCH v12 1/5] usb: gadget: gadgetfs: fix ep0 request lifetime on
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
Message-Id: <20261225-gadgetfs-ep0-v12-1-91590e57938d@gmail.com>
References: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
In-Reply-To: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798162565; l=24453;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=maQ7eW4aVkFB/Ja7b4nzO7YhL26cqd54eWfgPCOmmbg=;
 b=L7VC4CEomyp/zVbTcBUmGve+wqTaJb5RjnUvspjJwQJO5x8NC2tnMDzINns2F68Sc54oMgv4t
 +Cf1LmCc1MvB/fckoxeKB7Ho6uZyJuKhETMMzxoSI9U2eGM3FOrZvpH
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
and submit them through a shared queue_ep0_req() helper under dev->lock.
Because gadgetfs_setup() already restricts ep0 transfers to RBUF_SIZE,
reject len > sizeof(dev->rbuf) in setup_req() instead of dynamically
allocating req->buf and drop clean_req(), ensuring descriptor storage
inside dev->buf can never be passed to kfree().  Since some UDC drivers
never invoke req->complete() for 0-length delayed-status requests, do
not leave dev->ep0_req_queued set for 0-length transfers; instead track
them in dev->ep0_zlp_queued while serializing usb_ep_queue() with
dev->ep0_submitting, protect dev->gadget_registered with dev->lock so it
does not race on the shared bitfield word, and release dev->lock around
usb_ep_set_halt() calls via halt_ep0() to avoid recursive locking on
UDCs such as dwc3.

In gadgetfs_unbind(), discard queued GADGETFS_SETUP events, wake waiters
with EPOLLHUP | EPOLLERR in ep0_poll() (returning -ESRCH from O_NONBLOCK
ep0_read() once events are drained), tear down non-ep0 endpoints first,
and then dequeue any active ep0 request and wait under dev->lock with a
1-second wait_event_lock_irq_timeout() for completion to finish before
freeing dev->req.

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Reported-by: syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c73e1942197af9f54ca3
Cc: stable@vger.kernel.org
Signed-off-by: Jing Lin <kayano050408@gmail.com>
---
 drivers/usb/gadget/legacy/inode.c | 413 +++++++++++++++++++++++++-------------
 1 file changed, 274 insertions(+), 139 deletions(-)

diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
index cc059a6ee..d172517fa 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -135,10 +135,14 @@ struct dev_data {
 	unsigned			usermode_setup : 1,
 					setup_in : 1,
 					setup_can_stall : 1,
+					setup_out_pending : 1,
 					setup_out_ready : 1,
 					setup_out_error : 1,
 					setup_abort : 1,
-					gadget_registered : 1;
+					gadget_registered : 1,
+					ep0_req_queued : 1,
+					ep0_zlp_queued : 1,
+					ep0_submitting : 1;
 	unsigned			setup_wLength;
 
 	/* the rest is basically write-once */
@@ -984,38 +988,23 @@ static inline void ep0_readable (struct dev_data *dev)
 	kill_fasync (&dev->fasync, SIGIO, POLL_IN);
 }
 
-static void clean_req (struct usb_ep *ep, struct usb_request *req)
-{
-	struct dev_data		*dev = ep->driver_data;
-
-	if (req->buf != dev->rbuf) {
-		kfree(req->buf);
-		req->buf = dev->rbuf;
-	}
-	req->complete = epio_complete;
-	dev->setup_out_ready = 0;
-}
-
 static void ep0_complete (struct usb_ep *ep, struct usb_request *req)
 {
-	struct dev_data		*dev = ep->driver_data;
+	struct dev_data		*dev = req->context;
 	unsigned long		flags;
-	int			free = 1;
 
 	/* for control OUT, data must still get to userspace */
 	spin_lock_irqsave(&dev->lock, flags);
-	if (!dev->setup_in) {
+	dev->ep0_req_queued = 0;
+	dev->ep0_zlp_queued = 0;
+	if (dev->setup_out_pending) {
 		dev->setup_out_error = (req->status != 0);
-		if (!dev->setup_out_error)
-			free = 0;
+		dev->setup_out_pending = 0;
 		dev->setup_out_ready = 1;
 		ep0_readable (dev);
+	} else if (dev->state == STATE_DEV_UNBOUND) {
+		wake_up(&dev->wait);
 	}
-
-	/* clean up as appropriate */
-	if (free && req->buf != &dev->rbuf)
-		clean_req (ep, req);
-	req->complete = epio_complete;
 	spin_unlock_irqrestore(&dev->lock, flags);
 }
 
@@ -1023,30 +1012,76 @@ static int setup_req (struct usb_ep *ep, struct usb_request *req, u16 len)
 {
 	struct dev_data	*dev = ep->driver_data;
 
-	if (dev->setup_out_ready) {
+	if (dev->setup_out_ready || dev->ep0_req_queued ||
+	    dev->ep0_submitting) {
 		DBG (dev, "ep0 request busy!\n");
 		return -EBUSY;
 	}
-	if (len > sizeof (dev->rbuf))
-		req->buf = kmalloc(len, GFP_ATOMIC);
-	if (req->buf == NULL) {
-		req->buf = dev->rbuf;
-		return -ENOMEM;
-	}
-	req->complete = ep0_complete;
+	if (len > sizeof(dev->rbuf))
+		return -EINVAL;
+	req->buf = dev->rbuf;
 	req->length = len;
 	req->zero = 0;
 	return 0;
 }
 
+/* Called with dev->lock held. */
+static int queue_ep0_req(struct dev_data *dev, unsigned long *flags)
+{
+	struct usb_ep		*ep = dev->gadget->ep0;
+	struct usb_request	*req = dev->req;
+	bool			is_zlp = (req->length == 0);
+	int			ret;
+
+	++dev->udc_usage;
+	dev->ep0_submitting = 1;
+	if (is_zlp) {
+		/*
+		 * Some UDC drivers never invoke req->complete() for 0-length
+		 * delayed-status requests, so do not leave ep0_req_queued set;
+		 * track them in ep0_zlp_queued so unbind can still dequeue.
+		 */
+		dev->ep0_req_queued = 0;
+		dev->ep0_zlp_queued = 1;
+	} else {
+		dev->ep0_req_queued = 1;
+		dev->ep0_zlp_queued = 0;
+	}
+	spin_unlock_irqrestore(&dev->lock, *flags);
+
+	ret = usb_ep_queue(ep, req, GFP_ATOMIC);
+
+	spin_lock_irqsave(&dev->lock, *flags);
+	dev->ep0_submitting = 0;
+	--dev->udc_usage;
+	if (ret < 0) {
+		dev->setup_out_pending = 0;
+		dev->ep0_req_queued = 0;
+		dev->ep0_zlp_queued = 0;
+		if (dev->state == STATE_DEV_UNBOUND)
+			wake_up(&dev->wait);
+	}
+	return ret;
+}
+
+/* Called with dev->lock held. */
+static void halt_ep0(struct dev_data *dev, unsigned long *flags)
+{
+	++dev->udc_usage;
+	spin_unlock_irqrestore(&dev->lock, *flags);
+	(void)usb_ep_set_halt(dev->gadget->ep0);
+	spin_lock_irqsave(&dev->lock, *flags);
+	--dev->udc_usage;
+}
+
 static ssize_t
 ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 {
 	struct dev_data			*dev = fd->private_data;
+	unsigned long			flags;
 	ssize_t				retval;
-	enum ep0_state			state;
 
-	spin_lock_irq (&dev->lock);
+	spin_lock_irqsave(&dev->lock, flags);
 	if (dev->state <= STATE_DEV_OPENED) {
 		retval = -EINVAL;
 		goto done;
@@ -1060,29 +1095,31 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 	}
 
 	/* control DATA stage */
-	if ((state = dev->state) == STATE_DEV_SETUP) {
+	if (dev->state == STATE_DEV_SETUP) {
 
 		if (dev->setup_in) {		/* stall IN */
 			VDEBUG(dev, "ep0in stall\n");
-			(void) usb_ep_set_halt (dev->gadget->ep0);
-			retval = -EL2HLT;
 			dev->state = STATE_DEV_CONNECTED;
+			halt_ep0(dev, &flags);
+			retval = -EL2HLT;
 
 		} else if (len == 0) {		/* ack SET_CONFIGURATION etc */
 			struct usb_ep		*ep = dev->gadget->ep0;
 			struct usb_request	*req = dev->req;
 
-			if ((retval = setup_req (ep, req, 0)) == 0) {
-				++dev->udc_usage;
-				spin_unlock_irq (&dev->lock);
-				retval = usb_ep_queue (ep, req, GFP_KERNEL);
-				spin_lock_irq (&dev->lock);
-				--dev->udc_usage;
-			}
+			/*
+			 * Leave STATE_DEV_SETUP before queue_ep0_req() drops
+			 * dev->lock so disconnect/unbind is not clobbered and
+			 * a fast follow-up SETUP does not falsely abort.
+			 */
 			dev->state = STATE_DEV_CONNECTED;
+			retval = setup_req(ep, req, 0);
+			if (retval == 0)
+				retval = queue_ep0_req(dev, &flags);
 
 			/* assume that was SET_CONFIGURATION */
-			if (dev->current_config) {
+			if (retval == 0 && dev->state == STATE_DEV_CONNECTED &&
+			    dev->current_config) {
 				unsigned power;
 
 				if (gadget_is_dualspeed(dev->gadget)
@@ -1100,12 +1137,10 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 				retval = -EAGAIN;
 				goto done;
 			}
-			spin_unlock_irq (&dev->lock);
-			retval = wait_event_interruptible (dev->wait,
-					dev->setup_out_ready != 0);
-
-			/* FIXME state could change from under us */
-			spin_lock_irq (&dev->lock);
+			retval = wait_event_interruptible_lock_irq(dev->wait,
+					dev->setup_out_ready != 0 ||
+					dev->state != STATE_DEV_SETUP,
+					dev->lock);
 			if (retval)
 				goto done;
 
@@ -1115,19 +1150,21 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			}
 			dev->state = STATE_DEV_CONNECTED;
 
-			if (dev->setup_out_error)
+			if (dev->setup_out_error) {
+				dev->setup_out_ready = 0;
+				dev->setup_out_error = 0;
 				retval = -EIO;
-			else {
+			} else {
 				len = min (len, (size_t)dev->req->actual);
 				++dev->udc_usage;
-				spin_unlock_irq(&dev->lock);
+				spin_unlock_irqrestore(&dev->lock, flags);
 				if (copy_to_user (buf, dev->req->buf, len))
 					retval = -EFAULT;
 				else
 					retval = len;
-				spin_lock_irq(&dev->lock);
+				spin_lock_irqsave(&dev->lock, flags);
 				--dev->udc_usage;
-				clean_req (dev->gadget->ep0, dev->req);
+				dev->setup_out_ready = 0;
 				/* NOTE userspace can't yet choose to stall */
 			}
 		}
@@ -1159,7 +1196,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 				break;
 			}
 		}
-		spin_unlock_irq (&dev->lock);
+		spin_unlock_irqrestore(&dev->lock, flags);
 		len = n * sizeof (struct usb_gadgetfs_event);
 		if (copy_to_user (buf, &dev->event, len))
 			retval = -EFAULT;
@@ -1169,51 +1206,71 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			/* NOTE this doesn't guard against broken drivers;
 			 * concurrent ep0 readers may lose events.
 			 */
-			spin_lock_irq (&dev->lock);
+			spin_lock_irqsave(&dev->lock, flags);
 			if (dev->ev_next > n) {
 				memmove(&dev->event[0], &dev->event[n],
 					sizeof (struct usb_gadgetfs_event)
 						* (dev->ev_next - n));
 			}
 			dev->ev_next -= n;
-			spin_unlock_irq (&dev->lock);
+			spin_unlock_irqrestore(&dev->lock, flags);
 		}
 		return retval;
 	}
-	if (fd->f_flags & O_NONBLOCK) {
-		retval = -EAGAIN;
-		goto done;
-	}
 
-	switch (state) {
+	switch (dev->state) {
 	default:
-		DBG (dev, "fail %s, state %d\n", __func__, state);
+		DBG(dev, "fail %s, state %d\n", __func__, dev->state);
 		retval = -ESRCH;
 		break;
 	case STATE_DEV_UNCONNECTED:
 	case STATE_DEV_CONNECTED:
-		spin_unlock_irq (&dev->lock);
+		if (fd->f_flags & O_NONBLOCK) {
+			retval = -EAGAIN;
+			break;
+		}
 		DBG (dev, "%s wait\n", __func__);
 
 		/* wait for events */
-		retval = wait_event_interruptible (dev->wait,
-				dev->ev_next != 0);
+		retval = wait_event_interruptible_lock_irq(dev->wait,
+				dev->ev_next != 0 ||
+				dev->state == STATE_DEV_UNBOUND,
+				dev->lock);
 		if (retval < 0)
-			return retval;
-		spin_lock_irq (&dev->lock);
+			goto done;
 		goto scan;
 	}
 
 done:
-	spin_unlock_irq (&dev->lock);
+	spin_unlock_irqrestore(&dev->lock, flags);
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
+		if (i != dev->ev_next) {
+			/* indices start at zero, for simplicity */
+			memmove(&dev->event[i], &dev->event[i + 1],
+				sizeof(struct usb_gadgetfs_event) *
+					(dev->ev_next - i));
+		}
+		break;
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
@@ -1227,18 +1284,7 @@ next_event (struct dev_data *dev, enum usb_gadgetfs_event_type type)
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
@@ -1252,7 +1298,8 @@ next_event (struct dev_data *dev, enum usb_gadgetfs_event_type type)
 }
 
 static ssize_t
-ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
+ep0_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr,
+	  unsigned long *flags)
 {
 	struct dev_data		*dev = fd->private_data;
 	ssize_t			retval = -ESRCH;
@@ -1267,36 +1314,39 @@ ep0_write (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 
 		len = min_t(size_t, len, dev->setup_wLength);
 		if (dev->setup_in) {
+			unsigned int	w_length = dev->setup_wLength;
+
+			dev->state = STATE_DEV_CONNECTED;
 			retval = setup_req (dev->gadget->ep0, dev->req, len);
 			if (retval == 0) {
-				dev->state = STATE_DEV_CONNECTED;
 				++dev->udc_usage;
-				spin_unlock_irq (&dev->lock);
+				spin_unlock_irqrestore(&dev->lock, *flags);
 				if (copy_from_user (dev->req->buf, buf, len))
 					retval = -EFAULT;
-				else {
-					if (len < dev->setup_wLength)
-						dev->req->zero = 1;
-					retval = usb_ep_queue (
-						dev->gadget->ep0, dev->req,
-						GFP_KERNEL);
-				}
-				spin_lock_irq(&dev->lock);
+				spin_lock_irqsave(&dev->lock, *flags);
 				--dev->udc_usage;
-				if (retval < 0) {
-					clean_req (dev->gadget->ep0, dev->req);
-				} else
+				if (retval < 0)
+					return retval;
+				if (dev->state != STATE_DEV_CONNECTED ||
+				    dev->ep0_req_queued ||
+				    dev->ep0_submitting ||
+				    dev->setup_out_ready ||
+				    dev->req->length != len)
+					return -ECANCELED;
+				if (len < w_length)
+					dev->req->zero = 1;
+				retval = queue_ep0_req(dev, flags);
+				if (retval == 0)
 					retval = len;
-
 				return retval;
 			}
 
 		/* can stall some OUT transfers */
 		} else if (dev->setup_can_stall) {
 			VDEBUG(dev, "ep0out stall\n");
-			(void) usb_ep_set_halt (dev->gadget->ep0);
-			retval = -EL2HLT;
 			dev->state = STATE_DEV_CONNECTED;
+			halt_ep0(dev, flags);
+			retval = -EL2HLT;
 		} else {
 			DBG(dev, "bogus ep0out stall!\n");
 		}
@@ -1321,13 +1371,16 @@ static int
 dev_release (struct inode *inode, struct file *fd)
 {
 	struct dev_data		*dev = fd->private_data;
+	bool			registered;
 
 	/* closing ep0 === shutdown all */
 
-	if (dev->gadget_registered) {
+	spin_lock_irq(&dev->lock);
+	registered = dev->gadget_registered;
+	dev->gadget_registered = 0;
+	spin_unlock_irq(&dev->lock);
+	if (registered)
 		usb_gadget_unregister_driver (&gadgetfs_driver);
-		dev->gadget_registered = false;
-	}
 
 	/* at this point "good" hardware has disconnected the
 	 * device from USB; the host won't see it any more.
@@ -1366,6 +1419,13 @@ ep0_poll (struct file *fd, poll_table *wait)
 		goto out;
 	}
 
+	if (dev->state == STATE_DEV_UNBOUND) {
+		mask = EPOLLHUP | EPOLLERR;
+		if (dev->ev_next != 0)
+			mask |= EPOLLIN;
+		goto out;
+	}
+
 	if (dev->state == STATE_DEV_SETUP) {
 		if (dev->setup_in || dev->setup_can_stall)
 			mask = EPOLLOUT;
@@ -1464,12 +1524,34 @@ static int
 gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 {
 	struct dev_data			*dev = get_gadget_data (gadget);
-	struct usb_request		*req = dev->req;
+	struct usb_request		*req;
 	int				value = -EOPNOTSUPP;
 	struct usb_gadgetfs_event	*event;
+	unsigned long			flags;
 	u16				w_value = le16_to_cpu(ctrl->wValue);
 	u16				w_length = le16_to_cpu(ctrl->wLength);
 
+	spin_lock_irqsave(&dev->lock, flags);
+	if (dev->state == STATE_DEV_UNBOUND || !dev->req) {
+		spin_unlock_irqrestore(&dev->lock, flags);
+		return -ESHUTDOWN;
+	}
+	if (dev->ep0_req_queued || dev->ep0_submitting ||
+	    (dev->setup_out_ready && !dev->setup_out_error)) {
+		/*
+		 * An earlier ep0 request is still active or a completed
+		 * control-OUT payload has not yet been read; leave ep0
+		 * unqueued so the controller NAKs rather than reusing
+		 * dev->req or halting the endpoint.
+		 */
+		spin_unlock_irqrestore(&dev->lock, flags);
+		return w_length == 0 ? USB_GADGET_DELAYED_STATUS : 0;
+	}
+	req = dev->req;
+	dev->setup_out_pending = 0;
+	dev->setup_out_ready = 0;
+	dev->setup_out_error = 0;
+
 	if (w_length > RBUF_SIZE) {
 		if (ctrl->bRequestType & USB_DIR_IN) {
 			/* Cast away the const, we are going to overwrite on purpose. */
@@ -1478,17 +1560,17 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 			*temp = cpu_to_le16(RBUF_SIZE);
 			w_length = RBUF_SIZE;
 		} else {
+			spin_unlock_irqrestore(&dev->lock, flags);
 			return value;
 		}
 	}
 
-	spin_lock (&dev->lock);
 	dev->setup_abort = 0;
 	if (dev->state == STATE_DEV_UNCONNECTED) {
 		if (gadget_is_dualspeed(gadget)
 				&& gadget->speed == USB_SPEED_HIGH
 				&& dev->hs_config == NULL) {
-			spin_unlock(&dev->lock);
+			spin_unlock_irqrestore(&dev->lock, flags);
 			ERROR (dev, "no high speed config??\n");
 			return -EINVAL;
 		}
@@ -1508,8 +1590,12 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 	} else if (dev->state == STATE_DEV_SETUP)
 		dev->setup_abort = 1;
 
-	req->buf = dev->rbuf;
-	req->context = NULL;
+	value = setup_req(gadget->ep0, req, 0);
+	if (value < 0) {
+		spin_unlock_irqrestore(&dev->lock, flags);
+		return value;
+	}
+	value = -EOPNOTSUPP;
 	switch (ctrl->bRequest) {
 
 	case USB_REQ_GET_DESCRIPTOR:
@@ -1626,26 +1712,24 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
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
-					break;
-				}
-
 				/* we can't currently stall these */
 				dev->setup_can_stall = 0;
+				dev->setup_out_pending = 1;
+				value = queue_ep0_req(dev, &flags);
+				if (dev->state == STATE_DEV_UNCONNECTED ||
+				    dev->state == STATE_DEV_UNBOUND) {
+					spin_unlock_irqrestore(&dev->lock, flags);
+					return 0;
+				}
+				if (value < 0)
+					break;
 			}
 
 			/* state changes when reader collects event */
 			event = next_event (dev, GADGETFS_SETUP);
 			event->u.setup = *ctrl;
 			ep0_readable (dev);
-			spin_unlock (&dev->lock);
+			spin_unlock_irqrestore(&dev->lock, flags);
 			/*
 			 * Return USB_GADGET_DELAYED_STATUS as a workaround to
 			 * stop some UDC drivers (e.g. dwc3) from automatically
@@ -1660,25 +1744,26 @@ gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 	}
 
 	/* proceed with data transfer and status phases? */
-	if (value >= 0 && dev->state != STATE_DEV_SETUP) {
+	if (value >= 0) {
 		req->length = value;
 		req->zero = value < w_length;
 
-		++dev->udc_usage;
-		spin_unlock (&dev->lock);
-		value = usb_ep_queue (gadget->ep0, req, GFP_KERNEL);
-		spin_lock(&dev->lock);
-		--dev->udc_usage;
-		spin_unlock(&dev->lock);
+		value = queue_ep0_req(dev, &flags);
+		if (dev->state == STATE_DEV_UNCONNECTED ||
+		    dev->state == STATE_DEV_UNBOUND) {
+			spin_unlock_irqrestore(&dev->lock, flags);
+			return 0;
+		}
 		if (value < 0) {
 			DBG (dev, "ep_queue --> %d\n", value);
 			req->status = 0;
 		}
+		spin_unlock_irqrestore(&dev->lock, flags);
 		return value;
 	}
 
 	/* device stalls when value < 0 */
-	spin_unlock (&dev->lock);
+	spin_unlock_irqrestore(&dev->lock, flags);
 	return value;
 }
 
@@ -1771,11 +1856,17 @@ static void
 gadgetfs_unbind (struct usb_gadget *gadget)
 {
 	struct dev_data		*dev = get_gadget_data (gadget);
+	struct usb_request	*req;
 
 	DBG (dev, "%s\n", __func__);
 
 	spin_lock_irq (&dev->lock);
 	dev->state = STATE_DEV_UNBOUND;
+	dev->setup_out_pending = 0;
+	dev->setup_out_ready = 0;
+	dev->setup_out_error = 0;
+	ep0_discard_event(dev, GADGETFS_SETUP);
+	wake_up(&dev->wait);
 	while (dev->udc_usage > 0) {
 		spin_unlock_irq(&dev->lock);
 		usleep_range(1000, 2000);
@@ -1784,12 +1875,36 @@ gadgetfs_unbind (struct usb_gadget *gadget)
 	spin_unlock_irq (&dev->lock);
 
 	destroy_ep_files (dev);
+
+	spin_lock_irq(&dev->lock);
+	req = dev->req;
+	dev->req = NULL;
+	if (req) {
+		if (dev->ep0_req_queued || dev->ep0_zlp_queued) {
+			spin_unlock_irq(&dev->lock);
+			usb_ep_dequeue(gadget->ep0, req);
+			spin_lock_irq(&dev->lock);
+			/*
+			 * usb_ep_dequeue() may return before the completion
+			 * routine runs; wait until completion finishes, with
+			 * a timeout for UDCs that do not support ep0 dequeue
+			 * or do not complete 0-length status requests.
+			 */
+			wait_event_lock_irq_timeout(dev->wait,
+				!dev->ep0_req_queued && !dev->ep0_zlp_queued,
+				dev->lock, HZ);
+		}
+		dev->ep0_req_queued = 0;
+		dev->ep0_zlp_queued = 0;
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
@@ -1819,14 +1934,21 @@ static int gadgetfs_bind(struct usb_gadget *gadget,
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
+	dev->ep0_zlp_queued = 0;
+	dev->ep0_submitting = 0;
+	dev->setup_out_pending = 0;
+	dev->setup_out_ready = 0;
+	dev->setup_out_error = 0;
 	dev->state = STATE_DEV_UNCONNECTED;
 	spin_unlock_irq(&dev->lock);
 	return 0;
@@ -1843,8 +1965,12 @@ gadgetfs_disconnect (struct usb_gadget *gadget)
 	unsigned long		flags;
 
 	spin_lock_irqsave (&dev->lock, flags);
-	if (dev->state == STATE_DEV_UNCONNECTED)
+	if (dev->state == STATE_DEV_UNCONNECTED ||
+	    dev->state == STATE_DEV_UNBOUND)
 		goto exit;
+	dev->setup_out_pending = 0;
+	dev->setup_out_ready = 0;
+	dev->setup_out_error = 0;
 	dev->state = STATE_DEV_UNCONNECTED;
 
 	INFO (dev, "disconnected\n");
@@ -1937,14 +2063,15 @@ dev_config (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 	unsigned		total;
 	u32			tag;
 	char			*kbuf;
+	unsigned long		flags;
 
-	spin_lock_irq(&dev->lock);
+	spin_lock_irqsave(&dev->lock, flags);
 	if (dev->state > STATE_DEV_OPENED) {
-		value = ep0_write(fd, buf, len, ptr);
-		spin_unlock_irq(&dev->lock);
+		value = ep0_write(fd, buf, len, ptr, &flags);
+		spin_unlock_irqrestore(&dev->lock, flags);
 		return value;
 	}
-	spin_unlock_irq(&dev->lock);
+	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if ((len < (USB_DT_CONFIG_SIZE + USB_DT_DEVICE_SIZE + 4)) ||
 	    (len > PAGE_SIZE * 4))
@@ -2027,7 +2154,9 @@ dev_config (struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 		 * kick in after the ep0 descriptor is closed.
 		 */
 		value = len;
-		dev->gadget_registered = true;
+		spin_lock_irq(&dev->lock);
+		dev->gadget_registered = 1;
+		spin_unlock_irq(&dev->lock);
 	}
 	return value;
 
@@ -2051,6 +2180,12 @@ gadget_dev_open (struct inode *inode, struct file *fd)
 	spin_lock_irq(&dev->lock);
 	if (dev->state == STATE_DEV_DISABLED) {
 		dev->ev_next = 0;
+		dev->ep0_req_queued = 0;
+		dev->ep0_zlp_queued = 0;
+		dev->ep0_submitting = 0;
+		dev->setup_out_pending = 0;
+		dev->setup_out_ready = 0;
+		dev->setup_out_error = 0;
 		dev->state = STATE_DEV_OPENED;
 		fd->private_data = dev;
 		get_dev (dev);

-- 
Git-155)


