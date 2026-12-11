Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995625;
	b=BgRPv0g2mkunv0qihCqD4DlLq8Jk25TUoy1gwhbo0j9A4Y5lt7yFy0JWPdxz8vWkrEI9
	 g/8tivPoEv65OTFWO6wDGKkPFW5TmBIZTuiQuZ60VWvJucYCzVDPVi/GyWXUBiBCgKhcC
	 5M8pKcva7sCSy9ECrF+0879FeKu8QmHKnRLIhQYLdnkodbsdZYQnT4aywSbqgu88Bo8Hq
	 MMgG4SlpYQpFqu80O0mt8bmSZzinbMuzADwkzWVYYawmry2MfEvQTCMhcXtgoyXqXS/0l
	 2l0w2DMKCy1W1xcoFlHauK7NAVjosFawoDFywrmsStwS4K4Zj30hZVeezHkDjJDmRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995625;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=wPPkmPcTUF7rPnti4a3q6Ybn3WneIkbPEYd2em1cOSQ=;
	b=wfFDoN2FiTHDAmPgIXyAttnYxJBKNrzgWwmt+bwN4gv831rhlMySCJqslz62UW7AEByP
	 HjVcHZq2tkr9imjEe+RVUzgbQB97LrcL8Bq1F7XDC841RaKU9EgbPIzT8ZW7fbfQ6rXOM
	 QLijGrWtHMqAM9QCx9VWFam9cB7ilpsnvATJLrYtn6uIwT6tYT/WiChaxFxOtYCM8NZKv
	 ViXG3aODjI54Vu2zbVshBj5PNgnjkAIcNpyjUJ+rvuQs/Uk3+kU2xQF1kbqFchZZ5bBbc
	 GwP2RxU+geypIQ+OOMRSDMvxyDx2OHruXJaFuAZ9KsSPnsHkBW2M9CJ8d9BQd+t10JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YZNue3oN;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A280C606A695;
	Fri, 11 Dec 2026 13:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A280C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YZNue3oN
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709cfd292;
	Fri, 11 Dec 2026 21:26:54 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	dmaengine@vger.kernel.org
Cc: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: sf-pdma: initialize channels before requesting interrupts
Date: Fri, 11 Dec 2026 21:26:51 +0800
Message-ID: <20261211132652.1375352-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26549050603a1kunmd526e738dee53
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHh9CVh4YSUtOTUtLSx5NGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=YZNue3oNLC+EW51+zV0H+Wgd1PECF8kizXqgPzReKUsrL76Due4tbEyGzF4pAbEh75DOgS+ToJb+jXwCkQgS5ZMJWVfDoTdyY5AUFGErBp06rUJHJceizSD7HLy6aDMpreJnusCTQuCGzbxlatFEpUfa/yHfOnzNXxfKmHu6Ayc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=wPPkmPcTUF7rPnti4a3q6Ybn3WneIkbPEYd2em1cOSQ=;
	h=date:mime-version:subject:message-id:from;

sf_pdma_probe() requests the done and error interrupts before
sf_pdma_setup_chans() initializes chan->regs, the spinlocks and the
tasklets, and before PDMA_CTRL is cleared. A pending interrupt left
by firmware or a previous user fires as soon as the IRQ is enabled,
and sf_pdma_done_isr()/sf_pdma_err_isr() dereference a NULL
regs->ctrl.

Initialize the channels first, then register the interrupt handlers.

The crash seen when the interrupt arrives during the window:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 RIP: 0010:sf_pdma_done_isr+0x38/0x100 [sf_pdma]
 Call Trace:
  <IRQ>
  sf_pdma_done_isr+0x38/0x100 [sf_pdma]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100

Fixes: 6973886ad58e ("dmaengine: sf-pdma: add platform DMA support for HiFive Unleashed A00")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/sf-pdma/sf-pdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
driver bound to a stub platform device and a memmap register page.
Injecting the done interrupt right after devm_request_irq() crashes in
sf_pdma_done_isr() on the NULL regs->ctrl (4/4 runs); with this change
applied the same PoC produces no warning, because the controller is
quiesced before the handler is registered. Both the unmodified and the
patched module build with W=1 without new warnings; checkpatch
--strict is clean.

diff --git a/drivers/dma/sf-pdma/sf-pdma.c b/drivers/dma/sf-pdma/sf-pdma.c
index 4770ec3470cb..bb98a6388b3e 100644
--- a/drivers/dma/sf-pdma/sf-pdma.c
+++ b/drivers/dma/sf-pdma/sf-pdma.c
@@ -531,12 +531,12 @@ static int sf_pdma_probe(struct platform_device *pdev)
 	if (IS_ERR(pdma->membase))
 		return PTR_ERR(pdma->membase);
 
+	sf_pdma_setup_chans(pdma);
+
 	ret = sf_pdma_irq_init(pdev, pdma);
 	if (ret)
 		return ret;
 
-	sf_pdma_setup_chans(pdma);
-
 	pdma->dma_dev.dev = &pdev->dev;
 
 	/* Setup capability */
