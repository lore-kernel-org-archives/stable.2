Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764963;
	b=GChFu5MAEsqU+uRTmhUXQPIJS804cqi7++mbwR7ZR+Bi7uKa8AJPraoZSeC6ZvbaL+qR
	 52XAKi0wvuPp/tG12iFkVYBvUHWaA5JgiYZUYJZDaM9u6nDtAplfMuEhCjuarZG7DdiV3
	 77NYUsF+VWHxCMfeTFQAzWMgsj68vWqgEduO0LESF/Ci2gc51hCwqisOTEfLp8WwBIsZo
	 TquAExjXPlNz+iKj15m+SMGz6II/TqfzF59sR+HcrlDFV1d6MmhzhLf5vY4jXDhpw7XGT
	 VhnH7DpbmLWDszKnMU9phayCRk9jvn4ZyLOJ+oxDhXxK5X3R8qy6g8P7QnvztWvJW7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yJdAPSJUUYKo86Ne2SIWq827Y5rUOVRrNOkmwvY2LrA=;
	b=KeRck3X230a9MlYzW7MxbS8XkmfvPrfBkmo+nWN3DI7l99/13iBng44L2JNf1s/nYyio
	 w59xxcVZGM/eWyJ3i5y7GViqh7ZswSeydNbg6H6SyBCOucaNo/A+QnlGBBHl+WjS4BPJb
	 juL4z9spsGg7D0VE+tyb1duYPRCmyggmoWp+4f7fX8biXUM2e+QTV3K7WXp77tuDWLgf1
	 kN2KPyDJRZTiH2H8PUSE4Go2FF4zihOmOziQAQB/bXYGBTvhLkYe4cpCiC0YWcl9DWmHX
	 fBaBoUL/IDTvn7EgvwqhFU7X8hKwjJAAWVtMavmMO+olU5zSfG8PTTRaj7Cc0MldT1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=j-ernberg.se;
	spf=none smtp.mailfrom=j-ernberg.se;
	dkim=pass header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H6kt8ZBo;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7584B606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7584B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H6kt8ZBo
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so1347961fa.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1796764959; x=1797369759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJdAPSJUUYKo86Ne2SIWq827Y5rUOVRrNOkmwvY2LrA=;
        b=H6kt8ZBo6DErEooTHeQHSFcsd58zC/MTXpfbTQsF8x3bwjFgoa/1ZO9RW70wl15XuU
         erIz/svA2yC8s1m9vFWi6yxRvupQcks58gcnEG3wmaf587n5Ac+OSUxKDg3g5/43WnAD
         vMCogPGNUzcnyjN0BliRYxwxOuR1bxAZtNnCd0xXSVq7XDy27DQKR8hFDL0F/mcEXsYM
         d2RABr2YvN9EoWIjGAcrumDUtw6n0FQOWVvaOae0sqVmst2QULXNMk7p3QeViiAk54Cj
         eSRJoB0LHRRwrTLTcdau2v9xopt/aaNavFQ6z0FswhesSQypDEmjX7so1YPrkh5eP/9N
         8haw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764959; x=1797369759;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJdAPSJUUYKo86Ne2SIWq827Y5rUOVRrNOkmwvY2LrA=;
        b=DZMv566+/61IrDFPS0YAKlVnHdjM3C2u/VdQqbl+OL6c/K3WHp0A7wJvzpN8AI/kGQ
         zyL/wpDbvN3ZTLgji79YZPsi3A42r2bWVOiUOY8vdqpOv+vtjUe7rNJFqIR1p1gOeqMA
         EBwKks/vPCbY2jn/dDrVdBH079x5gWx9UIMNDoKDC9kW9ON2jTwDPh41yIjaEplZkK9v
         dqrT9i0eRWYOtEO3uBnEozjOQV3vV2+IsWa+KIqgUKfImG6ZQRevCWKhT9ybAwPcP+eW
         l8eq2TY7ClGggl32manVU5EqrUfakZyV0/GJ0ODKsndLjrbG0q81josX4c4+ovxPb0TQ
         6C9g==
