Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853849;
	b=3z1GibB5AVxd7kFKirV9+u21HjGqsLSig2wpOGzpd7+Iq5qmlMuCg94J5VQzjqolABys
	 tC5e3Cu7EJYldRRuNdNszEPbDHvJs0Gsc3Vl7Y0r56bEcrpV9L058SXNR2O4t4yL9lpG+
	 fRsoXDsZrqK6BIEITProCFZxlTzUtuNdpOQ5JkNlbvrhg4X3AEYHUoLgl6gtnQx5vNRll
	 4se6dp3/dNSCoyKI9SjhNmpz3BLy/SPwYnPx3vGl5LE4WmnskDpESpq6Q8BJp3ANM5+Zv
	 x4uk5Gck+tX2f8waJ5tAV0+HG8QI+iUghlyXtnZNbFVMli/CbvEG3dT+hggTu3s6H5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oDhQoYPLo03/h1LVYk8tMeM5U3zaT2IYGq/WmZC9lv8=;
	b=ecEM4YuteeRaN80FHJtzbw/uo/cauB+0liJ5jGOawIHGzlOkMsKLmX41I/wQn0piu4c9
	 RRpVvhh1Gu1i5oVEV2DMPEN6DySWpYNf8NzQdQe/UpS5SKzz+ZLY1FzKnzQ6wEzhu9KQa
	 gFlVI13mosw+KdYuB+sN/lObMwnD+1DwUQji3ON7Y6iHKlYiqPf7xMDq6tZoLLRByJ7Ac
	 yYHvCxFxfNhxOH+NKm6G1elFSu0vYUVtAH/vTA4F81n7m67PWe3Uk0DC72+Jk+731OtO5
	 V7U1A/9QX+zB+tM5vxuAjZDtgt68YQebJ/Te7AjKXdePUSvhf3LCXMp050/OBkfXwRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkJEPZjs;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3ACC606A325
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 22:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3ACC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkJEPZjs
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-702fd86d674so26893eaf.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 14:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853848; x=1797458648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oDhQoYPLo03/h1LVYk8tMeM5U3zaT2IYGq/WmZC9lv8=;
        b=dkJEPZjsSf5JXF2i8FrOH+TuhcvaIFrWXJQN0frz/JvB4RWxNxGn0an8Rh4xFz9R+J
         8Qm8shTLQv8jSjofuYBqinu+UuXIKFtAUkbDEIPiQDrd1hNzB/y2kxTUtNgN4T5xvxJ3
         4xT2GuFrqyLR5+NcivWR3UkFmH0WN/4nvpYZ6SzBr2KAMWdRMN5GUQCbpLTtbc7z/pPv
         GOh2+BpooITsmR7ZhCglRGuSASAPUICjWMT1D28entyx3ctx85klNGJ4XjNsh/jqGXRG
         +Ct5npJo1ZQO4KDBaNMnmaTmcJZdtiRDwZflR6RlE6XlwV8fN6nO9OlwaxTHchkJF16o
         QYBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853848; x=1797458648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oDhQoYPLo03/h1LVYk8tMeM5U3zaT2IYGq/WmZC9lv8=;
        b=rTR/hKN/OAgbZ0sdOUnUZkL7vwNCmLO2j/xEhIDp5JzX6G3bqiuzv2IqOq5oUwJIhP
         TXDX4Ey0+D/a8lV7R1hKaFh1vXGmEg8YktnTKpZFWz+NakMsB1wdnJLlDyYJ9NoqhTzA
         R+3Otn4yjU8L7XVC/Sfq/apWyh//zU2vIQL5rH93SyDCrcOHxQF6i2jJdArTC1uWr96E
         FxYHnpZc5EDgiu6ORJ7mL1IXMEJdCFpxi5lzlh3NhIBM5LgBwXHKfDanr7Js/Aqeov5/
         QqppmGmAVQbn9FWGVZOGm4RGCgxHn5hmXzK9U/YntRAgx9fSU6bWqYzCLPNTQ5ko7G6c
         mPhQ==
X-Forwarded-Encrypted: i=1; AL+hErH2ePOO4HFJdVDa+cenuxpfxd/Z7bqyamQuwSfpJJNDh4QdMLIzOvwl+z5LCH1/3WxiFSX+v5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5HLnWb5dQYGSUXxdLAwmKHWx5Pbksi0zv2UPeI7o2EH3xwnNS
	YVnllqjLoN+fDe2qPhJD0YLDFGOYhl6LWGQZCueqDzFq+LTBbYqpm9Tnea9ELQ==
