Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348135;
	b=RIV+BCTX+14IdIq8C3zQjwm54D1AMAioFcmmCw5QLRSqpz+XcyRqKo3UgwxtAJYdObG3
	 u/YdSB1uQLSpx+TOwj1NZ2/D8l0lkDhuZiQchziik+gE9P1hOrkqKgyI5sBQjI5cCro7Z
	 5PdwJvC3X6nKFgLjOFdfUZK3dI9kAvhlo5MCeqcwUjzlqZdwzm3aWgGWL5pU83vbaxw5F
	 eoQrNJBDtKs4FHTcPeykPwkIxLj5tighZ+LjdjURIs3TxLyU+60l+Byqk7VH+wOLEJkH6
	 OP8x6koYUL5wt3mrzYLSw+xVqMfqd5fEj01xNWoOXjVMF72H+8e8bUjZkM6hulE5RAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k7q3Yb523P3aoNJW/heXhk31pr/F33d78QyCu/3sP9Q=;
	b=c6pAKkdvL2Y3ctgJfY4jyPZs/jlNwW38Qp43RnPSe+d6UhemS2gEsPhDop7sIOD0VdQU
	 Qt7JI06D614RSEBwmfTs3mn5feebqhyYGH9Ej6CvDm8a+w59cWtSaGl3rpf/x1uCgnC08
	 86AxRz8edJGTpp26swKmtpO8I9WGscaVZzsaPh+llyJPwx5+yiPyU1Jp82gtvV2e8KCwC
	 zxV4CktJiFx/Tr59kGrVdafhk2lXOTVPgPqVNyhfLY851zrQxisiGmxT4apEpWeJdTgDZ
	 UL24CqqLbaZcbih68s/Fb8q3oNa5ABVs7lOoFDQnT0b81u6sm0Pur2zyEFFrh7OPzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZrBK1oM;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFB8606A33B
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFB8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZrBK1oM
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86443cedf93so386443a34.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348133; x=1797952933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7q3Yb523P3aoNJW/heXhk31pr/F33d78QyCu/3sP9Q=;
        b=cZrBK1oMoNZL79U8jrAqz3FQFdVIinTZghGazNp+/MYifv+XyU/bumst/rxuWobOey
         q8jesu9IBMoLP4LwPX37aLIZPCbe6zB65cGfgiPng12il2A5NEapF0Nq83da7GwqrYde
         G/9QGwM7Fm956ZHvwqWPGayUZjPaU4fNUTG5A8fnjXHObIw76laQ7Iw6FpIZbOJT+xuH
         Jgf8zUngYkOBQbVMuAz0GRKtzeJjPYobD4UxMY0syhNi1SlM3xKDQvJTiIa2CmSbbHSv
         D558lHDncA+uR0JGpu1v6tvdv19mfx/mOYSUHdho2mH+fvo2HuxSxP3JnCqoDqWgcjFS
         bm6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348133; x=1797952933;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7q3Yb523P3aoNJW/heXhk31pr/F33d78QyCu/3sP9Q=;
        b=xf8RbIqKVEW2zjXPYRQ/48o6BGB4x0SuABDJBvgbxlGqFBeq7yBV16wSV+44C4S4K8
         7j4aHGDW1P2yzUNqR+1rmLyFZAUYOhHkCe07ovXm/q43UPzPjqfnWCM+5e8ubPMoH00D
         c0al9cOihHdWyLf5asalYk29+7CbUY8ParxACjDfwELPLCqbumak4/qV9MGEFRFk1crr
         +Xz0BU5E8ZYJtA3JcDzC1UVxPqqTfZBOW3RwqDQa2coKk7bed3d2DWvih8WOblAEyLfN
         qUaEUK+5hNzJs7Du37/xBCMD16J0rbxqlFUrQ+13j0MSv0zLGc2dA1/7ePk7nNYSoGuN
         GtgQ==
X-Forwarded-Encrypted: i=1; AL+hErF90LDleXC6UEUVfPvr7PJOq4KjSvGcD3AEWc2YNCUyu+qGOiAHUUzRd9yQHqsQ3j+0UVTUIPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgQdELVYuERpfaKskASeNzYEHrznTUYTK8aa/ss7t0DqjXtQrp
	Ya2kj9e+TIfQ5D3nMWWHyHUw5O2w63+oC8T24oUIvQybuvv2wHUE23Bc
