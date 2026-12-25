Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230763;
	b=ArajLW82p2pY4xdhD8R9NqHn06FPzfug72mEaUlyFliBkvl+RrJ6gEO5IkW3HfKd8tRm
	 atjpgd/xE4eZu4rgIyRq7lBrLtAWIkCCsZiev0Vf81BYw8jRjpU2Rqn3p2yqO77A04KV2
	 MC572dnak1s2HVsZgyJoj4gYVyDGnUUfpOOBWZz6Cw6Xx9zpUAvKuWBeVmstmvGTBVQlz
	 Ky3i5LT91jBQnRah45EAdPzsTvxMPv4Pd7DQ37o013xt5HaKlGjZEgoXMo84rzYYNSqlA
	 EgCi4Nr6mv03sogm86rsMKINX1Qafdp5kxy+ehiGdiF2c2x1WJIRXMIgffU+8tLkMBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+aQ+9YJbcYq68vqmWcdqwAVOGMkhibeqwAmd31iiDnM=;
	b=ldg7jlGAVznMyvtIYZDk+6hkDMVI8q2znaejBajJpY0oQkmvia9u5ToIGXTpX+LE7xEW
	 JlF6JF59blvqhmgi6U1UNu3WL/D+IwxxPO01zWV/Hn9V1apVZl88kScBMUko3F/U6x0Is
	 57km1om3cVhU3Am3l5K7vH4mQyc4tij7dt6R+PBrKxDDdMVTOTinSdZE44dxAoD7nx4n4
	 wayLJIyxP1o4nqr329t4rjdz5NvMbCkKv5Ml/ha7c3pl496Lm/QJ2GuOg8mJbxPv2nYnE
	 LEey9kOURdG45hs8JyYLvQlGMgUaa6A1vnJti1y8/+TM7hAeuztx8rGq1Vqcb47AfLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgaZoxzL;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343E6606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 20:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgaZoxzL
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7a7d28898so16749145ad.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 12:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230762; x=1798835562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+aQ+9YJbcYq68vqmWcdqwAVOGMkhibeqwAmd31iiDnM=;
        b=rgaZoxzLWSGUOWnh8BBeVe41lxw7hGxyr5HBjKASOPugPK9tWbCL0mLcn0jF2BwUul
         NgD+eKKwsgFdFpKmgIU+xpoe51JmbGNdLCAo0alAOJFyzsawefHusWTKvtAia13USR48
         nsrYNZHKNjgSWyrG2OE0U1RiQdLrCHXZJbvokR95XwgADvy2l7SnvODDpsxCtphHa0Pk
         FX5sRTalFJYRBU5uu2qC8sP6+v7RNkHiKf8UkAdZWewkBlSHkWqI4++VyCiBvwc530aP
         mBd9g+hk4yi51gaBZZOTZrXGts8fPuu2nZ/uCreP+4HjXSZVZqenSinbyjx2n36NQynz
         NunA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230762; x=1798835562;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+aQ+9YJbcYq68vqmWcdqwAVOGMkhibeqwAmd31iiDnM=;
        b=E7QIyKz2L+SBmZL4MMP0GlBOnEIKAbhFFumf3Aa9TrOsqVxjEzgw1F/D0TtbVFuWxy
         O8sUJfqt7F65BI9eH9IFc2WZ/0GDzOE0Vvec+YZKdmImZClyJYEJ+njVlcqbJYlhwvUf
         r4gOgc0lNaCHn25k6KKnwznc5+Eo1NjABWjwFUn0tAedJPFK/KkmMjvFfBdnUIfnxS5a
         82U14oAFgwffFWecLxhQp8VyLYz4a++AhjFM6ENCguYFsPRn0+6gtVBzBlKIIp+A/VVv
         u598+DMxEHqe1RTig4vlvTNox+RwD/3JfLIQ6kBNCeRxa1N9RJspShxBiV7fDiY/KEop
         3j+w==
X-Forwarded-Encrypted: i=1; AL+hErEZzYAUH5SN+KN+//DZhre9aPMPiW98X48Ee4X2t9/NViaOSJlxRH9DsnjlKHnETSBmM0K0gNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRG2YuuTtsi/DxpHbqtz4xomDMAywn2faIkCG1dl+ZFR9hmXlp
	RZ2Fl9YJAJUkMCBf8smiBwHx/giitqqUeutPKxXe11lMZIZTuVOw6X4abuLcr4atye5z
