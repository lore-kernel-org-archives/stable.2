Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921129;
	b=qr9+d9RZ5q9borkLzUPn6Wy2NlvKcNfrVFGXR8m/ihSzl640en9X8bSzHEQeNnpV6xRd
	 +mOfM88C0DuaUZgk2H4iwPCVePMmPt5a3cSbVFUjmP4D/EWM2/C7arMa/BGeEMguYVhym
	 btGA3AK9OlgWXJpo993udxZSafV9gxpBTRA+qYDafYFVRkXbmH9oH5fL+0zkZnwDzTWsN
	 Bans1yEL5l4nKxzUK+Tsi3ZLEKy9FCqi1p2vroSoLjCmlJWB1xIPZ2C5APR5MM2ohUnnf
	 TbwKg2sm9sdCpAnxX076X0bgdaMsfTW0GigcZu9E/CktTf/K9vGmcyvmT+w10/4LMRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BB4M9hooN85teZtObWnHyKp+JILYcAlhLU5tumpzvOY=;
	b=cVDqrZ2h/HmRHGmNNDFXQXotkVY1CyII6f+9Zvv2mgYqty/r5bvNvKHJDDANLX4bFUa9
	 X63ZR49nkSnFOhm64nK7+hiKA9Q0PLAXtBxwIsLJK6cOqY40uP3YFnMFibewapERkvbBu
	 Gvc+bxt4R0U3UlsfT0vwB/mGE7rL8K0IqBsSwsyN+ebQRH3XXoLJ0Qxpi6dABCGry1ons
	 v3/yPcBBLrbZv+QpYeURBeGscAIrcU5YC5LKuSpj6Ze3F3yyllzMQEIvVHzg39+qn3oaz
	 E5Z7jPuGuAyMr8/hhaX6aEB7syKiOrq7oCaaer87sBPiyAluHQtm+kUvGwPPJ+zfXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXiDHOKi;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4A6606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXiDHOKi
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4b5138f0991so590724fac.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921127; x=1797525927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BB4M9hooN85teZtObWnHyKp+JILYcAlhLU5tumpzvOY=;
        b=CXiDHOKiuHHBUfELYZzLTvUlz0wezuwzm5n2WMv5+L4bqTWMfJ+0m21atJiBQNloqm
         o5Zz4dBXEG0kKJYv12wjCZSi3G7/ecCbtomDFVqoexlpRdrWxfmVdufRoXnJuOi2Edyj
         FWUGzb39Em6U+itt4SQoBJsVQK4QKM8EmvnrJDnqXksoWnB8cHGbn9/V1DBd1jn7EUjn
         WKho6mcLm3yOU6HGZt4IOCTSggskVpzn3PBMX4L2gxZ7Mvdwfixizl1XMmiUtDTG2V06
         jbqcbOCpeFOGaFK40rPeR1AxeHp2hu9cO4EXswGZdhNl/RDw6cJZtdtLB/JLnFuJuyhu
         rfIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921127; x=1797525927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BB4M9hooN85teZtObWnHyKp+JILYcAlhLU5tumpzvOY=;
        b=OBiCVIt58XzSRQ4sYEfNhROGNWbJC2JWMRJz6hleiB48PbyIgxvR6/jf1Bz0ph059j
         15X4NJ6IDpmOXzOC5WtISy2Ph13g1Tt2aqRPwVVbKiVgRzVZf+C7iZ2zt2JmgzR6ri5E
         w7IaMjwRdiaJ5knPuSCxkl3ezks3vEMfI4cjQHlxWxSYf1wc1rlcjTijYcKGNRfKeS68
         gDf7yi9w5qDYb6hnbzZWQ4WrPednGWYLKOOAqG0jj5accUXiXecpN66LTQMSNCgaaHTG
         oL0BBWSs64vxWPawKxqP3cGKOlngZyMtXyF17ACTzApII0T7vKjH9QvokaJjQs8oR9+l
         GuPQ==
