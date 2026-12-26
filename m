Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246579;
	b=3rnYnaFV7RYL4Y9r2JoAp/xOnxLJWp3z30Hlz6y0hpz6Xk56HxRSMM/1chJoAbx2TASE
	 cdFg8QtN+AWPQL4zDCBLxBzc5JEgfOQZzevPDqmaYq8LHPgaa3SPyDn0CsSeBocyYNGuH
	 NTQRHmQZQEoGX13JU/SKobhX5MaRZcks4lW2MAZKIwptPYfmbBVpuCx+8LkZdpmcu9boj
	 s1Cfff/xC9XwLIGAmN8S4VbAaMf5MxhP1QfsLo789deaRL98+liQ3B9F62N1t/wz8UMGe
	 EYLeXLWexaxB6f2JRpHRZy3hYgFLUNKxhveoC1yN/mCaMiA5huLOSMw03PC5kteqaKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2ikydv7A/I8CFWRkxJ4DfHMIYOqe/vNnYgnanwJqLMI=;
	b=1d8eqznujKQ0Y+ek0Gm980Mdtk9wFdHIbud59Iwo5Axc3tBeRNGafp0B58rkIF/7ZH9X
	 fowUuMrsrZGmSSJ8vNLje0rBZHxjttfGpq2nl0Y7CgaEOkBGkipKMaUlJy5QnM8K3kLsi
	 Apgns+HeGNUgNORE7rsezm31osBRKu2w1/ayzRjm/98ZuB7TQccN7y/JHniSYQC/cYdRR
	 82Cf+lBj/Plv/Thjz+EDmPqdEveQzVhkdFjwve8Lz6RiiDaquANIgy8BVzNRlbHk8d2IN
	 iku+wv+55Sn8G+WeSGqKAq9ex1yY4A0idGDTizbfy13pjNixtxNigsHyslC6hJ8XSTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AyTJGvqe;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79BF606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AyTJGvqe
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso6893457eec.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798246578; x=1798851378; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ikydv7A/I8CFWRkxJ4DfHMIYOqe/vNnYgnanwJqLMI=;
        b=AyTJGvqez5RiT/A3SpmxbBSwGN/tdzTEpexV3Hz+KoKJy4bqcgEDLguE9AWcgOP02b
         RIUpCBPTuQH6K9fuZOyOTiUOZ+fzdtb01kCnrGPKBVBVgVl6IY/0N182XIphGkn88v73
         rRhq9cm2bs3y1ixMf4IlbZZhU0UlYj9k7XL/3Rqh9u7u0n+xKMciBspSrfh4KaObcV29
         wZUR4hlE56jXzoErwfJoPEIVAvj8/+Mj19gtqRLDpMR9eAiE7QK7BVWO+k9b1FDdjCiD
         EBVB60ZBZljK3/IDlsukgWkM86fcqm8vXgu5WdbtFPTIwRrmW0JtERc5DMszzG+MMQAT
         0VTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798246578; x=1798851378;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ikydv7A/I8CFWRkxJ4DfHMIYOqe/vNnYgnanwJqLMI=;
        b=NYbxZszQJzCFhvSVQ/M4Gw+YB6RCF6GpeCR40rt6RfyJaMblp9Y3gp3E+LDxMKWjM6
         js0+8o+PMg5NrvTNNPgnZRF5mUNAUO/BFaa77XMfAe/XRiplrFfjvqg6uiBkiTte+RLE
         e/W2Dcs8KdhdMQ8nwIMnsa9SHBLw33oXW3BXFtJxYgTBSRAN0Gz+IXREAmVVWlIsG7iQ
         zXlCPx52+T6j3ujV7uWOSvRW5mrt6H8zIfZrXsfQrWGqE2/ZUk9dT3cvlXKmdK8WNkB2
         OhDq/V6cy1sGqiXKwetaNmBzBt3Mrsk5rsZGU+nw7QmE3XKjNbf57vYLDBTzuuttMa/Z
         RvGg==
X-Forwarded-Encrypted: i=1; AL+hErGpXhX0GU7jiov2NDuCPwG30BCyvQMQCkkqCcrSlcaz7V98kHxT39+6tbVsJ+4bGZXRNNhUIJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtGyq4OZct9TLSimbFvcSm++u0tix2Q3QcdAzw8YqhkAqVGPWX
	Ah2DJTxuh60LyUE0bw7yj7Fj885g79mH8vFGHjcqb8G8o/8JdM+a//Q04cEIaYNjyAje
X-Gm-Gg: AZFdTZe4+0dHAfJqQX2x/9YNqh09bz3CQV34bNSQP40Sg+lDPJ9x/vK8QwCBXvpu0tg
	+UZRTNQ1nPgKtG3qH9nFU3/XW+t0v8Iq42UzxnIqia72ba7u8Qz0pNla2dR3cvE3plkrJgjOTfp
	8ntaTtZL7aMNI70p3xgy1hoSiod0daVoseraWegLH28/M+VQh4No+4CIRvOny51Y+UnXYMZq6a7
	VPv90L3NE3KSUzqooxN+woUOHrXdwmdJQaz900+ppZpMXW2MNwSlzq95QfBX14VFyUJk8fjFhTP
	uTwUYf3qRKdMECQtb64S2JR9pQyEMpgBvaGnPnBapMTJdyx6MSWMa+J8rmk40dUqCu9eNy/Z+6A
	XtYLlgNeYFxe4oGkPvCprZ//OwBoWR8+HOpb46t5UXS436lK4cZUC6D1T2SmxbpJn7Mb2qpckcX
	0IOyulk96wcOdJcEDXQgWWWxi+jDwS/oI6HFDyk3gTzpzcbgSUPJx2uVKgJSBsMGp4Rbm0HGSB/
	Y4N/sOEHJ+b+HkHEwWqE/p/mAKCFiuuc37VceCGycAitoUsW+dK9zYgQ6ChmIx5368JarxXfQWG
	hDCiGzppOvOVtsi9rxr0Jy1uK+nrJDsY7hI1E2tjmARcsA==
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr17810876eec.28.1798246577794;
        Fri, 25 Dec 2026 16:56:17 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm34369143eec.16.2026.12.25.16.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:56:17 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v6 0/4] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Sat, 26 Dec 2026 02:56:16 +0200
Message-ID: <1798246576.2665-1-zeroxjacks@gmail.com>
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

This replaces v5.  It is smaller.  The interface_gone flag and the
set_interface() requeue are gone, and what is left is the two defects the
series is about: the requests that are lost when the interface goes away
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

 drivers/usb/gadget/function/f_printer.c | 187 ++++++++++++++++++------
 1 file changed, 144 insertions(+), 43 deletions(-)

-- 
2.34.1


