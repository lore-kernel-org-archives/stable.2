Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308654;
	b=vz3CU9DNaPWwzvQUucDd7DT2AxPtX8B1oAQt/IR93BWBiqI2+XBLhs3xkqNBm5J4X6ng
	 BkLMS7WJRB3hzwZOBhrtMGHZ96KvJOKEJXNK6xBvgWphpyqAfbcMHKcaDfmZ3N2/L5j/E
	 oy0E180F3N9TNA2VhjTZsnIdxYBJSrSsW00chO9c19psV0VAKE2Kt6K7L5/oP7wZv98qM
	 tS7U2KaYlvC6/MOWEmnVlJat2I5+YObokCHS36VUjUtcIR+kc9oQzpQ0h+VnTr/BQYkD3
	 5ia8CBBJ+wDoNEdrLoInzSiOQDJQdv7wi3h/gQgy6STLlLERR435ZKtfIy7/4WABKvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cDVNhez+2S6EHC2TDfhZKDiM/8yglpAFBFH1+mvTbpY=;
	b=O7hhH140a1M9Tr9ZahSmTHjF0qVSXZX5xql9AtdTlAt7vNR/4C2VdR/u2tFMl3qQFt0G
	 BchzDerPRMXZF4a7R2rWCQJYK1iDbg8gcaKr58WSxtN+HW52o5hZxgbH0cnv7xVdRyB74
	 bm2Fee/LposOfLNKzPuUBWPs+abZ/9e0JaWFo6ZxdIZcW+TtAdfZ+r58Qm9blh3ROCJM5
	 E02254Q/iDozbBgdEAly+FeFPRu1XELm0IAGA4WP53G8lHSDY5uN5crI52jMgU4fLRgFW
	 wCKdPD0zMcXGqQQ86N4svqZZDJIHgVSnAf1wRP7q7zFji6xjxJAErP42dB9uAiK0MYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfw5rQf;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE85B606A33A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE85B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfw5rQf
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f717c96531so25109445ad.3
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 10:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308653; x=1798913453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cDVNhez+2S6EHC2TDfhZKDiM/8yglpAFBFH1+mvTbpY=;
        b=UGfw5rQft73ZIn4MQwGzISfjRTHM8VncOQJS9/Nlw30demW2HF8zB12TKqXZLjcx9N
         W+BCJtEzzGoe5ilBmz4bYAjvekXMpfAsUgUNw09XkN5vdeUo5wWwiS2pzP1+1Ut4Kk08
         JCKRu6edq217bhbU8JAGddTHNbAEBUYzIwnOpdG3HL+a8Yf86gBGg35rery0k0TR4C+M
         u4QGAnhr/ZvT4CyRJ9xhPABH3d4sTjZ0XlTUCd/+XLb7RinsLnYihfAp2HvkGdccETeI
         JhBiU40FDzhZis97VHbrUNylX+GqYV+Pnobf+dkJqG7P1HpMaRmsNFb6CGBmVmuvSXT1
         ccKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308653; x=1798913453;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDVNhez+2S6EHC2TDfhZKDiM/8yglpAFBFH1+mvTbpY=;
        b=Pt8szzEOuxJTULQfTg2vW9YL+b+cmIcrob+yIBXSWWh6mGby0EZuzdN/26Y8yE+2I2
         2TuDqUwlDLvv6Dm8FltOleigSBbunuD4ZR+UOc90ETRvnEosMU/2xvSYpMMzQk+CC8Np
         1PFj8SyO59f9zTt0V5ZCSkCsjSq4TEFG7iUddxwC2PmdBThpmCr30QehWxpHtXymCeiz
         g3iXb13HP9IclklV7HoeQ8nhJD1nGg6rF4DKfx1EaR+obPjx5vu1jB4Au1TuH86nnkz9
         PsIY/YRQ2jhGUsC52taa4qijZ0cvHeN5wA/qA7Cq1ew5zvdNlUEn0lWJ+jwAoL02qMpQ
         fCYg==
X-Forwarded-Encrypted: i=1; AL+hErHeECsXkzZ0tTAldrji66uTNm2Aj4RBtPQsGQDCqjPv39MFTRhWQbxt4bV25PCYDgusK0NSiZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu7vHlFdiXKkVwvDJ6Lr/3gWcYcF5kOtAoLCn6zm27bQHkrVb/
	rFmW3ZyiL46QdzA9cB7OuxZJKiIhtgJAKq7hkUfTVdDFViE4OjelMiE=
