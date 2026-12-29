Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538967;
	b=OddLrS4mF3g1BsGNXFAEDSz7fMEUXH9mMLo5duI3UcKFL3WwvrBmI5YVMEj6GKcFQcUj
	 wkq+zUKEBc8xoRDtSUn9qRIJoL6S0cYUfeSZIrDGOI08Du8sfQ6iIOijoO3TmPQvic4oq
	 HkiB3yZD+k6rVeoalTvnkMZOP9I3maUQ4H/9NJtlTy2vPswaZpASvWb3CYWoSyfsgCSRq
	 eG/my1QIK0CCQFXuth5YvlQMCTPN4FeHw2Cnl++7jsWDp5xA1toOURI2eiHz+eezBxDCn
	 CZH26NpLqCTVKD8CISVyOCMggvVmyyEwFcksT9UkoPmOnu+G5cuAEMsWaYrfIG5kJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cz/gTPKLmpo5d9Hq7WPI15gcmWzs9s8jKyIa+DVsjj0=;
	b=tEvq9u9um+QSBdQAoqly21JVT8/zistOloiGhoqi1Gz8DxxlYd1a3DNrYjvrCtdP/Dmo
	 pkrjpUNOiJSPWP8VPnUmFbw3jgZeJGz1ukcen7FwRdBtvPEhCFJNw2qO/AtLElUyuyc1T
	 qXxE4cW8f4PQSmDws5Wd3YO2swUY2s2iGtO1VosEPQvDgUAq4svt0/nwc29iYkz2d8ivY
	 DeZKIZUXA1OKj9K48sS4rc82Dx8uY0pGJVYxKpelQmqGDGgkIhRrUlCko/kfLEhRfekBn
	 rNxVCGGYTbkd7OmknQ4XhLD8GoIRwFCmrvubKaQBCNKmSkPhJsosmbtwGBiU1SW3ihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3Ey1Yxe;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3BA606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3Ey1Yxe
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f715bcb8fcso36455475ad.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538966; x=1799143766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cz/gTPKLmpo5d9Hq7WPI15gcmWzs9s8jKyIa+DVsjj0=;
        b=l3Ey1YxeWGW4TBrGiPqtogGAyLZU5rJVgHFodmC/FHP9sYoclATfW7Ea3l87fkHS5u
         Wi1sXlzsK72Wa7bfw4OvD0eXS11PSAc03bdkEj4zX3JRNRN+vHt9ttbSDWHRzhtpuVBs
         Ab0npn1c4/Ahas4xucgRn5XbuADpU+fEwkyuX6H6xoz8D3FJw5T1BZ2qwQCH7Ezm0hxs
         vt5cXD3bm8Odpm5A6t6sDzA1Hsxmf9oTs5IboRrlKBSp8Stvc1RY05n26nCrBRhEg41U
         h+DamMoVFI2co5Q3J0CIHvPGKIiKAly3v1AoRDFMAvnOFnv++ycWIFeYOXjvcI+XcISb
         Llxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538966; x=1799143766;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cz/gTPKLmpo5d9Hq7WPI15gcmWzs9s8jKyIa+DVsjj0=;
        b=gLXabDmaTN8MKVHIvjHHFMtCOOWQzR12zCWIDj9K5D6G43KYZVYX9XFjeRlMj3rj1Z
         PL+d7oG3nlzsTbAePeYKnZEsx6+DeOxE/owBSQawtI6RWUkX3wbtVQatlNu2WvUQs1z5
         89cKlsWti+O1YhVXjBtfmOOHfrL7BTfg40cejOG/HuWn2bu0ScXRLqxOmHZAwt1rsVN5
         R7e87eyNRZB+0ye9TUms/1lCoB8m0HKKTUDyJqZm5crTszTJCi4zUTnvbNgV341DnVnb
         NPnOjefIgF0PkAs+tyNnl6qbc0OHUOJ31I7i33vWXh4zB873pYmTo0KttLeFOoV2PAKA
         be5w==
X-Forwarded-Encrypted: i=1; AL+hErFHmCUQMHX6eiu3f08uSkG6gopTM8rXSp9YmrR3tGHxBaitSUuKvgQ0WZVsIESkE6okMllucK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlqsPdWpT6ipkhLAgZqt/m0pzyC9/S8iNqN1uj7qlu/q1/W9HD
	AnobfaGWh4M/1f7HyBEpCZGFD4J7aTOGqNKLlaH7F8Zc1OgZOvQSdnMA
