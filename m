Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230766;
	b=MvNFm+uqvvpHvEejv1rrDxzrJW78qSUAQwQG0yJA38t5Dw+qDkBJClT4AFn/I6LlAWeu
	 RLDOTJlX0wOz+ijy3cnud1KCRdX2Obo9WATivaRkIoE3O5LOVlZn+QvW25oLEUlr8uTBb
	 PeH/AGQXP98XPwx6AcJY3rtie7eHPJSk8SCHuno3R+nJbkBkSKy7xd5PoDCB4dxson5A1
	 +AiuQVyrMYGNPNDlcZQqSZ5rI75TCos5OCbtxan2a5Xkw9iY6mreWERgL/QTtH9pYHCjp
	 VSAbMHaDbGt30jsJFWKufvpdGTptS0PlHanSzpJyxU6E1N0PqXCik2aTX7c7pJqPRSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uQST+mS4pMrI4tsEOx8baNulzW6V2/3x19IPTBqNdBE=;
	b=OQ4uoeHB0lkUOIqA2m8zYx5gEzccKDcqVPn+FHwiUvbnkATNdSFqeyF3T7T24r6wO+Au
	 rS77bl33gjltWHVEQNFuyB80bSSlOmYJv7Hc4Ul63mCndG0LWsuyj+2HoIMJKjIrJHOJl
	 e34drxF9LUlnz9VNZeKZORn8MYjDfMyCkeIfc4wRkt0MMEfVliD4XFSQ+GwmB7ztkzD6k
	 Z4/qy9gbZHmb6kezvzIJuVWd8JdpOJo1dRjSsrJ7YHYCOgsQLNOTaCa3DiJMT08H55qAb
	 3ubu4SR78VXlU9WioJCvvg6Oh1ibLOUr1FEJzHPn/d3aZVafqKps9+JuiRwLQ+2zu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaIU0e9j;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3B2606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 20:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaIU0e9j
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1538482a91.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 12:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230765; x=1798835565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uQST+mS4pMrI4tsEOx8baNulzW6V2/3x19IPTBqNdBE=;
        b=XaIU0e9jgMvsMfDq+5YzM6eHbNxVUC4ZCp+l2N/tXm30v+7uwrxkF6vIQBfcSKhffI
         zEtNpwbxHv/Hun7balApQ47+efG4CTO93fBxS5II39EFPSqwf25wxCLvDHME00fAciqq
         j1D+mz8om4S5TIEWKFJNDPvWs7ZWOgw+pAUAp0fQD2d+JBIcTdbbaW2Gbt8yJlKKIDOL
         N2b30HphyoqqpRDnalDtlxTlQBriQmuQTVJeyEkhCGAKs02ejxDCDhe3C5e8v3J0WyOF
         Lustor5chB581JMgLiDA+a5QhZzYNn2u0L/DzV+I9ZCG1K4+mlEd3o1mTXwEq7pjqLe+
         RjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230765; x=1798835565;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQST+mS4pMrI4tsEOx8baNulzW6V2/3x19IPTBqNdBE=;
        b=ay0HBjFGieFjpGzyf8jfMObzP+gBPA0yHTZtPa1qJGo687VjsFSmvoVkxI0pC4R0tV
         E2LA9G1YTl+MTCMOL7/9ouqgQ2YKbU/RC+peK9NbhQJUaVRbQTIw+zGIqu+nwN04HZJH
         bEKHPLTiHNVuqZJzGOxR14O+o4ug7qYh+pW8fcaJtb0lExRTRFDQF0YhVg4iVQdphPgP
         jaWw0ThbURNWrQpKWND1XmKUpKv9x71aSwrYSnTwnn8hmA8cUIcCHskllxTYcSmz7ysY
         8Pa2+AN9FK8Jhw12p0y8haJYmdt/Bjs6PaI7oPKrGx1VR2pRf3XDuB8kWnRifY75O7L4
         NGTg==
