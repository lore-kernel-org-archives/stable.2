Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230774;
	b=pTHhe6znrB7RUgEedJaH39squ9al/AuzjnKLM+p6DOUW42CiVQKkowrO7F/O5f9XxhQo
	 COnySuxpZ/pipTjz304hUVssVjys2+P8DGpb+xJSS25iSgMXn7VgllJg5QTdYhyqwx9iB
	 v0oM3/xT5pMupAYwBA2yWWiCMyIK+cgCxnYuk+Xf0t0ilypZkgjYDpa9I8ZBNfGYY3QP4
	 GSe90sEydpJCGh/grOmvGC3ex29dNn4gwHe1N5nTDLdm/EP25P0AKAz0J/ySsAcPZaAkr
	 aQhdsmxgrTeqX9Jg+VpobTmY7lCQrTNTd9jjeZLAhibZvKB786kHA1h66J/mJL6EFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YsKo2kRh/NC1aG2km1d1ZJ/bmOnnJy7t14CBaeFB5KA=;
	b=EvFSnB9a8Wn/1AnJV6HbXmX1ZvDKxw+rbJNYqBVzPKw1mR+S76P+plO8KBcMJNyo08dG
	 K/imFRLTzuEDM6SlvQYmGDJ6EqFMvV9IN0LHr0gXunstAvXHsuK3FoUN+rfDLlDA4tbcH
	 4l2jaoFBf9GeAPREs6D3VlzkryzWNX6Z+hBX3tbu/Fx4AK+8zz7Qyef54pth8h/IYZSUq
	 UW48Wu+HBMB8QzJZ+YQGicVoFJVPR2g55OnIaWZz31yWotenz+KVFidsrU7dqClmqqTC5
	 HfuaEUHqj8l6zbjqUTPEsjwsCZbeHlVNeVfUJCwr5f3CqV64qPt3TmsBLvfwjUq1/kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnj6nRG9;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF74A606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 20:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF74A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnj6nRG9
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so2112558a91.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 12:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230773; x=1798835573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YsKo2kRh/NC1aG2km1d1ZJ/bmOnnJy7t14CBaeFB5KA=;
        b=pnj6nRG99IJ77ZKL7rlzLVZwwCkIan0m4QrEGDQ943VQr5LJzNBBunARufP3Wl0vWi
         eVs/UVvAM8HrlJGpdMYrbwguMXE2TBrqyWQB9CRMVPu9FcfcTv0pN1yFdlpsJ8xbU6Bk
         LeHOXfDGQxHiKGmXS3dyczhMgR01y9b+HHFhWuYM2orrePk6EVuvmEW8A/wdiibdROwa
         Pg3Wc/Rc+ohee93EeMvPZZGFtuwELzCFlLx3dj1bxbliXJe1GWta5t7mtMBMQDFfZOX+
         6G7xLNgmjp+F+wO0idIvS19wHusNI4kqcYNLUa/wX3RmLPI3/JiKXbrURpcj0EjFyA9P
         UdIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230773; x=1798835573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsKo2kRh/NC1aG2km1d1ZJ/bmOnnJy7t14CBaeFB5KA=;
        b=IA1ANNyAyXzOhfAf//0fs2qvnQCDCJcSx4QQhq9bnikbKs3HiAyrTenioaeibk7Fvq
         HkDJmY0UGIbZRS2qsAqn8U/gIW3m+/wilX8j+cpYQSSoTjIVudvPBR8lfkfWR4jCnKCH
         BBCwpjO8nJKImp6HC3yM8OcTyPZfgdEZfmqVFn7Tu9MIB5SsrZiMA8louUBwvBk9yeyU
         yTj3RP/ML498tyS17QrHh9sND224stmpoB1b2vQc+ADkRyA7wM4PRqppUUaba3sKkz/H
         taDyp42CZj9gEfjavSYNiRKDZhh9JwLyrkQl8oSYtMG2YrennYKvdkRG2SYN8Oe1wi2g
         /+7g==
