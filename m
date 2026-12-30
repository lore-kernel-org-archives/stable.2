Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613102;
	b=rJnLEITsHGA0YwNC7cGRFnCXW8jR081XPiVc1OWXCcM+KxIjmAmzZh5DqA5CX+hqP53A
	 RX9wzWhrcq6yc/zSND28VWJbVXGGitKiUjjly/XSybACQqNSES0j9AC1K997TlRFVMyaG
	 xQBjdxd+IqU32EbxAEgBDf8DsXGB46XCJ5ZSmuQbza3nk+0yHG8fVTddFNw6hvFFXpCzU
	 hPQmD4ZuOTOIdW19UC/6uLc1rcQSrICq+vL3MTreUlDNledC7P0bpa5xEaHplrOE6d2/d
	 BzRYBSfVe10YFvUtQLThrNOIeXvXk1b3dAgmjLoQRgpqyIwnDPNn3gPmsyYpCezj5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BmCkYFM8VF9dVRCzWfmuTyVFjIFfGFgDfKaH/14xQck=;
	b=VxQ6QlChP5Na3hovYBTzEQ+yuDIbUpAoXxdfm7arX4fXkqOEGkWZ4/lG+RWFS6UfyK+k
	 stzkm+1q/5gLzOV1+XeBl3kfT2swIDxor1W14OmFOZ7TbyEz8jxS04fQmawEpw0kXKZW5
	 +pWKudMYt1oR/DIWxIVsiiBn+YB10xDAezILEFRtoK1/x1fj8ElXqRjIL6FplQwVt6S/u
	 eKao9ThAT8I7Sh+u1sKANjLIfrQXW4xT4eXgP39YA7vCbNc4OtUQpe609IX5n107De1Yq
	 Q0AMEyQOok/Y4JL3Fx4j6cJFFiJzxXRYXqHmfqtgk6c8Z+nHRDuuDrewx8aGtnBKKNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zljPjXhk;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70931606A686
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70931606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zljPjXhk
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f843a0e381so9114675ad.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613102; x=1799217902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BmCkYFM8VF9dVRCzWfmuTyVFjIFfGFgDfKaH/14xQck=;
        b=zljPjXhkaCLu4xaDJQ3ZXZoLCg1GH84IKWRSOowunz0rRlH7AzsjZ3jEkgGljQJIQr
         llf9MaHHKowVIUxHKW42ChELXyTZI+kKaHFEnZLyq/qN727hOxMjpwlVrLMKi0AYhcMW
         zoQuWRJOGqqxzhp21JHVxDYmMHBWL3QNzF4Xu8RsylC6R+1N52pI5trkCoMQTepszG7V
         DKwLJ3G7jY0HAqwe33Y6WklFWHdALnq44m1weIZpTXoIyBg1QW7IUnse3pkL60QI/PP9
         9axdoUH8g3mdzMFRvGa4IHtmKD9m/lk/7d1A8A4whGU4UWivFLJ6YCTB/vU/tmG3jotO
         jetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613102; x=1799217902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmCkYFM8VF9dVRCzWfmuTyVFjIFfGFgDfKaH/14xQck=;
        b=hMaaLK0i7uwUVEdVNSQygHUu6RygRUC9PcfJjWpi1EDUwH5n+t92LL2WyB1Qnwv64C
         nDwQIDz4zkGEH+1LbqmqH38jYYQNfh1rkdE8sUSYecfJcFUsaAbl2UYLBcw61e8tOkXh
         PE/lsJYv1tCHzUppkJfqg9PBFBHAUUwKYQcO0AGwiC+clWbr5uBHC5nXqlNoPrnpVuIn
         7PmEdgWQBBhL8/4mVP2IOz1Uae+8nszAnlu0H/8A62g6qC6l1mLFUHc9nrieb+AaG+Wv
         IlG1b2OVHA3eb3SIFG3is2/oGAu70ybzm+4JWltmkqe8/DzxyTpdVmgYU+pqkCHVT9Da
         pkBQ==
X-Forwarded-Encrypted: i=1; AL+hErFFbdSWIb8h9G+AdzpGRZRyvTvf1Mor8TR45dB2PVn3FFxFBj72LxQ4ZbDqavnvlN/Mb6eudxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2BvmY3sS4z/zJmchnrRmiu8klyFeoobFoqBbu25xGq1u0GI6Z
	oLErsKQXuzoKeax8tgr7KKdjtaVVNGJFiQ6SM3msVAfS9kTkXZIf/jBx