X-Forwarded-Encrypted: i=1; AL+hErEl8Doqu6mooIdn6PjEveY3J7sXd8LoleHCMB7hf2iSxcEncCRyilHSkauqSMP0R2e3hucsy7g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RM8y6KhAEQW3CvBFGNpOMClVHXwLD8mQyVmBDEhzgCQPokNyR
	b+3JBaYsSVZqVIEqM0SCjT5YuLtFpcn5aySGVkT5/QwIGEtWjP19iNIxxEnqmw==
X-Gm-Gg: AZFdTZfmN//D1vJpuokOSpxrUQtjDbBQGBR2fULiU5fvnWl8QZeKDsnD9PLL9PdVli/
	J6fGv4xAsCaIWsNzTYbyZPXGaHal1w3P7vDWEu/s8w7xXzxklWPoiN/pNpOvNDXNxK7fRlteMps
	PlGJfdNeyekN6lRHM9+066gV/PxA3tvUBatecJOsOHzzSXG+dEhodOA1Yd8zKRHrKDkVgxmpDDc
	mkcXc+X7VWYYsVBrVp1U/Q260C89aTEzpJLsxJQmo/umxJdqMclZBX3hKd+fui6+x7g8DAM0MqY
	jvU5tvcY4efc2IVxmpHEfBJAc34usPBPThHUt9Iv0J3KXGhvMzkEy+phCXDuuEuEpdaqMMXCyib
	UrJ0g+UhHcv3P+ydN51j1zt1GKaBYEXH9e+e2n8U9jZwpcfXzqOYJcZ++ADebLBbkzUFOnmWag2
	eA+EDQuVbmw9Mu2Bv30OHaD9jkUwZ7KObIKhn0GWW5UGCpbcB2i+cf+Ma5cmzFg2rQhKcWbyc8x
	wqdwpu/gL11u/W4w2YmfmJQtJwSgr75y5Z3aZEUJMkyadJnq61Cq1doufc4BwbPj54u/DNn+UCx
	gr7PO1MsBz6ger1/DhzrODw68UpuwjNsHlbm+ak8wRaZYLpkfjKvWsi4068wv2DYK7N23Gfb0ke
	2UeqnApgAqPruRhgbvvllTIFtn2qlDgFxUhMGWo5beT/5n4tl4dKGL6xnjLm9CbPey8ucj0YTo0
	OjFb/memTxRUMSUHWxbvw=
X-Received: by 2002:a05:6808:11cb:b0:544:9281:a3a9 with SMTP id 5614622812f47-57faacc8dadmr2036161b6e.19.1796921127167;
        Thu, 10 Dec 2026 08:45:27 -0800 (PST)
Received: from localhost.localdomain ([66.244.70.40])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960d276csm4152585b6e.17.2026.12.10.08.45.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:45:26 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Thu, 10 Dec 2026 11:45:24 -0500
Message-Id: <20261210164524.16269-1-chinmay.singhania@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism") merged
acm->work into the single delayed work acm->dwork so that RX stall
recovery, RX error cooldown (HZ / 2), and TX TTY wakeups all share
acm->dwork.

When a bulk-IN URB completes with -EPROTO or -EOVERFLOW,
acm_read_bulk_callback() schedules acm->dwork with a delay of HZ / 2
(500 ms).  If a bulk-OUT URB completes while that cooldown timer is
pending, acm_write_bulk() sets EVENT_TTY_WAKEUP and calls
schedule_delayed_work(&acm->dwork, 0).  Because WORK_STRUCT_PENDING_BIT
is already set on acm->dwork, queue_delayed_work_on() is a no-op and
leaves the 500 ms timer unchanged, stalling tty_port_tty_wakeup() for up
to 500 ms.

