Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246590;
	b=UzczMZo8VkAakeOV1SkM1FEt0Q7QH+hsceBI8KQj42xuCXphLzQQDFr+WuX5oC6bSbMZ
	 MCnuTTdZ5B3ipm3nO+qgLBgRegEduVGLqMxFOv+KpLAETGEveHMv724Kt6cNHT1mzpbyx
	 IIesmp4t5HuDw7i+QOhohdtL91i0Tx7wJy+ORLUcClKnOucdZ3MBtTrDp1xo32VxOOYcM
	 njyvAi95wz8Wp3nAMxlzUKx3bW2Yf/YWtfGPijhw4uZYPWvSbv/jC0fwtGmLBWUAisK1L
	 T6GRI0GxRZIWu+rtiCkxx9ylDIs9HzaiB1fvHR9AofVm8G5whBxCpTNChdrxxBJ/ORQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lr23LLofbenJv3dGmmymCZB3DKeXXBpvIbDVhxDArQw=;
	b=yG0M49X1mq0ScECViBJ9fiAtmL4et4+bsnVdF+Bv6+/SfjK2Szm+QUi9W7nue3cpReDm
	 JCv0EkZCTBQA3QucfAiS4NyH4RK1k6t43pSvXJlqczuCPCoB+O4IUT1HInjN222554Upd
	 JqTJtVM9fZSIDgSjo9KCKujWX//0I94fB+Vgw13jmEGJaP2iONsPT1/dl1E8nJkHrO10n
	 8IWncj9d4whz7Ss9IFvrV/cjw6LEhyraNntQ0u2yoFt6VRmc+j+9MTU4R3c5GDUyL3n9Q
	 H9Ht87JKMSHs7ZMbekkARfwh0Mn099UryfUwRQlcDSqV80BV9DPOnnva155b8XY1pgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZbqLZZE;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A608606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A608606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZbqLZZE
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d03109f4cso1899663eec.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798246589; x=1798851389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lr23LLofbenJv3dGmmymCZB3DKeXXBpvIbDVhxDArQw=;
        b=XZbqLZZEfcsJwjncQrimT6NrWrvxdcd9msqCOA/UQThHAHGr8lTnYst4dy6zMpdYWl
         VLx9jR2wFLOVJcPnLME0jALPB8B38GcswvvpK3oqw0uLIxh/kB1K+OM7cdVW0Twqs3ci
         Qai6LgEhbvXPD4OH1PICuQT3ePDjFi9fNTfqLZAI+Btv0lGEEUf+WsLqdu8DAbD25/PU
         hy1jgOFcfXxnb5LFSH3UN8VpOuVKIKa/zVbu6oNaNZ8rH6xuEBa7jYpA0eQY1IFDUxRF
         JdA2BpjODmhYgsm9TBR/3pHVLTdg1vu2CCWPvdBz3MMPzkatHPVJrVwUCvRvR5X60tOd
         S0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798246589; x=1798851389;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lr23LLofbenJv3dGmmymCZB3DKeXXBpvIbDVhxDArQw=;
        b=Xvozi8S85m6aKY+lll3qgfKu/sBANr3dDx99wH7xmV0UUJfIhxsr86phTUgoHglt0s
         trKj8NC+4728/gCj6LzhX8sYZ16ZuKt/2w6+q+Y5nwaAiwITwT3Ozi/m/613ZzQaSUR5
         85FBHIu7xV6GnHpViy7RZ6Jq/NbndPgmQe6H+F+27CKCWQjbZlgNBhbClvcF7inCQtVP
         7Ox8C5B2gktRiwSFJU21hfxmgmk6/qtke1q8ELisdpzWr7ovBl3S+TazV1sjbJ6aJDq2
         klBeR79RXClKHuHaUnaI1vaQGTrIjlVegW0x/K3jq1DUfr5Y2TDwjCkKLz5M6Tqnrg0u
         ZO4Q==
X-Forwarded-Encrypted: i=1; AL+hErGahrf6p4d90MKRqBNH64neYT8Wpr3ty/YR2CaSow0wPupSDviG6oBLloc99KsnFI9CHVJVOkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoa6vcQ+1qGFGB6tVmuSHgpRLtLW9kO4lw3SVBNWz90tzswz6N
	nTFFoSOnbuU9vyTSrtBdPLVMICzMX1WhCqshxS2W/b1MQRP/MeqLi2AJmrC7QyWVJVLs
