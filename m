Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284050;
	b=TUw0X23/O3YXS4ND5I/U8MZUivotBz5I45O/72UUnuj3kn0WoX7fb+/9L1MaRqzV4as1
	 PF51evmFN1o2KmVwWOjEnOb2Cm+zCKb9uHMYFHYowSEk5EMedpOXF3qrxwui/PHKHMT9/
	 +AN20UgKmlQMJJdyPytQwPQbfxFuq9kC3eKIvPjs8LUpd+npm9bGZ6liZfQw3Mic71e5O
	 tu0fd0Bwgs1Xnx4DMslgOv9ZrdhDm7L8EFmfYJbxFdNzu7r48QVmmuGoNs0cG4iK8UVk0
	 NjHm7nrDYDnZdRCXOneoOHUEfE8gnezm0Lq8JQcR6Fmnp5aqvYYiAo9ldC5Kx/5/x/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/XXOjQFfijzWL3fPiAfJqEqfYAOzRs2t3i0r0kzrT9s=;
	b=D/+ZO+DqA+Y953xK+n0L7augJi66M16h6tec0NL6wpV+j0maQEtS9NCRKOoMxsE7tXlW
	 l7xVikW3FETYUT9veut9zvCIxGqxq1FDTOnMBEt6QZHAscGf4oIQ87qPTqDAIy+RtAzls
	 shlnC9vV3h8uddAIDnxEDmrV4mfROKu9RiU4pLuB6rDQTAWOMLCBXuJx3MRYS2FgZM3BB
	 ZzWt+XF2Ln+MMLF0yQDyYdk3kptgH1d4xwjW/1TJcscNFAl2iF0PpTyXm+weErvppArpU
	 tWj65/598OHx6VXPOTaXS3oljX5L1ldrHaBxfwyFNVc9c/5781lu0faiRjhlRHt9prQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZA7MILv;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77485606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 11:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77485606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZA7MILv
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso7336960eec.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284049; x=1798888849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/XXOjQFfijzWL3fPiAfJqEqfYAOzRs2t3i0r0kzrT9s=;
        b=EZA7MILvkqfT2WAYXIeMwmD4qrXJvKHOWm57607TWPI+EXzGnfPRRxlOIor9p8Ymyw
         xOVVVt5VsUpE5HMe28WwSQjeLhyDhqbD78rSV37SHvizAPYLd+viMoyLkLktz2NBMflI
         14Ct4KhTLLvM5NdjWyPw4Z2zeGELrIsjkT6ohmlGzm4vjrBuCSuIojmsSW4ATCowSjkf
         NqnTpY0Yc71yGoTXhjlJVBYR8PlxHEkzJm3+7QKlChS6LNLD6oQt9+9VrKc42b1PMylT
         ZEvznT+BSlR1gG/lG6y7NkilMzkKX4XP7A3fs8b0NQ9Tmu8rb5zOESyVq1z7bYfBd+Hs
         th9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284049; x=1798888849;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/XXOjQFfijzWL3fPiAfJqEqfYAOzRs2t3i0r0kzrT9s=;
        b=QFb0l8HDXKbpo4EEjl/UjqMhUMdvlGYrFHPKIGCWlgw6QSY+CrtneYH9WJarDNrn32
         r/MGC4yCNEtXnGZF+F56wseqEbbHz2/CdkT+MyWbe90YByOLYqOqajeJGvtyx+PctMB1
         XCXNSQ0iJm1asTRySNx0OH8vBFmTjlxXW69k17HfJODIRUFk5/XU4Z4hjlze7V5776fd
         Wm3DYtviN6vQZ0FKtoY49fhIPQHuZGQUhdtaJXgW8hX5mvlXh8vc+Sg5VZJH/QZ+OrmV
         8Maxiaz144uhFaxZvgXQCNJ809f/6fAvazBLH3G++IZblU8puTCPgXBl/wRcL4frUkB6
         1Oiw==
X-Forwarded-Encrypted: i=1; AL+hErFBacR8QnNCUbtMb5FgXhozSbtkjxJhiHf0MMaE9+d0Ky0ZOt3h5acHnkDz1lXI7MQ6vOcjMj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDOyc3HxRcYCeYjk7cpp2vugGUhnWeUR1WhZv+sncoLR3OViQE
	jpq0DbjC41Fx5Kyb2lozGoaQiojW+9Iu9EXxg8HCCIGA5u44F5SFjnA=
