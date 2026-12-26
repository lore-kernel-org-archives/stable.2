Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247467;
	b=NGI3dFUSduK6arLqP4LpXhMqUUWiT4U5RV4KZ+6KnwxWyZjYei7Kqx8A05DiZjzrc69g
	 RQwROGU+OEdS0/wfpFaGZrAWq8LLHfesQBfxDZwJ6nr/L9swjiqAHei9oeXFQ/Hf+OLsC
	 6n8C6oJdYP/GUJ2kTaIi5fOdk3tb4iVIz6cEd5sc0XmIg7VoR2n1Q3PChSAn7F/va2CXC
	 HiD6WviQ5KNHHiGDC42hiVEQN/InVyrFKsXpT/heUArU9ppc4rCzs1iZdTniMC40SrSbi
	 ZHkrvp0OCQs5UURNKatXL5Cd7LR7nOkUKL4ilX50d7nmkCmGF2NoVCbTcfjygvnwdWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QOWvZpeukPo39o0Sdqvwp6pd0Y6y3xKFodLuKeT+4JM=;
	b=YjiyPtsqDOuZ0FvhyUM2Jx8Ou+G1gGO9tjkMW4GbCkv9U/N1N9sUKbL/ntAeggHRJwza
	 3ZSXCca9Zr2upVUQwuxde3hPEP9d/2MKeU/qizOiymoQFrhw1OWoWKww/YajKOmxw0/IE
	 ZAK9jpV8a9cu5QtWUEv+ZAPCrfRGXg8S9SUXfFdL6AcAxXMnbqxjeAUpCn3r5sYAgddbP
	 vrxidRI+Cc6IuLWYCQGp8aYAUJhuY71WN1LTty47T4xQSwnEa5P9dDDLK4m/iwBwPyWL5
	 BR/ZCxGNVrH5Wl4Xpea39Y0RQ0MAxpUhfvbtLBpjbMeMLSDMPPwl8wRPTY0YvnQ9k9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oLDmj/rd";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2996E606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 01:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2996E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLDmj/rd
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8761617eec.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798247466; x=1798852266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QOWvZpeukPo39o0Sdqvwp6pd0Y6y3xKFodLuKeT+4JM=;
        b=oLDmj/rdxSbpvrq2cq8QZuVW9it7al/8+nNohOGRmd6UsSsvBQ40aqSoD7meS1q2ZH
         8hHC6AlIlpE8Ku0If3OcSiYh/gRHS7mZhMWPKPoK4oUIFLE3celH64Pn6RefgnhUtnQB
         KZpc93BjeHgj5Eyqk+CUtOU87UkbA5fauvIEXxPz/7JyH6zjrBaDIJ4tbVnlTPmwHNdQ
         wb1Ed43mDLWkT4+0fFCTld2H3P3WSfRyKwoUsYCoLOAQo1e0viGisw0J3AMtYOqMndMO
         KK/yEvrUYfDekqFgeMIMgoPWAa40E4lxlUHbHj811aJgoj5lTQBryKstptrm1VqY0ByO
         +EHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798247466; x=1798852266;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QOWvZpeukPo39o0Sdqvwp6pd0Y6y3xKFodLuKeT+4JM=;
        b=XFnxiy/b6TC8W/cG8rakT+cO6saAzc4KgMcam0Mqphd6ZwDgdLvqYj/wQvB5PtGlYl
         xRt6fynEgL8ss0UXR3vNXUrK1HnVjGxiAJHepcwTDEA08Ws9yyfyOr8wqWnPqJKJi5JX
         O3ZVeD6FxOhmHwJqysMk3uQhB05+uRH4SxfDnHvmFAapiJr6zrJK5LN9BrPDzUePJi+Q
         BKG1zFO6kdJsbrIGRJhLwhBbK+0Zo62p/KBSv7DJPVkyU9RWoLfPUwicIZE6O6lS7JrK
         QuEALv7OQU0Ri9+WpP1UipDGWDnZ/0N2hiq321tsD1YWlyRJXoJRKp3/ZQodIhovy8PR
         CQDw==