X-Forwarded-Encrypted: i=1; AL+hErEjbR5roIpBABI5e4gHnlZPSzkc51mBmbX+V3pjKjz/PlT9IEzNRDqEwWjnAHSNmAPcr3is4Kk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4K96eIdhEqpfzTdx8pSUw1zByO4Ae6mUeVpmWxDscG8LsC0Vx
	UATa0pOKqWTRj5Wr+38fKCDoc41X18Dq6yZ1HfCx9X5LumDpRlXC2TE8Gcb5evF2n5s4dhVxD4X
	oIWQCmiB9oQ==
X-Gm-Gg: AZFdTZfVWia0ZFYrqy15vWsun9ma1oe4BUc9HJZyYVg8hkBoSqLWCISUfnAOljg8fJF
	O0jjmuD9h3o9kBzEO99AcwqC/rA8Usgl/VMIiOgNU0SKDVRdZNNjKyiXX/CDuyO6caw9VZmvN+B
	SnNLLJoshpndYXDzZngdMnFEGcEQ0g2i5Y9GkoQc0MH3wdUQooBdAYgG7JhWhgmzwX8XWto6+xl
	0C7XYbY8rjlLDnTUOZCbsjnQM3PiixXbVP/WT8D0/5BGRRFYSlyP3vBVuPdLYb5vmJjHRsZImoS
	XXxF1wHvl6fY/yUtC3fXhs6JGqBly2Y5EEHbRyBjMCH6/L+/C2xi/VHPoUWPGIWmGZXcTZfEKwr
	0vlMoVLYFY2oQQPVukHhDWzXovx+f4+SQxgnj5rFxH+IhjMWmCNOrLGPrznkmLtaf8piNnbv5A0
	9Ks2TAvJEj+JEo4fuPGqZt6qoDS3aRaSoNKH5vMDEcRli29STm2CnxzcxfclhWNQyKA/A/MzXNf
	GmJCkSS4AN+zgJioYxllEVrvQFYT9Zz37vWDHS6pMqjlkB8q3WwmwG2jki5CedJhOdZxnmhpn23
	rLCkHugkb226b9jA+NP2c0gOWOxhQH25SjmkC29TpaBkGZJR5EB6sYfuUQB3or/ZOJxwksBuPLz
	Uws5pVLHfyoedq4n0IProEG/+aaA15S/z6dbU0qnP9GfsbnZQ3i7MvfFBGA4DixyM2MQVTrej7q
	v6DmI=
X-Received: by 2002:a05:6512:124a:b0:5c3:7e6a:2e8c with SMTP id 2adb3069b0e04-5c3b4bac099mr113702e87.63.1796764959263;
        Tue, 08 Dec 2026 13:22:39 -0800 (PST)
Received: from localhost (78-68-185-168-no2360.tbcn.telia.com. [78.68.185.168])
        by smtp.gmail.com with UTF8SMTPSA id 2adb3069b0e04-5c3b45c245csm160216e87.45.2026.12.08.13.22.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:22:37 -0800 (PST)
From: John Ernberg <j@j-ernberg.se>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nobuo Iwata <nobuo.iwata@fujixerox.co.jp>,
	linux-usb@vger.kernel.org,
	John Ernberg <john.ernberg@actia.se>,
	stable@vger.kernel.org,
	Wiliam Puranen <wiliam.puranen@actia.se>,
	John Ernberg <j@j-ernberg.se>,
	Michael Grzeschik <grzeschik@puzzle.ch>
Subject: [PATCH v3] usbip: Stop tracking work context in event_handler()
Date: Tue,  8 Dec 2026 22:22:09 +0100
Message-ID: <20261208212209.3537871-1-j@j-ernberg.se>
X-Mailer: git-send-email 2.56.0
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

From: John Ernberg <john.ernberg@actia.se>

From: Wiliam Puranen <wiliam.puranen@actia.se>

The work queue used by usbip is not pinned to a specific context.

When usbip_in_eh() evaluates if the call comes from the event handler
it doesn't actually check if the call comes from the event handler but
if the call comes from the same context as the event handler was first
called from.

