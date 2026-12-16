Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431878;
	b=uzownj35/3OvRRJulN5OY/KQJsMP6MfWHrTYEiSva5IaNZg7MozZXJqiD+yKWbCOovSw
	 bDp/4GHDqTYAacTZr/fUX4vfaVyFnbJFNJ7empMfO3kpnNmUmXGS5kLY0lIG7I4gXRsKE
	 sH3091TciyV6Egqp7l0fZq2Tj8z9qvHpI3F+XiDnIchkykKumToeOXDLUGiwhXkm0JY/Z
	 Rx81oz0/MxrTapNFMYsnzrVi+qDqJTczMLituPRhduvjnjInRuA93JagsYRiJz7esVoT2
	 F4HWBAhuiAUUWSKaVm9PEIukwfxSrTlWgocqc5UnroZcVFwjYJJtDAkMuEbt2IrpgmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AOpLdaHnLSMT5ICs24d2Eppho6SLsymQfYk/aGgwX6A=;
	b=IxkngCZ7KfJvH339rV++6amtQDRUvzMuyTDgeTpq9MvWWpxMhUs3alT5cMx6Zi7rbVTE
	 8ronMidhIwY+2n6vg4LFbqD8vgEc2lsr9NzbIvCAGINB61pd6S+DFTxvGaOex0ZBBEMK/
	 4ioa7oZe/i4802iJd2R64Im8A6STth+8dJ/qjR2yfTMrq9PZdyXvwUEf4EYQDlpE+smhy
	 aMfWbJi8N3uQAIVMtlu5e3aRz0k4zYoG40ajM87jEYlMSfN85Kb7TjL0CduwfcDTloV1s
	 5pliBtTIrulRfdNL4Hqc7fKiRgtjB8PfaWNHf6F3CVmL1ZaymF4ghSsmMaaL1LDlfvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qhz74gL5;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B43606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qhz74gL5
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1537616f8f.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431877; x=1798036677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOpLdaHnLSMT5ICs24d2Eppho6SLsymQfYk/aGgwX6A=;
        b=Qhz74gL52z5oYJ4mmQw3vdnkqhWG4EKXlJW77s+A4IEi4UKIVN6DXspFH2dYe3TqP4
         RrNDN9YwNNZw51fPjTortYyQwEoZHIjEdsO4/2Ou6aUMaphVmvt/LEP9hDftPm7i6w68
         hG6RY6nspIAE+6Rv275OBkXCAaHBnXfJGsucqBhwdz+uLXLsn+OkRjDl3XW1TPVaG67k
         UDvMgtb5Ylfuj3G3yRIP2egzy4so5/kOzsgIjYWb/6NtddlY0VVwd0QV6xx04b6t51rm
         BDK6O3NT41p14CTdHD5EqokfLatyRtTg8sYOAViixTm8AGIQHnKt521qZ6VopQ6PCjRF
         7g4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431877; x=1798036677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOpLdaHnLSMT5ICs24d2Eppho6SLsymQfYk/aGgwX6A=;
        b=OXWbUKjNfK3eknIZlEoreT93gmviciRKVOlBFmEdtjMg0EDuu/KWzQWfgsGVLEwO67
         GykSxx2R//55qn0igL555WNLGax5lqNWwY111wythdzAey1/qviMhGkPPwZ3oHLLw6to
         iDf+uRBzJGZapiIub/igz6CS0TJVpYumTXP+rAvEFp2Gh+5QyzPprAJpt3ThTTLgtr0W
         QroDV2+hCAFImHdUpdYkBnoseTFdl1vXMJ+W1CtIqs3kkJ7o/O518sgwDMagdAfuXPaE
         LkYKbN2kEns6k80EQxG+bAW3mizoVXawy0WorH30BAcnjgzXRhTD2VOPpG9GFOV0ayRH
         Ts5A==
X-Forwarded-Encrypted: i=1; AL+hErFWiPpQCCgx2+M5YywzQOjEdHLASFKn82koPA+YWtG2zo7GYhk0R325n9SnfF6qi9cbLhogOqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRYwORghgCAngCYfnyL+etVHpIr6YU2CIBMopImsbWMUw6veZ5
	iaubypl4Ehmn7PpKn6LP86UNgapCM7AH87FaOtM8cnUJmTBsHx0LWf13Q/XrTY49FM0whnfE
