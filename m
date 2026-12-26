Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247458;
	b=d2/I2fTg0fU6E07FiK9/p3l2fCvskGkPXu15BUhTxi1e4V0M4M3m+3eVlfjD0+gVJuxE
	 71ABAIL+gmFjPhSZeGp9HXRFaeZXta0ds3MZFD/pRx0LwrCoa0nm9b3t9Zgw64XDhZo9s
	 YqVJ7HFpdMSZ7aLhvPUAD+gXZS2NgY9VZPT4NJAYO9rlt+WzCs8GyLeaXZqo6oxjpE53f
	 E+hlHd1AGUkS26HPb/WYN5KUE4lJKnlYzOUIE32DawcmxUGUy9MkUJrCY7U5YcY9ym3kI
	 DQho/lOViyNqIx5jctipWaKoPGOgdYEe8zWCJXLPiV84l+U4GRnArONgGgrx2qEnWIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mpATtGAuw099nd/g7RA41cB0t6QJYS8+akjvjMdVFcA=;
	b=JbDDHgSEhR8j0z5gUF5k7LWogZ1aoEYiEvoUGofnuFPN8iwuMMJeoAm9bFIHAwD99fjQ
	 BV+LE4GO3BW72KPet56kYzovsvwsOdrGREoMvZjOVZeLuyA0FmrjWfIA52bQC7Ne3xHvD
	 x2RCt5kf94rj6oreB8Ko9AjcY2A7/UvI01onUO5Vhp/kjM8JCmCyhGhBp7YIfFpO/+nbr
	 0MhytiwvWwRi0TVzXgs0SlcRZ21dGzizYcr3UPUEiLBIB87rahVzmUlQ3iqyCZ35QdXvY
	 DRu4q3GSNCvh1ShfK3gLS/EnewD4zE6j0nyPVdAUIe4BIYVmwNY7bzmCjih4NY5KHaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGjbZlCM;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66422606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 01:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66422606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGjbZlCM
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1d46385cc95so496853c88.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798247457; x=1798852257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mpATtGAuw099nd/g7RA41cB0t6QJYS8+akjvjMdVFcA=;
        b=JGjbZlCMJnEJ6UgWw/4hACB3KzpgP3+d5ND/NPTLHVom6vPdfOrLooTAKdIxbVRgpn
         gOatszkVTMSSd3DF8IBXxtPxCxcpuvWbmSpcu5bl44ZHsraioE9apGMxfKWb0+Jv6QRh
         ZrfuVU1gCqBAlX18M9S5HBOfMIkcnLhyJdJDkahiJ0VuJlh/qdDRvFS93tnW4Qe3VTwb
         jWyP6eoIqPlR6s2GHXsxTZkaxmYttUfUgIl7LUZVk6AMQ5JuJB02KeuyzkKMTZKNgn40
         g+p09VLQ6SnHc1c0BKBN0zaFOXLx5wWF2PQpOPGKWLsOQXKk0sC9VH3YiBVgyumPwJqg
         Mbuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798247457; x=1798852257;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mpATtGAuw099nd/g7RA41cB0t6QJYS8+akjvjMdVFcA=;
        b=2d2lRRLz4m+In02kYB9kZ+Ru3g1NAZdWMRZagGMr++n9qi9L1RKExwc/jHGbtG+znI
         hdIIt1oHWkTWizPOf9pFpWiWcPRgXdnnpGRlhcDUG5/ZVOl09U9ZTuFZB4nTYmx5nQNj
         e7+zHbjCjna0FCgNbRuO7xILz0aZ6o3tAmyz7lFXTui26oOqc3CwQJBotBK1ZCJKGSOu
         hPHM3avn9pi57p4UTV7xEElKHBpRQ61UZlTAxpBfGtpV8HsvQUi4LDw3Tcj/3k8iGtUG
         8CjW7M5zHtbelsh/v77RSHuJdaf5N6FnALwOTgIV043fgbeKL9wG2m9KEjqR+6L1vF3E
         i/zg==
X-Forwarded-Encrypted: i=1; AL+hErE1VB2yCHhAUgaX4qoamhpaxCvdUYmK0vFT45CPUNbA0KmFcnBjmXaj07xPukVUpPvupLYHrAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh/fe8qoSToN7v+lkSPksdGqF/+l9UmYew3/rxFyUuqC+4a7N8
	MEIXIJBbA2pc9ZFa6m45IKk+BrnOtVSLQDKDhlUY7JNoDvojZXWx/7k=