X-Gm-Gg: AZFdTZdXYha8xY2t0jpit7Oo1Zm9+B9Ubjv797oMzmkrxSo5sZ/gdmR4WE1/l1KZGBh
	S+dMCg3F8Cj4mMfUleo7dSKWxTqy9fe8sUz5KOxquVZdU/WsxJEyx6CHV6A0B3ID74lRWEOKcuN
	/d0zneRGL54QAOE9OmcAx8tEMaKLJfFba2i6lL1V4fa76ZkJX9wo1S80hksD3h7at9yfYnrjArO
	oAtCrS+epYWGjjdmvtt43+p94jVF7hbJzpwnq2c+XEm2SnIzjHYj3wAl+B/4lZ3Z5RTSxPPLDw+
	CYQcoRebIrfpkUASZsS9dk1B1FTDSCkp1BBAxfZQwHAUrEGarbPIaH4YrDojEOOUx4FmI/RDtH1
	TxzrKKCx1Biw3acUco3rg02g54Pu43UbQSGkTpqjTQoaKwnX7vqjonicVj/1uPLJB750mtDlXqI
	LftxDCV4Fk0Pho0A6iQth7NibwUAxofjYod3P10F6Y+v1UfsWXQgKFKr7WmR6W78oju/06Diwqx
	GHFS8Zltdbx99IHMnE3CI8EGqQfF5bbwJgwyRqoo6+/+WoY6wqY118UJZiQ1MZ1yc5Ondg6ZOpX
	8edunNwhde4Id37oePx5hZ9p2qfDsFbjvp9ljPYfs3YK8g==
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr21342998eec.30.1798284048277;
        Sat, 26 Dec 2026 03:20:48 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm16880393eec.13.2026.12.26.03.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:20:47 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v8 1/4] usb: gadget: f_printer: keep the io requests reachable across disable
Date: Sat, 26 Dec 2026 13:20:44 +0200
Message-ID: <1798284044.7046-2-zeroxjacks@gmail.com>
In-Reply-To: <1798284044.7704-1-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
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

The same window exists on the read side: printer_read() drops a request
that it took off rx_buffers when it sees dev->interface < 0.  That loses
the request, and enough of them drain the receive pool the same way; it
corrupts no list, and it is left for a separate change.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 160 +++++++++++++++++++-----
 1 file changed, 132 insertions(+), 28 deletions(-)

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
index 0fa632d..31e3469 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -449,6 +449,7 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 	mutex_lock(&dev->lock_printer_io);
 	spin_lock_irqsave(&dev->lock, flags);
 
+retry:
 	if (dev->interface < 0)
 		goto out_disabled;
 
@@ -490,12 +491,28 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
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
@@ -629,12 +646,27 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		/* Sleep until a write buffer is available */
+		/*
+		 * Sleep until a write buffer is available or the interface goes
+		 * away, for the same reason as the read side above.
+		 */
+retry:
 		wait_event_interruptible(dev->tx_wait,
-				(likely(!list_empty(&dev->tx_reqs))));
+				(likely(!list_empty(&dev->tx_reqs)) ||
+				 unlikely(READ_ONCE(dev->interface) < 0)));
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
+
+		/*
+		 * A live SET_INTERFACE ends the wait and comes back with the free
+		 * list still empty, so wait for a request again instead of leaving
+		 * the loop and returning -EAGAIN.
+		 */
+		if (list_empty(&dev->tx_reqs)) {
+			spin_unlock_irqrestore(&dev->lock, flags);
+			goto retry;
+		}
 	}
 
 	while (likely(!list_empty(&dev->tx_reqs)) && len) {
@@ -685,8 +717,20 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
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
 
@@ -880,8 +924,24 @@ static void printer_reset_interface(struct printer_dev *dev)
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
+	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if (dev->in_ep->desc)
 		usb_ep_disable(dev->in_ep);
@@ -892,23 +952,47 @@ static void printer_reset_interface(struct printer_dev *dev)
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
@@ -1448,10 +1532,28 @@ static void printer_func_unbind(struct usb_configuration *c,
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
@@ -1461,10 +1563,18 @@ static void printer_func_unbind(struct usb_configuration *c,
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
@@ -1472,20 +1582,14 @@ static void printer_func_unbind(struct usb_configuration *c,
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