This can result in "sticky" devices on the client side, due to the
teardown path in stub_disconnect() being lied to, and thus skipping
the teardown when it shouldn't, or vice versa.

Fixes: bb7871ad99ea ("usbip: event handler as one thread")
Cc: stable@vger.kernel.org # v4.6+
Signed-off-by: Wiliam Puranen <wiliam.puranen@actia.se>
Signed-off-by: John Ernberg <john.ernberg@actia.se>
Signed-off-by: John Ernberg <j@j-ernberg.se>
Reviewed-by: Michael Grzeschik <grzeschik@puzzle.ch>

---

Fixes an issue we've seen in our CI where USB devices remain in the client
after the server side has been suspended, even after the USB device having
been removed from the server.

AI was used to help us track down the issue and fix drafting. All testing,
verification, and final patch was done by humans.

v3:
 - Resent again based on Shuah's request. Trying my private e-mail provider this time.
 - Rebased on latest usb-linus

v2: https://lore.kernel.org/linux-usb/20261123140902.2177108-1-john.ernberg@actia.se/
 - Resent based on Shuah's request
 - Drop Assisted-by tag as those are not used anymore,
   shortly describe the parts AI was used for in the creation of the patch.
 - Pick up Michaels review tag
 - Rebased on latest usb-linus

v1: https://lore.kernel.org/linux-usb/20260803104342.2790105-1-john.ernberg@actia.se/
---
 drivers/usb/usbip/stub_dev.c     |  2 +-
 drivers/usb/usbip/usbip_common.h |  2 +-
 drivers/usb/usbip/usbip_event.c  | 10 ++--------
 3 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/usbip/stub_dev.c b/drivers/usb/usbip/stub_dev.c
index abfa11d6bde7..407ac55d85c5 100644
--- a/drivers/usb/usbip/stub_dev.c
+++ b/drivers/usb/usbip/stub_dev.c
@@ -474,7 +474,7 @@ static void stub_disconnect(struct usb_device *udev)
 	}
 
 	/* If usb reset is called from event handler */
-	if (usbip_in_eh(current))
+	if (usbip_in_eh())
 		return;
 
 	/* we already have busid_priv, just lock busid_lock */
diff --git a/drivers/usb/usbip/usbip_common.h b/drivers/usb/usbip/usbip_common.h
index be4c5e65a7f8..2c91187e6469 100644
--- a/drivers/usb/usbip/usbip_common.h
+++ b/drivers/usb/usbip/usbip_common.h
@@ -321,7 +321,7 @@ int usbip_start_eh(struct usbip_device *ud);
 void usbip_stop_eh(struct usbip_device *ud);
 void usbip_event_add(struct usbip_device *ud, unsigned long event);
 int usbip_event_happened(struct usbip_device *ud);
-int usbip_in_eh(struct task_struct *task);
+int usbip_in_eh(void);
 
 static inline int interface_to_busnum(struct usb_interface *interface)
 {
diff --git a/drivers/usb/usbip/usbip_event.c b/drivers/usb/usbip/usbip_event.c
index 0e00c2d000f8..695af652c512 100644
--- a/drivers/usb/usbip/usbip_event.c
+++ b/drivers/usb/usbip/usbip_event.c
@@ -57,16 +57,10 @@ static struct usbip_device *get_event(void)
 	return ud;
 }
 
-static struct task_struct *worker_context;
-
 static void event_handler(struct work_struct *work)
 {
 	struct usbip_device *ud;
 
-	if (worker_context == NULL) {
-		worker_context = current;
-	}
-
 	while ((ud = get_event()) != NULL) {
 		usbip_dbg_eh("pending event %lx\n", ud->event);
 
@@ -186,9 +180,9 @@ int usbip_event_happened(struct usbip_device *ud)
 }
 EXPORT_SYMBOL_GPL(usbip_event_happened);
 
-int usbip_in_eh(struct task_struct *task)
+int usbip_in_eh(void)
 {
-	if (task == worker_context)
+	if (current_work() == &usbip_work)
 		return 1;
 
 	return 0;
-- 
2.56.0