X-Gm-Gg: AZFdTZepD365AtBSqAJTGq8u+ccuUZ09QYauqY13XLFu6h4QdmZgRSAc5oBZ4BtTPK8
	qZL6AEkU2iLOPmvVvRPm66dynww1CoPgiwE5Y4Yji2qFLMQIX5Cz9pqmZCMFOvw7osGSwUhNKiU
	uyH1cJKLA9HCaxBpumpzTOkqGoYh2t+LLU9bt1kZql34jy3bUVIlbsL3xQAlY3pWTgCwqdjAYUQ
	cm9/2hCSafgpCWy0VaGa/q2tDhY2gEjUQ9MHyf+BPrgUijBvMRndJiMRM95mdXcLp4I1PMsV/pK
	IyZJXmT4IymHK7dQ2h8lKojZmeFaNxz6+DlTqXsjrsHqHkDEjR7xaH6Hibmbg5E8ZIEec8xZYWi
	moAI1pb6xYIvCTHlFU1wo/oYUubCNEHzI9bsGfLX9G3ob97uP+VrEwQY29T03pXD70xd4/Z65hJ
	yYbAOaR/g2MgmIU96pCmX8xZpmw60LO9zfTlMaObHgzb+LRVg8tbPGJ1ztUYbAQKuB1MRHiaFuv
	xnpUGXz7ctiiXL2jzdOb5KnmT5sYXHtjLnpIOZKid7RjyrXri1+qrN4bd6CqcGsnx0a/ZY+/zlE
	nFchDeOLv1mSrsn5AZcnT5ccTroLSN7Pf6nyTlxG/Rv2iQ==
X-Received: by 2002:a05:701a:cb94:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1c9b7f9cef6mr12640702c88.12.1798247457161;
        Fri, 25 Dec 2026 17:10:57 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm60523761c88.12.2026.12.25.17.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:10:56 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v7 1/4] usb: gadget: f_printer: keep the io requests reachable across disable
Date: Sat, 26 Dec 2026 03:10:53 +0200
Message-ID: <1798247453.1265-2-zeroxjacks@gmail.com>
In-Reply-To: <1798247453.2630-1-zeroxjacks@gmail.com>
References: <1798247453.2630-1-zeroxjacks@gmail.com>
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

That alone is not enough.  printer_func_unbind() walks and frees tx_reqs
without taking any lock, so the requeue can land inside the drain and
write through a request the drain has already freed.  If it lands after
the drain, the request stays on the list of a printer_dev that configfs
keeps across an unbind, and the next bind to another UDC adds its own
requests around it; the old UDC's usb_request is then passed to the new
UDC's endpoint.  Take lock_printer_io in printer_func_unbind() for the
whole teardown.  That is the mutex printer_write(), printer_read() and
printer_poll() already hold while they use these lists, and
printer_write() takes it before dev->lock, so the lock order does not
change.  Unbind can then wait for a writer or a reader that is inside a
copy; such a copy is a single chunk of at most USB_BUFSIZE bytes, so the
wait is short unless the user page being copied to or from never faults
in, and a page like that already stops every other operation on the
device, because they all take the same mutex.

Taking that mutex means the file operations have to be able to leave
their waits while the teardown runs, so take the interface down at the
top of printer_func_unbind(), before the mutex.  printer_read() and
printer_write() sleep on rx_wait and tx_wait with lock_printer_io held,
and what ends that sleep is the interface going away.
composite_disconnect() runs reset_config(), which disables the function,
before the function is unbound, but that is not the only path: a UDC
that does not implement ->pullup is unbound without a disconnect, so
printer_func_disable() never runs and nothing else would end the wait.
With the reset in place the wait is over before the mutex is taken, and
a write that starts after the drain returns -ENODEV at its first check
instead of taking a request.  The disable also returns the requests that
are still queued on the endpoints to the free lists, so the drain frees
them.  The free list is empty when the next bind allocates from it.

printer_poll() does not hold lock_printer_io while it reads the lists
after poll_wait(), so move the lists out under dev->lock instead of
draining them entry by entry, and the two paths stop racing.

The waits themselves have to end when the interface goes away, or the
teardown waits forever: rx_complete() sees -ESHUTDOWN on the disable,
returns the request to rx_reqs and wakes rx_wait, the reader finds its
condition still false and sleeps again.  End both waits when
dev->interface is negative, and wake both queues from
printer_reset_interface() at that point.

