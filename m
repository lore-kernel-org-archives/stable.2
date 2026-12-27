Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412201;
	b=Y9uPMEr5ZVqeE4oqVRS44edKIvjU1Cx3mbbxbAam5X++82ix45YNOqpFHQLL1DF5yhVb
	 D6fWcEuzAP6OSj4y5C37EJtiyhK18joH3LbMRpoOIXS0fNn43DnNzOTVURupChNqI4uvt
	 J/ZhHlUdJ6UxG3n7iatRXLUjr+bUNfjn5nvg5Ui5yp3Z8zDBR1YbHodNBwG99rvjtv0lt
	 8zjdh7MqLYGIUaSq5FKcQ6W7PAYdvyUpXQswAZYK+LcxaCTQeh8cnA+q153P5mDK4XlcB
	 V4goZyN/Li+nMWbP/oRkTw+ffTUsly3E3STCIjzAFttBwEObupxQW9MqTAnrl+CfNrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Ewx7SwCStW38FkdMVQZvwBESC/Dlctw5euzByzN82+g=;
	b=Qbx8bTeMtgajfGJfdIoOHK3YjjcROOUMBCQYNdWcjqX5yiZgINhEavAgM/0DOv/2drsC
	 mcUZXVK5LzbYLJLTaJDYsnf+pWuptXkTG3eL22hW0WsY2Sb33lnJKRwPkTbaJpKLKxIHU
	 e8+G5Tk0OCpnvK7grJB73GrUuLjLiDUK0oB8n16Px8792pKC0+OUnNfKwSQ8IiVVf/2kT
	 a/emHhOft6wL0JYnxLdQK/+w4vZ+5+a/3e5xQS/FbAaP5+XpIvC+fOgIHiENVsJ0+Fxk1
	 bxm/VsqpMT1+AywwH0rvC4rtofHAmcby3ta3nVrsqnCIPF7UwtkSwvuyu7nc7SbRKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8VmnI0S;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8696C606A336
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8696C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8VmnI0S
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f717c964faso38280525ad.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 14:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412200; x=1799017000; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ewx7SwCStW38FkdMVQZvwBESC/Dlctw5euzByzN82+g=;
        b=t8VmnI0SuOeCSrJ6NKGmV2nkDYTFpRPLo8XUDl5OABq3NAVTZEg2V+U2XHgMatsoVq
         h1piqn1gRKMs0h0otsCpsx/iw4csgyX+fJEOxKzFi5MQfOtNQbAz3s73B+V/IoNnRjyF
         sDDBJ4se03lSXO+7ZuTiv0P9pRGf+MzL3v51/shAapok+mrWXHK+GEfRVxapeTAbweZO
         IUTO3SS3zux5hJgDwK3cqo89H9ZPKj45fffU/A+I5qU0sEOTwmaCe4Jh+6yrvegf3V6Z
         i0dsZ2KF2fUA4IiRkNs6ZDc5CUR2TLSI6txBCsTrM1pmiuvSjcCq7RWvZIvh6ceRB4/S
         nQ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412200; x=1799017000;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ewx7SwCStW38FkdMVQZvwBESC/Dlctw5euzByzN82+g=;
        b=P6XZGMthX5WmEYeSXCvMtil7IuuVS9JdxtjpvQlBtObLh/sPCIrZq9hQEArIrImUg2
         DIapwVvfvpN7ThOXDu61EvjONvEqaWI8UloscVM6ZCztQLD5jk+VoEV3WDxHQ0Of3RGl
         77vt898WnOzrpRTXngO59VyktFCHZ0BsQiQYBgRKhIjf2hvKXsQiEl4KMPoKkwl9JZXw
         72x4cGcg7zVgePu5nSwJqMSwLaumZWTbAVd+aa2Qa0JpzMaN5tCcHUV0EXrE/GoeFQoy
         Gu7Sl4kBSPgznps1v4h3XR83QdELEfepFM0uckFKrdw8AOoasOJG6d13B45APJ/SdUK7
         GEyg==
