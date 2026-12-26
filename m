Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284046;
	b=T2l7cjcSOibc0XBEW/UXiimP5qkKz+qlrnzSYfM8PoTsSZu7DFs/+RoGpq5U2wNFHm0R
	 /ocCjucGFS4cF73Hbzuud9bJ1JJMAWxEDKLsXSAQiHlD8YcJ4eLY7eP50o2IYeMvX1Sfb
	 5GQx00uGhHGYN7JLtmQoXFv3YZfddrtT97omiXqEOaCs4Xs//+owsvDGeMz39KbwhSOIA
	 Ru0yUz0dOO82EN9PvIEOr1Jv6fZg04Cez2+E2iHzMAt4NdbsHGAD686A5vsNF9fvk3Jap
	 6WrU740KTEwm08e9k9i+hSBb5TA9Q6m9b7sLmdaT53Kpzo2HH+O7k5AjmVKUT1LxRmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=flqsAWTvZnd6jNkgAXENrG9Lc3K9Jm+LwrZWMkAGbf0=;
	b=yGX95B2OKqhXRnggbjZ6MdoeXmij5Ed5+hmvqxaRvBu3xg9qi17iGWtt5qauPKTCr6hQ
	 FiZXTg1UVfepVcQBQ8zpvCwS38vROQ0W4+ptdr9yMNicnnuFeIX8IgPqp4ajBuTGV8izx
	 CSatn5JLfj07PTRVbtsZ9TD7Ulmfep1+gyEiwjmg4Jw93t2QBGfFg0Cz15feafzAl4dqw
	 iTo/IF7iSffePHvDMhdXNHSQ3Cb67P2ol9Je7mLiRyPL6sUun4117zcCtAljrK8BDkl10
	 DhCG68A06+Rcvda68er95bdNTA8fLwXpq8mj8mtNEBG2y3mmDAnQTSKK09+xpboEBYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmXTVhd8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D246606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 11:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D246606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmXTVhd8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab8092b33so6321234eec.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284045; x=1798888845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=flqsAWTvZnd6jNkgAXENrG9Lc3K9Jm+LwrZWMkAGbf0=;
        b=hmXTVhd8QuhaV3ndvO6agEmktbbtkDzw/KzEk9MXjmwwM9SWStZqfJNBX7w0S+sn4x
         /DRopqS4K4jZgHnnpyO7LZfOudsKqldOPOvY886XpCYNmDg82w9jIkaoIgFfv7ElT0PZ
         QwqTmFFwi6aQ/PihQem2Z3qJ6HdN6SQLVbFR6UBxNLqGOb6XWKPCwGkEiDcE+E8mU24X
         1qTG6aLRw40Agka9qeqKLlLdSUkmbdzATCiD/uHG1L/Bei6h9MkzCEenxQ2ocHJTiGxJ
         amcEn1UnwCKnV6w81+R8/4d9ltMu7IO3dlPcaA9IGF04KvAXPZeDPMG1HZr0lRxBXD1h
         jAmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284045; x=1798888845;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=flqsAWTvZnd6jNkgAXENrG9Lc3K9Jm+LwrZWMkAGbf0=;
        b=Tw98A0yWm8JMrwDiEMPw6uRNzLOEBbqvjwtCJ8NhrhGW/iT2LNQLC0XnaS0HEwQ0SJ
         juivl73rIdRyIAhvnyepdHl2Og92f92NbXyApTgtRJBFwe9AMWx49xstouUNWqGt3462
         FKuSNhZHvhl0E7AH/odvDQqNEYsekp5Wm9xdYe8jvtNpIRjoWsfECYzVc5IUHVK2dbhV
         /C8mt+y/3aBZKvZT6ZWvG7uSB0HwOfJfHxFr4SU+z7TPMVimDx3pHzYlKRrVPby6Ta2B
         wdyYVt4n/m1JlxBjcgJKmEtoybmO3V2nKFRlwtDzz67lsfJ+cHBvqlBOWQT2Ep3Ld+mz
         gQGw==
