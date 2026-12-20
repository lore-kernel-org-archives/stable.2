Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776550;
	b=F9pLVhM5lfSYbBmpv5pjVZvxkGoycU2THWG0Vn4XuIoW/TnA7Wd42rlrig9EhEQYSQzX
	 zGQfju6GyyhduvVJwhSCohdT5SVJ16z0VPWT54Onbo/sbf8cISQ3VE3cU75p5zg30aG5n
	 UHN7DJjur+gxd5Wd4h+DZcP6YvkI05AzzPJPfLEDgadlsmV4AWkR6avvnQBE4fFRl9OBY
	 cLKlhE0F2xt0uW8KNIxQLmRUh7NHG+eRQYTqeOB4KD1mebWJdRaBFBx45c0uVRM7cn3zN
	 OupYvux3dwtwTG69JJu4HBr25p88HbacyXdqprJu2RMghIOJ+a8qJlWW2OpQVIi+kmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776550;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ziYG6MHD0YesUqa14RI77/tGdLJRCgHFEAxxo9/SqIQ=;
	b=XniOItaZlKO/yqMJzHKYYPArnk/YHunlFwKYuLV4inQs2Qhk7+6ua6Mw/AqbDvoWhSwB
	 5mvN44Ckx2vDogq2W8FU3jWusi53L7sKw+MFCzUMoyMnGdHbhQdGJRMI75NAv7EhoTZPD
	 l0u8sHYiMISGNRz+4N/Q6nXzZfO/jOQ1/mskhVyxawAlsd11TQlaT4q/UAkrcCmiVL7Fj
	 Pqr7bPUjRVn58PQbiMgVmrTu+Ixiq2BOQr/Z7WvhmPALMUJ3uVIXFi1mqFia7y4TGE8K0
	 c/JdwHo5yotfL5BjExDz/X+3Rft6HaamRV0dg10Ez6Foo/fFaCo14UZTccocDflkYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=XxTqjzKx;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1DC606A325;
	Sun, 20 Dec 2026 14:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1DC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=XxTqjzKx
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7192aad22;
	Sun, 20 Dec 2026 22:22:26 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Dan Williams <djbw@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] dmaengine: txx9dmac: Protect dc->free_list in txx9dmac_terminate_all()
Date: Sun, 20 Dec 2026 23:22:26 +0900
Message-Id: <20261220142226.4193379-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa293d51b4503a1kunme41f1cb2b690a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSUJOVkMdQkNLQxkYTxhITVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=XxTqjzKxl3W9eg85QPA/KDBt28sjEUGvV2yrTkEWnwX4EX5GAlSI0WwLdKjNiiAlWGZRQ/OXEi7NRFLyJ+XMqT6AfTIGw2LAHpC6+KwolWtj5m02a/FuA2p79gPdUJuBLYTry8JCGCHHk5RrhyYZo8INopLpl+XvKh4B+3ZGrs4=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=ziYG6MHD0YesUqa14RI77/tGdLJRCgHFEAxxo9/SqIQ=;
	h=date:mime-version:subject:message-id:from;

In txx9dmac_terminate_all(), dc->lock is released before looping over
the spliced descriptor list and calling txx9dmac_descriptor_complete(),
which modifies chan->completed_cookie and splices descriptors back onto
dc->free_list without holding dc->lock. This races with concurrent
txx9dmac_desc_get(), txx9dmac_desc_put(), and tasklet descriptor
completion.

Holding dc->lock across txx9dmac_descriptor_complete() would risk a
recursive spinlock deadlock if a client completion callback or
dma_run_dependencies() submits a transfer or queries channel status on
the same channel. Instead, unmap each descriptor and complete its
cookie under dc->lock before unlocking (so cache invalidation precedes
advancing completed_cookie on non-coherent TXx9 platforms), then for
each detached descriptor invoke the completion callback and
dma_run_dependencies() outside dc->lock before returning the descriptor
to dc->free_list via txx9dmac_desc_put().

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no TXx9 hardware was
available). An LLM assisted with this patch.

Compile-tested only (ARCH=mips 64-bit rbtx49xx_defconfig +
CONFIG_TXX9_DMAC W=1 build of drivers/dma/txx9dmac.o with Clang 21.1.8,
zero warnings).

Fixes: ea76f0b37592 ("DMA: TXx9 Soc DMA Controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
Changes in v2:
- Call dma_descriptor_unmap() before dma_cookie_complete() under
  dc->lock so cache invalidation completes before completed_cookie
  advances on non-coherent TXx9 platforms.
- Preserve the original callback-before-dependencies order by invoking
  dmaengine_desc_callback_invoke() before dma_run_dependencies() and
  txx9dmac_desc_put().
- Link to v1: https://lore.kernel.org/all/20261220134236.4173393-1-runyu.xiao@seu.edu.cn/

 drivers/dma/txx9dmac.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/txx9dmac.c b/drivers/dma/txx9dmac.c
index 04de7f7ef31d8..d6e160f7958d8 100644
--- a/drivers/dma/txx9dmac.c
+++ b/drivers/dma/txx9dmac.c
@@ -904,11 +904,24 @@ static int txx9dmac_terminate_all(struct dma_chan *chan)
 	list_splice_init(&dc->queue, &list);
 	list_splice_init(&dc->active_list, &list);
 
+	list_for_each_entry(desc, &list, desc_node) {
+		dma_descriptor_unmap(&desc->txd);
+		dma_cookie_complete(&desc->txd);
+	}
+
 	spin_unlock_bh(&dc->lock);
 
 	/* Flush all pending and queued descriptors */
-	list_for_each_entry_safe(desc, _desc, &list, desc_node)
-		txx9dmac_descriptor_complete(dc, desc);
+	list_for_each_entry_safe(desc, _desc, &list, desc_node) {
+		struct dmaengine_desc_callback cb;
+		struct dma_async_tx_descriptor *txd = &desc->txd;
+
+		list_del(&desc->desc_node);
+		dmaengine_desc_get_callback(txd, &cb);
+		dmaengine_desc_callback_invoke(&cb, NULL);
+		dma_run_dependencies(txd);
+		txx9dmac_desc_put(dc, desc);
+	}
 
 	return 0;
 }
-- 
2.34.1