X-Forwarded-Encrypted: i=1; AL+hErHg/PP/SS7MV4cWGfigqTO7cLvH0tcCC5f16Ir9LJSFUdIVfngfMWhAN9GvbRcBWq51t0jLVPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfs72pNOMGbW87jDaV4VVxE0wMyzvDbkd2O38xIZuTeFwx14Sf
	VDkkO1Jhs3SBmP+JV556BINbza04tZVbsMa/aIQNUjAhX1bPO4M9GPc/HRsCi96uMfZB
X-Gm-Gg: AZFdTZc631cTrmq7gNk/SrlymbxS7c8uh8EvHQYG2ziXtO8sJ46DM+1CtrmRJ1JgNRd
	UJDSEH7Fg93Bxk/UrWWaJbBt5vm3W/z0VLYNjXmetAG4qMGud4U4NyopMdfzf36ug8lcAiXV/hz
	e7wfrb0YeN/JQnEFurMW3dUyVd/pda1R+oSCU2EDkGZk47uNJmVQoBRY9BNLFyKpHZKHbZhPGfv
	PPhh9R409gsZvEalEk4uuy4ZpOoKHRAq6C7H6owRcn4uUnWaICqF5ultp7xCv8EaVq21xEYgWBZ
	kqyJPHMsSA5SsMya/znkOJ3YVlWE80Dtv1VvZ4HKyB6FuFVvUtXsDc1G3lRQlezMMI8l7GSe2VQ
	RXZiYyJ5t494sUkV34obY/NjQ694pCyXGAQ61JyM1F3vOM48YA+FxKXbJaH0mHaYAo7PYa/EStF
	QeGMo+W1Z2mdH8k8b7jBhwuruzclDmX0DfiWtWI0rLPhhqy/55qJtIOBJgQAbVNR77XKpW0W/xq
	hBp3iKi4DcszQe/s2ViT/4XjlfcOYuuoWKgZcW7S9u5JiL8UQrEHwP3TjQ4xYU9+5WsnVAsDezU
	nAAtGUVud7j7pCq8XxonAxSxq+7/XUokjexGnIKpczWvZ8E=