X-Gm-Gg: AZFdTZf6BRN2H4rOtQVg/DpRzCyPS9n6Pz0YLKUnOPOeffV7Mp+ZbT33DerJJbhL5ed
	ZH50YIe5lgTSy8MsV7/qv8bsB6lzP6qVeW+Ofe2fDcE5wgHQwBgodxjW2PKYqHQCdWzxQs3lTXT
	Vx6k3xJXFCOHTdf2b1Y6bukv5crgpel355N6yVim3zSqGxPYbm7fKLaTbDofJnCxZvrpfLQFS+7
	swJKTq7n3po2oV2ZQrH9pV+vEIR2HE1UsN49wApqpSsC+xVr3rrYkiSIGIClejsJLShmGD4/IG5
	E27bXk5ArNP4W49aYMV6anRFLIP0GqfD30x7AdDuxlyyRv/9nen4Kc90UYE+ly3amt8gUipSRCT
	bAOSd3NvY1Wp9c+SmK/tNqhzsDrbndRFCa4XigiS1qZZR5yE8dfORGzTcZBOqzeP0zfs07f+5nW
	/6JuwsE7hYL2Zh4rewgItnwpW9NqVZf/sQvwdgNWX4bM5fSJg6fQaev6L68KJG1niLsORb3wEHT
	tVRJ/5dYBeiTwX8mTbtqviW2sfp7mCS41ofWhDIiI44HRqjjotvsKPTPcyB/zA2yDjwGL7ZPZf4
	979N4DOno8GXk8gscXz4rnDprTnne3T4Wn/N/2JybZ2O/vWsDsfjuT874w09ayBf
X-Received: by 2002:a17:903:181:b0:2f7:1d6e:aa5 with SMTP id d9443c01a7336-2f77236fc2dmr191815945ad.50.1798538966392;
        Tue, 29 Dec 2026 02:09:26 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm203534605ad.67.2026.12.29.02.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:09:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: bcm203x: poison URB before cancelling work on disconnect
Date: Tue, 29 Dec 2026 18:09:19 +0800
Message-ID: <20261229100919.2935302-1-0xbeac@gmail.com>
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

bcm203x_work() submits data->urb, and bcm203x_complete() schedules
data->work in the BCM203X_LOAD_MINIDRV state without checking
data->shutdown.

bcm203x_disconnect() calls cancel_work_sync(&data->work) before
usb_kill_urb(data->urb).  If data->urb is already in flight when
disconnect runs, cancel_work_sync() returns immediately while the URB
completion callback can still run and re-schedule data->work before
usb_kill_urb() finishes.  Once bcm203x_disconnect() returns, devres
frees data while data->work is still queued, leading to a use-after-free
when the workqueue runs.

Simply swapping usb_kill_urb() and cancel_work_sync() is not sufficient
because an in-flight bcm203x_work() that already checked data->shutdown
could still submit data->urb after usb_kill_urb() returns.

Poison data->urb with usb_poison_urb() before calling
cancel_work_sync(&data->work) so any concurrent resubmission fails with
-EPERM and no completion callback can re-queue data->work afterward.

Fixes: fc501ad7a10a ("Bluetooth: bcm203x: Fix race condition on disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Found by code review; compile-tested with W=1 (not tested on physical bcm203x hardware).

 drivers/bluetooth/bcm203x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/bluetooth/bcm203x.c b/drivers/bluetooth/bcm203x.c
index 23790ee..ed3b1bd 100644
--- a/drivers/bluetooth/bcm203x.c
+++ b/drivers/bluetooth/bcm203x.c
@@ -237,10 +237,9 @@ static void bcm203x_disconnect(struct usb_interface *intf)
 	BT_DBG("intf %p", intf);
 
 	atomic_inc(&data->shutdown);
+	usb_poison_urb(data->urb);
 	cancel_work_sync(&data->work);
 
-	usb_kill_urb(data->urb);
-
 	usb_set_intfdata(intf, NULL);
 
 	usb_free_urb(data->urb);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