X-Forwarded-Encrypted: i=1; AL+hErGYQkFY9YmxDnqWaS+tQ1XrLaux6Nld1yHtLX+PkIuFolLBU7RbUvKs+AEOOp0Ku8Qo9MPmrKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJvVSQ3jse+wpozQijwcBdnkw6LGmiS8I5h9f94Jk93s+CgxwE
	D6J+ekOp/U8eRolYffHobftE624IjVtn8un9MufxNF46vwXg5TGGjD6vlFeoOLg2/g1z
X-Gm-Gg: AZFdTZciLKE93iR4yXOelS9fhhhXiobbnchdAt8EYKSJqmkshP9ZYoSj7tipBRlE5aa
	WqeX+tQEf4nhSoT83eCU+EKHDK7ermqMVa859l9AXAp6mdePDM3fJFaIXOHIOygpSEJ2A+V/Tvg
	z8Bhbvxv4pcBilji9+/iFWJdpu9t46TmDXCq/97Vj6+LnqjrO4VWBj92KO2Fj/hUEZtFpX79H32
	7yCxeBatVL+pM0hVVyOYofyPoo8k09RO4gbDPx0rPWG8itLO8idT3x83feySRF6mF7MFU6m7cWJ
	p37vZfETl24vmKroS7OAhvl6SbcK7XAU7sZXjKoOAGbQS/UX66gAwjKBjEKI1dZZf/8kr5kEMDE
	N/cR9u8fRH1++Ci5xaN0B3PB8TN0soH7gCW/cAKC/BcGsnQC6mx5tniKemvVb8NK1oBb2GWALOp
	p4Ot5v75KNzSPp7iVZH+J2lwKLm7PpmFXGsfONwXP+rFUe5YEl3YCvp0FxTxgIL5k/ptBPypVKH
	+aSyudH2H7wxDb9PF/NR3i6Y4ox8Rq5lapwWyTa5Qfrr3P1knxj11BULT+hb22a8zc522IjM99v
	HkTg0GjGxWSuTKP9NVmvKJ7zOzr/XLlDaqk0WTu6o0hAgA==
X-Received: by 2002:a05:7300:80d0:b0:38d:9b2:6eb4 with SMTP id 5a478bee46e88-38d09b2715fmr14550428eec.1.1798247466193;
        Fri, 25 Dec 2026 17:11:06 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm24333931eec.5.2026.12.25.17.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:11:05 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v7 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Sat, 26 Dec 2026 03:10:53 +0200
Message-ID: <1798247453.5906-5-zeroxjacks@gmail.com>
In-Reply-To: <1798247453.2630-1-zeroxjacks@gmail.com>
References: <1798247453.2630-1-zeroxjacks@gmail.com>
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
 drivers/usb/gadget/function/f_printer.c | 29 +++++++++++++++++++------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index defcff3..5be5e1b 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -806,12 +806,23 @@ printer_poll(struct file *fd, poll_table *wait)
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
 
-	if (likely(dev->current_rx_bytes) ||
-			likely(!list_empty(&dev->rx_buffers)))
-		status |= EPOLLIN | EPOLLRDNORM;
+	/*
+	 * The interface can go away between the check above and this point,
+	 * with dev->lock dropped, so the status built here can describe a
+	 * device that is gone.  Test dev->interface again before returning
+	 * it, and report the disconnect the way the check above does.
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
 
@@ -943,9 +954,13 @@ static void printer_reset_interface(struct printer_dev *dev)
 	 * run.  Wake them even when the interface was already down: a
 	 * SET_INTERFACE that could not bring it back leaves it down with a
 	 * waiter asleep, and that waiter still has to leave.
+	 *
+	 * The fd can be in more than one epoll instance registered with
+	 * EPOLLEXCLUSIVE, and a plain wake_up_interruptible() stops after the
+	 * first exclusive waiter, so wake every waiter.
 	 */
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
-- 
2.34.1


