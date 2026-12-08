Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745778;
	b=iXAwCPmO83zQ6TlZRw2BROeF5iLVN7ecpZHUd7hx3BaaKhn9h8jFJOXOhGy/SkB/2kF/
	 EK+9X9tYB1T36PrTKn76/g/jfiIUMKC8GmSf+iWhxKR2qfRh8JoIDGXHHqJCKSb0gYaN/
	 BSxw7sCoMagEb+5jPNLI5d2u7bu1IJr8rZyq/y8fkkvfVlZXQGjYKb45+jjpYsJvzHhFv
	 Gd39CJYj8qlhUL8WMXhf2MpxWg7/JwMaZ64uGIbSozPQgjMk6dm4/bYdeMJdIsdMurbYm
	 1kWMQPG2zTqTvFsCymVKhTsbf/rzeAIyJmM6kr60L2aXHhkLIcL/S4pyopTi1gNUoCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745778;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=93cbPdNWicz6xW8372NTnaHgMiuhxmKrk41zDWZ0qTA=;
	b=kr6CcEW+XbheSacbCcj13g43i8iE8CIHXETbLRVKdQRyKNVbg7D3aP3TepO8geLBVVZa
	 Ndv8Eiy+IbuqDu0pUNLLxxPCqeS2hj0e2hbLYhkz634/Mqpxalk9sOr5/Hd7X3qSPeYiJ
	 5n7QcT7c8zVdAjFsyixPy4e0OxvkoAM7KH529Nlgu6/mZxNwA8m562BVUF4YJr1HHa70N
	 0LmnH6s5FK2Gc97VAWV22C+EMVi5p3+0/q9sHzqj0oWMm5PQKJPcyQ5nQG77IYR0LSdB2
	 0+QZO/JUC100fIZVIq0ijE0aqEZyFz6tRhcnEVp5BNGtJdhF5tKa+vArKiU3q+gX50A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hPsKOPwk;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35018606A6BC;
	Tue,  8 Dec 2026 16:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35018606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hPsKOPwk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=93
	cbPdNWicz6xW8372NTnaHgMiuhxmKrk41zDWZ0qTA=; b=hPsKOPwkMSs2R0To7T
	wIve7+qs4Y/USB9Yhlq6Ha/OTrVYa0Y3MqK2FbYfMqw5TCl++O99nEMAbCdqOSso
	DOkcnou9ke7GifVZs/+XmIX3/uaXkNWU1SU7WRk68FshctnB7IF/uAbg50XYjIRD
	4N1eUbFT+er2N52qp2v9qrcQA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3P4AmKhhrih4iNg--.44152S2;
	Wed, 09 Dec 2026 00:02:46 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] media: saa7134-go7007: defer freeing hpi_context until v4l2_dev release
Date: Wed,  9 Dec 2026 00:02:13 +0800
Message-ID: <20261208160213.2223176-3-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208160213.2223176-1-zihengw03@163.com>
References: <20261208160213.2223176-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3P4AmKhhrih4iNg--.44152S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XFW8WFWDZF4kCw17XryxXwb_yoW7XFy3pa
	4rGa4Sya15JF4UCw4xWa1jkw1UKrs3X3y3u3yxuaySkFyrJryUWF40q34UKF9xG34xJF40
	kr45CrsrAr4qkw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jQ6p9UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QZ0xGsYKib+tAAA3u

saa7134_go7007_fini() frees saa->top, saa->bottom, and saa before calling
vb2_video_unregister_device(&go->vdev).  While streaming is active or a
video device fd remains open, stream_stop() and
saa7134_go7007_irq_ts_done() dereference the freed go->hpi_context and DMA
pages.  In addition, saa7134_go7007_stream_stop() unmaps the DMA pages
without synchronizing against an in-flight saa7134_go7007_irq_ts_done(),
which can race with both VIDIOC_STREAMOFF and vb2 teardown.

Track active streaming in saa->streaming, clear it and synchronize the PCI
IRQ in saa7134_go7007_stream_stop() before dma_unmap_page(), and in
saa7134_go7007_fini() clear dev->empress_dev with WRITE_ONCE() and
synchronize the PCI IRQ before unregistering the video device.  Read
dev->empress_dev once via READ_ONCE() in saa7134_go7007_irq_ts_done() and
move freeing saa and its DMA pages into go7007_hpi_ops.release, matching
go7007-usb.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 452015de2e2a ("[media] saa7134: add saa7134-go7007")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Add saa->streaming and call synchronize_irq() before dma_unmap_page() in
  saa7134_go7007_stream_stop() to prevent IRQ/DMA-unmap races.
- Clear dev->empress_dev and call synchronize_irq() before
  vb2_video_unregister_device() in saa7134_go7007_fini() so the IRQ handler
  cannot race with vb2 teardown.