X-Received: by 2002:a17:903:1c3:b0:2f5:64dc:6a88 with SMTP id d9443c01a7336-2f77231e105mr154169555ad.23.1798412199411;
        Sun, 27 Dec 2026 14:56:39 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm90614785ad.71.2026.12.27.14.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:56:39 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject: [PATCH v10 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Date: Mon, 28 Dec 2026 00:56:38 +0200
Message-ID: <179841219812.1023.11561203399248502083@gmail.com>
In-Reply-To: <179841219812.1023.10450969136779101254@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <179841219812.1023.10450969136779101254@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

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
change.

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

The file operations must not hold that mutex across a copy to or from the
caller's buffer either.  The copy faults, and a page that never faults in
would keep printer_func_unbind() out of the driver for as long as the
caller keeps it missing, underneath the locks that a UDC detach and
configfs already hold.  Stage the bytes in a kernel buffer and release
lock_printer_io for the copy: printer_write() reads the caller's data
before it takes a request and fills the request from that buffer under
dev->lock, and printer_read() takes the bytes out of the request under
dev->lock, leaves the request on dev->rx_copy, and copies them out with
no lock held.  printer_func_unbind() splices dev->rx_copy together with
the other lists, so a request that a reader is in the middle of a copy
with is freed by the teardown instead of being left on the list of a
device that is going away.

dev->interface_gen is bumped every time the interface goes down, and both
waits include it in their condition.  Without it a waiter that the reset
woke can be scheduled after set_interface() has brought the interface back,
find the data or the free list still empty, and sleep again inside
wait_event_interruptible(), never reaching the retry that would queue the
receive requests again.  Store it with WRITE_ONCE(): the waits read it
with READ_ONCE() and nothing serialises the two, so a plain increment is a
data race that KCSAN reports.

The retry is also where a signal would spin.  wait_event_interruptible()
can return because a signal arrived with the condition still false, and the
retry would then find the same false condition and the same pending signal,
return immediately, and spin with lock_printer_io held, so the task could not
be killed and the teardown that waits for that mutex would never run.  The
base has no retry and so no such loop; this patch checks the return value and
leaves with -ERESTARTSYS instead.

printer_reset_interface() is called from the disable, from set_interface(),
from printer_soft_reset() and from unbind, and the disable it performs runs
outside dev->lock, because usb_ep_disable() completes the requests that are
queued on the endpoint and their completion takes that lock.  A caller that
found dev->interface already negative and returned would therefore leave
while the first caller's disables are still running, and
printer_func_unbind() would free the requests, the descriptors and dev
itself under them.  Serialise the function with dev->lock_reset, and hold
that mutex across the whole of set_interface() and printer_soft_reset() as
well, so that neither can enable an endpoint after an unbind has taken the
interface down.

printer_func_unbind() sets dev->unbinding before it takes the interface
down.  printer_func_set_alt() and printer_soft_reset() check it and refuse
to bring the endpoints back up, and printer_read() and printer_write() check
it where they check dev->interface.  Without it a SET_INTERFACE or a
SOFT_RESET that arrived during the teardown could re-enable the endpoints,
and a waiter woken by the reset could find the interface back up and go to
sleep again on a queue that the teardown is waiting to drain.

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
Changes in v10:
- 1/4: printer_reset_interface() is serialised by dev->lock_reset.  A
  second caller now waits for the disables the first one issued instead of
  returning at the dev->interface test, which let printer_func_unbind()
  free the requests, the descriptors and dev itself while the first reset
  was still running.
- 1/4: dev->interface_gen is stored with WRITE_ONCE(), so the plain
  increment no longer races with the READ_ONCE() in the two wait
  conditions.
- 1/4: printer_func_unbind() sets dev->unbinding before it takes the
  interface down, and set_interface(), printer_soft_reset(),
  printer_read() and printer_write() refuse to go on once it is set.
  SET_INTERFACE and SOFT_RESET can no longer re-enable the endpoints after
  the teardown has begun, and a waiter woken by the reset can no longer go
  back to sleep on a queue the teardown is waiting to drain.
- 1/4: the copy to and from the caller's buffer no longer happens with
  lock_printer_io held.  Both file operations stage the bytes in a kernel
  buffer, and a read that is inside a copy leaves its request on
  dev->rx_copy, which printer_func_unbind() splices with the other lists.
  A user page that never faults in no longer holds up the teardown.

 drivers/usb/gadget/function/f_printer.c | 268 +++++++++++++++++++++-----

Runtime, on this text: none.  The runs quoted above were made on the v7
text, and the v9 letter repeated some of them on the v9 text.  The changes
in v10 are in the paths those runs exercised, so they do not carry over to
this text, and no run was made on it.  What was checked here is that the
four patches apply in order to v7.4 and that the file builds; the runtime
behaviour of the new copy list and of dev->lock_reset is reasoned about
from the code and not measured.
 drivers/usb/gadget/function/f_printer.c | 385 ++++++++++++++++++++++++++++++
 1 file changed, 319 insertions(+), 66 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -67,13 +67,19 @@
 	spinlock_t		lock;		/* lock this structure */
 	/* lock buffer lists during read/write calls */
 	struct mutex		lock_printer_io;
+	/* serialises the interface teardown against a reconfiguration */
+	struct mutex		lock_reset;
 	struct usb_gadget	*gadget;
 	s8			interface;
+	bool			unbinding;	/* printer_func_unbind() has begun */
+	unsigned int		interface_gen;	/* bumped when it goes down */
 	struct usb_ep		*in_ep, *out_ep;
 	struct kref             kref;
 	struct list_head	rx_reqs;	/* List of free RX structs */
 	struct list_head	rx_reqs_active;	/* List of Active RX xfers */
 	struct list_head	rx_buffers;	/* List of completed xfers */
+	/* Requests held across a copy to the caller's buffer */
+	struct list_head	rx_copy;
 	/* wait until there is data to be read. */
 	wait_queue_head_t	rx_wait;
 	struct list_head	tx_reqs;	/* List of free TX structs */
@@ -434,8 +440,10 @@
 	size_t				size, not_copied, copied;
 	size_t				bytes_copied;
 	struct usb_request		*req;
+	u8				*kbuf;
 	/* This is a pointer to the current USB rx request. */
 	struct usb_request		*current_rx_req;
+	unsigned int			gen;
 	/* This is the number of bytes in the current rx buffer. */
 	size_t				current_rx_bytes;
 	/* This is a pointer to the current rx buffer. */
@@ -446,10 +454,25 @@
 
 	DBG(dev, "printer_read trying to read %d bytes\n", (int)len);
 
+	/*
+	 * Stage the data in a kernel buffer and give it to the caller with
+	 * lock_printer_io released.  printer_func_unbind() has to take that
+	 * mutex, and this copy faults on the caller's page: a page that never
+	 * faults in would hold the teardown for as long as the caller keeps it
+	 * missing, underneath the locks that a UDC detach and configfs already
+	 * hold.  The request the bytes came from stays on dev->rx_copy across
+	 * the copy, so that a short copy can put the rest of it back; the
+	 * teardown frees what it finds there instead of waiting for this call.
+	 */
+	kbuf = kmalloc(USB_BUFSIZE, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
 	mutex_lock(&dev->lock_printer_io);
 	spin_lock_irqsave(&dev->lock, flags);
 
-	if (dev->interface < 0)
+retry:
+	if (dev->interface < 0 || READ_ONCE(dev->unbinding))
 		goto out_disabled;
 
 	/* We will use this flag later to check if a printer reset happened
@@ -479,6 +502,7 @@
 	if ((current_rx_bytes == 0) &&
 			(likely(list_empty(&dev->rx_buffers)))) {
 		/* Turn interrupts back on before sleeping. */
+		gen = READ_ONCE(dev->interface_gen);
 		spin_unlock_irqrestore(&dev->lock, flags);
 
 		/*
@@ -487,15 +511,45 @@
 		 */
 		if (fd->f_flags & (O_NONBLOCK|O_NDELAY)) {
 			mutex_unlock(&dev->lock_printer_io);
+			kfree(kbuf);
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
+			kfree(kbuf);
+			return -ERESTARTSYS;
+		}
 		spin_lock_irqsave(&dev->lock, flags);
-		if (dev->interface < 0)
+		if (dev->interface < 0 || READ_ONCE(dev->unbinding))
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
@@ -516,28 +570,51 @@
 			}
 		}
 
