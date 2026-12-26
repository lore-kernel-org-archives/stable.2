Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284059;
	b=mw6tuVdUuEtH+A5jukuDjB5U4TXcqHu0bYDynOry4JRdPciY8V4HALwwTsZqiaerDukO
	 3mj2643k2WJP5Oq2gMZ229u5zTcOlgTCrZFPhaJFKzIS5J+buN1uPspJQnYYKEoDrfim8
	 ASAFiR0pYb8Lq++S4HPTRblg1+VNiwj5YoP1CmN4z2EjgldGHCjr57oDjEzyuvn9jFwlq
	 4m1IOsnPbh3yGG+A3dERKc6Qlqw3RMEn5lhDQEZloz7OFsxbjoBk3S1sDcLcDhNVD5IvB
	 FnrFR1iXvgE7+dvRpWKiU8tX1sd6I4AlYo7EXpQpLZFXxL0TJeVJ/yH6Kn2Zv9dMFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5e5HMSVuwaBm4EcQoTYKR/w7MlXyi2LpmuKwiv9wm9A=;
	b=no00hrnvQun3ISUDHqWv2o63FIIop1nVZWdi9S9usj8PLUyjqQIM+EZE0XZ4vqpz79HT
	 8R8lZxJrh0OLEv6HB+zkmc1thOBb6xgz75kSiC1+ek6UpOL76EuCLS0/dxO/CqkPpsCve
	 kw87EPWuqwaoAEnJTK00YqbmIM8DzRa7EobaImc1FKmvhh07OGAKP3KP1NuWqZ04cruSE
	 fpoJOAfmKhLSN9/NMnAyQPCl8GCCvTb49G7QxCrkVI4nSR4KCEwkxJCAmUs88OoBqePWp
	 VatElKGYlVzQR4oZM99Fe2YxGAS+CPNK123xvRBMZOsPXiUfz65rxNgv0u00bqDHmvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCr7FSjo;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE693606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 11:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE693606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCr7FSjo
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38af265f23cso8524219eec.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284058; x=1798888858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5e5HMSVuwaBm4EcQoTYKR/w7MlXyi2LpmuKwiv9wm9A=;
        b=zCr7FSjoRHjfXemciFbeYj+MJ0QSoDVZVFXn7Va3D2zK1KfMbZdpfREnATlh4HkqAI
         8i2SW3qRT+NHjM0P6VP9BmlP6ckO60wpN8uJ8xr2R3TcepJ0nCtbesXggOlBPWWz07N+
         mEDs8LGZv9VIAYfW1Er7Y1BgODmZx1R8ceF53N5usCSEF5CouferEZljkjd09Iv+8lfO
         HsNy9BE7HqhhnbSYFzRhNHmQE8Z/A+7EkwoWQbFtDkjBuuQuQZhvRjTmSC9JkjXqhsTF
         sMz7xOnZUktZJ3jNL/0pi1voKcDDiAh/s7ZDfmEmLHNh4ab7/qa2paYTWmyVsIeNbaRb
         78GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284058; x=1798888858;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5e5HMSVuwaBm4EcQoTYKR/w7MlXyi2LpmuKwiv9wm9A=;
        b=dUxKnBvVLnyp/RBZ8gXgxdsoMwExAu9xspaKHvNCfsV3b5/SH9/hU7zpcGyD7X8PJF
         IJydA77r8IsPjWQKgH73ioDhaYued9euvDsYR3ywttflap/IQGpfYrsbteG2bUvn6qaE
         zVd+mGMpDuaWlW02e4Dbnfv2trW6wMtnn6mID1PgZKLL5H8L3MCdkKshYN3E90+n3pe0
         kwUvdUD0mJgFTJly05TNNMZjwf6cofqckjCJvwijl1hvlXijWubNrAP3jGI5pFKr/gvD
         Vc9UiFOvqdeat0MyaVA4DqzBViLE+1e1miuLCda1rPlKW+Qk9/fSyc8be1bIoCn8yigZ
         b6Ww==
X-Forwarded-Encrypted: i=1; AL+hErEM7Y5cbO8pILMaVU3kkfPn24kC1Cg1rdGv5lS1YZTgVN+bHjaRw0qgIH/V4Rv8DQ4Wecj9KBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVTG1mxbciG6CQkZNibTvMjI0Fi+aFlEyI0eiiAvoeBG+AgEvu
	jLep4mn+V6DjcRaW/j1qEWTV/0D7mU3m9G0bGA9CbDnwMWRLZnuUjEw=
X-Gm-Gg: AZFdTZepNGS5vZ6jPeeU0cxxnkxgtOaG0G96Z1ELJTa29hS4uwfbSRLhN9Npf/pBRzh
	sRTwXWYekWXwAwr0eSLw96g26JvK8cLyQXKht6vjw937jaQ4CVJsYUAdaq5K0KBtnViH4Qohskc
	xG6Bl8I79VnLK8LwaPi8U/7RyYnTTyXe2Y+4KuTWxgyVi9ELJRUj1NAnW5N82S46v3rDegjkm4P
	1avEeEy4J75CmwKEkGEXLDVbgZVUhd50oqA7Gi/DgKRg19K8ZbwBjJ4AlNXcggUwq8wp2WfxFPU
	LRTIQmPDX/cZP95gCip+UsCDPfENwuoSUcbg78RlvgBGFQws5O7oy+XTqcGz+3rXOY6SN45kOr6
	QpHycoilygdf/eEW7wW1Lx1tH+mc2Gj4LOqGTqbkOT/HOaET6mEE8rT21BCmhNX8STd1fqOsa3c
	wHi5bXbMM7YbVwRC1tgHqsSMqcSTINDY4mu9S6nP795b9WrR3QRFCt85xyhTYDp2of9MlmMQChF
	cZaa6/hRhMKthUcNihXXfK/PUfglLVfC6oNkXrpTZKf/uTEksCV8mAAPFhfZ/X5b/EXA44coexd
	VCkUXvDKlt85GO+TOmKmkp6SPeHadI1Cz9ip975imh83sg==
X-Received: by 2002:a05:7300:4315:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38b1835871emr21008721eec.15.1798284058089;
        Sat, 26 Dec 2026 03:20:58 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm28724359eec.5.2026.12.26.03.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:20:57 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v8 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Sat, 26 Dec 2026 13:20:44 +0200
Message-ID: <1798284044.6424-5-zeroxjacks@gmail.com>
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
index 5278cc5..302f846 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -827,12 +827,23 @@ printer_poll(struct file *fd, poll_table *wait)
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
 
@@ -971,9 +982,13 @@ out:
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