X-Gm-Gg: AZFdTZdyOcVO09J+olzIeooPckssIA/4/AGyoM86MgV3h+z6cwVCKpwBar8RlpuHQQq
	GD3MsouULc8z7vlkd53Z5lRXV/QR5lHCo+2bWo+PB7YVRyv6498G7tKHOHeE0WChsOkIZAgOzbp
	kp2u1a26QanDu+Wk6Kq0c3APcTKnJnTxzchNAaoOZNcb08w/pPzxxOqfciAJWZOgKGUk3bkt/Jd
	YbKw+iMKamyURiURZujSzt16vcIzQMamPIMWLhqEfdCDrxzX+MORFTh0ANWyL4T2vC3aqhOGNZP
	hyju8uV4qzY5rcRKuaJq4NoNnyxqZRA7v4MdaGdvrY4wOwLPC2ZpP896YRJDFPIgeYvuhBLXDF+
	pPID/plqr37FUoA9HH1laM/A5a/DCTy9qdo2222U7dTbo+PPhCyNo2XkWj8okTEm6virDH0lfUc
	MQnCaS5saQGxTA/LatdjJbD2NnqRy1Cr8YGV5Uo718RgcnIyKU9DWEsyRdd5Neisvr3/yvC78GO
	Sp/i8tKa1H63spKs/VhM05VWSRPEyC34mVyfVbcmRd9Qn7Yb00o9MzVRUvfS7alJxSLS8xPMpuD
	JMANIw++bMwxXnRNAdsAj7b/LVqIG2aVpCw=
X-Received: by 2002:a17:90b:17c2:b0:3bb:9469:3fa3 with SMTP id 98e67ed59e1d1-3bbbb44e530mr23271553a91.11.1798613101686;
        Tue, 29 Dec 2026 22:45:01 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm53088514a91.13.2026.12.29.22.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:45:01 -0800 (PST)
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
Subject: [PATCH v2] media: atmel-isi: stop streaming and free IRQ before freeing DMA descriptors
Date: Wed, 30 Dec 2026 14:44:55 +0800
Message-ID: <20261230064455.1396130-1-0xbeac@gmail.com>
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
down. Switch the IRQ from devm_request_irq() to request_irq() and
explicitly free_irq() before dma_free_coherent() in both
atmel_isi_remove() (after unregistering V4L2 devices and disabling
runtime PM) and the isi_graph_init() error path in atmel_isi_probe().

This does not cover a file descriptor opened before unbind and closed
after remove returns: isi is devm-allocated, so isi_release() can still
access freed driver state. Fixing that requires a reference-counted
V4L2 device lifetime.

Fixes: c52c0cbfa70c ("[media] v4l: atmel-isi: Use devm_* managed allocators")
Fixes: d12c9088c0b2 ("[media] atmel-isi: remove dependency of the soc-camera framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Use request_irq() and free_irq() instead of devm_request_irq() and
  devm_free_irq(), since every exit path now frees the IRQ explicitly
  before dma_free_coherent().
- v1: https://lore.kernel.org/r/20261229044947.2618850-1-0xbeac@gmail.com

Notes:
  Compile-tested with `make W=1 drivers/media/platform/atmel/atmel-isi.o`
  (0 warnings). Reproduced the use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with a mock sensor,
  and verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical Atmel ISI hardware.

 drivers/media/platform/atmel/atmel-isi.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/atmel/atmel-isi.c b/drivers/media/platform/atmel/atmel-isi.c
index 08c65f6..47cae6c 100644
--- a/drivers/media/platform/atmel/atmel-isi.c
+++ b/drivers/media/platform/atmel/atmel-isi.c
@@ -1126,7 +1126,7 @@ static void isi_graph_notify_unbind(struct v4l2_async_notifier *notifier,
 
 	dev_dbg(isi->dev, "Removing %s\n", video_device_node_name(isi->vdev));
 
-	video_unregister_device(isi->vdev);
+	vb2_video_unregister_device(isi->vdev);
 	isi->vdev = NULL;
 }
 
@@ -1284,7 +1284,7 @@ static int atmel_isi_probe(struct platform_device *pdev)
 		goto err_req_irq;
 	}
 
-	ret = devm_request_irq(&pdev->dev, irq, isi_interrupt, 0, "isi", isi);
+	ret = request_irq(irq, isi_interrupt, 0, "isi", isi);
 	if (ret) {
 		dev_err(&pdev->dev, "Unable to request irq %d\n", irq);
 		goto err_req_irq;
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
+	free_irq(isi->irq, isi);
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
+	free_irq(isi->irq, isi);
+	dma_free_coherent(&pdev->dev,
+			  sizeof(struct fbd) * VIDEO_MAX_FRAME,
+			  isi->p_fb_descriptors,
+			  isi->fb_descriptors_phys);
 }
 
 #ifdef CONFIG_PM
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

