Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209294;
	b=FImouihw8l8qDFZwhP5eqkoVhctUz6IQ7EIkVdqw2/r42iUAX2m+vo/UU3O7CUPjJWFK
	 +Ml/+FbCxJE8gagk7per6LgNIHseJ7H48F90VWMCzxY/k+4FvwzIHbz/sE3gKFG6HUmT2
	 WtjxcquEDZ4G5s/Bw26A9Tx4cuu/Dvay5UlKJHMSdoEI7iQcQDkE/X69uOhm7RZV+s/ut
	 B59CocyhCDi3wKRflneWE5QDpieTrVWVJj/iuzRnRJM4kzpiaYRcDU/1j+2ejn8jslAIW
	 JznIajcqbQz7T8Lqh317yk4Ie5A+Uej1qRovIjpZdMqqSDmUEYjPbUbUYRxYqW/m1MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HPQkg42dv/MnRG6q5AxBNDXdJaq4FNYMNZ3maWLr8NY=;
	b=eIlGZpuXjzjEPqWVPNzRTFMtXfeO4NSavrE+UlHFcVCJHrhZs4CCxPD7/kES3f6G27Hh
	 tlNmgfjhqs0ZUJAG5E91biYX1bjiWaUj171g1hwgrvU2tik8mftxQjqmqFRk3772AQKRJ
	 13HSNl3vAC3f9IFDvU6HaLIFVGIVdKiv54INOniOhzH0nY9DSsyxJQfTDc1IufLRVtUYM
	 PThHxO3/aBTZjYV4EIvnum3UI95Llq5VS9Yamf724l9Ln/T4K4KhTFoyx0Oeq2Z7sqreK
	 5s7xSUehgtRu97o043HwgeZhjXw0k02gwxHbj9ISijg5Gu8Pb/XafV20csW/YVFRwSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaV0ZP38;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE31606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE31606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaV0ZP38
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55eafee7931so15278351cf.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797209292; x=1797814092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HPQkg42dv/MnRG6q5AxBNDXdJaq4FNYMNZ3maWLr8NY=;
        b=aaV0ZP38NUDUUH7wpeU4my0WlXs7fPhtSkK91z6J8HgmzGmwsgkc/lvtorzpwZSRb/
         SYhkRcd9NJTnjQrPINarILCRviugD0SR/3DpyMPGBRDdfcQgtdBCXlvFs/CFtsmfxVyO
         taKiAVWwX2HvoyRoG/rqmzTJiakEgeJCLGW9pxfxA2/VN3lY347SKv9PQvUlVgDk4VG1
         FuqBTh9a3nzPPebjXeoQm39Cx+a/dzqAsjRJUcmopSTu3e57ZHUzEyQXQioGF5bU3sIG
         yXuTq9CZog+ios5/zfD/yWE1JIvggHShC9SwSUaFr/B/jECQelLOuHMoNxQTIMD9FV9E
         hevQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797209292; x=1797814092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPQkg42dv/MnRG6q5AxBNDXdJaq4FNYMNZ3maWLr8NY=;
        b=Cm6rumkmVu8jqw9nsTpYuK64/hPKp0iVl50E9XBlT1CGbENqx6Mcihz72WVV05snYv
         5LvlVj/QFu3uiNILcQT5AS3mKc4Kt1jdk1aOxbsIw039mT0ivmikbmC6AzRlZbAupVfJ
         UQdXtN0Yp0zw8xz+2g0AyAd0zxiJHtlvR/UdINW8Ftd3POuaB2CkLDdSg+UxJX3/q9u/
         grk5goSbFUBKIllZ8Tsk15Or3hONcpdwTIJV0uVN9yGGqhpjEwy9KPPQ/EsYpDGBU/EW
         TdNUIhbPehbxiGhGtW26SDhtsr9Yz3NB8yCwZRtSQAwlk3ugcNqJnd5PuMlI+iVvLSnH
         bDVw==
X-Forwarded-Encrypted: i=1; AL+hErGyob1xy1QmIlCOA7l9jrZJO1Vted3Jf95bb1+ssktrBnyB5bToJCZKdWgmJRZn1Ubkftumats=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0nbPbk62Xgyhn6Mo+2OTfdKEN6fCnClyYsTCRcgpnMmwkBAdB
	MvZGY9oy9C0AXmVcfk32Yw5FXuhdcU3b737XPjhAn2WBahLivL3SqmIrq9uF79kfQ18=
