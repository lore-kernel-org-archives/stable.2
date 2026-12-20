Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774163;
	b=rO75p/c12RX2L15DlRae1/2nbF43erhOMHRoaxcjfgzTnN0AiYOuqZbGPN1jO0YmOMPz
	 YFA4QrWbCq7MjcpZU6FYNqOlXBHbouGjvnBgqw2ny3Djq5HVaLmPqcpct6lRohlXXJWXz
	 uCucDJ4v4bZifuCPls2Yq7fDuGv2iFmt/qQgLkZiG1VZ50HeNJpxUhmQV3A7lo5EoeCJX
	 1lf+PkG5tCE0EXgdlEXzfAJA/fBjyMBUKQWhV0eSjhF2p7V2vAQNWbWuAvMpZ0IeNkFP3
	 W0722Pwq9iwy6dcB7tukTnZJMUN+lDAnat5SdLwWlqfImIKF29w1NviHXtpPLSlEY0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774163;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=nKaqeOl7qS+eGQfTNQlsnlSiMzMZVlCeFsTi7ovQEYs=;
	b=fbKnoKEDjYPTtz1xtDjNYHIr4J/aKHY9bYd0Krb/NjHb247iAHppG9SUQbjiYIWw2ASm
	 YQlLCqhhb36BMtH+vtQh4lXu0vBYMVwTyi3oi0sNagC0Qlag/m5aUZrt6UDjbeO7QNH81
	 ZTmZTMMMZ5QYZHBRavZpH61M5+0LAhUifgaz3XLTkXIsSmXdisIyeon1fV2y+SlZ3GzzK
	 iYnm21EUCHmDQWwZ3EiWkK6acCaNyxMYvjRACZldsPFlGBdSD677KDqdbvO3paFF8psBE
	 M6L0NtLZjEXT8UBah8+hXU7uuBH3Xhk/eIXkvX42B2iINTXDP1TVyf27kmuBhJjDxNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Z2xBdrtN;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3256D606A332;
	Sun, 20 Dec 2026 13:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3256D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Z2xBdrtN
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925df16;
	Sun, 20 Dec 2026 21:42:37 +0800 (GMT+08:00)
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
Subject: [PATCH] dmaengine: txx9dmac: Protect dc->free_list in txx9dmac_terminate_all()
Date: Sun, 20 Dec 2026 22:42:36 +0900
Message-Id: <20261220134236.4173393-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa293b0a5ff03a1kunm0f8332cab4d7a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCShkaVkxJTEkYS0lCQx5CSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Z2xBdrtNoGFX5AZQ6FP308B0p2TQ+rXYvv70+a2dG9DsCHrq2E1IlVzc2+J7KfW246nPlu6w+sn+ws2OxitCyLj+hiVKhwgjputJN6vfWoWCi4+lCC7gnbTP3MDPOC4XRAJInZEk15EY6RMPEHf868i3c/PCPqB2rF7/l8F9ufM=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=nKaqeOl7qS+eGQfTNQlsnlSiMzMZVlCeFsTi7ovQEYs=;
	h=date:mime-version:subject:message-id:from;

In txx9dmac_terminate_all(), dc->lock is released before looping over
the spliced descriptor list and calling txx9dmac_descriptor_complete(),
which modifies chan->completed_cookie and splices descriptors back onto
dc->free_list without holding dc->lock. This races with concurrent
txx9dmac_desc_get(), txx9dmac_desc_put(), and tasklet descriptor
completion.

Holding dc->lock across txx9dmac_descriptor_complete() would risk a
recursive spinlock deadlock if dma_run_dependencies() or a client
completion callback submits a transfer or queries channel status on the
same channel. Instead, complete the cookies under dc->lock before
unlocking, then for each detached descriptor unmap it and run
dma_run_dependencies() unlocked, return it to dc->free_list via
txx9dmac_desc_put() (which acquires dc->lock), and invoke the
completion callback outside dc->lock.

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
 drivers/dma/txx9dmac.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/txx9dmac.c b/drivers/dma/txx9dmac.c
index 04de7f7ef31d8..56a2a01ecd623 100644
--- a/drivers/dma/txx9dmac.c
+++ b/drivers/dma/txx9dmac.c
@@ -904,11 +904,23 @@ static int txx9dmac_terminate_all(struct dma_chan *chan)
 	list_splice_init(&dc->queue, &list);
 	list_splice_init(&dc->active_list, &list);
 
+	list_for_each_entry(desc, &list, desc_node)
+		dma_cookie_complete(&desc->txd);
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
+		dma_descriptor_unmap(txd);
+		dma_run_dependencies(txd);
+		txx9dmac_desc_put(dc, desc);
+		dmaengine_desc_callback_invoke(&cb, NULL);
+	}
 
 	return 0;
 }
-- 
2.34.1