- Split out Patch 1 to pin the HPI driver module while /dev/videoN is open
  (both issues reported by sashiko-bot on v1).
- v1: https://lore.kernel.org/r/20261208151148.2158506-1-zihengw03@163.com

 drivers/media/pci/saa7134/saa7134-go7007.c | 39 +++++++++++++++++-----
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/drivers/media/pci/saa7134/saa7134-go7007.c b/drivers/media/pci/saa7134/saa7134-go7007.c
index fd4c29109..32745211b 100644
--- a/drivers/media/pci/saa7134/saa7134-go7007.c
+++ b/drivers/media/pci/saa7134/saa7134-go7007.c
@@ -54,6 +54,7 @@ struct saa7134_go7007 {
 	u8 *bottom;
 	dma_addr_t top_dma;
 	dma_addr_t bottom_dma;
+	bool streaming; /* written under queue_lock, read in IRQ */
 };
 
 static const struct go7007_board_info board_voyager = {
@@ -219,10 +220,16 @@ static int saa7134_go7007_read_interrupt(struct go7007 *go)
 static void saa7134_go7007_irq_ts_done(struct saa7134_dev *dev,
 						unsigned long status)
 {
-	struct go7007 *go = video_get_drvdata(dev->empress_dev);
-	struct saa7134_go7007 *saa = go->hpi_context;
+	struct video_device *vdev = READ_ONCE(dev->empress_dev);
+	struct go7007 *go;
+	struct saa7134_go7007 *saa;
+
+	if (!vdev)
+		return;
+	go = video_get_drvdata(vdev);
+	saa = go->hpi_context;
 
-	if (!vb2_is_streaming(&go->vidq))
+	if (!READ_ONCE(saa->streaming) || !vb2_is_streaming(&go->vidq))
 		return;
 	if (0 != (status & 0x000f0000))
 		pr_debug("saa7134-go7007: irq: lost %ld\n",
@@ -288,6 +295,8 @@ static int saa7134_go7007_stream_start(struct go7007 *go)
 	saa_writel(SAA7134_RS_PITCH(5), 128);
 	saa_writel(SAA7134_RS_CONTROL(5), SAA7134_RS_CONTROL_BURST_MAX);
 
+	WRITE_ONCE(saa->streaming, true);
+
 	/* Enable TS FIFO */
 	saa_setl(SAA7134_MAIN_CTRL, SAA7134_MAIN_CTRL_TE5);
 
@@ -319,6 +328,9 @@ static int saa7134_go7007_stream_stop(struct go7007 *go)
 	/* Disable TS interface */
 	saa_clearb(SAA7134_TS_PARALLEL, 0x80);
 
+	WRITE_ONCE(saa->streaming, false);
+	synchronize_irq(dev->pci->irq);
+
 	dma_unmap_page(&dev->pci->dev, saa->top_dma, PAGE_SIZE,
 			DMA_FROM_DEVICE);
 	dma_unmap_page(&dev->pci->dev, saa->bottom_dma, PAGE_SIZE,
@@ -365,6 +377,17 @@ static int saa7134_go7007_send_firmware(struct go7007 *go, u8 *data, int len)
 	return 0;
 }
 
+static void saa7134_go7007_release(struct go7007 *go)
+{
+	struct saa7134_go7007 *saa = go->hpi_context;
+
+	if (!saa)
+		return;
+	free_page((unsigned long)saa->top);
+	free_page((unsigned long)saa->bottom);
+	kfree(saa);
+}
+
 static const struct go7007_hpi_ops saa7134_go7007_hpi_ops = {
 	.owner			= THIS_MODULE,
 	.interface_reset	= saa7134_go7007_interface_reset,
@@ -373,6 +396,7 @@ static const struct go7007_hpi_ops saa7134_go7007_hpi_ops = {
 	.stream_start		= saa7134_go7007_stream_start,
 	.stream_stop		= saa7134_go7007_stream_stop,
 	.send_firmware		= saa7134_go7007_send_firmware,
+	.release		= saa7134_go7007_release,
 };
 MODULE_FIRMWARE("go7007/go7007tv.bin");
 
@@ -485,14 +509,11 @@ static int saa7134_go7007_fini(struct saa7134_dev *dev)
 
 	saa = go->hpi_context;
 	go->status = STATUS_SHUTDOWN;
-	free_page((unsigned long)saa->top);
-	free_page((unsigned long)saa->bottom);
-	v4l2_device_unregister_subdev(&saa->sd);
-	kfree(saa);
+	WRITE_ONCE(dev->empress_dev, NULL);
+	synchronize_irq(dev->pci->irq);
 	vb2_video_unregister_device(&go->vdev);
-
+	v4l2_device_unregister_subdev(&saa->sd);
 	v4l2_device_put(&go->v4l2_dev);
-	dev->empress_dev = NULL;
 
 	return 0;
 }
-- 
2.43.0