X-Gm-Gg: AZFdTZcsgfMyFqawd51fVzWvF8b/+eS+oqI2MDA8cfU9jvmaXqmV1jyuajvRHGkEwHd
	OgPu0zKexkk0v4AaylpJE0r8ejXg/hb+bBjAtgoRkq4z0EEDZC+ASIHlDJh2gg/dQN9vPiSz1Wm
	4ZnX1JFHExDziXncM8ABF/X18hFSzLGHWQ9AQZPWd+jzxClf1U0qYnCD7Kn3hoXqrmYi/CKkR/e
	xmjMXvC87Xyeqf7TKVuAmythucho2HBq9HNBDXegaf1l8cj2yDWVfJHi+jMnwUNIbYmhrKd05UU
	ZGWiBxBh6A65i0zySoQhguzp1S3S18aRFY4eJQYzDu07ZrkNUAOQyW/CyPmIrKDgBjjPyfhVN7K
	md/HNtlxz0VQECiFP0HbjmwOHXbG20J7qns61B9wH/tyeBij+NlUm2jmKCZaIiu7aua3qOrRkAy
	MXr+3ICE87yb7uyjdKk3Kk5DPljRhMeb9xEPuPIunJl9eaj1XadnzQN/LHtRQ29XQUGY8AGqM8m
	yzKjIagj0Rek8a2G0d2JFp1d0WEeIs2Vvqw6/GPw6IX1xnVNm50wVhSn/DdrK2yXhq18xrdfqgn
	dXbz6DIY/UvivPkZMxE+BkBIC1Ai4Fqa6ZYZwiYtdV2O7ogpI1TvO3p6VYZFG6i50fLUZd6lCDH
	3rtH6xFTsXxEA0Vg2G67a3w90kuIBQfg=
X-Received: by 2002:a17:902:d54f:b0:2f7:66ef:ed74 with SMTP id d9443c01a7336-2f772128cb7mr123555565ad.31.1798308652909;
        Sat, 26 Dec 2026 10:10:52 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-249-160-205.us-west-2.compute.amazonaws.com. [44.249.160.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm121701815ad.74.2026.12.26.10.10.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:10:52 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v9 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Sat, 26 Dec 2026 20:10:50 +0200
Message-ID: <1798308650.6535-4@gmail.com>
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

Use wake_up_interruptible_all() for the two wakes as well.  The fd can
be duplicated and added to more than one epoll instance with
EPOLLEXCLUSIVE, and wake_up_interruptible() passes nr_exclusive = 1, so
__wake_up_common() stops after the first exclusive waiter and leaves the
other epoll instances asleep on a device that is gone.

Fixes: 7f2ca14d2f9b ("usb: gadget: function: printer: Interface is disabled and returns error")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 34 ++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index d7059ef..c0397fc 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -853,12 +853,28 @@ printer_poll(struct file *fd, poll_table *wait)
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
 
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
 
@@ -998,9 +1014,13 @@ out:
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
 
 /* Change our operational Interface. */

Runtime, on the v9 text.  Base usb-next 190437dbf86e, x86_64, gcc 11.4.0,
defconfig plus USB_GADGET, USB_CONFIGFS, USB_F_PRINTER,
USB_CONFIGFS_F_PRINTER, USB_DUMMY_HCD, KASAN, SMP, USERFAULTFD, SLUB_DEBUG,
MAGIC_SYSRQ and DETECT_HUNG_TASK, with CONFIG_DEBUG_INFO_NONE and
CONFIG_KASAN_OUTLINE so that the image links on the build host; the kernel is
not built with DWARF, so a report from it is symbolised from kallsyms.  Guest
under QEMU, dummy_hcd with a configfs gadget and usblp bound to the host side.

A live SET_INTERFACE(alt 0) was sent from the host side through usbfs with a
poller asleep in poll(2) on the device and a reader asleep in read().  The
poller was woken by the reconfiguration, re-tested after set_interface() had
stored the interface back up, and returned 0 with no revents, then went back to
sleep.  So the run does not demonstrate the window this patch closes: the
interleaving in which a poll call reads the interface as up, then finds it down
before it takes dev->lock, was not forced.  v7 reached the reader path in that
window only with mdelay(50) inserted for the test, and this run does not repeat
that instrumentation.  The second test and the wake_up_interruptible_all()
change are therefore reasoned about, not demonstrated.
