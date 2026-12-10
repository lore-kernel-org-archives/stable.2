Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917334;
	b=VkrXnIuQfBL50rl5MDF4WyVfhmowt07oJVGLFik0ukVWaleShC4WedU1WD7GAgIa13/J
	 rXKCyBBE/bciR538lz7KdJT2VXNwpnuLR75dLfT0Mj4PXw3P0fakeMMUjwc7kDFn+G/hY
	 9yacmlRWvfkA6RkFEQ6guUBmpBOdgkR+wjYLZWP0U7CnVSMohLGqhTT+h+dak6vJwzC6q
	 0oPZi+Z52YADLEkJckARKTgq2mKCP3+RWnMIYnws7JSYzEITw41ba0psXML1kjGfXG3Zc
	 V0eCy3Q6MKt20/z1UD+1Xs6VflTpQ4W/UtOpyVbUtHbBLtte0ysXBc4JpMG3SNQsUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGNjIAE4MeltHiNuZg2cJcqgzNVQKntu1zMScGf2vLQ=;
	b=VZkKIHbf5V99iwhJybtKinX0t6t+MyjdNp19rYX4vOMkJm4LN4RYempiOAdi5KIUX+sD
	 xbKA0l3rA0sCGNX8nLJhWRWcv1Ps/gPVs98Xu3nPZL7pwfIg7Pc8xSSC2YNcRaiUwBiGZ
	 KdMPpd0jDnz4KpIS/5tOOkaolC5IzBhwND7sCYTpyafW/3gRHODnOdTRpJo8IO6ZiuJDp
	 csCWzzLeZTw7MUK9tIVTEVPLDVqWK0SinoZ89o3/qyHEsvYTYXnn5Xw4twcgAHUwlxK0E
	 Pwf+tvVqVxQf0lyYjM2JW7D3FgOmH9BpO2eAsyZKRyZLETNM2x2Qk5h7TKvXqRdVKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbPj7bJ0;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C450606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C450606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbPj7bJ0
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862b090e3c3so1918a34.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917332; x=1797522132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGNjIAE4MeltHiNuZg2cJcqgzNVQKntu1zMScGf2vLQ=;
        b=jbPj7bJ03J/XdVbkPBjBRKHYuPzsxr7dMIpfjLBYyrJTKJyflvFz5VmeFPfpbjRI0l
         Yo5fZGPVK+rlZD9xvlX4aZUPGwX4gIof9plRGg+CaRtm7Cxezl4cJTqtdDZCyREm8kMI
         /fA9JYprGSs64+R0k1O/3IKJzSWLwYj2ESNdiGtsiHUzCwLuvL7da5y4EHqhDzpJTRyZ
         cRkq3jsFKiMkdBvw3+lD5/a1NXyrS1jE/4LXBkmSmNHgi+0xFhwoIq2VvG3/GOkgtulq
         tHB5XAPASMip/wRheH8pYGG+LsGJhJFa2apR/THdhfKQDxoEufRjYjymLwMKxtNmJVU0
         5I6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917332; x=1797522132;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGNjIAE4MeltHiNuZg2cJcqgzNVQKntu1zMScGf2vLQ=;
        b=IN/HrPJbj/f7NePpp0NZBPv0SFKdHuA0PpB8NTCImCyLatq1nXMp2S9e3DWwV38Pph
         +kC1dMTbuA2dcdyWt7rDCNQZK2G/+QPK/kfuMkHIPgTG8KdTjo+ZNo2Qb6gZ8khfV9m6
         4G9RK8R0E1ASpf2as+ZnUFZIRO5eH9RilMZkEeWQd+Ku8c/derP6zjMlecpSZoqRH2Ww
         YTfkuo3wKHmRlgUbOLbc0UhYqKkYueD6jZUWlAp624BX9CHMebahg4IlusjXJatzJbJ8
         lR8KrsKHDQHn61iTHo89rxR437aw/rvsGp0sG226xavVy8FOZVP3Me+K7wDTF4uIKbUG
         ZsXA==
X-Forwarded-Encrypted: i=1; AL+hErG4+J+z+0SkTKZeu+Pe5AQlP+1ON6CuQkPYjJ+7R19GAXrYIYBErAo9W4gU/Jkine0H6H/hfW0=@vger.kernel.org
X-Gm-Message-State: APuU4Z91CeJzM6VTM1Vf45drFEK9Pe0l8uVymC+HYhDTNFXMdkPhsjAV
	1k3Z94bMgb37sCSsPKaLdjHDXyY3OoxDe6C2tpo6KbZnYUleMaBCObwB
X-Gm-Gg: AZFdTZc95oCC4rZ2egFz/KWmqoRj2ZYCn4Lt4ZjTmJiuYttVipoD2J6bdl5Y/xkHflW
	Wq937WPbReqaNWahVqgJ6W65BxWMs73nROBMD9DTr5TTX/WgTWqPUKZl/bQlZwYptn2o+p/D0Zj
	SyQrDWpzqrEuR39dIU8+WvXqa66f8VESfLD8C/clLbWhvuK1ge/MlQwC0tchmo1R6dHrQ7E58R+
	6AY6gBD7JhznbByCxlkRT66ZM3zVQQdXnXU50QRApY7iMsJZmbPhtL/nCcf25KlUJKK+uG0jRAy
	yG+3LdlhVUmscVydZT8GRup0zvk9jqe2L+w3KnmpOAET7Bx07HIy5hIWS72G35ypB98ydEN9ySj
	ozMOPcalUQu08SeLfKkIkN3LrdA7O1e8otnIcuvSflHx89ymte1OVtkSZpy96Ik61smRPiCj9ws
	7QfZd9ZTu6FqP7WRwHBWd5vQgckvH96J9r6vpqxbTvuw3Mr2j8tiYPpdmgU/axUYfyq93f9Rhrc
	/vndORsG98R5716ZMv6n8ksdnp3P1AwoHtLfTmvZ7ABW5A5GAtWHtMM7zJ5FmQI8RBZz9bBntxn
	selGhwpYtCrM2jzGrdR3kp/siF9U5JJsDg6i0EmRJniA1yYws6kcdYMUaYyeRC3vZE/ak01C6ZV
	sVZHBs2DRrTFLEJeRTjhIA1nyaykmdEtTjQ10Rc4QcLbun9c9MR5Jh84tAfCEjZINCCly3fYWjh
	w=