X-Gm-Gg: AZFdTZdYDkUQCH18d+QrBis3gPLvLG4EMCdGP3SmiHPs/qzLchaCVOrT6ZT7rVYHfqs
	0dbBDsUAXxx+dmO09ZXtJNhCP1v5yx/PNDNFJq7yR6imP7aJxXCaNGvafLB1cdJkUm+ODtPeC1P
	kvuPbA2ed9j6SaGUcDNd09858EH4yQO4iX12r0TTV+jMpJFsnbO7382qOo2c0hYgETW+Uw3LxBl
	pTmlDFQDiTqlyT2b56dCiCPtl+LgFKaFh/QqDltVFUdh+g7sHf5mrroiJYHps45j14q4E1kCkxZ
	BcdMynqsL9XpYn/ScV+zapU4FSWbdkCPK2u/5F7t4613ZUDFqGM7zLY7eVf/72+sta2VQXmJpv2
	plfOSEs7ka4+OqLQKCkRmMFyDb2+a/e2Uph3UZi+ClYTmvyr9M/WaYizYWhWfy7yGw6MSMZAdqu
	WFpYPZh1vKpQwZ1Xkxf+q6VU5xhQlGDlihb1Amf1YRjr+cdXv4b+Dr/fmkk8er6ZNMBM9x859FV
	B5UZNr+fdO3iRWYg+W+W0ovW6yLcywQdibcNmmlLK23utswGu9/j7PswDaOxRLAStR3f1dudy3P
	uXPj8Ha4y6U162WhKAQTGEfOKQUCXmJGnl5GoVZekwmMPmLtKkGW7Wkqyh01wep9O06fpDRmgpP
	ldRPD7WpR1MQaWx34TpaqKr/mp8VC0Dd820vx0Lz51vZEt7lRufv7fUpjsOur053UBMrU2AdLwf
	5Gmtu9oRdNdmhe3Dhr9SrNZI7I5AbBZsWqOfmNXV6LLshcqaKJMhZ8/t7DhxbTR+NqR5aade7z1
	e1OAOTCXEDHT93rf1C+Gqg4Cyi99citS2iydv8Wm9vI0fQM8u5EkLRDcg==
X-Received: by 2002:a05:600c:3f1a:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bd96bbd060mr25739815e9.26.1797431876415;
        Wed, 16 Dec 2026 06:37:56 -0800 (PST)
Received: from DESKTOP-1L2A25I ([185.222.127.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm28990105e9.1.2026.12.16.06.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:37:56 -0800 (PST)
From: Ammar Muhammed <ammarnegm2023@gmail.com>
To: ammarnegm2023@gmail.com
Cc: syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com,
	syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH] Input: atkbd - disable event_work before unregistering input device
Date: Wed, 16 Dec 2026 18:37:11 +0400
Message-ID: <20261216143711.1617-1-ammarnegm2023@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

In atkbd_disconnect(), atkbd_disable() clears atkbd->enabled without
synchronizing with an already running atkbd_event_work(). If
atkbd_event_work() has already passed the !atkbd->enabled check and is
executing atkbd_set_leds() or atkbd_set_repeat_rate(),
atkbd_disconnect() proceeds to call input_unregister_device(atkbd->dev)
and frees the input_dev before cancel_delayed_work_sync() waits for
event_work to complete. This results in a slab-use-after-free in
atkbd_event_work():

  CPU 0 (atkbd_event_work)       CPU 1 (atkbd_disconnect)
  ------------------------       ------------------------
  guard(mutex)(&atkbd->mutex)
  if (!atkbd->enabled) -> false
                                 atkbd_disable(atkbd)
                                 input_unregister_device(atkbd->dev)
                                   -> frees atkbd->dev
  atkbd_set_repeat_rate(atkbd)
    -> reads dev->rep[] (UAF!)
                                 cancel_delayed_work_sync(&event_work)

Simply moving cancel_delayed_work_sync() before
input_unregister_device() would reintroduce the race fixed by commit
0ef7a26af127 ("Input: atkbd - fix canceling event_work in disconnect"),
because input events arriving during input_unregister_device() can
re-schedule event_work.

Use disable_delayed_work_sync() before atkbd_disable() and
input_unregister_device() instead. This drains any in-flight
atkbd_event_work() while atkbd->dev is still valid and permanently
prevents atkbd_event() or event_work itself from re-queueing the work
during teardown.

Reported-by: syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f8a0f50ead274d8516d3
Reported-by: syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1e2ef9bcb29af666b2e6
Fixes: 0ef7a26af127 ("Input: atkbd - fix canceling event_work in disconnect")
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Ammar Muhammed <ammarnegm2023@gmail.com>
---
Testing:
- Reproduced on dtor/input next (commit 4d9765c05 / Linux 7.4.0-rc2+) in
  2-vCPU QEMU with KASAN + lockdep enabled using the syzbot C reproducer
  for extid=1e2ef9bcb29af666b2e6 (triggers slab-use-after-free in
  atkbd_set_repeat_rate on iteration 1).
- Built drivers/input/keyboard/atkbd.o with W=1 (0 warnings, 0 errors).
- Re-ran the reproducer for 10 consecutive iterations in QEMU with
  kasan_multi_shot=1 and PROVE_LOCKING enabled: no KASAN reports or
  lockdep warnings observed.

 drivers/input/keyboard/atkbd.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
index 019cfa8553f9..4a6a84a39b53 100644
--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -958,18 +958,17 @@ static void atkbd_disconnect(struct serio *serio)
 {
 	struct atkbd *atkbd = atkbd_from_serio(serio);
 
+	/*
+	 * Make sure we don't have a command in flight and prevent
+	 * event work from being re-scheduled while unregistering
+	 * the input device.
+	 */
+	disable_delayed_work_sync(&atkbd->event_work);
+
 	atkbd_disable(atkbd);
 
 	input_unregister_device(atkbd->dev);
 
-	/*
-	 * Make sure we don't have a command in flight.
-	 * Note that since atkbd->enabled is false event work will keep
-	 * rescheduling itself until it gets canceled and will not try
-	 * accessing freed input device or serio port.
-	 */
-	cancel_delayed_work_sync(&atkbd->event_work);
-
 	serio_close(serio);
 	serio_set_drvdata(serio, NULL);
 	kfree(atkbd);
-- 
2.54.1
