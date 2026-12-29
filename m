Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519798;
	b=ou0bVIOqd/VW3yPwRz4crhoJnXq95Qzrux/pRn0p9fgkWU+IR52N6YAj5eLoBKma+Yqc
	 UNKBkvuMp+EmBaazg9RRa8h4gCUE42kKV8MgQYTq9r6VxjyvhhagBYdwoyf/HCcuvAPHm
	 T3ZbvSel33/qmZL8dhQndEj9917tGc/Kvnu/Xgei2dNe+i9FlLhBly3l6JHDVyhimNBQX
	 TVZ1RBKke7+qXkvjohN6ynPK2dPZg+vng3Ol2XJj9ZNBJrmXibSc8IWa81KiSjL1ItoAX
	 NTrxp3h/LM13KdHNXWRYeTDppeeN2/XfDSGXkhEUASFR2kqIUg8VjB3Qjfg2YCsy9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JPTrokyrO1vJ299Gn3wzYKh8nFtgXtN1gxTiRS2/hrA=;
	b=ZPSwdMDD25WBNhMASXu5OV79QQhH1APR7QSPTuiW1FS1pWbedyLDHHUTlXFYlZhXjJu3
	 EBN03bxxVm7ToE0jAsQJbxHS76bBteZdRH50z8TKGFG9c3sGeveWVzaYrNxAWTXIN+6ho
	 c8C6XSw4qs3QDnMnq9qZBq6MG79//3kdwy+FOJ7RuImerhpmxUKKzenxlgo/ZpcCPVR9O
	 WLZ9cQQDxjMIBp2IFZtsMfSdCExvkU0z7XrqfS1ajoie4OowHHffo+dgxeatmrv2prwE6
	 d3NOZh6+yLYmFYx+rPRtifOU9yJ8MC8U19dOHfHde7TYQJNuqMRd5L+1oaWaZKgLlUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACriKvKd;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09B9606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09B9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACriKvKd
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1ded16011so3081144a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519797; x=1799124597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPTrokyrO1vJ299Gn3wzYKh8nFtgXtN1gxTiRS2/hrA=;
        b=ACriKvKd35eyOsrK9aDfIExMAlrMtmkUKuh4VSWshAJ9Q8J6AoxumWyrf3yMb2Of6Y
         FX9HnPP0zokGzjErOC8Ab5V9haqNSYeoBQdZea5thoIHVfYrLWNQw9wH44Ej0Qp5w3yK
         FFWbfQeV5yJqo1pxzEtQ9vvmWWJ9gF7Hnxmu1l3p2/mo1dU3Ek+0BlOAoK9bATjf/+q2
         1vm9G5eirtoYZfXHfanrK7s4/c5yiXbiCFIGfJxEsqLySYvcFaBclrlTWc8nrCalVqSp
         UzyRPw1aMTDSog700Rv3xIvoWjNuFGDGS3D5j6y1Nfs9l1F4jtk79OY4rVepEQGGOAAY
         xq/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519797; x=1799124597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPTrokyrO1vJ299Gn3wzYKh8nFtgXtN1gxTiRS2/hrA=;
        b=W6oHAn9XyY29jCFajEdCB8mR5rRO2FGhfUZ+gJztIqhlungOn60wSyfw1bQ4B6Jrdp
         U2Tw5jMQfq0xbhbzYiPOiTw7CsmvrO6XBdg0XUqKMK6QJoFYaDVc5gPeixSeYBHbGGNb
         14K0tlDkW9P02Cxqw0WtvH+gCiXjWTwq/dGb1uu5pObmRWbEp/VdxVJuax7B0yuDW1cd
         Tu+MveqcARamUu2J18PEIyo4xl9ncytPU/4jtqTyFkc4zUZyEor9dkZwS09pqMSQLSAM
         Eei0zozN3c2E16UnayKJjR5u5La1hQn4nAft36Y1Gjaomb62XAqMvbRN4sK+EjoAstEM
         OKKw==
X-Forwarded-Encrypted: i=1; AL+hErHUeCQuHsBSkUen/2A2N0i2oirLWdhweqAk40Mm/lpnNC7UVsEjps3GnAHbqQrgCy4yORMVfhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHccNzfAxh2rElkcSzSUyQebrwubDbsVjkgO/BqDaqDk02JwBfi
	cCYByZ3/NscR+zXx4XC4Pq0hAWBGWnAQAitb0jPy6DSFa7Gbw9b3ySKg
X-Gm-Gg: AZFdTZeLLforlXN3yOP0hrODXG6SiHCrxfo9H2ps++WiXhZ/zuOusUEKf6w1/tV9nZ1
	Vzko7L8njo6FOZySU8gazeiAH/N5C77y/Ro0ahCPPgcFW7sqrEoj5EXTgJjbCYxAXvpFUfEE0+R
	JlUoWitL9bRBDvDG+mh+tg614iH35dAf9wrBRYifUxnD3g7Q0G4XRdfbqr18Tp41vdxHU7V7dYu
	qy1oO12U0+gQb+ybJg8Z/+u5V2cgVbCHswNZbNM+S9CwlJkCzLCwu0ZEr6iCVjI5LuH5ZORnDz6
	CdPuq0MnOX/zQ0MbEDp+tCBz7DfU/D5VFBwd2XnF07WuH241gUkC21GlkAelmDkjoh6kMTb8fcF
	znf9CjAEDJWZIOzufxMMlYxK58czTnlPHI/xZvUJMp1x9WGTptg7uSAXFwgp3sFQCXFhi+8BuH5
	yzmlo8ByHzqeVJtVjSV0sn2ekLfiLe6+SBk7X5B/1vxv1zYeyCituRc6B+KkhyIA3P7+V4zNCyd
	XpDeDemJgIpUxoTbzTO/gEoGjMXQju5gwoWPe82LWaX71Fb1w3uim2E3+HRnG6QVEd/y+A1JW+D
	2KR4zwD3EgOonun4h1yXmCc5MONpC2En3S9gL0Bfm7x/GyKdTTWA+7uXfa0HQgxNE0Y1tFHENQ=
	=
