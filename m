Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644896;
	b=ZWefTdk1WGU9CFgMjcgw0yrLAN5zxFyrA5I6wd6Hya2RqkQQu1OAYg0X+U52EE+VfuUA
	 522WXmWc02RzJNUmGzdJ9R+2FlRItOAJFyvGWxMLGar9tbQ7MIIAs9GbuqxEUTEv4dO41
	 hZHYaN95WhiIh8aeznbEENpgLKs+iIlA9ZxWgX1580lns2dv8yyFbhLPrdDHgGwYLYSMy
	 eK1uMCoIUp6/p9uk8U7AjDXxPSqYpp1cyJhktYuORL0rIdjFPh1fVPiV/JLHTI1NrNgCE
	 8EdaQZJQFMGtF4Tz/yiB8D9z2ZUS9XvD0jwVY1pfHovxXPi8JjMTFOwb8rnKgIakcYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxrscVnS4qB0LLWBr69Jfc0jYrRJlvAcO3Ze3G677Xc=;
	b=OlNY/Y9zgcot0XFAENYdoH3cPduvLQSWFMHsvUAYdv2YV729B+mrhjxHFiiIng/x9tL4
	 yZ7E/YZWiPPuJBThVGSrZ8GpqRMBnf4gXIsJSzbYflpVxmxNOHfZ4pghcsYxFhrB3BNc9
	 JraPFA/zrxTM+3AKscXdOFVuMQkmlzYePJ8bSlo9PTrpp7f8OTRap0i22P1cOayyV9Edr
	 oUnvSPiEnIGZ7OxgkiIRyq3qbk2fvnHebX1qfcMsYzYwfT7CttT4X7XLuiClAoE5C6Pbj
	 md56PNNcGiWcIHS66eK5X68t3d0qZNnMXWzpM8Qs2gbEgvGEwoKN6hVRBD9TydeY6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRhl8dUV;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781C1606A69D
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 781C1606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRhl8dUV
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so8682028c88.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644895; x=1799249695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxrscVnS4qB0LLWBr69Jfc0jYrRJlvAcO3Ze3G677Xc=;
        b=dRhl8dUV+0jIvBUUN0PrIJGumSwP9XrB6xfkFJw1gqVze7m6lhMkqpq4HiAA6aq6IS
         9oY16b67pnhe3GSXysFAQPkDKBmzq04Y56dVQrDlGeF6Eif+rhr/vOubwGWxO5v56WuU
         AbP7KcNEHr2Nhl3qbeEjAsTT95+EKNPJWCDQdErB5Kid4HVoAzTO/j1iwi6CSjqRhGh9
         bMt8ZzsUMAkMgfeTutNs91OwAetpBCXzzktAt6LQPsKG7NuB4UDq28+H9oE5y+PkK510
         x431dMad9JGOPsKdgeq1aDCiuIAR+nCCyrVQbbeK8t7Vn2woHbEIdRJm8iJvAdv9BaU0
         0Mtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644895; x=1799249695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zxrscVnS4qB0LLWBr69Jfc0jYrRJlvAcO3Ze3G677Xc=;
        b=VEbUahkpAHkbLT906W93QBwGIg0Zhv+bfsCTKNEsvAx+E9XThxjofGFMRnCkpOD7Po
         3q3o9pQ4lpWGhIyQ8vJmloEEEcrh+sHWL1eNWNcgKbVeWBZkcQI4KehvaVt4+0iYsFJM
         1w2nDsADHqkAApxKVfwAXLdmeVmDBevi5j4slFYhjt+736KKoT9fDW4zrOG3oIfMmy4H
         Ih6f40jNMG95L/8vc1homVsTwBjZWboDntG+YKC/0/EDNR1cjdFBTP2eH0qMjO72bOVO
         G+77ntP1ppjhQwkSb6FRKAw8r60PiExSdoWkld3GhTFLKZL9qqtK4icBB6Dqh2xBBKZi
         VgFg==
X-Forwarded-Encrypted: i=1; AL+hErE9yF47drQEwB+cehSKk/w+Bis4/ncMkLkibiuFbBSpRMM0sguKRFtSjVA6eEUw3MK5kQ+ZQ44=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwtZgpUi3t2gu5fkuXjyE2PKHwwEIFN4GYcYbkIW+rGQDLZ/jP
	Eb7i1J1kLKCRp+vsORimzURYp7oibKDh39MOnWWl179fX0W6FpR+gDOV
X-Gm-Gg: AZFdTZeLAlbH20bIfEAWlcVfTuZWBnW6/QrS6bt9NHxTLZeri2pwsA4ss9jVrnu23P6
	nK+j2dOwpKEsPeAn/PDvL8WSzSJSYfxoLm/qVne5gjAKAtBQKXtNvA0JXjoK1ztUGzsuTQHIaKf
	kx0uBBIArGmsEcb79fvdCfku+jZobFDzhe1EwR79FStluZXqScmx3dZObMvEB22R1NffzaJ3Kkm
	dcez8DFkXoPO4cJlxpi1p914xo2zmYccqRGO40e0xPFVO8Gd1PfotFvJsZICTfPLN1lQBI/EU1W
	jXrdC08mUUKySb+7BlKJBWOab+DFlUP8lvl2HPuSaWH4/hriy5h/5NZ2sTF7KNj7fpweiAoZIzz
	5otRJS8S4GRLFI/L/nco4yyCQ1mY1MLI/ndN4UhGC0081KwXaBlibcrVzVtnj4BD+TuHWFdWk0S
	PSjvSy/GBL+fa4rL5rFlaDa0fpEr1V1VkoQrkoAWbl9RRyQe9YgQVpRrVXYBV2GcWXW2lhw0bgz
	VCB3A5zmgvEayww7fPijpo68N3AYG2BqZIVnr2DdtOeA9n2N9RQWqXY1on7YHaPHQn7hIPeW2xo
	0eAnFAatftnh5rZBMEtblfuLlZB1w+/9O20=
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id a92af1059eb24-1c9b731b75cmr24941212c88.13.1798644895173;
        Wed, 30 Dec 2026 07:34:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm104800931c88.0.2026.12.30.07.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:34:54 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Duoming Zhou <duoming@zju.edu.cn>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: usb: siano: poison URBs before cancelling work in smsusb_stop_streaming()
Date: Wed, 30 Dec 2026 23:34:49 +0800
Message-ID: <20261230153449.1757466-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

smsusb_stop_streaming() uses transient usb_kill_urb() followed by
cancel_work_sync(&dev->surbs[i].wq). However, smsusb_onresponse() only
bails out on -ESHUTDOWN; when usb_kill_urb() completes an in-flight URB
with -ENOENT, smsusb_onresponse() falls through and re-initializes and
schedules surb->wq (do_submit_urb()).

Because usb_kill_urb() does not prevent resubmission once it returns, a
concurrent do_submit_urb() -> smsusb_submit_urb() can call
usb_submit_urb() after usb_kill_urb() finishes. cancel_work_sync() then
returns while the URB is actively in flight, leaving smsusb_term_device()
to free the buffer, URB, and smsusb_device_t while the completion
callback can still run and cause a use-after-free. Calling INIT_WORK()
repeatedly in interrupt context also races with cancel_work_sync().

Initialize surbs[i].wq once in smsusb_init_device(), silently return
from smsusb_onresponse() on -ENOENT, -ECONNRESET, and -EPERM (without
spamming error logs during normal teardown), use usb_poison_urb() before
cancel_work_sync() in smsusb_stop_streaming(), and unpoison the URBs in
smsusb_resume() before restarting streaming.

Fixes: ebad8e731c1c ("media: usb: siano: Fix use after free bugs caused by do_submit_urb")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  This supersedes an earlier unmerged patch that only moved INIT_WORK()
  out of smsusb_onresponse() without poisoning URBs or handling -ENOENT
  completion (Yogesh Gaur is CC'd):
  https://lore.kernel.org/lkml/20261006124545.1778-1-yogeshgaur.83@gmail.com/

  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_SMS_USB_DRV=y, make W=1,
  0 warnings). Reproduced pre-fix KASAN slab-use-after-free in
  smsusb_onresponse and verified 10/10 clean iterations post-fix in QEMU
  using USB dummy_hcd; not tested on physical hardware.

 drivers/media/usb/siano/smsusb.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/media/usb/siano/smsusb.c b/drivers/media/usb/siano/smsusb.c
index 0fdc2e0..97c42e7 100644
--- a/drivers/media/usb/siano/smsusb.c
+++ b/drivers/media/usb/siano/smsusb.c
@@ -88,6 +88,10 @@ static void smsusb_onresponse(struct urb *urb)
 	struct smsusb_urb_t *surb = (struct smsusb_urb_t *) urb->context;
 	struct smsusb_device_t *dev = surb->dev;
 
+	if (urb->status == -ENOENT || urb->status == -ECONNRESET ||
+	    urb->status == -EPERM)
+		return;
+
 	if (urb->status == -ESHUTDOWN) {
 		pr_err("error, urb status %d (-ESHUTDOWN), %d bytes\n",
 			urb->status, urb->actual_length);
@@ -143,7 +147,6 @@ static void smsusb_onresponse(struct urb *urb)
 
 
 exit_and_resubmit:
-	INIT_WORK(&surb->wq, do_submit_urb);
 	schedule_work(&surb->wq);
 }
 
@@ -178,9 +181,8 @@ static void smsusb_stop_streaming(struct smsusb_device_t *dev)
 	int i;
 
 	for (i = 0; i < MAX_URBS; i++) {
-		usb_kill_urb(dev->surbs[i].urb);
-		if (dev->surbs[i].wq.func)
-			cancel_work_sync(&dev->surbs[i].wq);
+		usb_poison_urb(dev->surbs[i].urb);
+		cancel_work_sync(&dev->surbs[i].wq);
 
 		if (dev->surbs[i].cb) {
 			smscore_putbuffer(dev->coredev, dev->surbs[i].cb);
@@ -405,6 +407,8 @@ static int smsusb_init_device(struct usb_interface *intf, int board_id)
 	usb_set_intfdata(intf, dev);
 	dev->udev = interface_to_usbdev(intf);
 	dev->state = SMSUSB_DISCONNECTED;
+	for (i = 0; i < MAX_URBS; i++)
+		INIT_WORK(&dev->surbs[i].wq, do_submit_urb);
 
 	for (i = 0; i < intf->cur_altsetting->desc.bNumEndpoints; i++) {
 		struct usb_endpoint_descriptor *desc =
@@ -622,6 +626,8 @@ static int smsusb_resume(struct usb_interface *intf)
 		}
 	}
 
+	for (i = 0; i < MAX_URBS; i++)
+		usb_unpoison_urb(dev->surbs[i].urb);
 	smsusb_start_streaming(dev);
 	return 0;
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

