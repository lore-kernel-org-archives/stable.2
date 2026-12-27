Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412202;
	b=OVntiSiNINj4ibHV+LGV6KzEzcN46yrengZLt1tSUeGNzFVDK1c5iJ4r4GkXsH5nrT5J
	 TyylYcPZ1HklygoFX24N6YnH3yFJq3YpJp5FRRU8Fk1M3w3RW7sS9ov4DCmXXB8e3silg
	 CfnD+ymc2PPWXW0c8qGwLY8KNtAXE0yeAfUovpWRpQ/Ml3/P+NNl8bDT9nFXt7IVRIEmH
	 piazX/0Awd2eKCosigMVUihfvVHLOexFOBFm4fbQqHp+iMU9bti2ZMiW8NSbmDVvLLN/E
	 iQLZODfeHGhb8PGGIgBMEHerhIy3OgJZiL0OyUCaouU0E4Tim1OaJhvbhfSlhIvLHAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Rra9Wtjg3Z3sSNqn6xHC7SGC7u4Sbip2VZnwnQ9O4V4=;
	b=eVmu47BpIsXMdKZu6Bf/s0HeCaCeRG9RIoQ3tVa3IWfkPsj0t2gwYBUvVDLaRIC9/UqY
	 c5qyFj8tbLn4u3vQ0ke6j1uVfXP3q4Vet0kfT8jCgJAGWk/ePChXJJx+oOQSwXETU5p9w
	 6avS30GcTEB2rwJi2vsJHODuWOWTUluwFJcbM/sje7+qDvRh2uDHZtWaSUh8wUhrYzD+N
	 koAEVJ3NEOZIjwENHfffkOIC2EYuy8X88M6QIa/NvQW4C6jZ+54lwFwVNHOK5a6p7hsLm
	 fnsMSbo2NhyMHhw7tXvs9v9l5FD4UfusP6YrJQL0l/4DbZbHBpE8w7Bqd1Bq30jgxtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7PSExRS;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B214D606A683
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B214D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7PSExRS
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f720af013eso29942425ad.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 14:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412201; x=1799017001; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rra9Wtjg3Z3sSNqn6xHC7SGC7u4Sbip2VZnwnQ9O4V4=;
        b=s7PSExRSd77M5rn9wyNXsFciQ/wHvyY2KOlrdRX6m8fjALIa1MC9E627us2/3+hGtz
         osNQ/e/83ZlS8It/dgBQ+eXc7LXZOuYVgZNlNkoI8NjLIXVZqOmixJ4Hqqvfkh5+Ixvg
         zDuwQC/SxD/7yb5MvlO3gqf5XIdX4VjFTv38+QYBMGnNSU5EB+K9Wz5n1nGv3Kn4XvUL
         Pvt8WoDj9a9FwROiiIjVXuh/x8sVbpC7b0ov1+mChcjErzRdirgCiIv4txk3KNS3tvPx
         ST0eN6KOBhQpz/P7EuHojkkDuTUDEmyy2tdy1QZxde6/nP6eY52GNNqvWx38qi/n2wc8
         cc5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412201; x=1799017001;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rra9Wtjg3Z3sSNqn6xHC7SGC7u4Sbip2VZnwnQ9O4V4=;
        b=j9uhhPlnZtn0vMY9g+UTZK/nbh9maPuEkJKgrk+Cg3RxSwU40RLcTY59S+56cSMKXp
         bMe1inW1w1hurDv5amJtSEeV/GEd6DElCwcA9a3Cv9RADZI4foNM8Y7VGlAKb9OLK6MT
         BiNafPR5S9YGQ3Nv3gVQ2W50waKHTsiaFCz81jNS43mBZ3OuBjqhSTRB5VgQMEqODl2K
         9eDIWZ9ojIjft1g6hbW6y6raJdgGI5CbayEQLZv/+LdulqjtHwdJXIfey68L/ll2I54m
         FdjtChcfjtVIEGwsb4lc6KePaOKIzNiuwgJ9bQm8C0740waAJyc4kSVp+GjBIBNHH97f
         cSHA==
X-Forwarded-Encrypted: i=1; AL+hErFZkydG6C1Ds/jLJ4gqF08NvmJKRwr0/fecDTTIupeGsFPo+Q60TShgLwuIM+ANeYol4GAL954=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnlpkGS9q+XxlDjTdS+SE90LtAOeoDD676c3hdI7Ky7FMmkVqv
	1MMpJs9NSkcPvuQbCK0bTr6odF/ysolHL3pV5fA2jNRHWgy1WkUvAio=
X-Gm-Gg: AZFdTZfHTqyFyo4o6auefXAoaCqUCLW1/E2lpvHP+S5hEUsq2VO4xZKDhH4I8gB/Y4i
	nsUA7yWUiJV0KevG8Ldzcs+Iz/9hDYjSTdzOJVzvknApQdbMu7j4K/y8kBXT8n5LutCdiWcyJs/
	o/ZwG9C4IZBvizRDMhtNIwpsF45OriirwJCv5baSzgWwm1RlVHEto5LugS4gUZ42s1bYvOksr/L
	IJO+7qNG3KTAVyWBWaLm7BCVL0KM6r2tG7/61QzXo2lLCd2XuWNFTWSt4VQBoYdyGCJ7d8hqpMo
	hnwj2jtAssRzOTqCRFuK3GItT6XmtadmiicARUbLEfvzy30Ov30yh2y3anX3M3B519G78QzyoQG
	6pWUuShOFazV5/dTpJRTySGK9UUT15fYlg79WEjVVfOtYzVWABDMTI1X8+9TKo8/kFvHetnFHDd
	rYQcI0m5+SrLeDSb77X1NIk8Gs6aFsEKysqJh9cgo2Y10ZnzTz/wEfYPkEMKrrzU0oV+p3EOdIf
	JpEZo8tJSRXa6pnd+eupsnaS03PXVUXHuEUZ8tGKPY9ciOttBEnGOlKvhvPnIxiVpOC93u+bIop
	/+6kXpTUeuacy3Ji3SPg76w+CAkIF6f7+dJXPVo8pNQJ/cI=
X-Received: by 2002:a17:903:1a4e:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f77210f67bmr127563035ad.23.1798412200935;
        Sun, 27 Dec 2026 14:56:40 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm90614785ad.71.2026.12.27.14.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:56:40 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject:
 [PATCH v10 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Mon, 28 Dec 2026 00:56:38 +0200
Message-ID: <179841219813.1023.18292452997374925008@gmail.com>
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

printer_poll() tests dev->interface before it registers with poll_wait(),
and the status it returns after that is built from the lists alone.  If
the interface goes away in between, with dev->lock dropped, this call
returns EPOLLOUT or EPOLLIN for a device that is gone, and the write or
read that follows fails with -ENODEV.  Test dev->interface again under
dev->lock before returning the status, so that this call reports the
disconnect the way the first test does.

This does not change what a caller that is already asleep in poll(2)
sees.  The endpoint disable completes the queued requests with
-ESHUTDOWN, rx_complete() wakes the queue, and the next call to
printer_poll() catches the disconnect at its first test.  What changes
is the status of the call that was running when the interface went away.

Use wake_up_interruptible_all() for the wakes as well.  The fd can be
duplicated and added to more than one epoll instance with
EPOLLEXCLUSIVE, and wake_up_interruptible() passes nr_exclusive = 1, so
__wake_up_common() stops after the first exclusive waiter and leaves the
other epoll instances asleep on a device that is gone.  That covers the
two wakes printer_reset_interface() does and the two the read side does
when it puts data back for another call.

Fixes: 7f2ca14d2f9b ("usb: gadget: function: printer: Interface is disabled and returns error")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
drivers/usb/gadget/function/f_printer.c | 38 +++++++++++++++++++++-----

Runtime, on this text: none.  A live SET_INTERFACE(alt 0) sent from the
host side through usbfs, with a poller asleep in poll(2) and a reader
asleep in read(), was run on the v9 text: the poller was woken by the
reconfiguration, re-tested after set_interface() had stored the interface
back up, and returned 0 with no revents, then went back to sleep.  The
window this patch closes was not forced, and it was not retried on this
text.
 drivers/usb/gadget/function/f_printer.c | 39 ++++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -639,7 +639,7 @@
 			 * The mutex is no longer held across the copy, so
 			 * another call can be asleep for this data: wake it.
 			 */
-			wake_up_interruptible(&dev->rx_wait);
+			wake_up_interruptible_all(&dev->rx_wait);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
 			kfree(kbuf);
@@ -667,7 +667,7 @@
 	dev->current_rx_req = current_rx_req;
 	dev->current_rx_bytes = current_rx_bytes;
 	dev->current_rx_buf = current_rx_buf;
-	wake_up_interruptible(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
 
 	spin_unlock_irqrestore(&dev->lock, flags);
 	mutex_unlock(&dev->lock_printer_io);
@@ -910,12 +910,27 @@
 
 	spin_lock_irqsave(&dev->lock, flags);
 
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
-
-	if (likely(dev->current_rx_bytes) ||
-			likely(!list_empty(&dev->rx_buffers)))
-		status |= EPOLLIN | EPOLLRDNORM;
+	/*
+	 * The interface can go away between the test above and this point,
+	 * with dev->lock dropped, so the status built here can describe a
+	 * device that is gone.  Test it again and report the disconnect the
+	 * way the test above does.  A caller that is already asleep in
+	 * poll(2) is not helped by this: the endpoint disable completes the
+	 * queued requests with -ESHUTDOWN, rx_complete() wakes the queue, and
+	 * its next call catches the disconnect at the first test.  What this
+	 * changes is the status of the call that was running when the
+	 * interface went away.
+	 */
+	if (READ_ONCE(dev->interface) < 0) {
+		status = EPOLLERR | EPOLLHUP;
+	} else {
+		if (likely(!list_empty(&dev->tx_reqs)))
+			status |= EPOLLOUT | EPOLLWRNORM;
+
+		if (likely(dev->current_rx_bytes) ||
+				likely(!list_empty(&dev->rx_buffers)))
+			status |= EPOLLIN | EPOLLRDNORM;
+	}
 
 	spin_unlock_irqrestore(&dev->lock, flags);
 
@@ -1063,9 +1078,13 @@
 	 * run.  Wake them even when the interface was already down: a
 	 * SET_INTERFACE that could not bring it back leaves it down with a
 	 * waiter asleep, and that waiter still has to leave.
+	 *
+	 * The fd can be in more than one epoll instance registered with
+	 * EPOLLEXCLUSIVE, and a plain wake_up_interruptible() stops after
+	 * the first exclusive waiter, so wake every waiter.
 	 */
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 static void printer_reset_interface(struct printer_dev *dev)

-- 
2.43.0