X-Forwarded-Encrypted: i=1; AL+hErEIMt4ZFDnzuHv7GpCjLMhQJPMiGTmh34KuGwCqkrLPj3bCjCc5Ju3YepWSC3N3hnK3I8CvrOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHmw8TUJREnDV7LcxVXreJatdWnBhAOOj9qOSkxELRdGUQ+V1E
	IwsL2uXcQ1aq4JIEwnUdPhF6Iyrlh+uz/X6gVXpt1VT4vUdUBpcCaQK/rBHQ
X-Gm-Gg: AZFdTZcYqLlzhsyIZABnhV9J65N2XPzv5IXKh4QZQB7/Or48qEvW+v/bBQrVINz0GSi
	M+tGcMcwFT+5B9tvlLdue5WvGgG7X+T+/FDlKvVbJjk347wsb6JkhnTPap7qpA9ljCKJJPMWOJn
	5TSHYCZ3zt3oZR06zSSkDSdagda/sTCZmhqZNjyb7A0BPhsIce5Fl/Z3BnufNseXb3mzTfv0eAL
	79ygGkdsdJxzGcynplKNOhEOtgv1xfYLNr8Dg+/EZcGRPOlr1dvxBwrsh2gyJJxAbsbyCdM8Zy6
	v5qvYEGzbUt667MFPOCk1rJ9dMW8r3iQC/EszsmrlY/KGJeRmoHM6QyRBc76I1Bpbw+7KYHa8Ws
	vteBSjvXXfMDNrOKr+pV20oOmUWZ37A313OY8uwZTokUpChRvJqHrtzc8KdfdZwzID5xUIHryPM
	2NlxC6I8gLH44skLdxdhjRo+IF2tp+mKx34oU8WwKHme02qknjG9y/94clm8hkTtZoylMC7RMJk
	xz4StHeGheRtU0WBpXava/6eSozjD2djmYjhY70jxFBt8qAfIc2kvIWA4a+Tz++w3RGbJ1n9vMQ
	W8vx+g+p4z1kfm/hdpdCStV/CyceSPwvgVQksKGBmqproEA=
X-Received: by 2002:a17:90b:1e53:b0:3bb:9c32:1b14 with SMTP id 98e67ed59e1d1-3bbada2780dmr8229222a91.14.1798230772900;
        Fri, 25 Dec 2026 12:32:52 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm15304441b3a.32.2026.12.25.12.32.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:32:52 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v5 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Fri, 25 Dec 2026 22:32:41 +0200
Message-ID: <1798230761.4384-5-zeroxjacks@gmail.com>
In-Reply-To: <1798230761.5755-1-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com> <1798230761.5755-1-zeroxjacks@gmail.com>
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
 drivers/usb/gadget/function/f_printer.c | 32 ++++++++++++++++++-------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index df9b862..4a62a11 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -808,12 +808,25 @@ printer_poll(struct file *fd, poll_table *wait)
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
 
-	if (likely(dev->current_rx_bytes) ||
-			likely(!list_empty(&dev->rx_buffers)))
-		status |= EPOLLIN | EPOLLRDNORM;
+	/*
+	 * The interface can go away after the check above, with dev->lock
+	 * dropped, and printer_reset_interface() wakes both queues to bring
+	 * a caller that is asleep in poll(2) back here.  Test dev->interface
+	 * again before returning the status, and report the disconnect the
+	 * way the check above does instead of the readiness of a device that
+	 * can no longer be written to.
+	 */
+	if (dev->interface < 0) {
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
 
@@ -938,11 +951,14 @@ static void printer_reset_interface(struct printer_dev *dev, bool gone)
 	 *
 	 * A reader or a writer that is waiting for the interface to come
 	 * back has to see it go for good, and printer_func_unbind() waits
-	 * for the file operations to finish.
+	 * for the file operations to finish.  The fd can be in more than
+	 * one epoll instance registered with EPOLLEXCLUSIVE, and a plain
+	 * wake_up_interruptible() stops after the first exclusive waiter,
+	 * so wake every waiter.
 	 */
 	WRITE_ONCE(dev->interface_gone, true);
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
-- 
2.34.1