X-Forwarded-Encrypted: i=1; AL+hErFLy7CZ7cilsE7YH7dAVXt0Yeg2gsyLdU1H82yEykBt9iBt58wt7+L5i0fL9VAG+s9UfqJ4voc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2TxyVTNCcxax1M5i9ewAU9qBcd2sAALR+XqOEsQOCPWVvh09o
	SS9bF5zMNC9SJuI28MsPzKWCU6XWqy9n7yfoThTR7NfSOban8PT5QC8=
X-Gm-Gg: AZFdTZeIOlW74Enl2b210HlAAFqW3SXmalPlCWzb+39coGk/DWiS/ce1jsYdHiGOOo7
	y8NVpC0MGervAy9DFL09oSDA+HG5X5dtTKKvi4lpBTdLZWXnUJBMp9YT03pyUNcOvryinRntwYE
	oEfezoW5f1xDmkgnFWbKRt6cjhzWPI51GujP6TjsnorwK7MrPN/9FOnyQSslEqs3D8Doy564hrn
	jZvRyotCaI/hWMTphHQDv43jeWoUhgrOOn2KHiSf/Tm2HO72HmFZsjSYTKapAs+07Py34d+TT8r
	0gTugkt+NbyU5pbus0544vyvKgmq4x6FEe9AFaWv3n8Bz5t1o6ruIZ4ybN/ZgLmpJnitPeNIQgR
	yDvcmnQt9yB6K4Uf+xGfP1xNch/DF490ja1CynQU+6wrmBeQW6w58RdRn3dbbmHqo8t7fp7RwP+
	50bloLL517gX9BnvqwRd/AhTf8nC4mvEYG5Mphr3UA3F3/EwvEzVLnU6WRLzIzM5Qg0TtMOOSQF
	w5AL3bkwzUhwhoY2xmeZ9eS++l1zgIu6ypyDBKIThsyZBfM8idULVweKgiixEgKWZtcUanIzKnC
	xIAiywRXfDapkhFUH+b523zXy2aSHz2/iaX6kX5VQB8wMZc=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr11996963eec.23.1798284045333;
        Sat, 26 Dec 2026 03:20:45 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm47294513eec.15.2026.12.26.03.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:20:44 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v8 0/4] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Sat, 26 Dec 2026 13:20:44 +0200
Message-ID: <1798284044.7704-1-zeroxjacks@gmail.com>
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

This replaces v7.  One thing changed, in 1/4: both waits go back and wait
again when a live SET_INTERFACE ends them with nothing to do, instead of
falling out of the loop.  The writer waits for a free request, and the
reader starts over from setup_rx_reqs(), because the reset returns every
receive request to rx_reqs and nothing else queues them on the endpoint.
The review of 1/4 found it.  2/4, 3/4 and 4/4 are byte-identical to v7.

Changes in v8:
- 1/4: the writer and the reader re-enter their waits after a live
  SET_INTERFACE, so a blocking call no longer returns -EAGAIN with the
  interface still up.
- 1/4: printer_reset_interface() tests and stores dev->interface in one
  dev->lock section, so only one caller takes the interface down and a
  second one leaves the endpoints to it.

What v7 changed, for reference: printer_reset_interface()
marks the interface down before it disables the endpoints.
usb_ep_disable() completes the requests that are queued on them, and their
completion takes dev->lock, returns the request to the free list and wakes
both queues; with dev->interface still up, the poller that wakes there
returns the readiness of a device that is going away, and with
EPOLLONESHOT that event disarms the watch before the disconnect wake
reaches it.  The review of 4/4 found it.  2/4, 3/4 and 4/4 are
byte-identical to v6.

Changes in v7:
- 1/4: the interface is marked down in its own dev->lock section before
  the usb_ep_disable() calls, and dev->lock is not held across them.  The
  completions that the disable triggers take the same lock, and it is not
  recursive, so the store is a separate critical section rather than an
  extension of the one that clears the endpoint descriptors.

What v6 changed, for reference: the interface_gone flag and the
set_interface() requeue are gone, and what is left is the two defects the
series is about, the requests that are lost when the interface goes away
during a file operation, and the receive request that unbind frees and
leaves behind in the printer_dev.