Because acm_tty_chars_in_buffer() returns
(ACM_NW - acm_wb_is_avail(acm)) * acm->writesize (typically >=
WAKEUP_CHARS while even a single write URB is in flight, e.g. 1280 bytes
on 64-byte full-speed bulk endpoints), any userspace writer polling for
EPOLLOUT (such as pyserial with a write timeout shorter than 500 ms)
sleeps on tty->write_wait and suffers a spurious write timeout even
after the URB has completed.  Sharing acm->dwork also stalls TX wakeups
behind synchronous usb_clear_halt() calls during EVENT_RX_STALL
recovery.

Move tty_port_tty_wakeup() onto a dedicated struct work_struct
(acm->wakeup_work), matching usb_serial_port_work() in usb-serial, and
keep EVENT_RX_STALL and ACM_ERROR_DELAY serialized on acm->dwork.

Keep EVENT_TTY_WAKEUP in acm->flags and transfer one write URB's
autopm reference to it on the 0 -> 1 transition so that suspend and
disconnect never lose a wakeup event or wedge runtime PM:
- In acm_write_bulk(), mark wb unused and decrement acm->transmitting
  under acm->write_lock, keeping the URB's autopm reference when
  test_and_set_bit(EVENT_TTY_WAKEUP, &acm->flags) transitions 0 -> 1
  (and dropping it immediately if EVENT_TTY_WAKEUP was already set).
- In acm_wakeup_work(), clear EVENT_TTY_WAKEUP via test_and_clear_bit(),
  call tty_port_tty_wakeup(), and drop the transferred autopm reference
  via usb_autopm_put_interface_async(), cleanly re-arming autosuspend
  even when autosuspend_delay_ms is 0.
- In acm_suspend(), also return -EBUSY on autosuspend while
  EVENT_TTY_WAKEUP is pending, and cancel acm->wakeup_work leaving
  EVENT_TTY_WAKEUP and its autopm reference intact across system sleep.
- In acm_resume(), reschedule acm->wakeup_work if tty_port_initialized()
  and EVENT_TTY_WAKEUP is still set; otherwise clear EVENT_TTY_WAKEUP
  and drop its autopm reference.
- In acm_disconnect(), after cancelling acm->wakeup_work, clear any
  pending EVENT_TTY_WAKEUP and drop its autopm reference via
  usb_autopm_put_interface_no_suspend().

Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
---
Changes in v3:
- Transfer one write URB's autopm reference to EVENT_TTY_WAKEUP on the
  0 -> 1 transition in acm_write_bulk() and release it in
  acm_wakeup_work() (after tty_port_tty_wakeup()), acm_resume() (when
  the port is not initialized), and acm_disconnect() (after
  cancel_work_sync()). This avoids wedging zero-delay runtime PM
  (autosuspend_delay_ms == 0) if acm_suspend(PMSG_IS_AUTO) returns
  -EBUSY while EVENT_TTY_WAKEUP is pending (reported by Sashiko review).
- Link to v2: https://lore.kernel.org/r/20261210154209.78149-1-chinmay.singhania@gmail.com

Changes in v2:
- Keep EVENT_TTY_WAKEUP in acm->flags and reschedule acm->wakeup_work in
  acm_resume() across suspend/resume (reported by Oliver Neukum).
- Link to v1: https://lore.kernel.org/r/20261209220405.68881-1-chinmay.singhania@gmail.com

 drivers/usb/class/cdc-acm.c | 39 ++++++++++++++++++++++++++++++-------
 drivers/usb/class/cdc-acm.h |  3 ++-
 2 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 6281b18..ce81a0a 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -606,10 +606,26 @@ static void acm_write_bulk(struct urb *urb)
 			status);
 
 	spin_lock_irqsave(&acm->write_lock, flags);
-	acm_write_done(acm, wb);
+	wb->use = false;
+	acm->transmitting--;
+	/*
+	 * Transfer the write URB's autopm reference to EVENT_TTY_WAKEUP so the
+	 * device cannot autosuspend before acm_wakeup_work() runs.
+	 */
+	if (test_and_set_bit(EVENT_TTY_WAKEUP, &acm->flags))
+		usb_autopm_put_interface_async(acm->control);
 	spin_unlock_irqrestore(&acm->write_lock, flags);
