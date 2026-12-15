Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336531;
	b=4tmEOhqC+sPEVmMmFTP7hiURdu4eeGqnWClI2VPURw0M7F7hg+vsfTiBYSHlLMzHcMPR
	 wzZLrTuA2OtQLZzQ5XLwWnRS9jNh+Wi3SI7EquU7mMcPs5Qo/7Vocw7FtAjdDiqSpAiTb
	 FCTN2ZP4bsAT9J5HYf53AvgW0yU2M2Jr7R4xnOevyz5jGcMmEiGT/e61X3tvXPvCjr+xr
	 aFt9sK6FDKLxkgj1rxmRI/ciBoeX2PmwvJXGkzbk77qEgjWvLFHi1enBWNfDTEl1XUl2v
	 2bRvi+Epgzk34vF6Ew49/hNHSaHUzF1H5lvtZW1nqG9BtPwxznTcQOKyIIT09ZJvJ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J6ded8Nq2GMWxbG4fHd7WiWYmh6oPW9Lh0Z6EHMv0Fg=;
	b=Zf4iLsCXfwjCzm+ezXfDrtFeZ5s+AC9blJpu4Y7eWdGdi7pOzC9vJuj08BrUqDEVEjQw
	 bW8j49SP1BF01jFb+47sk4ckYjLN8ov4MoGpARly/wJm9BhbwIOrSUOi3MXKbEyL0oizq
	 d2+9mhPCTKb5a7/0tmLZuDZTvKJl5Tj95gGkl7r71oaKMqJnTjthsKAfC+uiCbED89VEF
	 5Kri/3nvvrX6egNrBjUOYN7SKWYDXc21PA9obWuyHdLNIeTBMkPLLYASYLLG12Qlsz7+N
	 BF431xTLYlgdRhFHmRxXOhdShnWefx5rLqPx2i/NLztXf9QuUr+FaYDVoYNd0SDVw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI2RiDa3;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5AC606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5AC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI2RiDa3
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so560865e9.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336530; x=1797941330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6ded8Nq2GMWxbG4fHd7WiWYmh6oPW9Lh0Z6EHMv0Fg=;
        b=YI2RiDa3WnsISrLpsQGx/fpOt/VaE+id4zKtSI3fPfCihQ9noV7rUDAtB+QrKvDyiU
         fzKe5lCWThTNbUcmUoeZAovsDXdsAJIQXJJ/ExKAb1CDIW6iygD23Ln3H1vogv+sAYJF
         GGTXh44VXYQcJrYnlBybhUyuhoEOwlqy8JOqUgRAXhT1xHHeFo9ZlYh/wFi+rnQuVdER
         666VBymcSkiBazQruh68jjepdhz36MmkcrPlw9Ip71VWwIUMjNwNzEJ4eVaWu7mYhd+p
         WR9RakCGw/3cVJnOv4u8TEK3giH/vb8e9Jkn/5r4iLec2AsbVerOYsmimwXiRRuxQEwa
         sfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336530; x=1797941330;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J6ded8Nq2GMWxbG4fHd7WiWYmh6oPW9Lh0Z6EHMv0Fg=;
        b=gPvVaPL+9KBNxinPafxinY9GC2qUAJyOxopS30i32pylxxCo1JAfT8xIguRRIQwYjy
         UydGmPHlKQoPPrq1VK7jE6GdslpB64497y48d7FsCjnDOvFjVelMf2QNxDHP7/p7BNAu
         Z234DDYBfrMwZrcBukBceD0OO3MTV9hBl/VYlPAOUyZkymcpmjloPhqk0jk1ySHHNo6W
         kGSs0Ml1A386tWHrB9odPvi7HY4WaCur3KHCEFHkDB5SopTzpfz0BEV3myWIcDGa96YD
         bLKtjqLMudansXE52SpSuEquTQ9aTGz7QxJesiv07+ifCUVbcUZWDvTQYLWYx6IbmRzv
         JSdw==
X-Forwarded-Encrypted: i=1; AL+hErE9KDAIwHMwpaTkyLjQHQWrtiIwAv1b1fXHifhyclxzR8dY3QLhs6j0H2yFLo2XJ1bBAVP034M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYjhVBUVHXvIAaV71zxMXk8cOKH3+EbF63Rn21XEp9RNrFl8uB
	5EYBxfqxqTvuhx1TvKDM5LSqfxCjWCtv7ObvIdCDktWTUFGT2XCfzQL0