Changes in v6:
- 1/4: the waits end when dev->interface goes negative again, so a live
  SET_INTERFACE ends a blocked read or write with -ENODEV.  The base
  wedges the descriptor in that case instead; both were measured, and
  the note below 1/4's diffstat has the sequence and the results.
- 1/4: the requeue in set_interface() is gone.  The receive requests are
  still not queued again after set_printer_interface() re-enables the
  endpoints, so a host write that lands in that window is lost.  That is
  older than this series and is left for a separate change.
- 1/4: printer_func_unbind() takes the interface down before it takes
  lock_printer_io, for the UDC that is unbound without the function
  being disabled first.
- 1/4: printer_reset_interface() wakes both queues even when the
  interface was already down, so a SET_INTERFACE that cannot bring it
  back does not leave a waiter asleep under lock_printer_io.
- 1/4: set_interface() publishes the interface number with dev->lock
  held, and the wait conditions read it with READ_ONCE().
- 4/4: printer_poll() reads dev->interface with READ_ONCE() at the
  second test as well, and the comment there no longer says that a
  caller asleep in poll(2) comes back to it.

The review of v5 found ten issues.  Both Highs were in what v5 added
around the teardown fix: the requeue in set_interface() is where the RX
list race came from, and the flag is what kept a waiter asleep on the
path where the function is unbound without being disabled first.  The
requeue is gone, and that path is handled by taking the interface down at
the top of printer_func_unbind(), before it takes lock_printer_io.  The
Mediums that came with the flag are gone with it, or fixed by the last
three items above.  Two are left, and both are written into 1/4's
message: unbind can still wait for a copy that a user page stalls, and a
live SET_INTERFACE still fails a blocked read or write with -ENODEV
instead of hanging it.  The second is a change from the base and it is
the one this series chooses; the first is the price of not freeing a
request that a copy is still writing to.

The review of 1/2 said the new lock in printer_func_unbind() does not
serialise against printer_poll(), which drops lock_printer_io before
poll_wait() and then reads the lists under dev->lock only.  That is
correct, and the commit message of v2 1/2 was wrong to say otherwise.
Unbind now moves the lists out under dev->lock before it frees them, so a
poller cannot see a list that is being drained entry by entry, and
printer_poll() tests dev->interface again after it registers with
poll_wait(), so that a call that was running when the interface went away
returns the error instead of the readiness of a device that is gone.  A
caller that is already asleep already gets the error on its next call,
which is why this is the smaller half of that patch.

The review also said the new wakes should be wake_up_interruptible_all():
with a duplicated fd in more than one epoll instance registered
EPOLLEXCLUSIVE, wake_up_interruptible() stops after the first exclusive
waiter.  Correct, and fixed.

The review said dev->interface is read in the new wait conditions without
READ_ONCE() and written by set_interface() without WRITE_ONCE().  Correct,
and fixed: the store is made with dev->lock held and the conditions read
it with READ_ONCE().

The review of 2/2 said the requeue after the wait on rx_wait is dead code.
Correct: that wait is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL while current_rx_bytes is not, so there is
never a request in the local at that point.  It is gone.  The commit
message also no longer claims that unbind misses dev->current_rx_req,
which it does free.

The user fault is the one point I have not fixed.  The wait is real:
printer_write() and printer_read() hold lock_printer_io across
copy_from_user() and copy_to_user(), and teardown cannot free a request
that a copy is still writing to, so either the teardown waits for the copy
or the copy stops touching the request.  The second one means copying
through a bounce buffer, which changes the data path of the driver and the
size of a single write, and I do not think that belongs in a fix that is
marked for stable; I would rather send it as its own series if you want
it.  Where the wait lands: on the configfs path printer_func_unbind() runs
with gi->lock held, from gadget_dev_desc_UDC_store() through
unregister_gadget(), and on the driver-core path it runs under
device_lock(&gadget->dev), so a stalled copy holds up that gadget's
configfs operations and that UDC's driver binding, not only the open file,
and both are released as soon as the faulting copy returns.  What bounds
the wait is that the faulting page belongs to the process that holds the
fd, and the same page already stalls every other operation on the device,
because they all take that mutex.  That is written into the comment above
the lock now instead of being left implicit.