X-Gm-Gg: AZFdTZctxusiUR3gatuQGuwQATwTa+sNU1cp+KO5GWofV5GzFxZ6FEGKtN832tnKhSw
	uxgTByqIAPhvIruei+hJNZwNlqCfRGGTqMyTbXuGx5XER+lE3tGeN+mCj+h6hE9qRttk7KvuqJi
	uaaf8/sm+AVfObZM3s63Z3aSyJO5rG1z73776QgvBkD27xpxKjofUG+Rb67FMbDbVh71tvIRa2k
	9kBZXzU0v1UIcH+ZzpW59DEDBArRNlBYQqk7dBW8dt3DrPeH+oqZyMfHAKWHMUkX+yP5V0So3zh
	Pmbm04u9grvKQrNKpsbkKgR8sHnK+CBHWdyNPX9wnv3zjud9XNVuGVylGHCWzRHEqjABgcbwDd/
	U8CLxSG4AuvmAVUAeG4fua1vRrcr087hCYITOyObLn6K7b24/6teYpukx/dn0ISEczT8iCm8Zaq
	NzpNWcIDceKayTIvOxdqWMSg8L8xSZlID26lISx10zicnDnFcz3+fenm5q25Ys37tkiac+dRO5M
	vsYiIEBx8m6Pnsu4w/XK/FGVTAFt8AFF/yVT9Gp4B8GZX4SMaZoOLZrKIZriH6O3E+cMCtA3TZ1
	JWT4c5bhndGFQilSsL+FOG+Lg6W+t4sTX5zvXVM199nzMw1DetiUe4UhGRojcsoRM23G0P/FIG+
	jSrUiludM1IZXIl2qyCpBZfxHRGfr08t8lTNu0/SIdedOIyPIFcCl5xcjONNtwp3OA0SRlpC9gh
	8RcDEFkA==
X-Received: by 2002:a05:6820:1c8b:b0:71b:cf5d:a83 with SMTP id 006d021491bc7-71c29bfeaf7mr3626449eaf.52.1796853847774;
        Wed, 09 Dec 2026 14:04:07 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d96c8aasm3297437a34.18.2026.12.09.14.04.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 14:04:07 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Wed,  9 Dec 2026 17:04:05 -0500
Message-Id: <20261209220405.68881-1-chinmay.singhania@gmail.com>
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
(ACM_NW - acm_wb_is_avail(acm)) * acm->writesize (>= WAKEUP_CHARS while
even a single write URB is in flight), any userspace writer polling for
EPOLLOUT (such as pyserial with a write timeout shorter than 500 ms)
sleeps on tty->write_wait and suffers a spurious write timeout even
after the URB has completed.  Sharing acm->dwork also stalls TX wakeups
behind synchronous usb_clear_halt() calls during EVENT_RX_STALL
recovery.

Move tty_port_tty_wakeup() onto a dedicated struct work_struct
(acm->wakeup_work), matching usb_serial_port_work() in usb-serial.
Keep EVENT_RX_STALL and ACM_ERROR_DELAY serialized on acm->dwork, and
cancel acm->wakeup_work alongside acm->dwork in acm_disconnect() and
acm_suspend().  Because schedule_work() already re-queues running work
atomically, the EVENT_TTY_WAKEUP flag is no longer needed.

Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 16 +++++++++++-----
 drivers/usb/class/cdc-acm.h | 10 +++++-----
 2 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 6281b18..94c2106 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -608,8 +608,14 @@ static void acm_write_bulk(struct urb *urb)
 	spin_lock_irqsave(&acm->write_lock, flags);
 	acm_write_done(acm, wb);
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
+	tty_port_tty_wakeup(&acm->port);
 }
 
 static void acm_softint(struct work_struct *work)
@@ -633,9 +639,6 @@ static void acm_softint(struct work_struct *work)
 			if (test_and_clear_bit(i, &acm->urbs_in_error_delay))
 				acm_submit_read_urb(acm, i, GFP_KERNEL);
 	}
-
-	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
-		tty_port_tty_wakeup(&acm->port);
 }
 
 /*
@@ -1418,6 +1421,7 @@ made_compressed_probe:
 	acm->ctrlsize = ctrlsize;
 	acm->readsize = readsize;
 	acm->rx_buflimit = num_rx_buf;
+	INIT_WORK(&acm->wakeup_work, acm_wakeup_work);
 	INIT_DELAYED_WORK(&acm->dwork, acm_softint);
 	init_waitqueue_head(&acm->wioctl);
 	spin_lock_init(&acm->write_lock);
@@ -1650,6 +1654,7 @@ static void acm_disconnect(struct usb_interface *intf)
 	tty_port_tty_vhangup(&acm->port);
 
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 
 	tty_unregister_device(acm_tty_driver, acm->minor);
 
@@ -1692,6 +1697,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	acm_poison_urbs(acm);
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 	acm->urbs_in_error_delay = 0;
 
 	return 0;
diff --git a/drivers/usb/class/cdc-acm.h b/drivers/usb/class/cdc-acm.h
index d245e60..1578b54 100644
--- a/drivers/usb/class/cdc-acm.h
+++ b/drivers/usb/class/cdc-acm.h
@@ -80,13 +80,13 @@ struct acm {
 	struct mutex mutex;
 	bool disconnected;
 	unsigned long flags;
-#		define EVENT_TTY_WAKEUP	0
-#		define EVENT_RX_STALL	1
-#		define ACM_THROTTLED	2
-#		define ACM_ERROR_DELAY	3
+#		define EVENT_RX_STALL	0
+#		define ACM_THROTTLED	1
+#		define ACM_ERROR_DELAY	2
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

