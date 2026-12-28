Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423240;
	b=VLFqrLD3YZ+Ui0KsDq4B2MDUJRrNDYyvwAAIBGyuv/Vlzw+ctEIBnG7foTFLlTi4DwMC
	 KTqYKSsKbGNLtTLr0HSQkxyyH0Mgi8Sd4i01F0p5lEbPCP63ur+hzBneU6eEuLB5y/jt+
	 oZalYnY4pGwnvTuS2g2mHW+GJkjYyfcTLt0yHrJ7cpuchlorTVY4VPxdYTDc94DZ5BkGY
	 9NGXpLRyTpZuH0VM8zhBfhsGUu/A3sP1kwZ4bkfhcgoMOLM9ViRJpT1qiM2HEutw2cCUG
	 UsClzF5YTVKDQKW/vDyecmQOxWl0m3DdTgYf9BIcF7MWtd1jy1a3pyun7twFLBaRVyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nygDGLk4tM6BxZJx1H8b6rgfd8MClieeMCvoIpxUz2Q=;
	b=Rxl9PmrkSiRtGx7RB9ypq/jGq/2Bh3b4QwjvueQuV9tDzqhxYkuEoQJQGy2d1bb09Y4M
	 UIW34Qn3kV6bb69dxF3XwI/ZxV4p+zmVYavA6Tu117TrCgTdeL54DadCiXzUiQPFX66q3
	 omg9w5oGf8+A7KvxilaFB31lZ/ZBw2XtUsLLaXoXmPAhCjCgnhpeFsEoQNTHedUcaL9N/
	 o4zg6PhYmbEPpBVG7s6J0OSjIImeGSWMGkMbD97aIpOG4Kc8bvt4ixyzbEKaTkbDvuIbE
	 V124iWW82x+hmA7ue0ll88Ty6mU9ubdEljmX1YkB+AIz+OuKC7s4YpDJMqJlSsMIrwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gt.tech.gov.sg;
	spf=pass smtp.mailfrom=gt.tech.gov.sg;
	dkim=pass header.d=gt.tech.gov.sg header.i=@gt.tech.gov.sg header.a=rsa-sha256 header.s=google header.b=c8m36oNx;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC58B606A32C
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC58B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=gt.tech.gov.sg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gt.tech.gov.sg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=gt.tech.gov.sg header.i=@gt.tech.gov.sg header.a=rsa-sha256 header.s=google header.b=c8m36oNx
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9237721eec.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 18:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gt.tech.gov.sg; s=google; t=1798423239; x=1799028039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nygDGLk4tM6BxZJx1H8b6rgfd8MClieeMCvoIpxUz2Q=;
        b=c8m36oNxmkeGlO4xa42eLlj6z+r3zXWWJH6VYvzruj1e28eCGLNqlBO/gyu3kqlch8
         0MXwGDGfe3IYSIrQXHKqh69G5BtUipkxTm/Lfkqo/k8ZQmXcJLhVlL0BgoGXb0FuVTgR
         QdO2YBHKP0BgNab9hEv+a2jtk6+Y/sfqpZNQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798423239; x=1799028039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nygDGLk4tM6BxZJx1H8b6rgfd8MClieeMCvoIpxUz2Q=;
        b=gqw5z5/Gj63zl4j9ShHLAxvdtH/xVcFU5JFeGw6XtYjcvsscyTwRaA73YPZfH5HS8D
         O0Kc8P2AQ5EaLhmaGxzXspZIxjDQ6iC/MpO3zB7scFAD/DGNjfAQ5AUnBgDTyy41gmCw
         QoEqmYxriR7H8+dBic8uhagZd9pmiZapqWdBDL461P9UUGQYDwoN4YmNf+mLd5qha9a4
         HXgrsnCjEEiesPMpJ42RXONTjtO0OpuX6LRhPnI0TXo0kxpuDe787F/DCW+4+LfJkVBH
         XQScaZ51Mc4rAWOzHR1F9Y2rXmEmEu8jNM3f6jd0olmTXnALgW897NAW3ZT27LFBMdoe
         nNtg==
X-Forwarded-Encrypted: i=1; AL+hErEmD0l+065bgDNqegGZZwo6LCcJMuZGmDTcBcrR9Cao/EOg72R0f+O1XLTtGKOpK3KMG+DRdc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHQzxpdfBdf/5CxrEdVHCL5WB+o8+cJjJ/CpqK+aIhAedLM0OZ
	7AwrNrG/fTv98wKyTsm1c8/uIUqCH8WFJJzxouCo0I+yUuYYW8OM8L9E/cC3IfH6f4E=
