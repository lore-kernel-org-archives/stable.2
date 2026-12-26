Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308653;
	b=5ITqbA4Ct1q9QcByxEIAxl0a8tEn+aQ0nx941j6VQza7pY4AMqap0Xd8m9qrhX83FDvQ
	 WWx+0AGZo39wU1s6IXcTvauUrHNoWCjW5pw2oPzOsC/ri1hc+K3wawFBsgJlp2Sf3q/2/
	 AfX8CT7RGa2DSf8ns9JX//EqjGHGBRgW79zHZ3L8LSQUkLlGZDjga1ykFLeCuyoBZyWbs
	 F+k8bqsUE3niIOSfCk92cRd3iX/4k9cANgKDy//HMFP2MIRALsSGt9BUoTh5WdxtdK50m
	 wqrmkyX6yEj5giPMmw0aXorbck1QxEsTHya+O1gzGHJDZWfNS2V0h4vsvXcvBoEYhxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9R8LJIe8eKAwuW03KIH+utVedCwWWInh0VVArwIRQ3A=;
	b=BdXx7sd0ntTqDOu+P9lfcWZOcZ25hQFQbhcLmA+bRVaAWjv7nQzrqO7ZLPUtYsN/YKaJ
	 lNM3tgx1f/ddeypdCKYZuxXkgA94pdxpXL9gHnP0ig0Y4AIuKANXtpe9/2Mkm3uFI+23w
	 /lCAscZMbYiMAhFK+n60CH9eVFo+eKdxYrWTUc46vePbGbWclAGxFnsLtDWOGQEzv9KgU
	 JySi/lm/detITbG8gIC3GO7+nCy9kFAnONGDskBWIdgoiGtjAKK7cZSAT4/TzOReIqNJx
	 SiSxS59IG0cXsNShkZlB34xnk2V1GIaxaARuKW0COBtgbg3k8K2ZgI8t6eLgD8tmiDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5FQsLPV;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826ED606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826ED606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5FQsLPV
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f738ca2c22so25624595ad.2
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 10:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308652; x=1798913452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9R8LJIe8eKAwuW03KIH+utVedCwWWInh0VVArwIRQ3A=;
        b=l5FQsLPV1ebT7J3bx4uTy1c+3JaEoBapbGanNXTVT0Uth64Ibt9t7GzZR68GkJnN7K
         cJHgrIHIdWPPLKNTvDQLdhfBBblgvRW+SpW1D4H2t3WTaa7Cr7Fx5oj7MBp7aa2C03AE
         EhKKNt4wytfFGzzA8qajpgIrSB20IGRcGBYyBgr7/brujRAm0Z0/oGQw12YNsPIkHmxj
         uhufvPtUXFpAP+Q4TBcH3QFd0RGrd3XbCSXVaNwq8vvhXbaX12sn86bkN81I1WO4nVrr
         sjx4BKzQrlDEoK0xSOjQSoBCNYVlqvvgtGAV+rreMOasRHTvWgI+qY7ouCEQIjZ7eod3
         rlVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308652; x=1798913452;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9R8LJIe8eKAwuW03KIH+utVedCwWWInh0VVArwIRQ3A=;
        b=bT5OKhAp7jYF6+0uoW4DIYx/Brph81uNgXPFmIQo3R00fm9iO/AjBDQ877SNZK9fxE
         RhYy0PitUBdWuXin4oXN+q/6qmLntzVwgYJ/G9d+46L/z4lM2NpcwVlfgmWk4K78eGEw
         7AQxKkH+h8pV+y/1gLRf7phd/koUgUEyKFisF0zlndEmAaPt054UrR67FKVIGo39uvQx
         qjTdqBVZ7cQTCxDOSLkde1mOu7MDvEzF8rF0iSTfgcdTM2FiUYrYiJI+BzS1xRFP33XY
         cgf2v6cUmxRdV6yJm5e9gtCyWRzt1Ffm5wjhnjXVY2vQMi+Dorf1auIOTwdwQIU8NyKO
         ioPQ==
X-Forwarded-Encrypted: i=1; AL+hErHYATigxWdzsHRoBk3T0sspHnteLdlS1KLWdDSfcTEqqTC7eHFmUyxBIvWvKF5qwt7gSdQqpI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcQ4zAq3596bf6S5U6F6ekNj7UKZt1G9kojvQTMjMxC2GTPUqD
	gRPCjQRsMkLFdNMPxurrAskrDvUWD2M3mkgXzf2z4BZx2VFQsvm9C6oSNiAK4EwIESr4