X-Received: by 2002:a05:6830:25d3:b0:806:d79a:c932 with SMTP id 46e09a7af769-8643c55b92amr4941855a34.20.1796917332226;
        Thu, 10 Dec 2026 07:42:12 -0800 (PST)
Received: from localhost.localdomain ([66.244.70.40])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55d5b2sm5985731a34.1.2026.12.10.07.42.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:42:11 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Thu, 10 Dec 2026 10:42:09 -0500
Message-Id: <20261210154209.78149-1-chinmay.singhania@gmail.com>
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

Keep EVENT_TTY_WAKEUP in acm->flags so that cancelling acm->wakeup_work
in acm_suspend() does not lose a pending wakeup event:
- Set EVENT_TTY_WAKEUP under acm->write_lock in acm_write_bulk() and
  return -EBUSY on autosuspend while EVENT_TTY_WAKEUP is pending so
  runtime PM does not strand a waiting writer before wakeup_work runs.
- Clear EVENT_TTY_WAKEUP via test_and_clear_bit() in acm_wakeup_work()
  before calling tty_port_tty_wakeup().
- In acm_resume(), reschedule acm->wakeup_work if tty_port_initialized()
  and EVENT_TTY_WAKEUP is still set (after system sleep), or clear
  EVENT_TTY_WAKEUP if the port is not initialized.

Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
---
Changes in v2:
- Keep EVENT_TTY_WAKEUP in acm->flags (set under acm->write_lock in
  acm_write_bulk(), cleared via test_and_clear_bit() in
  acm_wakeup_work()) and close both PM races spotted during review:
  * Return -EBUSY on autosuspend (PMSG_IS_AUTO) while EVENT_TTY_WAKEUP
    is pending so runtime PM cannot strand a writer waiting for wakeup.
  * On acm_resume(), reschedule acm->wakeup_work if tty_port_initialized()
    and EVENT_TTY_WAKEUP is still set (after system suspend), or clear
    EVENT_TTY_WAKEUP if the port is closed (including ALWAYS_POLL_CTRL).
- Link to v1: https://lore.kernel.org/r/20261209220405.68881-1-chinmay.singhania@gmail.com

 drivers/usb/class/cdc-acm.c | 27 +++++++++++++++++++++------
 drivers/usb/class/cdc-acm.h |  3 ++-
 2 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 6281b18..054fc98 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -607,9 +607,17 @@ static void acm_write_bulk(struct urb *urb)
 
 	spin_lock_irqsave(&acm->write_lock, flags);
 	acm_write_done(acm, wb);
-	spin_unlock_irqrestore(&acm->write_lock, flags);
 	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
-	schedule_delayed_work(&acm->dwork, 0);
+	spin_unlock_irqrestore(&acm->write_lock, flags);
+	schedule_work(&acm->wakeup_work);
+}
+
+static void acm_wakeup_work(struct work_struct *work)
+{
+	struct acm *acm = container_of(work, struct acm, wakeup_work);
+
+	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
+		tty_port_tty_wakeup(&acm->port);
 }
 
 static void acm_softint(struct work_struct *work)
@@ -633,9 +641,6 @@ static void acm_softint(struct work_struct *work)
 			if (test_and_clear_bit(i, &acm->urbs_in_error_delay))
 				acm_submit_read_urb(acm, i, GFP_KERNEL);
 	}
-
-	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
-		tty_port_tty_wakeup(&acm->port);
 }
 
 /*
@@ -1418,6 +1423,7 @@ made_compressed_probe:
 	acm->ctrlsize = ctrlsize;
 	acm->readsize = readsize;
 	acm->rx_buflimit = num_rx_buf;
+	INIT_WORK(&acm->wakeup_work, acm_wakeup_work);
 	INIT_DELAYED_WORK(&acm->dwork, acm_softint);
 	init_waitqueue_head(&acm->wioctl);
 	spin_lock_init(&acm->write_lock);
@@ -1650,6 +1656,7 @@ static void acm_disconnect(struct usb_interface *intf)
 	tty_port_tty_vhangup(&acm->port);
 
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 
 	tty_unregister_device(acm_tty_driver, acm->minor);
 
@@ -1679,7 +1686,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	spin_lock_irq(&acm->write_lock);
 	if (PMSG_IS_AUTO(message)) {
-		if (acm->transmitting) {
+		if (acm->transmitting || test_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
 			spin_unlock_irq(&acm->write_lock);
 			return -EBUSY;
 		}
@@ -1692,6 +1699,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	acm_poison_urbs(acm);
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 	acm->urbs_in_error_delay = 0;
 
 	return 0;
@@ -1710,6 +1718,13 @@ static int acm_resume(struct usb_interface *intf)
 
 	acm_unpoison_urbs(acm);
 
+	if (tty_port_initialized(&acm->port)) {
+		if (test_bit(EVENT_TTY_WAKEUP, &acm->flags))
+			schedule_work(&acm->wakeup_work);
+	} else {
+		clear_bit(EVENT_TTY_WAKEUP, &acm->flags);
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