X-Gm-Gg: AZFdTZeNUr4rOgGYUr2Y0mbk3CxC3u4z094oEZLOHeHbceUvr/cUsscZDfXdtxtd+bW
	s0b6j9uhxYG5l/F97Z7A0/zTBjqxGqcOSz1zx+WabtrkD+vL5rb0beVqLuUgbc0WOTCkw4u+ooM
	F5hRurUBsAhM+5/DyGF+91QGCeSfvdbTawzaH3jtPglly1z6F9u6Yb+BOM0hnd/5P+ThMunfCIS
	LjFglQ9+Rk3FXueqdmERC7QsinzZrSLNHkQd2tiq5xhpdwTU98IOiXpqCLFBO6Y8MLVcW7pXx1C
	KuXKGKeZKLNwZXD08O1vkJo4OGtRa1I+JlAdLafgxtPLc+KDO6qjuYitjEYCzqkb0ahrAM4xl1v
	AWT7JrGSjGRBPH6yVSppsEbnVOFHPgtWezKkUkganFs6vwPYG4Hmdbl76SNOJoDoKmUYJfak8GC
	NjI/taGK6Silcl1Wc0c7E2Wqx/2Q+L3okhnHF+Z1jS3eSe3decVzRsRYE9rP9QnBDCB5bIy0MsG
	qmZNuA6KR2PScO3ekJzZTW7T1A9vDOFGDkhSjzMsJcFupZo6TKfS99FcDy3n+CZEz1Ug2jBU0/d
	NQNC5jcRwLs3zOmwLFqLytkqvKueLJm018yrEo0iLWeWWM4/OeOhLGbXsdek1/DnAzX2QZCQrN7
	ooDnA
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr25743654eec.12.1798423237536;
        Sun, 27 Dec 2026 18:00:37 -0800 (PST)
Received: from LAPTOP-UUUVNN1I.localdomain ([117.20.149.102])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm62856213eec.15.2026.12.27.18.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:00:37 -0800 (PST)
From: Wei Jie Law <law.wei.jie@gt.tech.gov.sg>
To: Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Wei Jie Law <98lawweijie@gmail.com>,
	Jarod Wilson <jarod@redhat.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: rc: imon: fix use-after-free of touch input device in intf1 error path
Date: Mon, 28 Dec 2026 10:00:19 +0800
Message-ID: <20261228020019.17916-1-law.wei.jie@gt.tech.gov.sg>
X-Mailer: git-send-email 2.43.0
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

For an IMON_DISPLAY_TYPE_VGA device, imon_init_intf1() stores the
registered touchscreen input device in ictx->touch. If the interface 1
rx URB submit then fails, the error path frees it with
input_unregister_device(ictx->touch) but leaves ictx->touch set.

Interface 0 is already probed with its rx URB live, and its completion
handler keeps dispatching on the freed ictx->touch: imon_incoming_packet()
calls imon_touch_event(), which dereferences ictx->touch and arms
ictx->ttimer, whose callback imon_touch_display_timeout() dereferences it
too. This is a use-after-free driven entirely by the USB device with no
host privileges, and is usable for local privilege escalation.

The interface 0 rx path takes only ictx->kc_lock, not ictx->lock, so it
runs concurrently with the error path. Clear ictx->touch before freeing
the device; the existing timer_delete_sync() then drains any armed timer.
Also read ictx->touch once in imon_touch_display_timeout() and return if
it is NULL.

Fixes: 21677cfc562a ("V4L/DVB: ir-core: add imon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Wei Jie Law <law.wei.jie@gt.tech.gov.sg>
---
Reproduced on 6.12.118 under QEMU with a crafted iMON VGA device: the
unpatched kernel hits the UAF, the patched kernel holds. The UAF was also
taken to local privilege escalation on a physical laptop running a
vulnerable kernel. The code is unchanged through 6.12.123 and present in
mainline and stable.

 drivers/media/rc/imon.c | 21 ++++++++++++++++-----
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/media/rc/imon.c b/drivers/media/rc/imon.c
--- a/drivers/media/rc/imon.c
+++ b/drivers/media/rc/imon.c
@@ -1083,14 +1083,19 @@
 static void imon_touch_display_timeout(struct timer_list *t)
 {
 	struct imon_context *ictx = timer_container_of(ictx, t, ttimer);
+	struct input_dev *touch;

 	if (ictx->display_type != IMON_DISPLAY_TYPE_VGA)
 		return;

-	input_report_abs(ictx->touch, ABS_X, ictx->touch_x);
-	input_report_abs(ictx->touch, ABS_Y, ictx->touch_y);
-	input_report_key(ictx->touch, BTN_TOUCH, 0x00);
-	input_sync(ictx->touch);
+	touch = ictx->touch;
+	if (!touch)
+		return;
+
+	input_report_abs(touch, ABS_X, ictx->touch_x);
+	input_report_abs(touch, ABS_Y, ictx->touch_y);
+	input_report_key(touch, BTN_TOUCH, 0x00);
+	input_sync(touch);
 }

 /*
@@ -2358,8 +2363,12 @@
 	return ictx;

 urb_submit_failed:
-	if (ictx->touch)
-		input_unregister_device(ictx->touch);
+	if (ictx->touch) {
+		struct input_dev *touch = ictx->touch;
+
+		ictx->touch = NULL;
+		input_unregister_device(touch);
+	}
 touch_setup_failed:
 find_endpoint_failed:
 	if (ictx->display_type == IMON_DISPLAY_TYPE_VGA)
--
2.43.0