X-Gm-Gg: AZFdTZc3N5wODyH2GADCEefIVN/OlekO8mq5/jTlJPqd+zAGj0yLdnuu6qGHNlwLoE6
	PXDEd42eQIzzXJb0hZzZmch4BH/WtdJ51m0CClHP+xwOa7VgEgWZAy8exEQZwoSQIoICaK+l4nQ
	M3vsY4Sh4KC+l0iQB+JxE73+jdQNOG7qv5XSWuKyKV/uJdBptoJG2u2gET1q4XEJAuDUG4SS48x
	L6FP9KGGpmYqv/cY6nSNM/jAr3AAvN1fk/HTVvvYO96Nel7vF8vWJq75DV2cRWagF6MdiXZHvHh
	eB8IakpphHQyLu/SrVFApZ7Ed3tLeRrw4CONmC2GwL4g+43KCdZMUQYLPDodhJhsXDG1AQStqfm
	J+27hhS12E2SasosY+8YtK+rBRhrlKOsGo0NEwxBx9doEtT/4MbEIEASW8F1niaAPB7sPWAlnpL
	Yy89j/DbqzhGWi1MrCulOrQ1efLC06p8kt2jZLD+2o9eieNAB7DhrQbThKsiY8HbL/an2GbisOa
	cuBRZRSoVXy+Aks0whebFRPgZLsRRI1oZeCmU5oaRtgLjoYSqW1XtJ19NBfKaz+zTze9kdrJNxN
	XcE4jmglfH+KrYWAwCcYGtAsmiWbtaAuW/9Q56Ll0rU2jXiqCtaTvodBZbl9rSMpN13zuFJ8XoH
	pdu+CVg5wNDsTfDOA7o8aLg3xTw3Q64s=
X-Received: by 2002:a17:902:e80a:b0:2f7:61a8:1092 with SMTP id d9443c01a7336-2f7723345d5mr128468135ad.44.1798308651527;
        Sat, 26 Dec 2026 10:10:51 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-249-160-205.us-west-2.compute.amazonaws.com. [44.249.160.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm121701815ad.74.2026.12.26.10.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:10:51 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v9 1/4] usb: gadget: f_printer: keep the io requests reachable across disable
Date: Sat, 26 Dec 2026 20:10:50 +0200
Message-ID: <1798308650.1449-1@gmail.com>
In-Reply-To: <1798308650.3353-0-cover@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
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

dev->interface_gen is bumped every time the interface goes down, and both
waits include it in their condition.  Without it a waiter that the reset
woke can be scheduled after set_interface() has brought the interface back,
find the data or the free list still empty, and sleep again inside
wait_event_interruptible(), never reaching the retry that would queue the
receive requests again.

The retry is also where a signal would spin.  wait_event_interruptible()
can return because a signal arrived with the condition still false, and the
retry would then find the same false condition and the same pending signal,
return immediately, and spin with lock_printer_io held, so the task could not
be killed and the teardown that waits for that mutex would never run.  The
base has no retry and so no such loop; this patch checks the return value and
leaves with -ERESTARTSYS instead.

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
set_interface() and bumps dev->interface_gen, so a wait that is asleep
there ends.  What the caller gets then depends on which side of
set_interface()'s store the waiter runs on: while the interface is still
down, the read or the write returns -ENODEV; after it is back, the
generation no longer matches, the call starts over and waits again for the
data or the free request the reconfiguration took away.  On a two-CPU guest
with a reader asleep in read() and a live SET_INTERFACE sent from the host
side, the reader stayed asleep through the reconfiguration and returned the
64 bytes the host wrote afterwards.  A call that returns -ENODEV is one the
application can retry, and that is better than a descriptor that hangs; the
alternative, a second state variable that the waits and set_interface()
both have to order, costs more than the case is worth.  The tests in the
file operations that are not wait conditions still test dev->interface, so
a live SET_INTERFACE can still be reported there.  That is older than this
series and is left for a separate change.  On the v7 text, with the window
widened by mdelay(50) inserted for the test, a blocking read that was asleep
returned -ENODEV inside that window and the descriptor was usable again
afterwards.  On the base, with no series applied, a read that was asleep in
read() never returned: the unbind completed in 56 ms, the reader stayed
asleep, and the run had to be killed at 78 s.

printer_reset_interface() is called from the disable, from
set_interface() and from unbind, and nothing serialises those, so the test
and the store are made in one dev->lock section: one caller takes the
interface down and a second one leaves the endpoints to it.

The interface has to be marked down before the endpoints are disabled.
usb_ep_disable() completes the requests that are queued on them, and their
completion takes dev->lock, puts the request back on the free list and
wakes both queues.  A poller woken there would still see dev->interface
up, and printer_poll() would report the device writable at the moment it
is being taken away.  So store dev->interface first, in a dev->lock
section of its own, and disable the endpoints after it; dev->lock is not
held across usb_ep_disable(), because the completions take it.

The wait ends in -EAGAIN only if the interface comes back before the
request or the data does.  A live SET_INTERFACE ends it with the free list
empty and nothing queued on the endpoint, so both sides go back and wait
again: the writer for a free request, and the reader from the top of the
loop, where setup_rx_reqs() queues the receive requests that the reset
returned to rx_reqs.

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

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
v9: the 1/4 sent as v8 did not build.  This is that patch rebuilt to the
description above.  The Run 1, Run 3 and Run 4 notes below the diffstat are
the v7 measurements, kept for reference and labelled as v7.  The runtime
section at the end of this message was run on the v9 text before the re-read
of dev->interface_gen that this version adds to the write side.  No run in
either set had a writer asleep in write(), so the write side's retry, and that
re-read, are reasoned about from the code and not measured.
 drivers/usb/gadget/function/f_printer.c | 194 ++++++++++++++++++++----
 1 file changed, 166 insertions(+), 28 deletions(-)

v7 test note, kept for reference: the runs below are on the v7 text, 7.4
plus the four patches and on the same kernel without them, with dummy_hcd,
SMP, NR_CPUS=2 and KASAN.  The patchset applies to the same tree both ways.

Run 1 (v7), a stalled copy: userfaultfd on the destination page, with the
read issued from a clone(CLONE_VM) thread.  Gadget bound, pool primed, host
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

Run 3 (v7), unbind with a reader asleep: with the series the reader returns
-ENODEV immediately and the unbind completes; without it the reader is
still asleep holding lock_printer_io with the gadget gone.  dummy_hcd
cannot produce a UDC without ->pullup, and the host enumerated normally,
so printer_func_disable() ran before the unbind on both trees.  The run
shows the consequence on each tree; it does not exercise the pullup-less
path, where nothing disables the function and the reset at the top of
printer_func_unbind() is what ends the wait.

