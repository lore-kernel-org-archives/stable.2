Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431889;
	b=fkBxSnxM+8JJdyMxn/8NK5wP1vdQmPUBS0iq1syNcqzqp5Ee1U81wNmVTRdPyDlQgtpz
	 /eZX07GrpcybEyjq9g7e6pNJJmDb9DcB2x5xkEEEB/TWgKgIEMZ3/95sZLVXSfqEk4fSV
	 rXJj6qtF6V6tU6v96mrvS8trYgFTy4sgao+OP4rAtEK5bF7XI+fxrLOzgoploDb3Lctfa
	 1J2jEDmmEUIgNImqmffFyTSkWqXCHw1BFSx3lPiFgK35b5vtiVrudn7lt2wdTapE9Z1Qu
	 TrukEEmmA0kcpTcCpEZAF5i9cgqS+R0wSAnFbKEpoD7QNczD1vGlu9BXW+FW2HltdgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AOpLdaHnLSMT5ICs24d2Eppho6SLsymQfYk/aGgwX6A=;
	b=LOHXjRiWJow/QGI0BOVm6KsVyONXJ8nVT4JrI0qL7qrgXuNmmL7Pw75Fz+NqHBxVm5d7
	 1HZPY8reHfoWylmO6Ckf0kTM1qeD8qp4Q5Y1p5YWrtRsJyrKOnGR4HlMPsgBb33A/qaYd
	 VDAHaAjlNzH9pPIiyhU5P5WXGNP159INUJv/T1qfJx1L82QUqmNQAicv3CmWx5B5TVvK0
	 Dty7tlZn2H3o1jUf7tZgRVYTqbH4rNYEeCGUaYZSwRQq9+a/ekt2HHR0vZF6o3s9nbN/3
	 cLtLJ8IkxCH+Kem8LJ9YpQkSJQLpRZ259/FdQTCf6PtEPaZpav5/ixMcNt/BZS74YhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1U0NQtx;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D158606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D158606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1U0NQtx
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so20548365e9.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431887; x=1798036687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOpLdaHnLSMT5ICs24d2Eppho6SLsymQfYk/aGgwX6A=;
        b=y1U0NQtxxrxFCENxDbr/APNEC9cFCwTnZtoytqn+wPPmo7b6pGnJOS/Jcztf0oCTs6
         Vs+BxkrpjAoRQZjuZ6mJk9F7Of+sJjSr+vPYmsLb/eSANJDimSmRgQ0rKRFP5tOICC+f
         K8SLU0ZLDRFaSNYo9MHwEFFknBUsugT8QvJKMv24ykxm+Qi5OmFwkMN9b4JpgPvmHt6E
         8ynt/Ddeelxl2AAiYtMM1EcVob4K7quN6S5NsDoj353vcKPJjHkdBWd2CudT2JJOHeId
         5O5hfp2bpC1Z2oBgbSAO/SbZhO8T4VCGIrCe1QcqCh89OcSdpiqdfiwmV3PLOggI6Smh
         KyJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431887; x=1798036687;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOpLdaHnLSMT5ICs24d2Eppho6SLsymQfYk/aGgwX6A=;
        b=jjbtvUfzhdSxdX3w/4XTC/oNApvgyoU/iK6Z5WZ8fUrfRPhozg9guMmO+pQzTpGOfI
         l30fYZfWvcghDr4fqatAHKvjKar7tR+JcWLOR3C3cc0a57mgOUZJciVHYn093MFJMy4g
         EkC0pO5nnUgoBBScDTTepq43+Gum5VUh6+vpAh1VdYY5O2xuFbiPMZ7lQBYn/nbe2W6p
         bpXkQLr+3iLMLFuu7cZlqhc+Nk1aONhD9+Rpfp237P2NTlOcaSvhxiFGxMWemLF64Pbj
         BuNaaab54TQcRczCRi8EsVLbsuZnV/GzBVN7+O2xHv46w+SnJAtNGI9Ub0O9QeiGm/8O
         CcRA==
X-Forwarded-Encrypted: i=1; AL+hErHNjZrjk0eWvuVNgKtdHMH1fMvR7MYofh6ZSWbjog7BRT2xihpfX5SVtiQMYmIVXtvJlCnuthM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb6vIoWSLevQ8pRk0oqb60W7hD4yECRrJG5BkdfqlUHLXov+SL
	7KoiTB7SHDAVINQQV3p+isW3IZOBWPAW+rQGItjhvNNZQ51Xr61GscZE
X-Gm-Gg: AZFdTZdIuf2LnEUkELuHRSi2IOH10MyFjYf2Lx4xPyEiSsCLKcu1W9caueppOlhRcOZ
	GA9N4iSsGaQOr0Kn8ChSGag7/oSKmTp3YUMCus6VNjMAPDFKzdAICABqCZXuSuJ0LuGt2abJSYP
	PxnGD++h7zeqEUZ4rPMFpbQXyqpymJUduXc3EokrclGdsTW4/LgbZFIG4UWKkrrn3a3Bw+dyopj
	bA8ajvyYXvFP00ddqleqprp8941JqnxjkCIBT3Qaslxo6MePqnNWegE7ZjKDlOPQQSycMx1CyNr
	dDZ7Nw4Sj+SNR4QE5x9aiLR6kKWUDYYZ8in1pzxX2whLEKwjPotN7ebqYV+jWyyUpxR/BmKW46f
	bPOHkfKuMhfwesexRf0joG2Xg0ANS1zJyWI/2xs7JP2L6k2RrUwk3d65cvs9i7yTomd0mwU+S73
	w2jGsM4kbRZd2MFsTdS+fejWKZnGuUrBX9+ALv4QNHWRouN/c7zczlMgHnTSOuBg3/bIo33uJJ4
	H+9vR+ADK5OBPlKpFP+nv1DTtrKnF7RY+lF7zirNuRB8Icl3PIT3qKvoKy/3VjXOZ/NHiBpI1Hd
	3PiGcQXsNF2F9kaUAw1H9KCLYD6XE5sGf2xsS93BplReE+thxCNXvIswZUKgNEx/RbVtxs7RIYf
	AIoOq6XzFSd5ydXDt4UwVHyeIhXD1HKekzlCiLopLlOjrT7TpTyz1cfA/LcZibLIZhPEGrGY4Eq
	h+9m+XjiHjsewQqiLnCkP/I/ZhHg5J76jiq5368Ndg6OPFQate2DDbE5buUb70D9Hn4P1G50WbO
	CeWcklvkWsHTvHTr4sWO794xrw6QgSlo/IyzBnljz8PsI3s7hTtyO6v8g==
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr50954275e9.19.1797431886596;
        Wed, 16 Dec 2026 06:38:06 -0800 (PST)
Received: from DESKTOP-1L2A25I ([185.222.127.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm46108305e9.4.2026.12.16.06.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:38:06 -0800 (PST)
From: Ammar Muhammed <ammarnegm2023@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com,
	syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com,
	Ammar Muhammed <ammarnegm2023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: atkbd - disable event_work before unregistering input device
Date: Wed, 16 Dec 2026 18:37:59 +0400
Message-ID: <20261216143800.461-1-ammarnegm2023@gmail.com>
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