-		/* Don't leave irqs off while doing memory copies */
-		spin_unlock_irqrestore(&dev->lock, flags);
-
 		if (len > current_rx_bytes)
 			size = current_rx_bytes;
 		else
 			size = len;
 
-		not_copied = copy_to_user(buf, current_rx_buf, size);
+		/*
+		 * Take the bytes while the request is still ours and the lock
+		 * is held, then park the request on the copy list: from here
+		 * the copy below reads only kbuf, and the teardown either
+		 * finds this request on the copy list or waits for this call
+		 * to release lock_printer_io.
+		 */
+		memcpy(kbuf, current_rx_buf, size);
+		list_add(&current_rx_req->list, &dev->rx_copy);
+
+		/* Don't leave irqs off while doing memory copies */
+		spin_unlock_irqrestore(&dev->lock, flags);
+		mutex_unlock(&dev->lock_printer_io);
+
+		not_copied = copy_to_user(buf, kbuf, size);
 		copied = size - not_copied;
 
+		mutex_lock(&dev->lock_printer_io);
+		spin_lock_irqsave(&dev->lock, flags);
+
+		/*
+		 * The teardown splices the copy list and frees what it finds,
+		 * so the request this call was holding may be gone: touch
+		 * nothing and leave.
+		 */
+		if (READ_ONCE(dev->unbinding))
+			goto out_disabled;
+
+		list_del_init(&current_rx_req->list);
+
 		bytes_copied += copied;
 		len -= copied;
 		buf += copied;
 
-		spin_lock_irqsave(&dev->lock, flags);
-
 		/* We've disconnected or reset so return. */
 		if (dev->reset_printer) {
 			list_add(&current_rx_req->list, &dev->rx_reqs);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
+			kfree(kbuf);
 			return -EAGAIN;
 		}
 
@@ -548,8 +625,14 @@
 			dev->current_rx_req = current_rx_req;
 			dev->current_rx_bytes = current_rx_bytes;
 			dev->current_rx_buf = current_rx_buf;
+			/*
+			 * The mutex is no longer held across the copy, so
+			 * another call can be asleep for this data: wake it.
+			 */
+			wake_up_interruptible(&dev->rx_wait);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
+			kfree(kbuf);
 			return bytes_copied ? bytes_copied : -EFAULT;
 		}
 