Run 4 (v7), a live SET_INTERFACE: SMP, with the window widened by a test-only
mdelay(50) in set_interface(), so this is instrumentation and not a
timing.  With the series the reader returned -ENODEV inside the window
and a second open of the device succeeded, so the descriptor is free.
Without the series the same read never returned and a second open got
-EBUSY, because the first descriptor stayed wedged in it.  The receive
pool was empty after the window on both trees.

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 0fa632d..89fd850 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -69,6 +69,7 @@ struct printer_dev {
 	struct mutex		lock_printer_io;
 	struct usb_gadget	*gadget;
 	s8			interface;
+	unsigned int		interface_gen;	/* bumped when it goes down */
 	struct usb_ep		*in_ep, *out_ep;
 	struct kref             kref;
 	struct list_head	rx_reqs;	/* List of free RX structs */
@@ -436,6 +437,7 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 	struct usb_request		*req;
 	/* This is a pointer to the current USB rx request. */
 	struct usb_request		*current_rx_req;
+	unsigned int			gen;
 	/* This is the number of bytes in the current rx buffer. */
 	size_t				current_rx_bytes;
 	/* This is a pointer to the current rx buffer. */
@@ -449,6 +451,7 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 	mutex_lock(&dev->lock_printer_io);
 	spin_lock_irqsave(&dev->lock, flags);
 
+retry:
 	if (dev->interface < 0)
 		goto out_disabled;
 
@@ -479,6 +482,7 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 	if ((current_rx_bytes == 0) &&
 			(likely(list_empty(&dev->rx_buffers)))) {
 		/* Turn interrupts back on before sleeping. */
+		gen = READ_ONCE(dev->interface_gen);
 		spin_unlock_irqrestore(&dev->lock, flags);
 
 		/*
@@ -490,12 +494,40 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		/* Sleep until data is available */
-		wait_event_interruptible(dev->rx_wait,
-				(likely(!list_empty(&dev->rx_buffers))));
+		/*
+		 * Sleep until data is available or the interface goes away.
+		 * printer_func_unbind() takes lock_printer_io, which this call
+		 * holds for its whole duration, and it takes the interface down
+		 * before it does, so a wait that only data could end would
+		 * deadlock the teardown.
+		 */
+		if (wait_event_interruptible(dev->rx_wait,
+				(likely(!list_empty(&dev->rx_buffers)) ||
+				 unlikely(READ_ONCE(dev->interface) < 0) ||
+				 unlikely(READ_ONCE(dev->interface_gen) != gen)))) {
+			/*
+			 * A signal ended the wait, not data and not the
+			 * interface going away.  Leave instead of going round
+			 * again: the condition is still false and the signal
+			 * is still pending, so the retry would spin here with
+			 * lock_printer_io held, and nothing in the driver can
+			 * break that.
+			 */
+			mutex_unlock(&dev->lock_printer_io);
+			return -ERESTARTSYS;
+		}
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
+
+		/*
+		 * A live SET_INTERFACE ends the wait and comes back with the
+		 * receive requests on rx_reqs, because the reset returned them
+		 * there and only setup_rx_reqs() queues them again.  Start over
+		 * from there instead of returning -EAGAIN with the interface up.
+		 */
+		if (list_empty(&dev->rx_buffers))
+			goto retry;
 	}
 
 	/* We have data to return then copy it to the caller's buffer.*/
@@ -599,6 +631,7 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 	size_t			size;	/* Amount of data in a TX request. */
 	size_t			bytes_copied = 0;
 	struct usb_request	*req;
+	unsigned int		gen;
 	int			value;
 
 	DBG(dev, "printer_write trying to send %d bytes\n", (int)len);
@@ -618,6 +651,7 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 	/* Check if there is any available write buffers */
 	if (likely(list_empty(&dev->tx_reqs))) {
 		/* Turn interrupts back on before sleeping. */
+		gen = READ_ONCE(dev->interface_gen);
 		spin_unlock_irqrestore(&dev->lock, flags);
 
 		/*
@@ -629,12 +663,36 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		/* Sleep until a write buffer is available */
-		wait_event_interruptible(dev->tx_wait,
-				(likely(!list_empty(&dev->tx_reqs))));
+		/*
+		 * Sleep until a write buffer is available or the interface goes
+		 * away, for the same reason as the read side above.
+		 */
+retry:
+		if (wait_event_interruptible(dev->tx_wait,
+				(likely(!list_empty(&dev->tx_reqs)) ||
+				 unlikely(READ_ONCE(dev->interface) < 0) ||
+				 unlikely(READ_ONCE(dev->interface_gen) != gen)))) {
+			/* As on the read side: a signal ends this call. */
+			mutex_unlock(&dev->lock_printer_io);
+			return -ERESTARTSYS;
+		}
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
+
+		/*
+		 * A live SET_INTERFACE ends the wait and comes back with the free
+		 * list still empty, so wait for a request again instead of leaving
+		 * the loop and returning -EAGAIN.  Re-read the generation first:
+		 * the wait ends when it changes, so the value read before the last
+		 * wait would make the next one return at once, and this retry would
+		 * spin here with lock_printer_io held.
+		 */
+		if (list_empty(&dev->tx_reqs)) {
+			gen = READ_ONCE(dev->interface_gen);
+			spin_unlock_irqrestore(&dev->lock, flags);
+			goto retry;
+		}
 	}
 
 	while (likely(!list_empty(&dev->tx_reqs)) && len) {
@@ -685,8 +743,20 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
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
 
@@ -880,8 +950,25 @@ static void printer_reset_interface(struct printer_dev *dev)
 {
 	unsigned long	flags;
 
-	if (dev->interface < 0)
-		return;
+	/*
+	 * Mark the interface down before the endpoints are disabled:
+	 * usb_ep_disable() completes the requests that are queued on them,
+	 * and their completion takes dev->lock and wakes both queues; with
+	 * dev->interface still up, the poller that wakes there returns the
+	 * readiness of a device that is going away.
+	 *
+	 * Test and store in one dev->lock section, so that one caller takes
+	 * the interface down and a second one leaves the endpoints to it.
+	 * This runs from the disable, from set_interface() and from unbind,
+	 * and nothing else serialises them.
+	 */
+	spin_lock_irqsave(&dev->lock, flags);
+	if (READ_ONCE(dev->interface) < 0)
+		goto out;
+
+	WRITE_ONCE(dev->interface, -1);
+	dev->interface_gen++;
+	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if (dev->in_ep->desc)
 		usb_ep_disable(dev->in_ep);
@@ -892,23 +979,45 @@ static void printer_reset_interface(struct printer_dev *dev)
 	spin_lock_irqsave(&dev->lock, flags);
 	dev->in_ep->desc = NULL;
 	dev->out_ep->desc = NULL;
-	dev->interface = -1;
+out:
 	spin_unlock_irqrestore(&dev->lock, flags);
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
+		 * Store the number under dev->lock, the lock that
+		 * printer_reset_interface() tests and stores under and that
+		 * the wait conditions read it under.  A teardown that runs
+		 * concurrently either takes the interface down after this
+		 * store and disables the endpoints again, or sees this one.
+		 */
+		spin_lock_irqsave(&dev->lock, flags);
+		WRITE_ONCE(dev->interface, number);
+		spin_unlock_irqrestore(&dev->lock, flags);
+	}
 
 	if (!result)
 		INFO(dev, "Using interface %x\n", number);
@@ -1448,10 +1557,37 @@ static void printer_func_unbind(struct usb_configuration *c,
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
+	 * Take the interface down first.  printer_read() and printer_write()
+	 * sleep on rx_wait and tx_wait with lock_printer_io held, and only the
+	 * interface going away ends that sleep, so the mutex below would wait
+	 * for a waiter that nothing wakes on the paths that unbind without a
+	 * disconnect first: a UDC without ->pullup, and configfs, which calls
+	 * ->unbind() without ->disable().
+	 */
+	printer_reset_interface(dev);
+
+	mutex_lock(&dev->lock_printer_io);
+
 	device_destroy(&usb_gadget_class, MKDEV(major, dev->minor));
 
 	/* Remove Character Device */
@@ -1461,10 +1597,18 @@ static void printer_func_unbind(struct usb_configuration *c,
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
@@ -1472,20 +1616,14 @@ static void printer_func_unbind(struct usb_configuration *c,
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

Runtime, on the v9 text.  Base usb-next 190437dbf86e, x86_64, gcc 11.4.0,
defconfig plus USB_GADGET, USB_CONFIGFS, USB_F_PRINTER,
USB_CONFIGFS_F_PRINTER, USB_DUMMY_HCD, KASAN, SMP, USERFAULTFD, SLUB_DEBUG,
MAGIC_SYSRQ and DETECT_HUNG_TASK, with CONFIG_DEBUG_INFO_NONE and
CONFIG_KASAN_OUTLINE so that the image links on the build host; the kernel is
not built with DWARF, so a report from it is symbolised from kallsyms.  Guest
under QEMU, dummy_hcd with a configfs gadget and usblp bound to the host side.

1. A stalled copy.  userfaultfd on the destination page, host writes 64 bytes,
   the reader blocks inside copy_to_user(), unbind starts from another thread.
   The unbind was still blocked 300 ms later, with the copy stalled.  The fault
   was resolved at 4387 ms: the reader returned -ENODEV at 4388 ms and the
   unbind completed at 4405 ms, 28 ms after the resolve.  Three rebind cycles
   afterwards completed.  No KASAN, no BUG, no WARNING.
2. A reader asleep in read() holding lock_printer_io, then unbind.  The reader
   was asleep at 1097 ms, the unbind started, the reader returned -ENODEV at
   1114 ms, and the unbind completed in 56 ms.  No KASAN, no BUG, no WARNING.
3. A live SET_INTERFACE(alt 0) from the host side through usbfs, with a reader
   and a poller asleep.  The reader stayed asleep through the reconfiguration
   and returned the 64 bytes the host wrote afterwards, and the poller, woken
   and re-testing after the interface was back, returned no events and went
   back to sleep.  The interleaving in which the waiter runs while the
   interface is still down was not forced, so the -ENODEV path of the wait is
   not demonstrated by this run; the retry path is.  No run had a writer
   asleep in write(), so the write side's retry is not exercised either.
The base was run in this session, on the same commit, the same config and the
same init, with the four patches reversed:
- A read asleep in read() and then an unbind (the R3 sequence): the unbind
  completed in 56 ms, the reader never returned, and the run had to be killed
  at 78 s with the read still asleep.  That is the hang, reproduced, and it is
  a read that never comes back rather than a teardown that blocks.
- A stalled copy and then an unbind (the R1 sequence): the unbind completed
  45 ms after it started, with the copy still stalled in copy_to_user(), and
  the reader returned -ENODEV only when the fault was resolved.