While doing the receive side I found a defect the review does not mention
and that is older than this series: printer_func_unbind() frees
dev->current_rx_req but leaves the pointer and dev->current_rx_bytes in
the printer_dev, which configfs keeps for the next bind, so the first read
after a rebind copies from and requeues a freed request.  It is the third
patch.

Rohith Kollalsi's Tested-by was given for v1 and he has since narrowed it
to the test he describes; his follow-up names the unbind race, which is
what the first patch is about.  I have not carried the tag forward.

This is against usb-next 190437dbf86e.  The four patches apply to it with
line offsets only.

Built as 7.4 plus the four patches: gcc 11.4.0, x86_64, KASAN kernel,
USB_CONFIGFS_F_PRINTER=y USB_F_PRINTER=y USB_PRINTER=y USB_DUMMY_HCD=y
TARGET_CORE=y SMP=y NR_CPUS=2.  0 warnings and 0 errors at the default
flags, and 0 warnings at W=1 on f_printer.o.

Four runs on that kernel, on both trees, with dummy_hcd.  The sequences
and the results are below the diffstat of the first and third patches.

1. A stalled copy, to measure the serialisation.  userfaultfd on the
   destination page, with the read issued from a clone(CLONE_VM) thread:
   gadget bound, pool primed, host writes 64 bytes, the read goes into
   the missing page so printer_read() blocks inside copy_to_user(),
   unbind is started from another process, then the fault is resolved.
   With this series the unbind was still blocked after 3 s, waiting for
   the copy, and completed 10 ms after the fault was resolved, and the
   reader returned -ENODEV.  On the base the unbind returned in 100 ms
   with the copy still stalled, and the reader returned -ENODEV only when
   the fault was resolved.  That is the cost of the patch as well as its
   point: the teardown waits as long as the page stalls.  It does not
   show the use-after-free, and neither tree reported KASAN in this
   shape, because printer_read() takes the request off rx_buffers into a
   local before it copies: the base's unbind does not free that request,
   it leaks it while the copy is still writing into it.

2. The dangling receive request.  With this series the run is clean, with
   no KASAN, no BUG and no WARNING, and the read after the rebind returns
   -EAGAIN.  On the base it gives a KASAN slab-use-after-free in
   _copy_to_user() from printer_read+0x387, allocated by
   printer_req_alloc() from printer_func_bind() and freed by kfree() from
   printer_func_unbind().  This is where the use-after-free is shown, and
   it is what 3/4 is for.

3. Unbind with a reader asleep.  Both unbinds complete.  With this series
   the reader returns -ENODEV immediately; on the base it is still asleep
   holding lock_printer_io with the gadget gone.  The limit: dummy_hcd
   cannot produce a UDC without ->pullup and the host enumerated
   normally, so printer_func_disable() ran first on both trees.  The run
   shows the consequence on each tree, not that this series avoids the
   hang on the pullup-less path.  That path is argued from the code, and
   the reset at the top of printer_func_unbind() is what ends the wait
   there.

4. A live SET_INTERFACE, SMP, with the window widened by a test-only
   mdelay(50) in set_interface(): that is instrumentation, not a timing.
   With this series the reader returned -ENODEV inside the window and a
   second open of the device succeeded, so the descriptor is free.  On
   the base the same read never returned and a second open got -EBUSY,
   because the first descriptor stayed wedged in it.  The receive pool
   was empty after the window on both trees.

I do not have printer hardware.


Ibrahim Zein (4):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on
    disable
  usb: gadget: f_printer: clear the receive request that unbind frees
  usb: gadget: f_printer: report the disconnect to pollers

 drivers/usb/gadget/function/f_printer.c | 206 +++++++++++++++++++-----
 1 file changed, 169 insertions(+), 37 deletions(-)

-- 
2.34.1