X-Gm-Gg: AZFdTZeVJlNCE1w/cGGL2PlaT4Ui6jf4VwIkGkq/oXFLAvs4bmg/cRKgV4sMyV2TypV
	7YzRqLAEAI0sPMvYSzv4E10EnbkfLt9QyQjuutrycvARORlNCQTfxPNRL5HZDUXHkz+lkYvFtvZ
	iEm3NBYtU3SqSbU13xWODSCHufVC80/9UpVB/bWluKvwaMkzx3Cq6bwJboIX12Ewj/xO2C9iF5n
	se7Vwp9XPb8Tf56sXny3draq+ejx4icY1YWts3tgzjAbHaA+VUlzYzUP4PPVPsTEVa0serQdlBP
	kOVpgWwhoc/lEN2iV89BtUHkYKowLD7Z7aC/kpKINsJr/jz8v6/aKFMu7uoat6WvAexc0vIInyO
	LaCbRzvrAzFRUNTmsaZwpwkh7A5/J1c11tfcuhFW7r1Kp5gBokXnve68v6KzJoHlEv0P+mLvW6x
	3bfogAMcyivYQw4gphdJ+PabhVEcIeQ+nkv0YQa2CAd5p/JxFDZDy7g1ufDijgd8d0TIM8m5m3u
	n0pAyRGzrKmMD47i4PmyOL7i883J8m93ZtRrCvvur6pPV6Lqe4v6JS5Kv8Qo/4xOGg7g3ATECTE
	gzkpOhgj+0EFtz8WOnVWkkomYSyRQHtZnWFUjrXSkGO5GteT
X-Received: by 2002:ac8:5dd2:0:b0:54f:8d78:4dae with SMTP id d75a77b69052e-55eab5e1f00mr80235821cf.61.1797209292534;
        Sun, 13 Dec 2026 16:48:12 -0800 (PST)
Received: from [192.168.1.210] ([2600:4040:5e20:f100:d5ce:3ac3:9873:c6a3])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd4968fsm28298951cf.12.2026.12.13.16.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:48:12 -0800 (PST)
From: "Adam W. Willis" <return.of.octobot@gmail.com>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	konradybcio@kernel.org,
	"Adam W. Willis" <return.of.octobot@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with suspend
Date: Sun, 13 Dec 2026 19:47:03 -0500
Message-ID: <20261214004703.2160692-1-return.of.octobot@gmail.com>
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

dwc3_err_recovery_work() stops and restarts the controller without holding
a runtime PM reference, and dwc3_gadget_suspend() doesn't take
connect_mutex. A runtime suspend can power the controller down while the
work is still accessing it.

An End Transfer timeout during a disconnect is enough to get there: the
timeout schedules the work, and the disconnect is followed by a runtime
suspend. On a Pixel 11 Pro Fold, where the glue driver's runtime suspend
resets and powers off the controller, this hard-reset the SoC twice.

When the work finishes first, the phone survives, but the recovery fails
and leaves DWC3_ERR_UNRECOVERABLE set. The gadget then refuses every
request until reboot:

  dwc3 a210000.dwc3: end transfer failed: -110
  dwc3 a210000.dwc3: end transfer failed: -110
  dwc3 a210000.dwc3: Unable to recover the controller

Resume the controller and hold a runtime PM reference across the recovery.
Take connect_mutex in dwc3_gadget_suspend(), and let a successful suspend
clear the error state: the controller has just been stopped and is
initialized again on resume, which is more than a recovery does. The work
returns early once that has happened, so it also leaves a request that was
queued while it ran for the next run.

Fixes: 1ff77cbefe5a ("usb: dwc3: gadget: fix IRQ storm on invalid event buffer count")
Fixes: 61575534fb05 ("usb: dwc3: gadget: Recover from End Transfer timeout")
Cc: stable@vger.kernel.org
Assisted-by: Claude Mythos 5.2 <noreply@anthropic.com>
Signed-off-by: Adam W. Willis <return.of.octobot@gmail.com>
---
Changes in v2, all from the Sashiko review of v1 [2]:
- Resume the controller instead of skipping the recovery when it isn't
  runtime active. Skipping dropped the recovery in OTG role, after a
  refused suspend, and during system resume.
- Clear the error state only under connect_mutex, and only when a suspend
  succeeded. The -EAGAIN path is left as it was.
- Don't clear a request that was queued while the work ran.

v1: https://lore.kernel.org/linux-usb/20261213224228.2070903-1-return.of.octobot@gmail.com/

This is the suspend side of Thinh's question on Konrad's series [1]. The
mutex alone isn't enough: a work item that starts after the suspend still
touches a powered-down controller, hence the PM reference.

Tested on a Pixel 11 Pro Fold running 6.12.121 with Google's out-of-tree
dwc3-google glue; only compile-tested on usb-linus. The test toggles USB
data off and on through the role switch, with adb traffic and CPU load.
Over 150 cycles, 22 hit the End Transfer timeout, 12 of those failed to
recover, and all reconnected. Without the patch the gadget was dead after
the first failed recovery, at cycles 10 and 15 of two shorter runs.

A failed recovery still spends about 3.4 s polling DSTS.DEVCTRLHLT on a
controller whose cable is gone. Would it be better not to schedule the
recovery once the disconnect has been seen?

The analysis, the patch and the test scripts were written with an AI
assistant (Claude). I ran the tests on my own device and reviewed the
result.