X-Gm-Gg: AZFdTZdp+ZJEPZXnhLFPlcjqQiKxS4EiJRrYQhsDqL/n+OD25Np42njAkeWRJRSrV2G
	FhibLaVrJ6gCdejYKr7mprV9H7PNqySoycLCdR7ag1NybzfpXrLMXaAkSygAZBnEcIP1tc0upiN
	F9CxtFj6eJGi5u/cwSMh0GghriBUgfEij9Q5DX5cZ+SqRWduRg5n03yBzh+rTh9WIjcuQnHI940
	0DcgIBDWz/XpAnpUK5t+srhx9JBALxtobmAlvxgv+J8KvA/Ze1yKMlo7WMwsgy6ChU2urzvrLKi
	4NjIoIywWYrCcLV5azcqG4AwpzUUArMEFkhpBnBy+FvSYR+vA5KgQvnlZXK7eu/+hKWesYUjpEu
	q66uaoWnGDEFkhUMfhYvaJ4woDWfKwdYYDIj+MNoaLsFVKfRmJ13DBxfRpQljj+fxAxdJYmSXtg
	7TPP0Vpi9o0D8S97OZVSdQrYYbFBz+WLElV9GDyEkEeLNkfZM2RWU4aqyE54J40T6igiTDzWOD7
	sGrwnHLas90XYF9ro/qTKafI9AFG+fHySh4KUcCIVn6CZxzhbwp7/bWaMcU5WOWC/t5BhRE2atM
	yfZSWXtl1yFhTQOMsuCQWjOBPBPNsz2K+haYuewijyvO0X9i4B4o9IzNrrulUkD0XnqKHyZy+VO
	dvlU=
X-Received: by 2002:a05:600c:3f14:b0:4bc:3acc:123e with SMTP id 5b1f17b1804b1-4bc3acc12c4mr155671235e9.2.1797336529761;
        Tue, 15 Dec 2026 04:08:49 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm59243655e9.1.2026.12.15.04.08.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:08:49 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Sean Young <sean@mess.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: lirc: drop the lirc_dev reference in lirc_unregister()
Date: Tue, 15 Dec 2026 15:08:45 +0300
Message-ID: <20261215120845.56327-1-ahmetbilalyazicioglu@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lirc_register() initializes dev->lirc_dev and takes a reference on
dev->dev, which is dropped by lirc_release_device(). However,
lirc_unregister() calls cdev_device_del() without dropping the
reference from device_initialize().

This prevents both lirc_release_device() and rc_dev_release() from
being called, leaking the rc_dev structure, raw event state, device
names and the raw event thread's task_struct.

Restore the put_device() after cdev_device_del(), which was removed by
commit 7e45d660e4d4. Open files keep the lirc device alive through the
cdev, and lirc_open() holds a separate reference on dev->dev, so the
device is not released prematurely.

I found the leak with kmemleak during repeated unbind/bind cycles of an
RTL2832U USB stick (dvb_usb_rtl28xxu), using tests scripted with the
help of Claude Code.

Tested on media-next with KASAN, kmemleak and kprobes. Before the
fix, five unbind/bind cycles resulted in five calls to
lirc_unregister() and rc_free_device(), but no calls to
lirc_release_device(), rc_dev_release() or ir_raw_event_free().
With the fix, all three release functions were called five times.

Also tested unbinding with /dev/lirc0 held open and ir-ctl blocked
in read(). The reader was woken with ENODEV, subsequent read() and
ioctl() calls on the stale fd returned ENODEV, and the release
occurred on close. No KASAN reports were observed.

Fixes: 7e45d660e4d4 ("media: lirc: allow lirc device to be opened more than once")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/rc/lirc_dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/rc/lirc_dev.c b/drivers/media/rc/lirc_dev.c
index f7b8f1f66d9b..34f0dfec2ae1 100644
--- a/drivers/media/rc/lirc_dev.c
+++ b/drivers/media/rc/lirc_dev.c
@@ -790,6 +790,7 @@ void lirc_unregister(struct rc_dev *dev)
 
 	cdev_device_del(&dev->lirc_cdev, &dev->lirc_dev);
 	ida_free(&lirc_ida, MINOR(dev->lirc_dev.devt));
+	put_device(&dev->lirc_dev);
 }
 
 int __init lirc_dev_init(void)
-- 
2.56.0

