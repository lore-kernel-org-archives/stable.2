Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096176;
	b=xFs8DNDq38A24EYknKuXVR+iobIhFbjvN2y7PvvnFyqECSLMwRxC8HxKuDoGF52K8bGz
	 zscse0jI0bWKWbrXMsRKyo0JZ85sk72SQe/pTBUlWUP+c26L91FGCE+Kw7Fwcy/DcSYlN
	 6AIO/GdTgf+4+unZn5qW//8gJoLnbHakMBjJqpOecjzIupw/Iep8PiJNeD1snoZjERf9I
	 bxb5vM2fFlTwLvxyETOX4J8AgWvw84OPbXeQBHmy4KaJEElemkgv2CHVo6461FACJtlyh
	 KkumjKBkQbqirvM2wTcN6zruz8y/l0/XZwXx07DpXwGDttXDMdc1TMr/38AQ+mCEKzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CKFfLfWp7TPS1uoXNjvoMTPdbBBkfEacwefKox7W4yo=;
	b=g16vVLLUVeHb4MxHVz7vU7faazudO02xw3zGYJhRbSGMoJYoe73mF1U788tS5kp8N36X
	 cWgUdgaHGAIlLvZDk/LmDB4sjdkNR4tQ+IKLeFetCOgNzFiU5GQZTiHowfhhGukHmgMUf
	 XF2KmNdlApA3Pdr5CnaU81zgLaJ9/YQZN9asOkiFJJFNGId4+DMRKYaZbkx+j8oXSbwwV
	 IbJ3hB8zSz2WkCzlbDH1Ee2DqrzlljHpD2CarRoCh4KnC/e7/Cjt8OPwBY/wxgCgIbuIL
	 pqYm+OaKAgncDKLMw2aWAOrFlpZ3UMHHUWJAJ/NvoH7kXczI53dj2bTioBYuQTAakZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLxBgRtl;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41A5606A334
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E41A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLxBgRtl
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1314574b3a.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 23:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096175; x=1798700975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKFfLfWp7TPS1uoXNjvoMTPdbBBkfEacwefKox7W4yo=;
        b=gLxBgRtlA1xnFCbk3HJFzcUa9t0LmoezfkEJlvNqZMj4scD6+K1tubyiZFZ1LQTfmm
         Hg2PbiEsmIluvQ3BwFyzZrYP3yKZ94woEp73NWTVg1rLpfSr66C/NwvwfL9NOUwxhALq
         Jc404HZ2XRO8MS9GazzHGoqSwgpKmgl59Zxp33mUWElJhxOaXhus1RCdREBiqo4y0/PL
         A+02Hh2Sw3OZGfb/m84p0thzHhzQeQlJfnH6o/K8ebXVaLX0mySEJz8o547hMImZgRzb
         im+nsx1JnrN3Qmc6jQhW6WLH8Dn1m+Kkrf+kCl1xGyk+FBJYdaoNErZz+OcGZ3WGpQD3
         nS3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096175; x=1798700975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CKFfLfWp7TPS1uoXNjvoMTPdbBBkfEacwefKox7W4yo=;
        b=BfzeaUzP9X0TpkNTTittk/OKBNEolrlCSy8xTMGB99BUFhhHpFp3oPA9roCqWirHPC
         v5Lh20Ah+3j2dDfQovtuaMDjsHWiV0EP46/c4g1kgppjqEquQ1PiC6JGZfUUhGOc0utS
         YoYYdlF5Tl1fTE9sV5osK/oSOfIM97lMPwLkTi8GQ7mZBySu40Ta2rNC1+iTJrjnuW3S
         MbL1E3vUepcqbXRbusivElbFyTwb83TAPQfOtyBrNqC7hUIDhIhTrml6APN8Jkv3wvAh
         1wVyE7NIsB9wh72Vha5laDlcn1DDtNsMEoR35knafzOzC8yDXGv6qrkf7b+nnHN6CkIn
         HFQA==