X-Forwarded-Encrypted: i=1; AL+hErEZ/F3Amep9Zn4Lt1CE54W9qBn4+ut30Iml4M8Qwt68U1ovaY7NL45C6PY4B024bcKv4cgUaYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS9RSG5Vd28Y+Fp8Pb03i0zONEIhZ2lJzxtty9nkKpaY+neOSJ
	5CbGZN9RWqaVWs5klBUWsPXvK4BngcufAk7Ba154pZ5bzqlPfNw9XS4=
X-Gm-Gg: AZFdTZdPqRn671PWq5mx3RjGJHtcrvqVKsQPJuUuTGmpZh6e/BHa1pGkDZ3M5W351/4
	FlhiyExSOM84RwvDGD8NqwMUUCCBuJ0zX6pY/KUb96hAB1S7lOfFNBMDjpFaD3JeUPX1G3AyR4p
	BW+HGpf3vi/41zwEz9rk1MqqKHfPWKa1FRTg00cKktgPmtriRGsJWqeplwBof8nuVsCCPFyYB4a
	PKY8K+39Y4gjIJmkkb6k8Ki5Qtpvk7/Oqhi+YsoVNeHq42RXPZU0CXkGLzd67ja3jeZQ5RCIM+d
	Qrg9Wmw5kx7wwp4ugM7bYawTWpz61rzKvndTMrfDN2cW68A+SQQxqCR3VXpzek/y64sEn1KlAAN
	ma4tOy+H90dQcXp9mffd2QDjv2w10JyNz+wf+8HQO/vAKizJgUuYuaZ4onKYQ2BL2Q0VXQGGKTh
	ER7gRGTs+wyr9iQUZ1Gv+Fyx44VQC1PHPuNxmmHDxTCFVJGYtwb3c8FO1elvupbpO7EhIEcJ/EX
	eF6gbWvihjLahtxkRHkOKgUW38ysoVzUVu5E0KuyRkT39WGn4dab69RNap2qn9AisLWF9UkUCIp
	Eef/bnwstdHv73CMdPmS2yz2NpDjLy8LZfSYFhvBu/zTQ54=
X-Received: by 2002:a17:90b:1dce:b0:3bb:ac72:12de with SMTP id 98e67ed59e1d1-3bbbb458ceamr9990759a91.15.1798230765057;
        Fri, 25 Dec 2026 12:32:45 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db38120sm21514671a91.3.2026.12.25.12.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:32:44 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v5 1/4] usb: gadget: f_printer: keep the io requests reachable across disable
Date: Fri, 25 Dec 2026 22:32:41 +0200
Message-ID: <1798230761.8915-2-zeroxjacks@gmail.com>
In-Reply-To: <1798230761.5755-1-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com> <1798230761.5755-1-zeroxjacks@gmail.com>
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
then, and a write that starts after the drain returns -ENODEV at its
first check instead of taking a request.  The free list is empty when
the next bind allocates from it.

printer_poll() does not hold lock_printer_io while it reads the lists
after poll_wait(), so move the lists out under dev->lock instead of
draining them entry by entry, and the two paths stop racing.

Waiting in teardown means the file operations must not wait for
something only the interface could deliver.  printer_read() sleeps on
rx_wait until rx_buffers is non-empty, with lock_printer_io held, and a
disable puts nothing there: rx_complete() sees -ESHUTDOWN and returns
the request to rx_reqs, so the reader wakes, finds its condition still
false and sleeps again, and the teardown would wait for it forever.
printer_write() waits on tx_wait the same way.  End both waits when the
interface is gone for good, and wake both queues from
printer_reset_interface() at that point.