X-Gm-Gg: AZFdTZcsHIMFDkYJhxSM4NnPEs00rA2rH0/bmYzR2C7In2+7PM1FvF8CWP8pFEvZZp7
	ibcEpwRXUPVfMcLJOT7JqOoZDw/mPdAVLKit248vlTO1raGM9EzklfK+dlX/KaksDPNGOlUVOza
	TTjinsyZgv3ZkP5Tlput32zQBn67ZEP2KpMp3ZvaswGFErYhHMpq7MLKJamurpg6qYOij3IdiC/
	FhcR6ljvBjNHif/aH+YG/oBkg8jX596wWVSEDYmEzUIRugN/kfo8h+rEfLg8W/YUyGhyBZlM8vx
	6GYxYV36cjlwRKju/wKPyS2q6Eqws78+YQFqUL7DqQxt910x7X/euxueqlcGI8A0eLAFrPXHObZ
	g5ttN0Og4+A2Dq+pk4SGYGpSEbUakTkdUX+wzkaTmAhoidlHhh5THlNyDTrW7ftfkt9XP7cVIXx
	QqjaHonLfJDtcz+q6jZSHYKueUja6T+R99h6VmQjitPKjzlzTR40yqID9iMiZ6hoiQGsYC3ByxY
	vl4HbMO/nwq+Z0rfQTid1/fO+Gk27gzDahch2EVGa6ATO43H++RXpl5JiSm4bs7hx5gfAA10qIB
	Iha5zP3AU3ouSVzsKa4HrVI9bHx5t4yk+bvdGxLzZ6/9wYtbo5srZF6KR1CE7ole9Og5BFJ6gOu
	7ZH6pfkcqiu3s9iejUVNAfZo7QxOdr1vi2I5m9I9FHlmsw5JcRXFVnoxpuHh3RWeNx6BolwiuOL
	gYxRQaxnnz+MXyAfsQIWllMMlftQ==
X-Received: by 2002:a05:6830:2b23:b0:864:52bf:5810 with SMTP id 46e09a7af769-8657994da1amr2025002a34.21.1797348132611;
        Tue, 15 Dec 2026 07:22:12 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961473cfsm2133205a34.8.2026.12.15.07.22.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 07:22:12 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Chinmay Singhania <chinmay.singhania@gmail.com>
Subject: [PATCH v4] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Tue, 15 Dec 2026 10:22:10 -0500
Message-Id: <20261215152210.31489-1-chinmay.singhania@gmail.com>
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
on 64-byte full-speed bulk endpoints), a userspace writer already asleep
on tty->write_wait (such as pyserial with a write timeout shorter than
500 ms) can miss its deadline even after the URB has completed.  Sharing
acm->dwork also stalls TX wakeups behind synchronous usb_clear_halt()
calls during EVENT_RX_STALL recovery.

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
- In acm_suspend(), cancel acm->wakeup_work while leaving
  EVENT_TTY_WAKEUP and its autopm reference intact across suspend; the
  held autopm reference prevents autosuspend (and guarantees a resume if
  autosuspend_check() raced an async write).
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
Changes in v4:
- Drop the EVENT_TTY_WAKEUP check from acm_suspend()'s PMSG_IS_AUTO()
  path so runtime PM protection relies solely on the transferred autopm
  reference (requested by Oliver Neukum).
- Clarify the commit description for waiters already asleep on
  tty->write_wait and align the acm_write_bulk() comment.
- Link to v3: https://lore.kernel.org/r/20261210164524.16269-1-chinmay.singhania@gmail.com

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

 drivers/usb/class/cdc-acm.c | 38 +++++++++++++++++++++++++++++++------
 drivers/usb/class/cdc-acm.h |  3 ++-
 2 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 6281b18..51f642a 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -606,10 +606,27 @@ static void acm_write_bulk(struct urb *urb)
 			status);
 
 	spin_lock_irqsave(&acm->write_lock, flags);
-	acm_write_done(acm, wb);
+	wb->use = false;
+	acm->transmitting--;
+	/*
+	 * Transfer the write URB's autopm reference to EVENT_TTY_WAKEUP so
+	 * runtime PM keeps the device active (or resumes it) until
+	 * acm_wakeup_work() runs.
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
@@ -633,9 +650,6 @@ static void acm_softint(struct work_struct *work)
 			if (test_and_clear_bit(i, &acm->urbs_in_error_delay))
 				acm_submit_read_urb(acm, i, GFP_KERNEL);
 	}
-
-	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
-		tty_port_tty_wakeup(&acm->port);
 }
 
 /*
@@ -1418,6 +1432,7 @@ made_compressed_probe:
 	acm->ctrlsize = ctrlsize;
 	acm->readsize = readsize;
 	acm->rx_buflimit = num_rx_buf;
+	INIT_WORK(&acm->wakeup_work, acm_wakeup_work);
 	INIT_DELAYED_WORK(&acm->dwork, acm_softint);
 	init_waitqueue_head(&acm->wioctl);
 	spin_lock_init(&acm->write_lock);
@@ -1650,6 +1665,9 @@ static void acm_disconnect(struct usb_interface *intf)
 	tty_port_tty_vhangup(&acm->port);
 
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
+	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
+		usb_autopm_put_interface_no_suspend(acm->control);
 
 	tty_unregister_device(acm_tty_driver, acm->minor);
 
@@ -1692,6 +1710,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	acm_poison_urbs(acm);
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 	acm->urbs_in_error_delay = 0;
 
 	return 0;
@@ -1710,6 +1729,13 @@ static int acm_resume(struct usb_interface *intf)
 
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

