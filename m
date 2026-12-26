Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308653;
	b=PYmFvXjiEhFbWZiLPt59LjseRTA2AjXRwPQMFPUbnuEQHQREyjbAxS5NmVcPtGSSOse8
	 gRBaffI2fpgPo5y6SrB6jE7Q0ikcvocYWA3azp0GLTAJ6z+GCZMkmFVP51vQVsCXk4BrF
	 9PaLFncFZFAng61f+qlDif9wwcaIjN62rJ38aL6M02bnhQG+gyeDVNEXa6NU1E/B9Jn0l
	 XXaEaeo15QvN58uaEok3J80n0ClNIua29U9ZB9HZPPk3kQ08f9g2U8gW5HBUeKx/AoUlw
	 ij3Yr9ALnQG0hSyeVKpWtQwbbqvX1n+V3G4Uiddtv9b9bjMmz+0LDm9YsiiLkO2YV1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dMhH91f2Q//QLyJsy/Xnyis/NwtmOgO41EVuLiWaQp4=;
	b=1tw2cEW12ZhFF1ko0XlnC5Hn2BYGUjcd6qbhb5ANoCDDbb1BHKXja4ABCwQ4/uL04tIT
	 Ooqa90I8HFkFLkOPhxhQvtNWYRmjkSp2lsWtgSbSEjzE7sqK57RewOfj50JTwNHefujsd
	 FcBtgnCh3WFP7umfkVsoo7x7xtWxdUla9xSq2upGmIUTno1ud8ceR0x1aTg0b7o/6o4rr
	 PNyVSbGdG5pfp2laswn4qsXnQhfp9T22o0rQEj5XUZy2QQzJtdxzHdeRNghnkJTM2wCAD
	 KQWYcfOZLsmBD0irO9vSL/RPwoHWCreDyVW2PWrdjemI9s3jmxtjPdBLqMA2Mnmzb5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0o5/zhaf";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2077B606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2077B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o5/zhaf
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7607efdb3so36816815ad.3
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 10:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308651; x=1798913451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dMhH91f2Q//QLyJsy/Xnyis/NwtmOgO41EVuLiWaQp4=;
        b=0o5/zhafxAUjX66onPcwx93/5+7QJTXLp6mrBl+RG1eeFTkrIi+igmTVwnJgEIIL1d
         WkutIZqD1eNGsgpmejknN51oU7zHvKF7joBlnN95ea44zeGRvQBao3CGGQam92Ab7TkD
         BVzJGAZx26krXIDD4TdIZODQmfgPjopvVD7r1Ab3C/0oHwDmO1QZ5bh4bOW1oraunnvm
         ggn7D8A2rO/lIck6RCLtxjkBxO3o/DgWWEfJKx+0B3KV4nrvB4MHbsl4eih0FkFbJII5
         jlv7EdQ3ezEXCaOAYKoifEZlXZSJeGDnZG4pTDUr15MwsT9K/H4ICIskbj96+vu0oLqZ
         m6LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308651; x=1798913451;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dMhH91f2Q//QLyJsy/Xnyis/NwtmOgO41EVuLiWaQp4=;
        b=nyGcOgyTWlZM12hEoJc2kkIiOTjvrmgtH9zqhkFQie58Ut14q+h25a3QZWPLKzKEZa
         Tuni7kJn1/Uq8QD/Fc9ecBxbKSYqqKCGCnEPB8uro+YlUiYVG1dLVOmRN1A+7It/asHK
         pXBAgK+a2b2S3procEO1Prupj/A7ClJdhA2rnHQrpjhuoQ9O/tHjnI0g0q6xMKufCVsq
         faNdFKbXWiXxpY8rMLgicT4jv+m1OXxaCq8opZCAN3+4iB29GllhkfFrJ5omT1FNISim
         NThOAzwIHH96egFIz54CSykE5vO1vP572tl3Ldw9bm8n2eTku4FYZ1l8pgrPDbadjxJ1
         Tmsg==
X-Forwarded-Encrypted: i=1; AL+hErH5Gh4ZNGgn/Nq/w8RA7lA0OUdwIX0JMcQ4R/I/1Lq6oMGK0mbokVJsNvYJR29WZ1ewtfZIlcY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmq+7HV5iGb6JBnGSbRtuVYuF9s4QObwULXo8y6/+UBC1w+k4E
	LdcQEJccvXf7n9PgW9LfgyqGRNSebaiuagJ8US2mtsRiHMW1k4azyDyvKKe7FpRtEro3
X-Gm-Gg: AZFdTZfJKqHt2Y+Xq3ZpnCY6PuINEeSAmp7JNxpvMDTi3lowoHLEh5rqQYBYw1FHI+2
	V3RgWo3ZUmYAPGou0YgzaijBLfSs0RAYt+cHhDqPWT535ZcG5lcvQzf8Unf1F/UFq2mJ1NG6OiB
	dkAnDYdf5f/egr7pFw26bSpyyRibzR/5vS5yBCjvR8hbVpDPq8gZf6j27ap5slkdVycDvVag0S8
	9qrpRGXuZFggSATJFx+YkynVqUE2pumQX4VnxqjnZm8HFRGodBjyw0SnmcHtXmHOudcUa2xQe7/
	fKxG5jsjN4ksZLTd9JOfpophC7b6bZVg5eUQC7ZkhNr7YqDFk+FjQSjSTZVwQcAlQPM4IzRzCcc
	USRnuyZFJ5PmEbIXO3QZauoZsdCfHrbtHyRrc9wfM6QqXF+8jC+hCuR0aRJumNUw3zrtrUV+jhl
	cR7Y6eUHr3wAVOVYWsaEGZWP6ylay7e3lreb99XYiKfKTCp5iLhMEDoV8rcMruhpFo6HhU8oKRY
	H7QCioOersQgblTcEGvfC32IacbWca/x5A/LZSUtjWj/QwUIvC2bhRyr1JRpT5nJLBgv2ad3m3h
	hJFs46N6XIhdu4yBPJ0mx5OZlNwbOTDI5Wl/qOjWP6KOGqoMzPJy0PXS4dwKwUiZtEuFC9kUCZA
	pzkThS6A9e/x28dh1bXeCaLburxGmHff+MZQ4bKf9VviztvwemeTy
