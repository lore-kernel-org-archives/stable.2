Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094069;
	b=Dq4UTCrZ0Ra0drOrp9rWQpb+KDJNwi3vUpO4vuJdPnRqoWGSNAz+h/F3E25QlWEfDG5d
	 NJZI69bH3GB4y4ehB4SdF5my8KwtMvzDT6bNNlVxZM/ox9lZgfM+z0PQ4kP0DCSBbADOi
	 tKzqlSdMmmML3a0NS5rN75wgxpZ+7bs7s3PDnR2wBE5U2KW2p8X1v+mn2UtIGCbpVDkgE
	 5/VlZKuLsxbVGuEY8BXi6G+vw+XfsXzyUnekEqnV+rNuCMvCtoHvzjoM+H+CVQNVXTipI
	 SZLbE7cN9xrsbDfQqJn1mNWL+mFC2hMOdaNbJ2pOoiR7BS3Dlh4jTL39fd2UaqXUFZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094069;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=urjZ/XLZY+aO7KevfviqvAHkkyWHBUGiR3wHqwazY64=;
	b=jYaCIK0uF/szhEhbgpV0iyYusIbvF38KjKVyaKMumk2bJEIoobFCjox+TkvdTSb7MTIU
	 iieEgiwMFTpNSQx28jWnI7XvFK3q1IX5+SraX7dPX9yTlLq+UNIfXo0T5GN+oS0clbbxq
	 icW5jYKDVBRwg/3AKneKWtFhUrNLVeeZJEl+WuCRBOCGsaK75+R1D4GiRM/zSTJNb1jwv
	 dihbC4GxsvUuMVjUIGXPpArXm3Q7qNjOluueTM7/2/EahHtpBhdtAAOTG5iSd7EVNfdW3
	 tYmzs6lvTxSBvowVhRp6eJhOz2llp2n9TNheUiKX0JokpLgE6smuwjjRVud5EMER3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DTiFmSSp;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB83606A332;
	Tue,  1 Dec 2026 03:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB83606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DTiFmSSp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ur
	jZ/XLZY+aO7KevfviqvAHkkyWHBUGiR3wHqwazY64=; b=DTiFmSSpFmehhAQgD+
	LV6f5G8rXXZm1S8CAtsiBqPcN4f9Nx4FE1eN5al5ooExK8LUmPVHfw02RvpWwb4f
	Eonw215fxZnUKaSgv3+MV3mSfCtoUcMq5KQQGB3ParW+Jsf7puMuQWKLLzUR1rst
	4iR0JW3Fz90bhFYJ7fNezp6V0=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wC33+JaOA5rdnOIMQ--.28564S2;
	Tue, 01 Dec 2026 11:00:43 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] media: tw68: guard empty active list and serialize stop_streaming
Date: Tue,  1 Dec 2026 11:00:42 +0800
Message-ID: <20261201030042.1523550-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wC33+JaOA5rdnOIMQ--.28564S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAryDGw43AFW8tFyDXF1fJFb_yoWrCrykpa
	y8tFy5C3y7XF48ua1UAw43GF4Yvw1UWFW7urWrCwn3ZF4UtF18WFWav347Jr18GrW29r4D
	Wr45XrZ7Gr4q9FJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZcTQUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RuC0msOOFtHYAAA3H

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
v2 -> v3:
- Rebase onto media-committers.git fixes branch (37760be5a04b) per
  media-ci robot requirement; no code changes.
- v2: https://lore.kernel.org/r/20261130134228.1412109-1-zihengw03@163.com

v1 -> v2:
- Correct Fixes tag to e15d1c12c587 ("[media] tw68: refactor and cleanup
  the tw68 driver") and add Cc: stable@vger.kernel.org.

diff --git a/drivers/media/pci/tw68/tw68-core.c b/drivers/media/pci/tw68/tw68-core.c
index 0909b2d9fcdd..70d66d227ab2 100644
--- a/drivers/media/pci/tw68/tw68-core.c
+++ b/drivers/media/pci/tw68/tw68-core.c
@@ -394,9 +394,9 @@ static int tw68_resume(struct device *dev_d)
 
 	/*resume unfinished buffer(s)*/
 	spin_lock_irqsave(&dev->slock, flags);
-	buf = container_of(dev->active.next, struct tw68_buf, list);
-
-	tw68_video_start_dma(dev, buf);
+	buf = list_first_entry_or_null(&dev->active, struct tw68_buf, list);
+	if (buf)
+		tw68_video_start_dma(dev, buf);
 
 	spin_unlock_irqrestore(&dev->slock, flags);
 
diff --git a/drivers/media/pci/tw68/tw68-video.c b/drivers/media/pci/tw68/tw68-video.c
index 6232bac170d0..8e9ce000c616 100644
--- a/drivers/media/pci/tw68/tw68-video.c
+++ b/drivers/media/pci/tw68/tw68-video.c
@@ -16,6 +16,7 @@
  *  Copyright (C) 2014 Hans Verkuil <hverkuil@kernel.org>
  */
 
+#include <linux/interrupt.h>
 #include <linux/module.h>
 #include <media/v4l2-common.h>
 #include <media/v4l2-event.h>
@@ -505,16 +506,23 @@ static int tw68_start_streaming(struct vb2_queue *q, unsigned int count)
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
@@ -982,13 +990,17 @@ void tw68_irq_video_done(struct tw68_dev *dev, unsigned long status)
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

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe

