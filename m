Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228711;
	b=dW8xuxtNCu6fzlL++8f+UCxqZq9aZDnKgXN4LV9PGB47vdVz24iXMMqp/wct3Dkp0ZCF
	 KYvCrdjALQqtUhgnRGL0N+bsayFYtI5UyU2QYZO7yDzcrGuQ3Hy9YkM8bQWhGSaD+qSB9
	 bogoatDWV7zcQS9ThhdqcvG97crw4YcY60wbC9pVtunk50NDY++980FNgnCCohAsWqlv0
	 WkrMZAu3SV6ROps4a9nz42E1FzEYId3vm9CxyuGOodrfLG/37t/Xdoad0vpSDhnKFPQbL
	 kMw8Bn5cbrgSSRYnNLDykfP9qvZkaRA0laytxVZDpaQlpBHmst+wgKk6hC+XPBHUzDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PqgwapPPF0uHa2HrBkZ6rrhY4ucwqdGGp02jNB6gdlg=;
	b=Ka5RCsoJzNQvMxjk/D4KV9hl9dWxzJ4GAFlU4phhaTqn3S1L2jKF0kTBsyCbJ7jwQo0c
	 sz2mu1vXZ0ISZAQc4fw74W8F3KFZ7BRHaQTvzuqh2u89KEw1t3n/zMnU/XxLTaEoppnMC
	 uDIkQ15qMFNWyRMCygmrEfUMPV6JGGkHZozustIX8LZ2K2bsyZq9AdypjnmSCmr3vXWFv
	 TEdETytDJDxcvqb2CutczcU2bdITL0bqL0XIQCNpPneIPgx1p9p3+rsfatPlLdOwBIedJ
	 onvKw/miOMdZ9UFYXSyEoJPDUaYXr4WNkVh7dXzr3UW2PGXrZreiv9oSBh3RdA5dR2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmJlDdAd;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647E7606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmJlDdAd
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3f051738eso2215965a12.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 11:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228711; x=1798833511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PqgwapPPF0uHa2HrBkZ6rrhY4ucwqdGGp02jNB6gdlg=;
        b=ZmJlDdAdtBcUgyn2lEYjp+/gQLJX59HAEOmT5Bb+7w8Ar26AMFmIuRqptYiinojLGe
         wjbmGupd0/+3Wt0w+URXGZUmq719DqxrGe54CJpneqTTs0HV5gmLZ4CgQISRAbdMdbDb
         Xpdp/bN/ITEfYkfp9F+mMnRhDKHa0vIKJnKczv5BeUxPoGlVV5xBTAJKCoHyXX3i4Skx
         6vNINeIlg7nHCzswY7+eZoBatgft7YK5w98/eICRkox6/nmL4zTUifJrQ7WaKypPVvqU
         JUzn96AVvWWkmxLEFRqtvKwHZGzzbF/0/lf4Z540wfkImv3e47VTc0WIojGvJ1iHGmJ0
         m7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228711; x=1798833511;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqgwapPPF0uHa2HrBkZ6rrhY4ucwqdGGp02jNB6gdlg=;
        b=H5+2PkFGOQfZFKIR+3pMNfOOw1k/DcDSx6kOVb25H6avSwMP3DTbirKAwejpp+AQ6n
         atpCJh4zfaQoeJDpdFsQuGomoiwxFHeqvgPoQVmN38TDCagBw9AiB5XL89goIzhOQFW+
         RtALFFuCX34sAXSUcePEb2Qk+PefXUigXXpbPhI+CaZRYfCL0OzVBzkc5C+E//4sbgqt
         HwmfMGj+y24JlV3U/CQKsPrmKixp++Cd+zBDbh6HIhwd07LOCW+dltwBq/TIMUa1T3Ga
         XXzWy8KmRR+7hxDpyE4YmcuhU7IS6N3N9W76x7e8JZaCK23eRbJ/w1rijgwEcLiqjlhq
         /PYw==