X-Received: by 2002:a17:902:eccf:b0:2f7:6094:2dbd with SMTP id d9443c01a7336-2f772325e00mr128232815ad.23.1798308651038;
        Sat, 26 Dec 2026 10:10:51 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-249-160-205.us-west-2.compute.amazonaws.com. [44.249.160.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm121701815ad.74.2026.12.26.10.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:10:50 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v9 0/4] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Sat, 26 Dec 2026 20:10:50 +0200
Message-ID: <1798308650.3353-0-cover@gmail.com>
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

This replaces v8.  One change separates this text from the v9 text that was
built and run: 1/4 re-reads dev->interface_gen before the write side's retry.
It is one statement in a branch no run exercised, it changes no type and no
declaration, and the build and the runs below were made before it.

v8 did not build: its 1/4 still carried the
interface_gone field and the two-argument printer_reset_interface() calls
from an earlier version, it still requeued the receive requests from
set_interface(), and it never took the interface down in
printer_func_unbind().  The text below is that patch rebuilt to match this
description, and the build is at the end of this letter.

Changes in v9:
- 1/4: rebuilt against the description above.  interface_gone and the
  two-argument printer_reset_interface() calls are gone, so the file
  compiles; set_interface() no longer requeues receive requests, and
  printer_func_unbind() takes the interface down before it takes
  lock_printer_io.
- 1/4: dev->interface_gen is bumped when the interface goes down and both
  waits include it in their condition.  Without it a waiter that the reset
  woke can run after set_interface() has brought the interface back, find
  the data or the free list still empty, and sleep again inside
  wait_event_interruptible() without ever reaching the retry, which is the
  hang this series is supposed to end.
- 1/4: the return of wait_event_interruptible() is checked in both file
  operations.  The retry this patch adds is where a signal would otherwise
  spin with lock_printer_io held; a signal now ends the call with
  -ERESTARTSYS.
- 1/4: the paragraph that left the receive-side lost request for a separate
  change is gone, because 2/4 is that change.
- 4/4: the second interface test reads dev->interface with READ_ONCE() and
  its comment now says what the commit message says, that a caller already
  asleep in poll(2) is not helped by that test.
- 1/4: the write side re-reads dev->interface_gen before it goes back to
  wait, so a live SET_INTERFACE cannot leave a blocked write spinning with
  lock_printer_io held.
- 2/4 and 3/4 are unchanged from v8.

What v8 changed, for reference: both waits go back and wait again when a
live SET_INTERFACE ends them with nothing to do, instead of falling out of
the loop.  The writer waits for a free request, and the reader starts over
from setup_rx_reqs(), because the reset returns every receive request to
rx_reqs and nothing else queues them on the endpoint.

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

Build, run on the v9 text before the re-read in 1/4: usb-next 190437dbf86e,
x86_64, gcc 11.4.0, make defconfig plus CONFIG_USB_GADGET, CONFIG_USB_CONFIGFS,
CONFIG_USB_F_PRINTER and CONFIG_USB_DUMMY_HCD.  With the four patches applied
in order, make drivers/usb/gadget/function/f_printer.o exits 0 with no
warnings.  That build has not been repeated on this text.  The same command on
the 1/4 that v8 sent fails:

  drivers/usb/gadget/function/f_printer.c:977:9: error: too many arguments to function 'printer_reset_interface'
  drivers/usb/gadget/function/f_printer.c:981:17: error: too many arguments to function 'printer_reset_interface'
  drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'

The runtime notes at the end of 1/4, 2/4, 3/4 and 4/4 are the runs made on
the v9 text before that change, on usb-next 190437dbf86e, with a KASAN kernel
booted under QEMU on dummy_hcd and usblp bound to the host side.  The build of
that kernel used CONFIG_DEBUG_INFO_NONE and CONFIG_KASAN_OUTLINE so that the
image links on the build host, so a report from it is symbolised from
kallsyms rather than from DWARF.  What those runs show: unbind waits for a
copy stalled in copy_to_user() and completes 28 ms after the fault is
resolved while the reader returns -ENODEV; a reader asleep in read() returns
-ENODEV 17 ms after the unbind starts and the unbind completes in 56 ms; the
receive-side sequence ends with the request accounted for, no KASAN and a
clean rebind; and a live SET_INTERFACE ends a blocked read by letting it wait
again, not by failing it, with the data written afterwards returned to the
caller.  What they do not show: the interleaving 4/4 is about, where a poll
call reads the interface as up and then finds it down, was not forced; no run
had a writer asleep in write(), so the write side's retry is not exercised,
and neither is the re-read this text adds to it; and the base was run here on
the same commit, config and init with the four patches reversed: there a read
asleep in read() never returned and the run had to be killed at 78 s, and an
unbind during a stalled copy_to_user() completed 45 ms after it started with
the copy still stalled, where the patched text blocks until the fault is
resolved and then completes 28 ms later.

The four v7 runs are kept below the diffstat of the first and third patches,
and 1/4 and 3/4 label them as v7.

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

 drivers/usb/gadget/function/f_printer.c | 245 +++++++++++++++++++++++++++-----
 1 file changed, 208 insertions(+), 37 deletions(-)

-- 
2.34.1