@@ -574,9 +657,11 @@
 	dev->current_rx_req = current_rx_req;
 	dev->current_rx_bytes = current_rx_bytes;
 	dev->current_rx_buf = current_rx_buf;
+	wake_up_interruptible(&dev->rx_wait);
 
 	spin_unlock_irqrestore(&dev->lock, flags);
 	mutex_unlock(&dev->lock_printer_io);
+	kfree(kbuf);
 
 	DBG(dev, "printer_read returned %d bytes\n", (int)bytes_copied);
 
@@ -588,6 +673,7 @@
 out_disabled:
 	spin_unlock_irqrestore(&dev->lock, flags);
 	mutex_unlock(&dev->lock_printer_io);
+	kfree(kbuf);
 	return -ENODEV;
 }
 
@@ -599,6 +685,8 @@
 	size_t			size;	/* Amount of data in a TX request. */
 	size_t			bytes_copied = 0;
 	struct usb_request	*req;
+	u8			*kbuf;
+	unsigned int		gen;
 	int			value;
 
 	DBG(dev, "printer_write trying to send %d bytes\n", (int)len);
@@ -606,10 +694,20 @@
 	if (len == 0)
 		return -EINVAL;
 
+	/*
+	 * As on the read side: the caller's data is read into a kernel buffer
+	 * with lock_printer_io released, and the request is filled from that
+	 * buffer under dev->lock, so no request is held across a user access
+	 * and a fault on the caller's page cannot hold up the teardown.
+	 */
+	kbuf = kmalloc(USB_BUFSIZE, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
 	mutex_lock(&dev->lock_printer_io);
 	spin_lock_irqsave(&dev->lock, flags);
 
-	if (dev->interface < 0)
+	if (dev->interface < 0 || READ_ONCE(dev->unbinding))
 		goto out_disabled;
 
 	/* Check if a printer reset happens while we have interrupts on */
@@ -618,6 +716,7 @@
 	/* Check if there is any available write buffers */
 	if (likely(list_empty(&dev->tx_reqs))) {
 		/* Turn interrupts back on before sleeping. */
+		gen = READ_ONCE(dev->interface_gen);
 		spin_unlock_irqrestore(&dev->lock, flags);
 
 		/*
@@ -626,15 +725,41 @@
 		 */
 		if (fd->f_flags & (O_NONBLOCK|O_NDELAY)) {
 			mutex_unlock(&dev->lock_printer_io);
+			kfree(kbuf);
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
+			kfree(kbuf);
+			return -ERESTARTSYS;
+		}
 		spin_lock_irqsave(&dev->lock, flags);
-		if (dev->interface < 0)
+		if (dev->interface < 0 || READ_ONCE(dev->unbinding))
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
@@ -644,10 +769,29 @@
 		else
 			size = len;
 
+		/* Read the caller's data with no lock held. */
+		spin_unlock_irqrestore(&dev->lock, flags);
+		mutex_unlock(&dev->lock_printer_io);
+
+		if (copy_from_user(kbuf, buf, size)) {
+			kfree(kbuf);
+			return bytes_copied;
+		}
+
+		mutex_lock(&dev->lock_printer_io);
+		spin_lock_irqsave(&dev->lock, flags);
+
+		if (dev->interface < 0 || READ_ONCE(dev->unbinding))
+			goto out_disabled;
+
+		if (list_empty(&dev->tx_reqs))
+			continue;
+
 		req = container_of(dev->tx_reqs.next, struct usb_request,
 				list);
 		list_del_init(&req->list);
 
+		memcpy(req->buf, kbuf, size);
 		req->complete = tx_complete;
 		req->length = size;
 
@@ -661,32 +805,6 @@
 			 */
 			req->zero = ((len % dev->in_ep->maxpacket) == 0);
 
-		/* Don't leave irqs off while doing memory copies */
-		spin_unlock_irqrestore(&dev->lock, flags);
-
-		if (copy_from_user(req->buf, buf, size)) {
-			list_add(&req->list, &dev->tx_reqs);
-			mutex_unlock(&dev->lock_printer_io);
-			return bytes_copied;
-		}
-
-		bytes_copied += size;
-		len -= size;
-		buf += size;
-
-		spin_lock_irqsave(&dev->lock, flags);
-
-		/* We've disconnected or reset so free the req and buffer */
-		if (dev->reset_printer) {
-			list_add(&req->list, &dev->tx_reqs);
-			spin_unlock_irqrestore(&dev->lock, flags);
-			mutex_unlock(&dev->lock_printer_io);
-			return -EAGAIN;
-		}
-
-		if (dev->interface < 0)
-			goto out_disabled;
-
 		list_add(&req->list, &dev->tx_reqs_active);
 
 		/* here, we unlock, and only unlock, to avoid deadlock. */
@@ -697,14 +815,21 @@
 			list_move(&req->list, &dev->tx_reqs);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
+			kfree(kbuf);
 			return -EAGAIN;
 		}
-		if (dev->interface < 0)
+
+		bytes_copied += size;
+		len -= size;
+		buf += size;
+
+		if (dev->interface < 0 || READ_ONCE(dev->unbinding))
 			goto out_disabled;
 	}
 
 	spin_unlock_irqrestore(&dev->lock, flags);
 	mutex_unlock(&dev->lock_printer_io);
+	kfree(kbuf);
 
 	DBG(dev, "printer_write sent %d bytes\n", (int)bytes_copied);
 
@@ -716,6 +841,7 @@
 out_disabled:
 	spin_unlock_irqrestore(&dev->lock, flags);
 	mutex_unlock(&dev->lock_printer_io);
+	kfree(kbuf);
 	return -ENODEV;
 }
 
@@ -773,6 +899,7 @@
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
+
 	if (likely(!list_empty(&dev->tx_reqs)))
 		status |= EPOLLOUT | EPOLLWRNORM;
 
@@ -875,12 +1002,37 @@
 	return result;
 }
 
-static void printer_reset_interface(struct printer_dev *dev)
+/*
+ * Take the interface down.  Called with dev->lock_reset held.
+ *
+ * The mutex is what makes a second caller wait for the first: the disables
+ * below run outside dev->lock, because usb_ep_disable() completes the
+ * requests that are queued on the endpoint and their completion takes that
+ * lock.  A caller that only tested dev->interface and returned would let
+ * printer_func_unbind() free the requests, the descriptors and dev itself
+ * while those disables are still running.
+ */
+static void __printer_reset_interface(struct printer_dev *dev)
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
+	 */
+	spin_lock_irqsave(&dev->lock, flags);
+	if (READ_ONCE(dev->interface) < 0)
+		goto out;
+
+	WRITE_ONCE(dev->interface, -1);
+	WRITE_ONCE(dev->interface_gen, dev->interface_gen + 1);
+	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if (dev->in_ep->desc)
 		usb_ep_disable(dev->in_ep);
@@ -891,26 +1043,75 @@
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
+}
+
+static void printer_reset_interface(struct printer_dev *dev)
+{
+	mutex_lock(&dev->lock_reset);
+	__printer_reset_interface(dev);
+	mutex_unlock(&dev->lock_reset);
 }
 
 /* Change our operational Interface. */
 static int set_interface(struct printer_dev *dev, unsigned number)
 {
 	int			result = 0;
+	unsigned long		flags;
+
+	/*
+	 * Hold dev->lock_reset across the whole reconfiguration and not only
+	 * the reset: an unbind that started between the reset and the enable
+	 * below would take the interface down, disable the endpoints and free
+	 * the requests, and the enable would then bring the endpoints of an
+	 * unbound function back up.  With the mutex held, such an unbind
+	 * waits here and takes the interface down again after this returns.
+	 */
+	mutex_lock(&dev->lock_reset);
+
+	/* An unbind has begun: the endpoints must not come back up. */
+	spin_lock_irqsave(&dev->lock, flags);
+	if (READ_ONCE(dev->unbinding))
+		result = -ENODEV;
+	spin_unlock_irqrestore(&dev->lock, flags);
+	if (result)
+		goto out;
 
 	/* Free the current interface */
-	printer_reset_interface(dev);
+	__printer_reset_interface(dev);
 
 	result = set_printer_interface(dev);
-	if (result)
-		printer_reset_interface(dev);
-	else
-		dev->interface = number;
+	if (result) {
+		__printer_reset_interface(dev);
+	} else {
+		/*
+		 * Store the number under dev->lock, the lock that the reset
+		 * tests and stores under and that the wait conditions read it
+		 * under.  A teardown that runs concurrently either takes the
+		 * interface down after this store and disables the endpoints
+		 * again, or sees this one.
+		 */
+		spin_lock_irqsave(&dev->lock, flags);
+		WRITE_ONCE(dev->interface, number);
+		spin_unlock_irqrestore(&dev->lock, flags);
+	}
 
 	if (!result)
 		INFO(dev, "Using interface %x\n", number);
+out:
+	mutex_unlock(&dev->lock_reset);
 
 	return result;
 }
