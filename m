Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228703;
	b=eV3e6D21bBBXrIMuMGkIaP42Bfdf55F0SBPkFcUNNOY4pge8c2JvU91Z+qAVbjE/X3Nl
	 7H5QGEba+lHzmuWwF2KjcDgcAt3m/8WDyAIesKs0MgeXFmm03iC/B5Bfs2yM3a6DIDqyx
	 n4g+z4tqi2QBjX+HlJH6sRy99ebb7wFyWznO7xmnv/sHoUnRO7JYabU2haqK2PaEkBJsC
	 S5iOzZ2ZP9Q5RlL1N3V1KHeJ+OKlMPof7MWVKWWa2IPSzafe9wrqIUBQem/nfwpIGQTJ8
	 XDohb3lQSLSgP4T2xpr301VmVPA2qJ09VhBXfIr4eHyCdrf2sjvJtj7XLtQtGRmjALg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B8G2rTc/p7NuGsgTU6IKkxOT8tQ4i49VH8kMmdhk5zk=;
	b=d79lVxeGlZttmEGjElV7wDqU5aHs9TaTm5MpEIVw744Wo9EC6o5SgHmvDmK4E0xIewBY
	 M1UWH9eAef3/cWHnuprc2WIO6U81L3kBcqgvMUJOE8qO9WhpvM27Wh0HgL8biRQMEv6js
	 lJym8pgJowCr+waHKsueSVtVxbU0vCop91JRy6k2+JjeRZ4E2AfRayzJc1KLYuQR34ZHR
	 LszeW9wZCjC4c/EPW1LRBystkoe8C//sG4m2RFim/ShRMeVe3XJE6WVqBbV9KdnD1iinY
	 wh4ns1Xql5UsksdGbmMLUZ8CWw37cZN+bZxwAKJ1QD7VvsvVOgbvuP4TZcxaP0KFi1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+d6rfpf;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5762D606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5762D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+d6rfpf
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfd7870927so2137209b3a.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 11:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228703; x=1798833503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B8G2rTc/p7NuGsgTU6IKkxOT8tQ4i49VH8kMmdhk5zk=;
        b=E+d6rfpf7VwBPQ7jTfLwq2UmY0cUCDIOuiWX0IX0SDvVwdFekkfWgMRtfejnNleGnu
         kRwapbCYoL8z8+F7k6GHFZbnAciQpwu0+PnRqVC+HNcV9jtb9DxnFCgS1cSO/gtt5Lw3
         X7WcBOBT6Npe5xpsYrU+FuYlxq8j52GsaL03gn+u0JpHa+cELkUZxUz9xCPaSxLSREbW
         Ey/yKNidtfjd5k3KnHshMriLLxZRzc3QvgnyhlPbe6xCwPQOQsHB3z51i/Ja/HYAq9EP
         O/nbQsfbJnQTGPvEih4RoQxCH/vBSc/0NZ+q3aOL7mWKYJvWY9i3zo3U3bqdeZmGGPMr
         b+nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228703; x=1798833503;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B8G2rTc/p7NuGsgTU6IKkxOT8tQ4i49VH8kMmdhk5zk=;
        b=Wla3DAvcIaVVYZb73U9N5YDwQE7tkXTx74pgTVR5kaNr2rRZj9YsRBXCn+7XK3mBsO
         qhZj9lTRuziHZsuQFU2dcoT042NKNUiB4VSAITIpGOKiiyGS8Jqw0kCoufVaQussJhfS
         dacIaB7Eb8iES9JLnUpxuiloxGeQgJFMMYGDKNuGKul3mR4I/PB3xHNhOy+WEUw+5eIz
         jllZ6tIpQxQxenV1zCkBwGXGUx5WjGLBTQs2M8ZlI4wmzIQd0neWN/21Zzucjckmmj//
         VoXgFRiIQJZMSfRa7ZvcrUKwHU+8FZ89prWiaxqoCuJGJe9ChfbukVFchUH/BWhfkP6h
         pKXQ==