-	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
-	schedule_delayed_work(&acm->dwork, 0);
+	schedule_work(&acm->wakeup_work);
+}
+
+static void acm_wakeup_work(struct work_struct *work)
+{
+	struct acm *acm = container_of(work, struct acm, wakeup_work);
+
+	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
+		tty_port_tty_wakeup(&acm->port);
+		usb_autopm_put_interface_async(acm->control);
+	}
 }
 
 static void acm_softint(struct work_struct *work)
@@ -633,9 +649,6 @@ static void acm_softint(struct work_struct *work)
 			if (test_and_clear_bit(i, &acm->urbs_in_error_delay))
 				acm_submit_read_urb(acm, i, GFP_KERNEL);
 	}
-
-	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
-		tty_port_tty_wakeup(&acm->port);
 }
 
 /*
@@ -1418,6 +1431,7 @@ made_compressed_probe:
 	acm->ctrlsize = ctrlsize;
 	acm->readsize = readsize;
 	acm->rx_buflimit = num_rx_buf;
+	INIT_WORK(&acm->wakeup_work, acm_wakeup_work);
 	INIT_DELAYED_WORK(&acm->dwork, acm_softint);
 	init_waitqueue_head(&acm->wioctl);
 	spin_lock_init(&acm->write_lock);
@@ -1650,6 +1664,9 @@ static void acm_disconnect(struct usb_interface *intf)
 	tty_port_tty_vhangup(&acm->port);
 
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
+	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
+		usb_autopm_put_interface_no_suspend(acm->control);
 
 	tty_unregister_device(acm_tty_driver, acm->minor);
 
@@ -1679,7 +1696,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	spin_lock_irq(&acm->write_lock);
 	if (PMSG_IS_AUTO(message)) {
-		if (acm->transmitting) {
+		if (acm->transmitting || test_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
 			spin_unlock_irq(&acm->write_lock);
 			return -EBUSY;
 		}
@@ -1692,6 +1709,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	acm_poison_urbs(acm);
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 	acm->urbs_in_error_delay = 0;
 
 	return 0;
@@ -1710,6 +1728,13 @@ static int acm_resume(struct usb_interface *intf)
 
 	acm_unpoison_urbs(acm);
 
+	if (tty_port_initialized(&acm->port)) {
+		if (test_bit(EVENT_TTY_WAKEUP, &acm->flags))
+			schedule_work(&acm->wakeup_work);
+	} else if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
+		usb_autopm_put_interface_async(acm->control);
+	}
+
 	if (tty_port_initialized(&acm->port) || (acm->quirks & ALWAYS_POLL_CTRL)) {
 		rv = usb_submit_urb(acm->ctrlurb, GFP_ATOMIC);
 
diff --git a/drivers/usb/class/cdc-acm.h b/drivers/usb/class/cdc-acm.h
index d245e60..6291c61 100644
--- a/drivers/usb/class/cdc-acm.h
+++ b/drivers/usb/class/cdc-acm.h
@@ -86,7 +86,8 @@ struct acm {
 #		define ACM_ERROR_DELAY	3
 	unsigned long urbs_in_error_delay;		/* these need to be restarted after a delay */
 	struct usb_cdc_line_coding line;		/* bits, stop, parity */
-	struct delayed_work dwork;		        /* work queue entry for various purposes */
+	struct work_struct wakeup_work;			/* work queue entry for tty wakeups */
+	struct delayed_work dwork;			/* work queue entry for error recovery */
 	unsigned int ctrlin;				/* input control lines (DCD, DSR, RI, break, overruns) */
 	unsigned int ctrlout;				/* output control lines (DTR, RTS) */
 	struct async_icount iocount;			/* counters for control line changes */
-- 
2.39.5 (Apple Git-154)

