Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774182;
	b=e5lL8wWBpMKqLc8nNKkpbw5KTbhmcyffCAaLDH7F7BjpM8xi6CqjZqq+ykrd+WkU7T7j
	 UzYa4/LqRnln63yzNRzfIYjqktnxIWa8a8WatJMp7VKwJVmK9XTtIzjFM0WMgU6KjmB9H
	 mNuXfmHip2GDgDhg5eAmyDS7BqEVdee7PNadGeY0m7ZHwetAFe/DTgjK9UcBS3FK3j5uM
	 FkXxL0CEJ1G4kfbRNSCvqq/X+6EUS9kMq6hcIdf73DiqMy9s8coSJhOmW9fRO78P0/UdM
	 04ojY9xFrONCzk6BzKirQfP5j1WhgJ7VFp6ziq1Ox6VG1p6xNZOBFHIBolN+kP3U/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774182;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=VG1FBJeu2l/dUzinc+sxrrJLpkGp980m0JiWgy55MpI=;
	b=diXGmmnqsMW/byk7TtZftcL71gIoQCqAOniDSfy2gonhnCG80OQdt6v1Ow72fIOBSoUK
	 8NU0vnUFb5jS7LMmiWNfRF4/YoLkEF60xjyVkayP0S/yivNb87TsGUqnkofb8jjuYhvua
	 1nrIoooFEcwCK/cyntOqTPQNyFdtDQ786bvRj/92aBIpBsIsj+ikDZCF7t/XZtlMITqqY
	 iGfygbZIg/46dwuHM2G1w9pFrEXceAM1xPYcodW1dc9GlEz+c3t6oVxnsFPizgShxZCEr
	 aOpSJM7TZl9RMxzZhbM8Kpl82GZ5HqpuTuGwCqAysQ3mmqPGzF4eC/Wkn8z/rsyBjmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=V43y1ZDi;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CBC606A33A;
	Sun, 20 Dec 2026 13:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CBC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=V43y1ZDi
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925e37c;
	Sun, 20 Dec 2026 21:42:58 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] media: cx88: Hold dev->slock in buffer_queue callbacks
Date: Sun, 20 Dec 2026 22:42:58 +0900
Message-Id: <20261220134258.4173789-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa293b0fa3103a1kunmcd61adfab4dd5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTx4dVktLGk9KGEhOGkseGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=V43y1ZDiRqzVCQj9dNtVcXzmTUdURi2a6ejH9xT/SytsdDwTlsMFsKzJnyO3V1H/WJswiem03XJEVLmd2p8pwK8fETqxpdliDiARDfAZR1wwKsv6mjU2ZahZRJMz+3on2tc7knES7ZWUavxh/1VdvV+jeleBRDGAnk2NkIb0rz8=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=VG1FBJeu2l/dUzinc+sxrrJLpkGp980m0JiWgy55MpI=;
	h=date:mime-version:subject:message-id:from;

The interrupt handlers (via cx88_wakeup()) and stop_streaming() /
do_cancel_buffers() protect the active DMA buffer lists (mpegq.active,
vbiq.active, and vidq.active) with dev->slock. However, the vb2
.buf_queue callbacks in cx88-mpeg.c, cx88-vbi.c, and cx88-video.c check
and append to the active lists without holding dev->slock, racing with
concurrent IRQ completions while streaming.

Protect the active list manipulation in cx8802_buf_queue(), VBI
buffer_queue(), and video buffer_queue() with
spin_lock_irqsave(&dev->slock, flags).

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no cx88 PCI hardware was
available). An LLM assisted with this patch.

Compile-tested only (x86_64 allmodconfig W=1 build of
drivers/media/pci/cx88/cx88-mpeg.o, cx88-vbi.o, and cx88-video.o with
GCC 15.2.0, zero warnings).

Fixes: 0b6b6302d983 ("[media] cx88: convert to vb2")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/media/pci/cx88/cx88-mpeg.c  | 3 +++
 drivers/media/pci/cx88/cx88-vbi.c   | 3 +++
 drivers/media/pci/cx88/cx88-video.c | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/drivers/media/pci/cx88/cx88-mpeg.c b/drivers/media/pci/cx88/cx88-mpeg.c
