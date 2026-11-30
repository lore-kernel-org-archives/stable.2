Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046173;
	b=KmvvG19UcCIfxXwQTIjXZM0xqIbThFoFNX8yHa+lIkC3rJhH/ZGcPvt1Ls0izVRMahjT
	 Mo2BYInvuhyxgswRreyf3MrmP2GkJfkNTnSdN9MZDjhvxxlmjsTlKgNgUEh2oEl8bA5of
	 qGGlhAnFUJNlw/cpRpWB6+W4cTuzBJsYYpwhoQ0lmQ+HtSUjve9qe3IWaf1b0Sh6+9ww1
	 YRbiSHYCU4HvsClH0TRQDU8P3Lr7mHoUJtFK8l0oEORxYutkt1ndwkyuikxQ0mClwUWLC
	 B7CJ5Db0ZFcjVzuoaFNUT1cB1oecrd0g7Pxj9OpmBTVBpQ6BNQISY++xnKzGFa8bFXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046173;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=W83f0EbA62DVIAIATZM8x8sOrHGQ468xEXJjss+D4Y8=;
	b=AATetmGZHcjZYAxABq6RceuoJI/5Pz5zsraDIrd1cAGsQYdQtPTigJNv/gswmGfId0+r
	 kqw4qjo7AljOfgxADIaUvQg3yyBIrlw7cZSRWgIsHHSmzWYWr2D1me3pABgjKDqqIdMdA
	 GLEjgTBHQfm3loCC1E7yDiKYwEoh8cTevPjMpGlHetiSVVmIe7DRGDugh/lBpL3atfRzH
	 orXfTUFXxaHSmBl9zgL3sec/u2e+yUg3lFEfOlGmIV3CUWgGcOZBvBcypbClFyiDZT/h2
	 zyhpV3Kvmb9RwZE220cQHUn6TDm042Gn57YoSA5l8v4LCeLzN899llC4NNnb9Qu4olQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C5NGfeqP;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D863606A33C;
	Mon, 30 Nov 2026 13:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D863606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C5NGfeqP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=W8
	3f0EbA62DVIAIATZM8x8sOrHGQ468xEXJjss+D4Y8=; b=C5NGfeqPUrK9kRcXRD
	Ilpn9MXO9nxf/qcZDxDTuKeR2KHwqKJphKoStbecK5//gM/nOCdP/G8kZp44ved5
	+OoCRPxI7uIKosl7SS9B/OHHkz2ZIokAU4IXq5DhoeR5r8ju+vASdtCYAsgiVAYI
	JRaHHwq+lbvCQ01jBckkwC6rc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnvTxEfQ1rh8e2JA--.46592S2;
	Mon, 30 Nov 2026 21:42:28 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] media: tw68: guard empty active list and serialize stop_streaming
Date: Mon, 30 Nov 2026 21:42:28 +0800
Message-ID: <20261130134228.1412109-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PigvCgDnvTxEfQ1rh8e2JA--.46592S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAryDGw43AFW8tF4fuFy8Xwb_yoWrXrykpa
	95tFy5C3yxJF4rua1UZw43GF4Yvw1rWFW7urWrCwn3ZF4UtF48WFWav347Jry8GrW29r4D
	Wr45XrZ7Wr4DuF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jAl19UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gWO3msNfUXHfwAA3d

tw68_irq_video_done() unconditionally calls list_entry(dev->active.next,
...) and vb2_buffer_done() on TW68_DMAPI interrupts without checking for
an empty list, while tw68_stop_streaming() drains dev->active without
masking video IRQs, calling synchronize_irq(), or holding dev->slock. A
racing interrupt during STREAMOFF/close therefore operates on a bogus
struct tw68_buf derived from &dev->active. tw68_resume() has the same
unconditional container_of() on dev->active.next when no buffer is queued.

Use list_first_entry_or_null() in tw68_irq_video_done() and tw68_resume(),
and mask video IRQs, synchronize_irq(), and lock dev->slock in
tw68_stop_streaming().

Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
(VB2 state warning and corrupted active list before the fix;
0 findings after).

Fixes: e15d1c12c587 ("[media] tw68: refactor and cleanup the tw68 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2: correct Fixes tag to e15d1c12c587 ("[media] tw68: refactor and cleanup the tw68 driver") where the vb2 conversion removed the list_empty() guards and introduced tw68_stop_streaming() (thanks to Sashiko AI review), and add Cc: stable@vger.kernel.org.

diff --git a/drivers/media/pci/tw68/tw68-core.c b/drivers/media/pci/tw68/tw68-core.c
--- a/drivers/media/pci/tw68/tw68-core.c
+++ b/drivers/media/pci/tw68/tw68-core.c
@@ -394,10 +394,9 @@
 
 	/*resume unfinished buffer(s)*/
 	spin_lock_irqsave(&dev->slock, flags);
-	buf = container_of(dev->active.next, struct tw68_buf, list);
-
-	tw68_video_start_dma(dev, buf);
-
+	buf = list_first_entry_or_null(&dev->active, struct tw68_buf, list);
+	if (buf)
+		tw68_video_start_dma(dev, buf);
 	spin_unlock_irqrestore(&dev->slock, flags);
 
 	return 0;
diff --git a/drivers/media/pci/tw68/tw68-video.c b/drivers/media/pci/tw68/tw68-video.c
--- a/drivers/media/pci/tw68/tw68-video.c
+++ b/drivers/media/pci/tw68/tw68-video.c
@@ -16,6 +16,7 @@
  *  Copyright (C) 2014 Hans Verkuil <hverkuil@kernel.org>
  */
 
+#include <linux/interrupt.h>
 #include <linux/module.h>
 #include <media/v4l2-common.h>
 #include <media/v4l2-event.h>
@@ -505,16 +506,23 @@
 static void tw68_stop_streaming(struct vb2_queue *q)
 {
 	struct tw68_dev *dev = vb2_get_drv_priv(q);
+	unsigned long flags;
 
 	/* Stop risc & fifo */
 	tw_clearl(TW68_DMAC, TW68_DMAP_EN | TW68_FIFO_EN);
+	dev->pci_irqmask &= ~dev->board_virqmask;
+	tw_clearl(TW68_INTMASK, dev->board_virqmask);
+	synchronize_irq(dev->pci->irq);
+
+	spin_lock_irqsave(&dev->slock, flags);
 	while (!list_empty(&dev->active)) {
 		struct tw68_buf *buf =
-			container_of(dev->active.next, struct tw68_buf, list);
+			list_first_entry(&dev->active, struct tw68_buf, list);
 
 		list_del(&buf->list);
 		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
 	}
+	spin_unlock_irqrestore(&dev->slock, flags);
 }
 
 static const struct vb2_ops tw68_video_qops = {
@@ -982,13 +990,17 @@
 		struct tw68_buf *buf;
 
 		spin_lock(&dev->slock);
-		buf = list_entry(dev->active.next, struct tw68_buf, list);
-		list_del(&buf->list);
+		buf = list_first_entry_or_null(&dev->active, struct tw68_buf,
+					       list);
+		if (buf)
+			list_del(&buf->list);
 		spin_unlock(&dev->slock);
-		buf->vb.vb2_buf.timestamp = ktime_get_ns();
-		buf->vb.field = dev->field;
-		buf->vb.sequence = dev->seqnr++;
-		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
+		if (buf) {
+			buf->vb.vb2_buf.timestamp = ktime_get_ns();
+			buf->vb.field = dev->field;
+			buf->vb.sequence = dev->seqnr++;
+			vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
+		}
 		status &= ~(TW68_DMAPI);
 		if (0 == status)
 			return;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