@@ -919,6 +1120,17 @@
 {
 	struct usb_request	*req;
 
+	/*
+	 * Serialised with the teardown for the same reason as set_interface():
+	 * this enables both endpoints at the end, and it must not do that to a
+	 * function that is being unbound.
+	 */
+	mutex_lock(&dev->lock_reset);
+	if (READ_ONCE(dev->unbinding)) {
+		mutex_unlock(&dev->lock_reset);
+		return;
+	}
+
 	if (usb_ep_disable(dev->in_ep))
 		DBG(dev, "Failed to disable USB in_ep\n");
 	if (usb_ep_disable(dev->out_ep))
@@ -961,6 +1173,8 @@
 	wake_up_interruptible(&dev->rx_wait);
 	wake_up_interruptible(&dev->tx_wait);
 	wake_up_interruptible(&dev->tx_flush_wait);
+
+	mutex_unlock(&dev->lock_reset);
 }
 
 /*-------------------------------------------------------------------------*/
@@ -1447,10 +1661,44 @@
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
+	 * Record that the function is going away before anything else: from
+	 * here on printer_func_set_alt() and printer_soft_reset() must not
+	 * bring the endpoints back up, and a file operation that finds the
+	 * interface down must not put its request back on a list that this
+	 * function is about to drain.
+	 */
+	spin_lock_irqsave(&dev->lock, flags);
+	dev->unbinding = true;
+	spin_unlock_irqrestore(&dev->lock, flags);
+
+	/*
+	 * Take the interface down first.  printer_read() and printer_write()
+	 * sleep on rx_wait and tx_wait with lock_printer_io held, and only the
+	 * interface going away ends that sleep, so the mutex below would wait
+	 * for a waiter that nothing wakes on the paths that unbind without a
+	 * disconnect first: a UDC without ->pullup, and configfs, which calls
+	 * ->unbind() without ->disable().
+	 */
+	printer_reset_interface(dev);
+
+	/*
+	 * The file operations release this mutex only for the copy to or from
+	 * the caller's buffer, so this waits for one that is between its steps
+	 * but not for one that is stalled on a user page.  A read that is
+	 * inside that copy has its request on dev->rx_copy, which is spliced
+	 * below, so the request is freed here rather than left behind for a
+	 * call that is about to find the interface down.
+	 */
+	mutex_lock(&dev->lock_printer_io);
+
 	device_destroy(&usb_gadget_class, MKDEV(major, dev->minor));
 
 	/* Remove Character Device */
@@ -1460,10 +1708,19 @@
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
+	list_splice_init(&dev->rx_copy, &rx_reqs);
+	spin_unlock_irqrestore(&dev->lock, flags);
+
+	list_for_each_entry_safe(req, next, &tx_reqs, list) {
 		list_del(&req->list);
 		printer_req_free(dev->in_ep, req);
 	}
@@ -1471,20 +1728,14 @@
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
@@ -1525,11 +1776,13 @@
 	INIT_LIST_HEAD(&dev->tx_reqs);
 	INIT_LIST_HEAD(&dev->rx_reqs);
 	INIT_LIST_HEAD(&dev->rx_buffers);
+	INIT_LIST_HEAD(&dev->rx_copy);
 	INIT_LIST_HEAD(&dev->tx_reqs_active);
 	INIT_LIST_HEAD(&dev->rx_reqs_active);
 
 	spin_lock_init(&dev->lock);
 	mutex_init(&dev->lock_printer_io);
+	mutex_init(&dev->lock_reset);
 	init_waitqueue_head(&dev->rx_wait);
 	init_waitqueue_head(&dev->tx_wait);
 	init_waitqueue_head(&dev->tx_flush_wait);

-- 
2.43.0