A live SET_INTERFACE sets dev->interface to -1 for the duration of
set_interface() as well, so a wait that ends there also ends on a device
that never went away, and the read or the write returns -ENODEV.  That
is the behaviour this series chooses.  On a two-CPU guest with the
window widened, a blocking read that was asleep returned -ENODEV inside
that window, and the descriptor was usable again afterwards; on the same
guest without the series the same read never returned, and a second open
got -EBUSY because the first descriptor stayed wedged in it.  An error
the caller can retry is better than a descriptor that hangs, and the
alternative, a second state variable that the waits and set_interface()
both have to order, costs more than the case is worth.  The tests in the
file operations that are not wait conditions still test dev->interface,
so a live SET_INTERFACE can still be reported there.  That is older than
this series and is left for a separate change.

The interface has to be marked down before the endpoints are disabled.
usb_ep_disable() completes the requests that are queued on them, and their
completion takes dev->lock, puts the request back on the free list and
wakes both queues.  A poller woken there would still see dev->interface
up, and printer_poll() would report the device writable at the moment it
is being taken away.  So store dev->interface first, in a dev->lock
section of its own, and disable the endpoints after it; dev->lock is not
held across usb_ep_disable(), because the completions take it.

printer_reset_interface() used to return early when dev->interface was
already negative.  A SET_INTERFACE that cannot bring the interface back
calls it a second time with the interface already down, and the waiter
the first call woke has to leave before a later unbind can take
lock_printer_io, so wake both queues on every call.

dev->interface is written by set_interface() and read by
printer_reset_interface() and by the wait conditions, so store it with
dev->lock held in set_interface() and read it with READ_ONCE() in the
conditions.

A host write that lands right after a reconfiguration is still lost:
set_printer_interface() enables the endpoints without queueing the
receive requests again, so nothing is there to receive it.  On both
trees, with the window widened, a host write of 64 bytes after the
reconfiguration succeeded and the next non-blocking read returned
-EAGAIN.  That is older than this series and is left for a separate
change.

The same window exists on the read side: printer_read() drops a request
that it took off rx_buffers when it sees dev->interface < 0.  That loses
the request, and enough of them drain the receive pool the same way; it
corrupts no list, and it is left for a separate change.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 151 ++++++++++++++++++------
 1 file changed, 117 insertions(+), 34 deletions(-)

Test note: the runs below are on 7.4 plus the four patches and on the same
kernel without them, with dummy_hcd, SMP, NR_CPUS=2 and KASAN.  The
patchset applies to the same tree both ways.

Run 1, a stalled copy: userfaultfd on the destination page, with the read
issued from a clone(CLONE_VM) thread.  Gadget bound, pool primed, host
writes 64 bytes, the read goes into the missing page so printer_read()
blocks inside copy_to_user(), unbind is started from another process,
then the fault is resolved.  With the series the unbind was still blocked
after 3 s, waiting for the copy, and completed 10 ms after the fault was
resolved; the reader returned -ENODEV.  Without the series the unbind
returned in 100 ms with the copy still stalled, and the reader returned
-ENODEV only when the fault was resolved.  Neither tree reported KASAN
here, and that is expected rather than a gap: printer_read() takes the
request off rx_buffers into a local before it copies, so the unbind does
not free that request, it leaks it while the copy is still writing into
it.  The run measures the serialisation, not the use-after-free.

Run 3, unbind with a reader asleep: with the series the reader returns
-ENODEV immediately and the unbind completes; without it the reader is
still asleep holding lock_printer_io with the gadget gone.  dummy_hcd
cannot produce a UDC without ->pullup, and the host enumerated normally,
so printer_func_disable() ran before the unbind on both trees.  The run
shows the consequence on each tree; it does not exercise the pullup-less
path, where nothing disables the function and the reset at the top of
printer_func_unbind() is what ends the wait.

Run 4, a live SET_INTERFACE: SMP, with the window widened by a test-only
mdelay(50) in set_interface(), so this is instrumentation and not a
timing.  With the series the reader returned -ENODEV inside the window
and a second open of the device succeeded, so the descriptor is free.
Without the series the same read never returned and a second open got
-EBUSY, because the first descriptor stayed wedged in it.  The receive
pool was empty after the window on both trees.


diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 0fa632d..3d703d6 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -490,9 +490,16 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		/* Sleep until data is available */
+		/*
+		 * Sleep until data is available or the interface goes away.
+		 * printer_func_unbind() takes lock_printer_io, which this call
+		 * holds for its whole duration, and it takes the interface down
+		 * before it does, so a wait that only data could end would
+		 * deadlock the teardown.
+		 */
 		wait_event_interruptible(dev->rx_wait,
-				(likely(!list_empty(&dev->rx_buffers))));
+				(likely(!list_empty(&dev->rx_buffers)) ||
+				 unlikely(READ_ONCE(dev->interface) < 0)));
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
@@ -629,9 +636,13 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		/* Sleep until a write buffer is available */
+		/*
+		 * Sleep until a write buffer is available or the interface goes
+		 * away, for the same reason as the read side above.
+		 */
 		wait_event_interruptible(dev->tx_wait,
-				(likely(!list_empty(&dev->tx_reqs))));
+				(likely(!list_empty(&dev->tx_reqs)) ||
+				 unlikely(READ_ONCE(dev->interface) < 0)));
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
@@ -685,8 +696,20 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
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
 