X-Forwarded-Encrypted: i=1; AL+hErE6yULgRc2YLiDaDzc4hy1/3NAjC19vmltPpSGUV4Fdfpa+nTkCE8D1gjwj5gHgzPJa0HzZNHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt/eYI36KVuVnPUed0vpclmFc8pjK/AbQs6XsPAPevHjkMLHL4
	iINrs1rcrw5ZNW85og7VjqZh7Gr7my/gru8IXNGfqDgqbNlq4NP1xEsi
X-Gm-Gg: AZFdTZdQMXeI+aqxnQ5JiGwpikE2ENk1lsqZHluwtVRAmJGv6r2Q5V8Pvs2IRW7vzUq
	MEDyeWD9BkZwmlhnkr2qXbo3pdWQoeQ8B7iqjVm0kNbrxTPdDDj4HucCTKObFwZd3ku3tihsOmw
	W1B4VNU+9NXL03G+sPHSsSxd2X+OxZjuVN3HK6kP93Xj/MyxCMlXBs2qYPAFooRRWnMt9syJ4+Y
	68rSj9Bg/zTqS8PDPkkDRBI9XhAySxH8RnVXzlOq9NUXYKg1e3sw5MOjKPvzLufEdcjKKlwHSse
	PCeptte6eHEDr7+mCoQYD+gx2CXm9/xgjFh4UWxpMuFh28GzoaqjjNzFph7Uruk+HtFbSZCk0Ez
	yPGG7UfUEvmwfJTWtGxX4aTBMBsKryO5xAH4LtwtiOMSm/a0IiPhw3tQ2VzsGbPvWujHER5Q78n
	sNWI7X2JAUkkuBo5nZT7N1IjpGT/zH+Qk6mbRLOu3XzTds821EOvzjaPxOp7PfsRB38bho0dTwm
	eb5kwJw60/xIIWp2tYCNKAsrd+Z3c8CZYZXVGQbz7LotVEL8Ek1/Q3MS9OgPZIhln3zYteskmVG
	m8JOuXhAZPoxfJ9edWmkr3qChaAS4qnohQYA+1ntMdrJKR7vJAVwZo0Fap+SboOGpAdCYAwkjEt
	Z+khIcofV+9tq
X-Received: by 2002:a05:6a00:951a:b0:8e3:c5fc:8de1 with SMTP id d2e1a72fcca58-8f274dc5aafmr6046591b3a.21.1798096175204;
        Wed, 23 Dec 2026 23:09:35 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm12520087b3a.25.2026.12.23.23.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:09:34 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] most: cdev: don't use the interface after it was removed
Date: Thu, 24 Dec 2026 12:39:21 +0530
Message-ID: <20261224070922.153945-3-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224070922.153945-1-danishkhateeb03@gmail.com>
References: <20261224070922.153945-1-danishkhateeb03@gmail.com>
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

c->iface and c->cfg point into objects owned by the MOST core, which are
freed when the interface is removed. A file that is still open can
outlive them, but some paths use them without checking c->dev first.

comp_poll() reads c->cfg->direction:

  BUG: KASAN: slab-use-after-free in comp_poll+0x6e/0x120 [most_cdev]
  Read of size 4 at addr ffff888008a274d8 by task all/79
   comp_poll+0x6e/0x120 [most_cdev]
   do_sys_poll+0x3c6/0x6a0
  Freed by task 79:
   device_release+0xbb/0x100
   kobject_put+0xd4/0xf0
   most_deregister_interface+0x140/0x190 [most_core]

A writer waiting for a buffer calls ch_has_mbo() when the removal wakes
it up:

  BUG: KASAN: slab-use-after-free in channel_has_mbo+0x77/0x120 [most_core]
  Read of size 8 at addr ffff88800444c4f0 by task all/89
   channel_has_mbo+0x77/0x120 [most_core]
   ch_has_mbo+0x38/0x40 [most_cdev]
   comp_write+0x24f/0x430 [most_cdev]
   vfs_write+0x121/0x2b0
  Freed by task 87:
   device_release+0xbb/0x100
   kobject_put+0xd4/0xf0
   most_deregister_interface+0x140/0x190 [most_core]

