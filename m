Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774174;
	b=eXSAKfjKRuXwAYrOc/RwhCJlGVOMtj7CLgD/aVD5GmUOXnfW9oDcAtSUN392rwaq+o7c
	 TnYihTyXpneYXiha26X0YMd9LwkT/ZSZZ34c3fKHfxrNt9JKhNr9e19Eg4GdtXei2tkw7
	 oubE1wZu9o5rBoeLTNg0bAFuWHH3pKnbE1Wxl81w5SC/iqqfevPEElR0nDRirEjbpR/tB
	 ozk9vpNyuwbK/xFw9zdnkYfK+lJH+AFH6HZ3Xe3N4e8ndCp+9qKwl/NAx7raa1egOdQHj
	 YlmWQcqOAtxWcca+yqfTFXIK36akXnfBi/+8Xx+xELo51L7R3FaPUjWCTCRVqC2wDZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774174;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=klU+V/a5BhG9LiD+EEZc8oiuv2agZYerRXaZz9WiXFQ=;
	b=1DjksVVtAKmcEt+rip8fqqfL2ILBpp00WCoY1/nt2VEp3B3t3mvD0fghiAUL0WQs+Xas
	 5LrTL1eigkw8CrvpPmIRaEV6xe9IwLwuhC06piESa/mkgoZyfvGxn4lsbqkX3IZ5LRItl
	 vLCHRl7EFgyQ/WGJvyIPpqTYKZzrgrjl5yLnbVIiPaQ4ZcG+qQZBfFjknS5Rgr2+nkQ2L
	 r3tV1Xezg4Umkd7QmVtctihEBfUqI8jctVZkXjeoHn6JPKAzij8jupLw3KzOtVCG4Hy25
	 9dsJOygQFyJ9z7jJlY5rRw8fCNlPwwoXWKrhSFaFyGbUlUqXTINIysZZQNbERc3Cmag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=H8986utk;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA056606A69C;
	Sun, 20 Dec 2026 13:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA056606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=H8986utk
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925e33c;
	Sun, 20 Dec 2026 21:42:49 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Deborah Brouwer <deborah.brouwer@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] media: bttv: Hold btv->s_lock in start_streaming error paths
Date: Sun, 20 Dec 2026 22:42:49 +0900
Message-Id: <20261220134249.4173644-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa293b0d72003a1kunm5e7b9cbdb4dbd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSh9PVh4dTUIeSx1LGk0eTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=H8986utk78ENYxLuzv2Vy7j1Bo2GME5AlO6GLhBTUUJ9wf9EoR46ptWGV7VPBe4VcWv1HDaBGOMZihNGuZQMv4ZLiT0B5pq/OTKkpPczbhA6r2UPJI/FHSxYKmp3s3eP9+C3KwLLqNtAeNFG+KkhCTYNeJRXK8f30gCngachaSQ=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=klU+V/a5BhG9LiD+EEZc8oiuv2agZYerRXaZz9WiXFQ=;
	h=date:mime-version:subject:message-id:from;

buf_queue() and buf_queue_vbi() add buffers to btv->capture and
btv->vcapture under btv->s_lock and enable DMA immediately before
start_streaming() or start_streaming_vbi() runs, and the interrupt and
timeout handlers mutate these lists under btv->s_lock. However, when
check_alloc_btres_lock() fails in start_streaming() or
start_streaming_vbi(), both error paths dequeue and return buffers from
btv->capture and btv->vcapture without holding btv->s_lock.

Protect the buffer drain loops in both start_streaming() and
start_streaming_vbi() with spin_lock_irqsave(&btv->s_lock, flags).

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no bttv PCI hardware was
available). An LLM assisted with this patch.

Compile-tested only (x86_64 allmodconfig W=1 build of
drivers/media/pci/bt8xx/bttv-driver.o and bttv-vbi.o with GCC 15.2.0,
zero warnings).

Fixes: b7ec3212a73a ("media: bttv: convert to vb2")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/media/pci/bt8xx/bttv-driver.c | 3 +++
 drivers/media/pci/bt8xx/bttv-vbi.c    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/media/pci/bt8xx/bttv-driver.c b/drivers/media/pci/bt8xx/bttv-driver.c
index 8b9ca59f9434f..a347ddfca43af 100644
--- a/drivers/media/pci/bt8xx/bttv-driver.c
+++ b/drivers/media/pci/bt8xx/bttv-driver.c
@@ -1537,10 +1537,12 @@ static void buf_cleanup(struct vb2_buffer *vb)
 static int start_streaming(struct vb2_queue *q, unsigned int count)
 {
 	int seqnr = 0;
+	unsigned long flags;
 	struct bttv_buffer *buf;
 	struct bttv *btv = vb2_get_drv_priv(q);
 
 	if (!check_alloc_btres_lock(btv, RESOURCE_VIDEO_STREAM)) {
+		spin_lock_irqsave(&btv->s_lock, flags);
 		if (btv->field_count)
 			seqnr++;
 		while (!list_empty(&btv->capture)) {
@@ -1551,6 +1553,7 @@ static int start_streaming(struct vb2_queue *q, unsigned int count)
 			vb2_buffer_done(&buf->vbuf.vb2_buf,
 					VB2_BUF_STATE_QUEUED);
 		}
+		spin_unlock_irqrestore(&btv->s_lock, flags);
 		return -EBUSY;
 	}
 	if (!vb2_is_streaming(&btv->vbiq)) {
diff --git a/drivers/media/pci/bt8xx/bttv-vbi.c b/drivers/media/pci/bt8xx/bttv-vbi.c
index 0ca88a2400eef..e920c848245ef 100644
--- a/drivers/media/pci/bt8xx/bttv-vbi.c
+++ b/drivers/media/pci/bt8xx/bttv-vbi.c
@@ -124,11 +124,13 @@ static void buf_cleanup_vbi(struct vb2_buffer *vb)
 static int start_streaming_vbi(struct vb2_queue *q, unsigned int count)
 {
 	int seqnr = 0;
+	unsigned long flags;
 	struct bttv_buffer *buf;
 	struct bttv *btv = vb2_get_drv_priv(q);
 
 	btv->framedrop = 0;
 	if (!check_alloc_btres_lock(btv, RESOURCE_VBI)) {
+		spin_lock_irqsave(&btv->s_lock, flags);
 		if (btv->field_count)
 			seqnr++;
 		while (!list_empty(&btv->vcapture)) {
@@ -139,6 +141,7 @@ static int start_streaming_vbi(struct vb2_queue *q, unsigned int count)
 			vb2_buffer_done(&buf->vbuf.vb2_buf,
 					VB2_BUF_STATE_QUEUED);
 		}
+		spin_unlock_irqrestore(&btv->s_lock, flags);
 		return -EBUSY;
 	}
 	if (!vb2_is_streaming(&btv->capq)) {
-- 
2.34.1