@@ -880,35 +903,65 @@ static void printer_reset_interface(struct printer_dev *dev)
 {
 	unsigned long	flags;
 
-	if (dev->interface < 0)
-		return;
+	if (READ_ONCE(dev->interface) >= 0) {
+		/*
+		 * Mark the interface down before the endpoints are disabled.
+		 * usb_ep_disable() completes the requests that are queued on
+		 * them, and their completion takes dev->lock and wakes both
+		 * queues; with dev->interface still up, the poller that wakes
+		 * here returns the readiness of a device that is going away.
+		 */
+		spin_lock_irqsave(&dev->lock, flags);
+		WRITE_ONCE(dev->interface, -1);
+		spin_unlock_irqrestore(&dev->lock, flags);
 
-	if (dev->in_ep->desc)
-		usb_ep_disable(dev->in_ep);
+		if (dev->in_ep->desc)
+			usb_ep_disable(dev->in_ep);
 
-	if (dev->out_ep->desc)
-		usb_ep_disable(dev->out_ep);
+		if (dev->out_ep->desc)
+			usb_ep_disable(dev->out_ep);
 
-	spin_lock_irqsave(&dev->lock, flags);
-	dev->in_ep->desc = NULL;
-	dev->out_ep->desc = NULL;
-	dev->interface = -1;
-	spin_unlock_irqrestore(&dev->lock, flags);
+		spin_lock_irqsave(&dev->lock, flags);
+		dev->in_ep->desc = NULL;
+		dev->out_ep->desc = NULL;
+		spin_unlock_irqrestore(&dev->lock, flags);
+	}
+
+	/*
+	 * printer_read() and printer_write() sleep on these queues with
+	 * lock_printer_io held, and printer_func_unbind() takes that mutex,
+	 * so both have to see the interface go away before the teardown can
+	 * run.  Wake them even when the interface was already down: a
+	 * SET_INTERFACE that could not bring it back leaves it down with a
+	 * waiter asleep, and that waiter still has to leave.
+	 */
+	wake_up_interruptible(&dev->rx_wait);
+	wake_up_interruptible(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
 static int set_interface(struct printer_dev *dev, unsigned number)
 {
 	int			result = 0;
+	unsigned long		flags;
 
 	/* Free the current interface */
 	printer_reset_interface(dev);
 
 	result = set_printer_interface(dev);
-	if (result)
+	if (result) {
 		printer_reset_interface(dev);
-	else
-		dev->interface = number;
+	} else {
+		/*
+		 * Publish the new number with dev->lock held, so that a file
+		 * operation that takes the lock sees it after the endpoints
+		 * are enabled, and so that the store does not race with the
+		 * reads of dev->interface in the file operations.
+		 */
+		spin_lock_irqsave(&dev->lock, flags);
+		WRITE_ONCE(dev->interface, number);
+		spin_unlock_irqrestore(&dev->lock, flags);
+	}
 
 	if (!result)
 		INFO(dev, "Using interface %x\n", number);
@@ -1448,10 +1501,38 @@ static void printer_func_unbind(struct usb_configuration *c,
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
+	 *
+	 * Take the interface down before taking the mutex.  A file operation
+	 * that is asleep on rx_wait or tx_wait holds lock_printer_io, and
+	 * what ends that sleep is the interface going away.  A UDC that does
+	 * not implement ->pullup is unbound without the function being
+	 * disabled first, so nothing else would end it here, and this call
+	 * would wait for a waiter that has no reason to leave.  The disable
+	 * also returns the requests that are still queued on the endpoints to
+	 * the free lists, so the drain below frees them.
+	 */
+	printer_reset_interface(dev);
+	mutex_lock(&dev->lock_printer_io);
+
 	device_destroy(&usb_gadget_class, MKDEV(major, dev->minor));
 
 	/* Remove Character Device */
@@ -1461,10 +1542,18 @@ static void printer_func_unbind(struct usb_configuration *c,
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
@@ -1472,20 +1561,14 @@ static void printer_func_unbind(struct usb_configuration *c,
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