X-Gm-Gg: AZFdTZcVRUpCOA/wlH11sGFJt6k8yRlNSIPQMTuX1sCdE/YoWPPyJezNBzEt8mVHHo+
	YUGlZwYVqc92HjMhq1kmM/FW+TkarQyGHCdd0gb/RADeDUTjgaP8wnfGPwzXG4GArGOdAQkrYgN
	sGEJdoSN4yOFvZfl4rexseenyWI1cg7ahv+8qcIGjhtqzDw831DP17p3+7Ui+7MPZ+ziS5tTFs6
	ykEXv64vY3vrhxtG4e2uDFBZy6SZ6KYcL5BQlmCouNh8488ZjBTJTc5ex8g9o0ginEt+ZM9rBl5
	mH0vvHGumI5qAjJHtuDfINCJpaA27TguQWuh0aY23QkTzHTWLxEgEoLP0hUf2dn1JG/16ymBJTF
	a+J+i50FThi/zKerWKi7Y8jDlOpSWqdrjJqUWfx2l6AIRcvTM1MTR2rk1oJVZiZ7f4OkoDPyMad
	TXL5r28TqhPE5SL79pd43rYp+mnZySmqvJbDx3zh2NHGwYiL1iydpkHFLyJ0wqw7rH3rxy9rMs2
	Q57ElthBrOAtc2ECiyS/Jop/bbASB3K1HJbu4c24+uz//uAxVC+uYSCQFzJJUJVCegIq57+9lVD
	djD1IBig0mzCpRbwXIvE5us1YjoC8tWmpdnLZow6r5xoe7A=
X-Received: by 2002:a17:903:37c6:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f772161ed3mr112510285ad.56.1798230762366;
        Fri, 25 Dec 2026 12:32:42 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm137502355ad.60.2026.12.25.12.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:32:42 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v5 0/4] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Fri, 25 Dec 2026 22:32:41 +0200
Message-ID: <1798230761.5755-1-zeroxjacks@gmail.com>
In-Reply-To: <1798228699.3530-1-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com>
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

This replaces v4.  The two fixes keep their shape: the transmit request
still goes back on tx_reqs and the receive request still goes back on
rx_reqs.  What changed is what serialises teardown against the file
operations, because the review of v2 was right about that.

Changes in v5:
- 1/4: the waits end when the interface is gone for good, not when
  dev->interface is -1, because a live SET_INTERFACE takes the interface
  down and brings it back inside set_interface() and must not end a
  wait.  That came out of the review of 1/4: a wait that ended there
  reports a disconnect on a device that never went away.  The same
  patch queues the receive requests again once set_interface() has
  re-enabled the endpoints, which nothing did before; without that, a
  host write that lands right after a reconfiguration is lost.  Both
  were measured on a two-CPU guest, with the window widened by
  instrumentation; the note below 1/4's diffstat has the sequence and
  the numbers.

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
and fixed.  I used WRITE_ONCE() rather than taking dev->lock in
set_interface(): the store only publishes the number, and a file operation
that races with it either reads -1 and gets -ENODEV or reads the number.
Every other access is made with dev->lock held.

The review of 2/2 said the requeue after the wait on rx_wait is dead code.
Correct: that wait is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL while current_rx_bytes is not, so there is
never a request in the local at that point.  It is gone.  The commit
message also no longer claims that unbind misses dev->current_rx_req,
which it does free.

The one point I have not fixed is the Medium.  The wait is real:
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

This is against usb-next 190437dbf86e.  It is built against Linux 7.4
with gcc 11.4 on x86_64, in an allmod-style configuration with
USB_CONFIGFS_F_PRINTER=y: 0 warnings and 0 errors at the default flags,
and 0 warnings at W=1.  It has also been run on dummy_hcd with KASAN; the
sequences and the results are below the diffstat of the first and third
patches.  I do not have printer hardware.


Ibrahim Zein (4):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on
    disable
  usb: gadget: f_printer: clear the receive request that unbind frees
  usb: gadget: f_printer: report the disconnect to pollers

 drivers/usb/gadget/function/f_printer.c | 196 ++++++++++++++++++------
 1 file changed, 149 insertions(+), 47 deletions(-)

-- 
2.34.1