[1] https://lore.kernel.org/linux-usb/axNb5k_VJ8ZQp301@vbox/
[2] https://lore.kernel.org/linux-usb/sashiko-outbox-267396@kernel.org/

 drivers/usb/dwc3/core.h   |  4 +--
 drivers/usb/dwc3/gadget.c | 61 +++++++++++++++++++++++++++++++++++----
 2 files changed, 57 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 267c922ca1..456b32e45a 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1022,7 +1022,7 @@ struct dwc3_glue_ops {
  * @ep0_in_setup: one control transfer is completed and enter setup phase
  * @lock: for synchronizing
  * @mutex: for mode switching
- * @connect_mutex: for the pull-up and err_recovery_work
+ * @connect_mutex: for the pull-up, the suspend and err_recovery_work
  * @dev: pointer to our struct device
  * @sysdev: pointer to the DMA-capable device
  * @xhci: pointer to our xHCI child
@@ -1217,7 +1217,7 @@ struct dwc3 {
 	/* mode switching lock */
 	struct mutex		mutex;
 
-	/* serializes pull-up run/stop vs error recovery */
+	/* serializes pull-up run/stop and suspend vs error recovery */
 	struct mutex		connect_mutex;
 
 	struct device		*dev;
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index c7d82a2550..b8742acc44 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4834,15 +4834,43 @@ static void dwc_gadget_release(struct device *dev)
 	kfree(gadget);
 }
 
+static bool dwc3_err_recovery_requested(struct dwc3 *dwc)
+{
+	unsigned long flags;
+	bool requested;
+
+	spin_lock_irqsave(&dwc->lock, flags);
+	requested = dwc->err_state == DWC3_ERR_RECOVERY;
+	spin_unlock_irqrestore(&dwc->lock, flags);
+
+	return requested;
+}
+
 static void dwc3_err_recovery_work(struct work_struct *work)
 {
 	struct dwc3 *dwc = container_of(work, struct dwc3, err_recovery_work);
 	unsigned long flags;
-	int ret;
+	int pm, ret;
 
-	/* serializes against dwc3_gadget_pullup() */
+	/* A suspend since the request has stopped the controller already */
+	if (!dwc3_err_recovery_requested(dwc))
+		return;
+
+	/*
+	 * The recovery stops and restarts the controller. Keep it powered, and
+	 * a runtime suspend away, until that is done.
+	 */
+	pm = pm_runtime_resume_and_get(dwc->dev);
+
+	/* serializes against dwc3_gadget_pullup() and dwc3_gadget_suspend() */
 	mutex_lock(&dwc->connect_mutex);
 
+	if (!dwc3_err_recovery_requested(dwc))
+		goto out;
+
+	if (pm < 0)
+		goto err_unrecoverable;
+
 	ret = dwc3_gadget_soft_disconnect(dwc);
 
 	dwc3_disconnect_gadget_sleepable(dwc);
@@ -4870,19 +4898,23 @@ static void dwc3_err_recovery_work(struct work_struct *work)
 		if (ret)
 			goto err_unrecoverable;
 	}
-	mutex_unlock(&dwc->connect_mutex);
 
+	/* A request made while the controller was restarting is for the next run */
 	spin_lock_irqsave(&dwc->lock, flags);
-	dwc->err_state = DWC3_ERR_NONE;
+	if (!work_pending(&dwc->err_recovery_work))
+		dwc->err_state = DWC3_ERR_NONE;
 	spin_unlock_irqrestore(&dwc->lock, flags);
-	return;
+	goto out;
 
 err_unrecoverable:
 	dev_err(dwc->dev, "Unable to recover the controller\n");
-	mutex_unlock(&dwc->connect_mutex);
 	spin_lock_irqsave(&dwc->lock, flags);
 	dwc->err_state = DWC3_ERR_UNRECOVERABLE;
 	spin_unlock_irqrestore(&dwc->lock, flags);
+out:
+	mutex_unlock(&dwc->connect_mutex);
+	if (!pm)
+		pm_runtime_put(dwc->dev);
 }
 
 /**
@@ -5040,8 +5072,12 @@ EXPORT_SYMBOL_GPL(dwc3_gadget_exit);
 
 int dwc3_gadget_suspend(struct dwc3 *dwc)
 {
+	unsigned long flags;
 	int ret;
 
+	/* Serialize against dwc3_err_recovery_work() */
+	mutex_lock(&dwc->connect_mutex);
+
 	ret = dwc3_gadget_soft_disconnect(dwc);
 	/*
 	 * Attempt to reset the controller's state. Likely no
@@ -5050,11 +5086,24 @@ int dwc3_gadget_suspend(struct dwc3 *dwc)
 	 */
 	if (ret && dwc->softconnect) {
 		dwc3_gadget_soft_connect(dwc);
+		mutex_unlock(&dwc->connect_mutex);
 		return -EAGAIN;
 	}
 
 	dwc3_disconnect_gadget_sleepable(dwc);
 
+	/*
+	 * The controller is stopped, and the resume initializes it again. That
+	 * is more than a recovery does, so drop a requested one and give a
+	 * controller that could not be recovered a new start.
+	 */
+	spin_lock_irqsave(&dwc->lock, flags);
+	dwc->err_state = DWC3_ERR_NONE;
+	dwc->err_recovery_count = 0;
+	spin_unlock_irqrestore(&dwc->lock, flags);
+
+	mutex_unlock(&dwc->connect_mutex);
+
 	return 0;
 }
 

base-commit: 31c91301ab1b102861bc7e7ee422d88fa246b483
-- 
2.53.0