X-Forwarded-Encrypted: i=1; AL+hErGNjFBiHFfcygrDUzSinoUE9vc7TYw7KIHFfgAeKFiZJss4Ki2RqMYMW5Nrln7OdArjqImty7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfSH8Ne4M5IoaXWc/iR9hAc4JjMIQQ5xB6MZ90cFjDJIzhO04C
	hOPvEBqZC8RVAwgh18YBvvyntukQhItCBUK7ABcZfnTyS9Sc4OFg0bA=
X-Gm-Gg: AZFdTZf54FvTlMkEjRPL2uPGTlbWFz0BG6cqjkYt4e/VSINR6GdU02U+dPC8doeSvJ7
	smxMovkGCb0XNpAjLnkRWbr15Ye46NMtc/oLwfHCG79Rfq4dOke/NYp97P0Uglui9pp/16xGj2y
	OQKNemadBVwYyoqSgqHOmViJc94m55Y2VATkU3NTzO+w7j5EGgoeaACv7shvR6ZnAl6EKBCGMHb
	FelIfWJIOO7gS+QCIETgv5KCpybxxDjFG0aqhddCpGSrZ5GwtZ5IRz5E66uP2KMdVG9FeAro65o
	sa3Uj2tHn2WMEjDDaGsrSTWAf14i1EsaLu5UJNw27X2Xr38PfSkguiDTfrLtWCR0oZK220l57U7
	QxktdwJ1vm0uaBmBUDzKCbEywVYsLPa5eczE79QZl04ReYUZQqKOYmxsiTuI46YM4WfAKhAUqXW
	7ITAEtTsbOq8HyS3/3McKvADHRkslf7jfTbk5odD3aR8xQYsL7i6FtbS7vK/HiwUXd2AlXsvwiT
	gnnISXqwJkVgQNBTwNXZN6RaaTpebahIxSeJLCutdNdgAoHET6iHJHhhNl1G4yDQ4mcxvaS/Fkv
	0JOQRZqvWKlXrpG+j41irJ5GKwzigli6tkyOrsiLPl0/bXIW0jW96mmypslHfcT3xIcMT0VMFNL
	lSrgmyI9M7XKGrUf1I+g0mx0eeYaf7c8tZQKM5HyqfOohLpX+YJJk
X-Received: by 2002:a05:6a00:3d0a:b0:8f2:25de:7884 with SMTP id d2e1a72fcca58-8f274e2677dmr11172301b3a.54.1798228702531;
        Fri, 25 Dec 2026 11:58:22 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-250-209-150.us-west-2.compute.amazonaws.com. [44.250.209.150])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm15237203b3a.10.2026.12.25.11.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:58:22 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v4 1/4] usb: gadget: f_printer: keep the io requests reachable across disable
Date: Fri, 25 Dec 2026 21:58:19 +0200
Message-ID: <1798228699.7927-2-zeroxjacks@gmail.com>
In-Reply-To: <1798228699.3530-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com> <1798228699.3530-1-zeroxjacks@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

printer_write() takes a request off tx_reqs, drops dev->lock and copies
the data into it.  If the interface goes away during that copy,
printer_reset_interface() sets dev->interface to -1, and the writer
returns -ENODEV with the request on neither tx_reqs nor tx_reqs_active.
tx_complete() only returns requests that were queued, and
printer_func_unbind() frees only the requests it finds on a list, so the
request and its buffer are lost.  After q_len of them tx_reqs stays
empty and a blocking write sleeps in tx_wait with nothing left to wake
it.

Put the request back on tx_reqs before returning, and wake tx_wait so a
poller that saw the free list empty is not left asleep.