X-Received: by 2002:a05:6a21:e082:b0:424:5f63:c634 with SMTP id adf61e73a8af0-430dce39937mr19981654637.34.1798519797081;
        Mon, 28 Dec 2026 20:49:57 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm1033250a12.16.2026.12.28.20.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:56 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: atmel-isi: stop streaming and free IRQ before freeing DMA descriptors
Date: Tue, 29 Dec 2026 12:49:47 +0800
Message-ID: <20261229044947.2618850-1-0xbeac@gmail.com>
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

atmel_isi_remove() frees isi->p_fb_descriptors via dma_free_coherent()
before unregistering the V4L2 async notifier and while the devm-managed
IRQ handler is still active. Moreover, isi_graph_notify_unbind() calls
video_unregister_device(), which does not stop active VB2 streaming, so
hardware capture and callbacks can continue accessing the freed
descriptors:

  BUG: KASAN: use-after-free in buffer_prepare
  __buf_prepare
  vb2_core_qbuf
  vb2_qbuf
  vb2_ioctl_qbuf

Use vb2_video_unregister_device() in isi_graph_notify_unbind() so active
streaming is stopped via vb2_queue_release() before the device is torn
down. In atmel_isi_remove(), unregister the V4L2 async notifier and
video/v4l2 devices, disable runtime PM, and free the IRQ before calling
dma_free_coherent(). Also free the requested IRQ before
dma_free_coherent() if isi_graph_init() fails in atmel_isi_probe().

This does not cover a file descriptor opened before unbind and closed
after remove returns: isi is devm-allocated, so isi_release() can still
access freed driver state. Fixing that requires a reference-counted
V4L2 device lifetime.

Fixes: c52c0cbfa70c ("[media] v4l: atmel-isi: Use devm_* managed allocators")
Fixes: d12c9088c0b2 ("[media] atmel-isi: remove dependency of the soc-camera framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/atmel/atmel-isi.o`
  (0 warnings). Reproduced the use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with a mock sensor,
  and verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical Atmel ISI hardware.

 drivers/media/platform/atmel/atmel-isi.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/atmel/atmel-isi.c b/drivers/media/platform/atmel/atmel-isi.c
index 08c65f68c..1be0139b4 100644
--- a/drivers/media/platform/atmel/atmel-isi.c
+++ b/drivers/media/platform/atmel/atmel-isi.c
@@ -1126,7 +1126,7 @@ static void isi_graph_notify_unbind(struct v4l2_async_notifier *notifier,
 
 	dev_dbg(isi->dev, "Removing %s\n", video_device_node_name(isi->vdev));
 
-	video_unregister_device(isi->vdev);
+	vb2_video_unregister_device(isi->vdev);
 	isi->vdev = NULL;
 }
 
@@ -1293,13 +1293,15 @@ static int atmel_isi_probe(struct platform_device *pdev)
 
 	ret = isi_graph_init(isi);
 	if (ret < 0)
-		goto err_req_irq;
+		goto err_graph_init;
 
 	pm_suspend_ignore_children(&pdev->dev, true);
 	pm_runtime_enable(&pdev->dev);
 	platform_set_drvdata(pdev, isi);
 	return 0;
 
+err_graph_init:
+	devm_free_irq(&pdev->dev, isi->irq, isi);
 err_req_irq:
 err_ioremap:
 	dma_free_coherent(&pdev->dev,
@@ -1319,16 +1321,17 @@ static void atmel_isi_remove(struct platform_device *pdev)
 {
 	struct atmel_isi *isi = platform_get_drvdata(pdev);
 
-	dma_free_coherent(&pdev->dev,
-			sizeof(struct fbd) * VIDEO_MAX_FRAME,
-			isi->p_fb_descriptors,
-			isi->fb_descriptors_phys);
-	pm_runtime_disable(&pdev->dev);
 	v4l2_async_nf_unregister(&isi->notifier);
 	v4l2_async_nf_cleanup(&isi->notifier);
 	if (isi->vdev)
 		video_device_release(isi->vdev);
 	v4l2_device_unregister(&isi->v4l2_dev);
+	pm_runtime_disable(&pdev->dev);
+	devm_free_irq(&pdev->dev, isi->irq, isi);
+	dma_free_coherent(&pdev->dev,
+			  sizeof(struct fbd) * VIDEO_MAX_FRAME,
+			  isi->p_fb_descriptors,
+			  isi->fb_descriptors_phys);
 }
 
 #ifdef CONFIG_PM

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