index cd2366768f4a3..0cbc111a41cb3 100644
--- a/drivers/media/pci/cx88/cx88-mpeg.c
+++ b/drivers/media/pci/cx88/cx88-mpeg.c
@@ -242,6 +242,7 @@ void cx8802_buf_queue(struct cx8802_dev *dev, struct cx88_buffer *buf)
 {
 	struct cx88_buffer    *prev;
 	struct cx88_dmaqueue  *cx88q = &dev->mpegq;
+	unsigned long flags;
 
 	dprintk(1, "\n");
 	/* add jump to start */
@@ -249,6 +250,7 @@ void cx8802_buf_queue(struct cx8802_dev *dev, struct cx88_buffer *buf)
 	buf->risc.jmp[0] = cpu_to_le32(RISC_JUMP | RISC_CNT_INC);
 	buf->risc.jmp[1] = cpu_to_le32(buf->risc.dma + 8);
 
+	spin_lock_irqsave(&dev->slock, flags);
 	if (list_empty(&cx88q->active)) {
 		dprintk(1, "queue is empty - first active\n");
 		list_add_tail(&buf->list, &cx88q->active);
@@ -264,6 +266,7 @@ void cx8802_buf_queue(struct cx8802_dev *dev, struct cx88_buffer *buf)
 		dprintk(1, "[%p/%d] %s - append to active\n",
 			buf, buf->vb.vb2_buf.index, __func__);
 	}
+	spin_unlock_irqrestore(&dev->slock, flags);
 }
 EXPORT_SYMBOL(cx8802_buf_queue);
 
diff --git a/drivers/media/pci/cx88/cx88-vbi.c b/drivers/media/pci/cx88/cx88-vbi.c
index e3e379e6f6207..3ed7df9e3f283 100644
--- a/drivers/media/pci/cx88/cx88-vbi.c
+++ b/drivers/media/pci/cx88/cx88-vbi.c
@@ -170,12 +170,14 @@ static void buffer_queue(struct vb2_buffer *vb)
 	struct cx88_buffer    *buf = container_of(vbuf, struct cx88_buffer, vb);
 	struct cx88_buffer    *prev;
 	struct cx88_dmaqueue  *q    = &dev->vbiq;
+	unsigned long flags;
 
 	/* add jump to start */
 	buf->risc.cpu[1] = cpu_to_le32(buf->risc.dma + 8);
 	buf->risc.jmp[0] = cpu_to_le32(RISC_JUMP | RISC_CNT_INC);
 	buf->risc.jmp[1] = cpu_to_le32(buf->risc.dma + 8);
 
+	spin_lock_irqsave(&dev->slock, flags);
 	if (list_empty(&q->active)) {
 		list_add_tail(&buf->list, &q->active);
 		dprintk(2, "[%p/%d] vbi_queue - first active\n",
@@ -189,6 +191,7 @@ static void buffer_queue(struct vb2_buffer *vb)
 		dprintk(2, "[%p/%d] buffer_queue - append to active\n",
 			buf, buf->vb.vb2_buf.index);
 	}
+	spin_unlock_irqrestore(&dev->slock, flags);
 }
 
 static int start_streaming(struct vb2_queue *q, unsigned int count)
diff --git a/drivers/media/pci/cx88/cx88-video.c b/drivers/media/pci/cx88/cx88-video.c
index f8f2843495f3c..340986cb21196 100644
--- a/drivers/media/pci/cx88/cx88-video.c
+++ b/drivers/media/pci/cx88/cx88-video.c
@@ -505,12 +505,14 @@ static void buffer_queue(struct vb2_buffer *vb)
 	struct cx88_buffer    *buf = container_of(vbuf, struct cx88_buffer, vb);
 	struct cx88_buffer    *prev;
 	struct cx88_dmaqueue  *q    = &dev->vidq;
+	unsigned long flags;
 
 	/* add jump to start */
 	buf->risc.cpu[1] = cpu_to_le32(buf->risc.dma + 8);
 	buf->risc.jmp[0] = cpu_to_le32(RISC_JUMP | RISC_CNT_INC);
 	buf->risc.jmp[1] = cpu_to_le32(buf->risc.dma + 8);
 
+	spin_lock_irqsave(&dev->slock, flags);
 	if (list_empty(&q->active)) {
 		list_add_tail(&buf->list, &q->active);
 		dprintk(2, "[%p/%d] buffer_queue - first active\n",
@@ -524,6 +526,7 @@ static void buffer_queue(struct vb2_buffer *vb)
 		dprintk(2, "[%p/%d] buffer_queue - append to active\n",
 			buf, buf->vb.vb2_buf.index);
 	}
+	spin_unlock_irqrestore(&dev->slock, flags);
 }
 
 static int start_streaming(struct vb2_queue *q, unsigned int count)
-- 
2.34.1