That alone is not enough.  printer_func_unbind() walks and frees
tx_reqs without taking any lock, so the requeue can land inside the
drain and write through a request the drain has already freed.  If it
lands after the drain, the request stays on the list of a printer_dev
that configfs keeps across an unbind, and the next bind to another UDC
adds its own requests around it; the old UDC's usb_request is then
passed to the new UDC's endpoint.  Take lock_printer_io in
printer_func_unbind() for the whole teardown.  That is the mutex
printer_write(), printer_read() and printer_poll() already hold while
they use these lists, and printer_write() takes it before dev->lock, so
the lock order does not change.  Unbind can then wait for a writer or a
reader that is inside a copy; such a copy is a single chunk of at most
USB_BUFSIZE bytes, so the wait is short unless the user page being
copied to or from never faults in, and a page like that already stops
every other operation on the device, because they all take the same
mutex.  composite_disconnect() runs reset_config(), which disables the
function, before the function is unbound, so dev->interface is -1 by
then, and a write that
starts after the drain returns -ENODEV at its first check instead of
taking a request.  The free list is empty when the next bind allocates
from it.

printer_poll() does not hold lock_printer_io while it reads the lists
after poll_wait(), so move the lists out under dev->lock instead of
draining them entry by entry, and the two paths stop racing.

Waiting in teardown means the file operations must not wait for
something only the interface could deliver.  printer_read() sleeps on
rx_wait until rx_buffers is non-empty, with lock_printer_io held, and a
disable puts nothing there: rx_complete() sees -ESHUTDOWN and returns
the request to rx_reqs, so the reader wakes, finds its condition still
false and sleeps again, and the teardown would wait for it forever.
printer_write() waits on tx_wait the same way.  Test dev->interface in
both conditions, and wake both queues from printer_reset_interface(),
so that losing the interface ends the wait instead of extending it.
dev->interface is written by set_interface() and read by
printer_reset_interface() without dev->lock, so use READ_ONCE() and
WRITE_ONCE() there and in the new conditions.

The same window exists on the read side: printer_read() drops a request
that it took off rx_buffers when it sees dev->interface < 0.  That
loses the request, and enough of them drain the receive pool the same
way; it corrupts no list, and it is left for a separate change.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 96 +++++++++++++++++++------
 1 file changed, 73 insertions(+), 23 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 0fa632d..e0df46e 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -490,9 +490,15 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		/* Sleep until data is available */
+		/*
+		 * Sleep until data is available or the interface goes away.
+		 * printer_func_unbind() takes lock_printer_io, which this
+		 * call holds for its whole duration, so a wait that only the
+		 * interface could end would deadlock the teardown.
+		 */
 		wait_event_interruptible(dev->rx_wait,
-				(likely(!list_empty(&dev->rx_buffers))));
+				(likely(!list_empty(&dev->rx_buffers)) ||
+				 unlikely(READ_ONCE(dev->interface) < 0)));
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
@@ -629,9 +635,13 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		/* Sleep until a write buffer is available */
+		/*
+		 * Sleep until a write buffer is available or the interface
+		 * goes away, for the same reason as the read side above.
+		 */
 		wait_event_interruptible(dev->tx_wait,
-				(likely(!list_empty(&dev->tx_reqs))));
+				(likely(!list_empty(&dev->tx_reqs)) ||
+				 unlikely(READ_ONCE(dev->interface) < 0)));
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
@@ -685,8 +695,20 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
-			goto out_disabled;
+		/*
+		 * The interface went away while the lock was dropped for the
+		 * copy, so the request is on no list.  Hand it back before
+		 * leaving: printer_func_unbind() frees what it finds on the
+		 * free list, and it waits for lock_printer_io, which this
+		 * call holds, so the requeue cannot land inside the drain.
+		 */
+		if (dev->interface < 0) {
+			list_add(&req->list, &dev->tx_reqs);
+			spin_unlock_irqrestore(&dev->lock, flags);
+			wake_up_interruptible(&dev->tx_wait);
+			mutex_unlock(&dev->lock_printer_io);
+			return -ENODEV;
+		}
 
 		list_add(&req->list, &dev->tx_reqs_active);
 
@@ -880,7 +902,7 @@ static void printer_reset_interface(struct printer_dev *dev)
 {
 	unsigned long	flags;
 
-	if (dev->interface < 0)
+	if (READ_ONCE(dev->interface) < 0)
 		return;
 
 	if (dev->in_ep->desc)
@@ -892,8 +914,16 @@ static void printer_reset_interface(struct printer_dev *dev)
 	spin_lock_irqsave(&dev->lock, flags);
 	dev->in_ep->desc = NULL;
 	dev->out_ep->desc = NULL;
-	dev->interface = -1;
+	WRITE_ONCE(dev->interface, -1);
 	spin_unlock_irqrestore(&dev->lock, flags);
+
+	/*
+	 * A reader or a writer that is waiting for the interface to come
+	 * back has to see it go, and printer_func_unbind() waits for the
+	 * file operations to finish.
+	 */
+	wake_up_interruptible(&dev->rx_wait);
+	wake_up_interruptible(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
@@ -908,7 +938,7 @@ static int set_interface(struct printer_dev *dev, unsigned number)
 	if (result)
 		printer_reset_interface(dev);
 	else
-		dev->interface = number;
+		WRITE_ONCE(dev->interface, number);
 
 	if (!result)
 		INFO(dev, "Using interface %x\n", number);
@@ -1448,10 +1478,28 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req;
+	struct usb_request	*req, *next;
+	unsigned long		flags;
+	LIST_HEAD(tx_reqs);
+	LIST_HEAD(rx_reqs);
 
 	dev = func_to_printer(f);
 
+	/*
+	 * printer_write() and printer_read() can hold one of these requests
+	 * off its list, with dev->lock dropped, for as long as
+	 * copy_from_user() or copy_to_user() takes.  Both take
+	 * lock_printer_io for the whole file operation and put the request
+	 * back before they drop it, so this waits for them and keeps new
+	 * ones out.  The wait is on a copy that the caller of the file
+	 * operation controls: a page that never faults in stalls this
+	 * teardown as well.  That is the price of not freeing a request that
+	 * is still being written to, and such a page already stalls every
+	 * other operation on the device, because they all take the same
+	 * mutex.
+	 */
+	mutex_lock(&dev->lock_printer_io);
+
 	device_destroy(&usb_gadget_class, MKDEV(major, dev->minor));
 
 	/* Remove Character Device */
@@ -1461,10 +1509,18 @@ static void printer_func_unbind(struct usb_configuration *c,
 	WARN_ON(!list_empty(&dev->tx_reqs_active));
 	WARN_ON(!list_empty(&dev->rx_reqs_active));
 
-	/* Free all memory for this driver. */
-	while (!list_empty(&dev->tx_reqs)) {
-		req = container_of(dev->tx_reqs.next, struct usb_request,
-				list);
+	/*
+	 * Move the lists out under dev->lock, so that printer_poll(), which
+	 * reads them under that lock, cannot see a list that is being
+	 * drained entry by entry, then free them with the lock dropped.
+	 */
+	spin_lock_irqsave(&dev->lock, flags);
+	list_splice_init(&dev->tx_reqs, &tx_reqs);
+	list_splice_init(&dev->rx_reqs, &rx_reqs);
+	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	spin_unlock_irqrestore(&dev->lock, flags);
+
+	list_for_each_entry_safe(req, next, &tx_reqs, list) {
 		list_del(&req->list);
 		printer_req_free(dev->in_ep, req);
 	}
@@ -1472,20 +1528,14 @@ static void printer_func_unbind(struct usb_configuration *c,
 	if (dev->current_rx_req != NULL)
 		printer_req_free(dev->out_ep, dev->current_rx_req);
 
-	while (!list_empty(&dev->rx_reqs)) {
-		req = container_of(dev->rx_reqs.next,
-				struct usb_request, list);
+	list_for_each_entry_safe(req, next, &rx_reqs, list) {
 		list_del(&req->list);
 		printer_req_free(dev->out_ep, req);
 	}
 
-	while (!list_empty(&dev->rx_buffers)) {
-		req = container_of(dev->rx_buffers.next,
-				struct usb_request, list);
-		list_del(&req->list);
-		printer_req_free(dev->out_ep, req);
-	}
 	usb_free_all_descriptors(f);
+
+	mutex_unlock(&dev->lock_printer_io);
 }
 
 static struct usb_function *gprinter_alloc(struct usb_function_instance *fi)
-- 
2.34.1