X-Forwarded-Encrypted: i=1; AL+hErHi9E1u/7QBIweRwsKC2brHv9o9GWu6EU6MkNdRrhfXmprjc/6QD67DYARQXbbu7Cu+u4LkSfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBZICOzr+bupJLiJXq4p2F/IOoIQip170ril+HfFfTQC4mTc6t
	S10pynk5ys/Ozi2rmzZRjPcCOQ9AlljqYaO27ADus3b41e2aYKh74Iw8Z7RnsS8ERIJZoqk=
X-Gm-Gg: AZFdTZeSlzku9ReIokqgJNzVKdelyJHlLJiQeEQaTu3p6hgkF9amRmUhfO8GuxaWgCh
	B8L6gFGcOI4tnINB6KjC2ZNIgAgX4BGVatbUyQGticwl1vnj6OncQs2FSboQ8Uu+AVCPuKuAlgn
	hmHhVbjSdNEkdx2ZiwVXHzjPBie4Z6qdVpWglNbuZ+i0iNtyAgFwg6B+PZVBy1FxTewOiHdUYK+
	WlONQ+i5ecAEL/2FyRTOa4367z0HQFD4N1mx765yyOAjTw/L09DYanvZS6sPHPsrkkqAPhQF7Xa
	eTdxOCJ6aI23g8IgobxQHSbZ/DedusOa46Gz+5H22/c5m25DkomdJFaz3aZ2ohTwqPqpymmokja
	J4DGPMoc5OW4VPXUlnQSXe/TFGBntCBHxUhB9PccdYWm0dfLPk/T8EmcxqF3YNG2GYucXfBUrFK
	oxDpQlKtnpfXmrWInBV72GZ6o9uosOZ7RyahQVvAA+xmL/An81DJLTEhLrQQG8LO/rCoBpMhyFu
	Y4WUefbDCiuWpEWk7ttP+hCkxCBxwTBz/hZfSFS5TkRProRvTIl1fdxZihmY6/e/S74TSZs7A+t
	T28G6D4h3vKfadhmpG+LvUVyPTBMjZsvecw6Fyg9nUKCfRId8FP0fZtjsj+n4C1vfpvhBvzJmcV
	m//JwTUDW7kDGYmNzGeVS68QKP72JyP9o
X-Received: by 2002:a05:6a20:7f8f:b0:41c:35da:cd4 with SMTP id adf61e73a8af0-430dda1962bmr11421190637.60.1798228710601;
        Fri, 25 Dec 2026 11:58:30 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-250-209-150.us-west-2.compute.amazonaws.com. [44.250.209.150])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm15506990a12.11.2026.12.25.11.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:58:30 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v4 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Fri, 25 Dec 2026 21:58:19 +0200
Message-ID: <1798228699.4490-5-zeroxjacks@gmail.com>
In-Reply-To: <1798228699.3530-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com> <1798228699.3530-1-zeroxjacks@gmail.com>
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
and the status it returns after that is built from the lists alone.  The
interface can go away in between, with dev->lock dropped, so this call
can report a device that can no longer be written to as writable, and
the write that follows fails with -ENODEV.  The registration is also
what brings a caller that is asleep in poll(2) back to this function
when the queue is woken, and printer_reset_interface() now wakes both
queues, so the second test is where that caller learns that the
interface is gone.  Test dev->interface under dev->lock before returning
the status, and report the disconnect the way the early test does.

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
index f8735eb..02d5560 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -805,12 +805,25 @@ printer_poll(struct file *fd, poll_table *wait)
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
 
@@ -929,10 +942,13 @@ static void printer_reset_interface(struct printer_dev *dev)
 	/*
 	 * A reader or a writer that is waiting for the interface to come
 	 * back has to see it go, and printer_func_unbind() waits for the
-	 * file operations to finish.
+	 * file operations to finish.  The fd can be in more than one epoll
+	 * instance registered with EPOLLEXCLUSIVE, and a plain
+	 * wake_up_interruptible() stops after the first exclusive waiter,
+	 * so wake every waiter.
 	 */
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
-- 
2.34.1