X-Gm-Gg: AZFdTZcqOmmtxMJAAA6GqRN2kR7IxRtJq+7L/mk/muX7aNTxRhkHItAwC+sfY3ogB9Q
	MDliMQlo25UWgSfTatiBBVtglwlic35sF9N1FU0jfmHyZzkk1sa0dwPKDjSoKGxLdcFssd7OqVR
	Z8FPuzKeVdPmPxbTO/qnQAPLA5fOmdiRuwtNneDLQVSMZNmqN0a3kPIM0Pk1lnEgFUVQ0xy8Lo9
	HwUoBQXPI0FWzScV08kmFEUM+AL/9ny+AR/k11tD6jSnI2VvKUzBOfIAtB/yvUHrb3u+mXrtS0P
	5Mvdj/sYBX84ln3vN9usc5AAoOnzkh/kCOTtB9G4jY6DRvPdMAKpuJxjddeQfoL65QYMLu1vDYl
	k77r5T5R/OCLgIED4Hbj9vigI0nJ7z1A+CTIpqfEoZPN4K3aKIcYDhvYSnpGKvllMjwCY61KhdH
	aK3ezlHa4BOhImwGeMX+3DP2sRwTclljpAFupdTTUoAbnFWiIEtJ9ecByi8RJDecSzkUFbtNBAl
	e7n9RzTzFsSQo5DbKHXfblhF27JQJk+9JgFJfU/+RS1yZg5AGIhDvtwHcEubPfQNz2EchAM2G2C
	45Y2O2St25vYBtYKBYDDMbPof7ElN9xSSVjG1DbOKC2lOHY=
X-Received: by 2002:a05:701a:cc01:10b0:1b7:7f2d:b84f with SMTP id a92af1059eb24-1c9b6883c9dmr14323240c88.8.1798246589502;
        Fri, 25 Dec 2026 16:56:29 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm60557138c88.9.2026.12.25.16.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:56:29 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v6 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Sat, 26 Dec 2026 02:56:16 +0200
Message-ID: <1798246576.3258-5-zeroxjacks@gmail.com>
In-Reply-To: <1798246576.2665-1-zeroxjacks@gmail.com>
References: <1798246576.2665-1-zeroxjacks@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

printer_poll() tests dev->interface before it registers with poll_wait(),
and the status it returns after that is built from the lists alone.  If
the interface goes away in between, with dev->lock dropped, this call
returns EPOLLOUT or EPOLLIN for a device that is gone, and the write or
read that follows fails with -ENODEV.  Test dev->interface again under
dev->lock before returning the status, so that this call reports the
disconnect the way the first test does.

This does not change what a caller that is already asleep in poll(2)
sees.  The endpoint disable completes the queued requests with
-ESHUTDOWN, rx_complete() wakes the queue, and the next call to
printer_poll() catches the disconnect at its first test.  What changes
is the status of the call that was running when the interface went away.

Use wake_up_interruptible_all() for the two wakes as well.  The fd can
be duplicated and added to more than one epoll instance with
EPOLLEXCLUSIVE, and wake_up_interruptible() passes nr_exclusive = 1, so
__wake_up_common() stops after the first exclusive waiter and leaves the
other epoll instances asleep on a device that is gone.

Fixes: 7f2ca14d2f9b ("usb: gadget: function: printer: Interface is disabled and returns error")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 29 +++++++++++++++++++------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index b0f4a0b..54aa8d5 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -806,12 +806,23 @@ printer_poll(struct file *fd, poll_table *wait)
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
 
-	if (likely(dev->current_rx_bytes) ||
-			likely(!list_empty(&dev->rx_buffers)))
-		status |= EPOLLIN | EPOLLRDNORM;
+	/*
+	 * The interface can go away between the check above and this point,
+	 * with dev->lock dropped, so the status built here can describe a
+	 * device that is gone.  Test dev->interface again before returning
+	 * it, and report the disconnect the way the check above does.
+	 */
+	if (READ_ONCE(dev->interface) < 0) {
+		status = EPOLLERR | EPOLLHUP;
+	} else {
+		if (likely(!list_empty(&dev->tx_reqs)))
+			status |= EPOLLOUT | EPOLLWRNORM;
+
+		if (likely(dev->current_rx_bytes) ||
+				likely(!list_empty(&dev->rx_buffers)))
+			status |= EPOLLIN | EPOLLRDNORM;
+	}
 
 	spin_unlock_irqrestore(&dev->lock, flags);
 
@@ -933,9 +944,13 @@ static void printer_reset_interface(struct printer_dev *dev)
 	 * run.  Wake them even when the interface was already down: a
 	 * SET_INTERFACE that could not bring it back leaves it down with a
 	 * waiter asleep, and that waiter still has to leave.
+	 *
+	 * The fd can be in more than one epoll instance registered with
+	 * EPOLLEXCLUSIVE, and a plain wake_up_interruptible() stops after the
+	 * first exclusive waiter, so wake every waiter.
 	 */
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
-- 
2.34.1