comp_open() has the same problem when it races with the removal, as it
checks the direction before it takes io_mutex.

In comp_poll(), derive the direction from the file mode, which
comp_open() has already matched against the channel. In comp_write(),
check c->dev first and hold c->unlink while using the interface, so that
it cannot be removed in between. In comp_open(), check the direction
under io_mutex and after c->dev.

Fixes: 9bc79bbcd0c5 ("Staging: most: add MOST driver's aim-cdev module")
Fixes: aac997dfdd58 ("staging: most: add poll syscall to AIM cdev")
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in the same way as patch 1. With only patch 1 applied, poll()
    after the removal hits the first report, and removing the interface
    under a blocked writer hits the second one within 5 rounds. With this
    patch there are no reports in 60 rounds. poll() was tested on RX and TX
    channels.
    
    The comp_open() race was found by reading the code, I did not reproduce
    it.
    
    An LLM was used to help with this patch.

 drivers/most/most_cdev.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/most/most_cdev.c b/drivers/most/most_cdev.c
index 7177eb53f60e..afd8470a68fb 100644
--- a/drivers/most/most_cdev.c
+++ b/drivers/most/most_cdev.c
@@ -55,6 +55,20 @@ static inline bool ch_has_mbo(struct comp_channel *c)
 	return channel_has_mbo(c->iface, c->channel_id, &comp.cc) > 0;
 }
 
+/*
+ * Condition for a writer to stop waiting. c->iface may only be used while the
+ * channel is connected, and holding c->unlink keeps it that way.
+ */
+static bool ch_tx_ready(struct comp_channel *c)
+{
+	bool ready;
+
+	spin_lock_irq(&c->unlink);
+	ready = !c->dev || ch_has_mbo(c);
+	spin_unlock_irq(&c->unlink);
+	return ready;
+}
+
 static inline struct mbo *ch_get_mbo(struct comp_channel *c, struct mbo **mbo)
 {
 	if (!kfifo_peek(&c->fifo, mbo)) {
@@ -126,17 +140,18 @@ static int comp_open(struct inode *inode, struct file *filp)
 	c = to_channel(inode->i_cdev);
 	filp->private_data = c;
 
+	mutex_lock(&c->io_mutex);
+	if (!c->dev) {
+		mutex_unlock(&c->io_mutex);
+		return -ENODEV;
+	}
+
 	if (((c->cfg->direction == MOST_CH_RX) &&
 	     ((filp->f_flags & O_ACCMODE) != O_RDONLY)) ||
 	     ((c->cfg->direction == MOST_CH_TX) &&
 		((filp->f_flags & O_ACCMODE) != O_WRONLY))) {
-		return -EACCES;
-	}
-
-	mutex_lock(&c->io_mutex);
-	if (!c->dev) {
 		mutex_unlock(&c->io_mutex);
-		return -ENODEV;
+		return -EACCES;
 	}
 
 	if (c->access_ref) {
@@ -194,7 +209,7 @@ static ssize_t comp_write(struct file *filp, const char __user *buf,
 
 		if ((filp->f_flags & O_NONBLOCK))
 			return -EAGAIN;
-		if (wait_event_interruptible(c->wq, ch_has_mbo(c) || !c->dev))
+		if (wait_event_interruptible(c->wq, ch_tx_ready(c)))
 			return -ERESTARTSYS;
 		mutex_lock(&c->io_mutex);
 	}
@@ -287,7 +302,8 @@ static __poll_t comp_poll(struct file *filp, poll_table *wait)
 	poll_wait(filp, &c->wq, wait);
 
 	mutex_lock(&c->io_mutex);
-	if (c->cfg->direction == MOST_CH_RX) {
+	/* c->cfg is gone after a disconnect, but open() matched it to f_mode */
+	if (filp->f_mode & FMODE_READ) {
 		if (!c->dev || !kfifo_is_empty(&c->fifo))
 			mask |= EPOLLIN | EPOLLRDNORM;
 	} else {
-- 
2.98.0

