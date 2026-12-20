Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774181;
	b=l6GWKKlm+zlt741nxpWjvqntwdhw03mpKRSK2a3CG5ykEwnrbFeCpgHAMbizEni01kZ1
	 Barq2cPuYInogJuN3vYAhXprGCkvvuI++QDsMvlPdxvTeUFusfv4qVVAVNnYjhraIRbOn
	 FB+1AsK3bcqeJwv5Kakc9KOE0VDPdklCBekFGJ5p5Uj7Styt8mCLVE+ZkOe3SvjCzseNq
	 e0Xvqo9XOShDgC/caMy7nj0ERh7V/RA+5DCCe4BAClVRW7pd90KI09Un5dRoJo74DxuE5
	 sFpbkYG/nCKc3281wHmYya8kUB7zTb5zzQ6FDUqm4nIwCtI5jEsGCyFXzPbZ97/4kxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774181;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=9GESIfo17NPFmO4m4ZABwHYVUH3FXT8mp21UUlXPMOw=;
	b=Swsq1d8cnsOa3W/Jz/M5OU+CFFt2Rb5STEgmEg7P0l1qoXqKdagzvkSTeY7DV73DV8aL
	 noq1n7qdmiJQmkcFnJo1bvy68Y48fg6vbNAaqEpR2xyyQqOZpguFC9WvnNI6yEIgpaXcG
	 /xNfy4TLKh3DRYd/+2ISvrz0WPxhA9erK/RfUiCOwj8WXMfgQ7KsPd4johGAIR/WPKw/6
	 NfSxJJeg7veC+EPLSU6PcwAydImHelg/PMCpw0gZfo2dNo3fmngfGrywwChLS+74Bg0r0
	 7c2MZ/cO9oO8jzpEz18Vm7qs46yxkY0cVnpQDo697eDOG6HnBo2fPuiqT76l588u7YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b="JBs7M8/h";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC7E606A695;
	Sun, 20 Dec 2026 13:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC7E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=JBs7M8/h
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925c10c;
	Sun, 20 Dec 2026 21:42:55 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] media: cx25821: Hold dev->slock in cx25821_buffer_queue()
Date: Sun, 20 Dec 2026 22:42:55 +0900
Message-Id: <20261220134255.4173740-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa293b0ee8803a1kunmb930a350b4dd0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGhlIVkpPGBlPTB9LTB1NHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=JBs7M8/hNN0Q1MJTouhUX3KnlHCwOeUOpWz+9UNOhrdfQFdSIR5WXcdANVTohinvRew6ivbzQTI5qyPMVBSPkzjdr27Ywb6nl8vcYGNZYI9tUjulcMv1ZYXhOAfPjXhhorqv2jxQKiWzh07TxAaYjD+nVjyUCsqgIpI4eTqLIoM=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=9GESIfo17NPFmO4m4ZABwHYVUH3FXT8mp21UUlXPMOw=;
	h=date:mime-version:subject:message-id:from;

cx25821_video_irq() (hard IRQ) and cx25821_stop_streaming() protect
dma_vidq.active with dev->slock. However, the vb2 .buf_queue callback
cx25821_buffer_queue() checks and appends to q->active without holding
dev->slock, racing with the interrupt handler when buffers are queued
during streaming.

Protect the q->active list manipulation in cx25821_buffer_queue() with
spin_lock_irqsave(&dev->slock, flags).

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no cx25821 PCI hardware was
available). An LLM assisted with this patch.

Compile-tested only (x86_64 allmodconfig W=1 build of
drivers/media/pci/cx25821/cx25821-video.o with GCC 15.2.0, zero
warnings).

Fixes: b671ae6bdc1a ("[media] cx25821: convert to vb2")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/media/pci/cx25821/cx25821-video.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/pci/cx25821/cx25821-video.c b/drivers/media/pci/cx25821/cx25821-video.c
index 84aa1209e7171..4af3984c28568 100644
--- a/drivers/media/pci/cx25821/cx25821-video.c
+++ b/drivers/media/pci/cx25821/cx25821-video.c
@@ -241,12 +241,14 @@ static void cx25821_buffer_queue(struct vb2_buffer *vb)
 	struct cx25821_dev *dev = chan->dev;
 	struct cx25821_buffer *prev;
 	struct cx25821_dmaqueue *q = &dev->channels[chan->id].dma_vidq;
+	unsigned long flags;
 
 	buf->risc.cpu[1] = cpu_to_le32(buf->risc.dma + 12);
 	buf->risc.jmp[0] = cpu_to_le32(RISC_JUMP | RISC_CNT_INC);
 	buf->risc.jmp[1] = cpu_to_le32(buf->risc.dma + 12);
 	buf->risc.jmp[2] = cpu_to_le32(0); /* bits 63-32 */
 
+	spin_lock_irqsave(&dev->slock, flags);
 	if (list_empty(&q->active)) {
 		list_add_tail(&buf->queue, &q->active);
 	} else {
@@ -256,6 +258,7 @@ static void cx25821_buffer_queue(struct vb2_buffer *vb)
 		list_add_tail(&buf->queue, &q->active);
 		prev->risc.jmp[1] = cpu_to_le32(buf->risc.dma);
 	}
+	spin_unlock_irqrestore(&dev->slock, flags);
 }
 
 static int cx25821_start_streaming(struct vb2_queue *q, unsigned int count)
-- 
2.34.1