"Gone for good" is not the same thing as dev->interface being -1.  A
live SET_INTERFACE takes the interface down and brings it back inside
set_interface(), so a wait that tests dev->interface ends on a device
that never went away.  On a two-CPU guest with the window widened, a
blocking read that was asleep returned -ENODEV inside that window, and
the descriptor was usable again afterwards; on the same guest without
the series the same read never returned and a second open got -EBUSY,
because the first descriptor stayed wedged in it.  So the test as
written trades a wedge for an error the caller should not have to
handle, and the removal needs a flag of its own:
printer_reset_interface() takes a bool, printer_func_disable() passes
true, set_interface() passes false, and the two wait conditions test
READ_ONCE(dev->interface_gone) instead of dev->interface.  With that, a
live SET_INTERFACE does not end a wait at all.  The flag is set even
when dev->interface is already -1, so that a set_interface() that could
not bring the interface back does not leave a waiter asleep holding
lock_printer_io while a later unbind waits for that mutex.
dev->interface is written by set_interface() and read by
printer_reset_interface() without dev->lock, so use READ_ONCE() and
WRITE_ONCE() there and in the conditions.

set_interface() also has to queue the receive requests again.  The reset
disabled the endpoints, so the requests that were queued came back on
rx_reqs, and set_printer_interface() enables the endpoints again without
putting anything on them.  On both trees, with the window widened, a
host write of 64 bytes after the reconfiguration succeeded and the next
non-blocking read returned -EAGAIN: the data was gone, because nothing
was queued on the OUT endpoint to receive it.  Queue the requests once
the endpoints are back.

The tests in the file operations that are not wait conditions still test
dev->interface, so a live SET_INTERFACE can still be reported there.
That is older than this series and is left for a separate change.

The same window exists on the read side: printer_read() drops a request
that it took off rx_buffers when it sees dev->interface < 0.  That
loses the request, and enough of them drain the receive pool the same
way; it corrupts no list, and it is left for a separate change.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 149 ++++++++++++++++++------
 1 file changed, 111 insertions(+), 38 deletions(-)

Reproduction note: the behaviours above were measured on a two-CPU guest
with dummy_hcd and KASAN, with the same init and the same
instrumentation on both trees.  The instrumentation is an mdelay(50)
between printer_reset_interface() and set_printer_interface() in
set_interface(), which widens the window; without it the window is two
usb_ep_disable() and two usb_ep_enable() calls and a run shows neither
behaviour.

With the series: the blocking read that was asleep returned -ENODEV 70 ms
into the window, before set_interface() finished, and a second open of
the device afterwards succeeded.  Without the series: the same read never
returned, and a second open returned -EBUSY because the first descriptor
was still wedged in it.

For the OUT endpoint: with the window widened, a host write of 64 bytes
after the reconfiguration succeeded and the next non-blocking read
returned -EAGAIN on both trees, so the data was gone.  Nothing was queued
on the OUT endpoint at that moment, because set_printer_interface()
enables the endpoints without requeueing.

poll() was measured too and does not differ between the trees: both
return POLLERR|EPOLLHUP, because the endpoint disable completes the
queued requests with -ESHUTDOWN, rx_complete() wakes rx_wait, and the
next call to printer_poll() catches the disconnect at its first test.


diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 0fa632d..ffcd705 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -69,6 +69,7 @@ struct printer_dev {
 	struct mutex		lock_printer_io;
 	struct usb_gadget	*gadget;
 	s8			interface;
+	bool			interface_gone;
 	struct usb_ep		*in_ep, *out_ep;
 	struct kref             kref;
 	struct list_head	rx_reqs;	/* List of free RX structs */
@@ -490,9 +491,17 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		/* Sleep until data is available */
+		/*
+		 * Sleep until data is available or the interface is gone for
+		 * good.  printer_func_unbind() takes lock_printer_io, which
+		 * this call holds for its whole duration, so a wait that only
+		 * the interface could end would deadlock the teardown.  A live
+		 * SET_INTERFACE is not that: it takes the interface down and
+		 * brings it back, and this wait has to survive it.
+		 */
 		wait_event_interruptible(dev->rx_wait,
-				(likely(!list_empty(&dev->rx_buffers))));
+				(likely(!list_empty(&dev->rx_buffers)) ||
+				 unlikely(READ_ONCE(dev->interface_gone))));
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
@@ -629,9 +638,13 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		/* Sleep until a write buffer is available */
+		/*
+		 * Sleep until a write buffer is available or the interface is
+		 * gone for good, for the same reason as the read side above.
+		 */
 		wait_event_interruptible(dev->tx_wait,
-				(likely(!list_empty(&dev->tx_reqs))));
+				(likely(!list_empty(&dev->tx_reqs)) ||
+				 unlikely(READ_ONCE(dev->interface_gone))));
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
@@ -685,8 +698,20 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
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
 
@@ -876,39 +901,67 @@ done:
 	return result;
 }
 
-static void printer_reset_interface(struct printer_dev *dev)
+static void printer_reset_interface(struct printer_dev *dev, bool gone)
 {
 	unsigned long	flags;
 
-	if (dev->interface < 0)
-		return;
+	if (READ_ONCE(dev->interface) >= 0) {
+		if (dev->in_ep->desc)
+			usb_ep_disable(dev->in_ep);
+
+		if (dev->out_ep->desc)
+			usb_ep_disable(dev->out_ep);
 
-	if (dev->in_ep->desc)
-		usb_ep_disable(dev->in_ep);
+		spin_lock_irqsave(&dev->lock, flags);
+		dev->in_ep->desc = NULL;
+		dev->out_ep->desc = NULL;
+		WRITE_ONCE(dev->interface, -1);
+		spin_unlock_irqrestore(&dev->lock, flags);
+	}
 
-	if (dev->out_ep->desc)
-		usb_ep_disable(dev->out_ep);
+	if (!gone)
+		return;
 
-	spin_lock_irqsave(&dev->lock, flags);
-	dev->in_ep->desc = NULL;
-	dev->out_ep->desc = NULL;
-	dev->interface = -1;
-	spin_unlock_irqrestore(&dev->lock, flags);
+	/*
+	 * Only a removal gets here.  set_interface() takes the interface
+	 * down and brings it back, and a file operation that is waiting for
+	 * data has to sleep through that rather than report it.
+	 *
+	 * A reader or a writer that is waiting for the interface to come
+	 * back has to see it go for good, and printer_func_unbind() waits
+	 * for the file operations to finish.
+	 */
+	WRITE_ONCE(dev->interface_gone, true);
+	wake_up_interruptible(&dev->rx_wait);
+	wake_up_interruptible(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
 static int set_interface(struct printer_dev *dev, unsigned number)
 {
 	int			result = 0;
+	unsigned long		flags;
 
 	/* Free the current interface */
-	printer_reset_interface(dev);
+	printer_reset_interface(dev, false);
 
 	result = set_printer_interface(dev);
-	if (result)
-		printer_reset_interface(dev);
-	else
-		dev->interface = number;
+	if (result) {
+		printer_reset_interface(dev, false);
+	} else {
+		WRITE_ONCE(dev->interface, number);
+		WRITE_ONCE(dev->interface_gone, false);
+
+		/*
+		 * The reset above disabled the endpoints, so the receive
+		 * requests that were queued are back on rx_reqs and nothing
+		 * has queued them again.  Do it here, or a reader that is
+		 * waiting for data waits forever.
+		 */
+		spin_lock_irqsave(&dev->lock, flags);
+		setup_rx_reqs(dev);
+		spin_unlock_irqrestore(&dev->lock, flags);
+	}
 
 	if (!result)
 		INFO(dev, "Using interface %x\n", number);
@@ -1217,7 +1270,7 @@ static void printer_func_disable(struct usb_function *f)
 {
 	struct printer_dev *dev = func_to_printer(f);
 
-	printer_reset_interface(dev);
+	printer_reset_interface(dev, true);
 }
 
 static inline struct f_printer_opts
@@ -1448,10 +1501,28 @@ static void printer_func_unbind(struct usb_configuration *c,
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
@@ -1461,10 +1532,18 @@ static void printer_func_unbind(struct usb_configuration *c,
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
@@ -1472,20 +1551,14 @@ static void printer_func_unbind(struct usb_configuration *c,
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


