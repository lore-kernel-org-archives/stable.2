Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086743;
	b=KyGPgXYH7hkFwpbTb4eakBeF50xNlEYJLfo5LMqiU41z7lC+43nUEYdf+jJmKDzirEO4
	 meMwdz+UGS5Qc2vsrYgbzd4p8LnkXN97Y9jpDVPJ8r1DFMg625fNmvPTGiRtxhI27a65f
	 4zhG7S+CInl/AGP7o1+oGTkEIVUym5s0x8JaUzRH47b5V9YOTkqJ2VvNWQdW9GEwrs+R3
	 ICojmRiP1gzs9BvnC61rNCchyNFsGyYqJAB148v+2lnNJPEG6dO1Xi7/4hqtZpNtB0ooG
	 8iiXqwDfb+H5LAyQM6Kapb+a4b3qUUOkRNnk/N/Kxtm9EbdCEhW2cAz/st/peTdhLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086743;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=LR5+M7Seu0Uyhk+IiBlLKJfG85di4PDuxvFfF/33sT4=;
	b=wk6XtL+WhQCrda2kq8gew+noUKeY9/jNdJcAIuQo1zM8pwheboRVN8Q7cFNAxcD59PDW
	 KPLjfylHT6UabB9rG1/EbY3H4vH5UTRyhxuy9AhD+y84dXH8f1elBxRdmE623Kc+3lA1V
	 Kh05LxFdxdLnhdaC+XnrKU4gkJOr8VZAo5l8UDxbofDusO1SsHR7eucVTRXJsGvOFIS5C
	 SwTGyz0Wa/7+OQCmpAbMfzvy08A8THW5VPogiHvlV7khwkPpE1M4ROSB4H7x1aFJMVWN2
	 TalWyVcyO6idEn8MEnAdkHukOVrzmyfmXwlZLKjylqQMRME8GXr4+QIzwOx9z+asQAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YBH0jKJ7;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E449606A31A;
	Sat, 12 Dec 2026 14:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E449606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YBH0jKJ7
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b0489bc;
	Sat, 12 Dec 2026 22:45:38 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] lpc_eth: initialize NAPI before requesting the IRQ
Date: Sat, 12 Dec 2026 22:45:36 +0800
Message-ID: <20261212144537.3792475-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ab7785603a1kunmcdd0b346120393
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSkweVhlCS08dHk9NSUpPHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=YBH0jKJ76GYy/HPy9g0hi5dtZasNul2PyAogWqSxSn+2FmrZaiPI9lFa7wxwXcfJQMGO3LaBOJyClcIUWtDcDvwB/ZvU1Eih3oLVlgH5jmusJqWpWCqQ9GGx1IBiFeJJF+h0l5bb1taHCyPF+X+p62PchXEYGFeTWmpktQFbJDY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=LR5+M7Seu0Uyhk+IiBlLKJfG85di4PDuxvFfF/33sT4=;
	h=date:mime-version:subject:message-id:from;

lpc_eth_drv_probe() installs __lpc_eth_interrupt() with request_irq()
before netif_napi_add_weight() initializes pldat->napi.  The handler never
looks at the interrupt status register before scheduling NAPI: it always
calls napi_schedule_prep() and __napi_schedule(), so an interrupt that
arrives between request_irq() and netif_napi_add_weight() queues a zeroed
napi_struct whose poll pointer is still NULL.

__napi_poll() then calls n->poll(n, weight) from the NET_RX softirq:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor instruction fetch in kernel mode
 Oops: Oops: 0010 [#1] SMP KASAN NOPTI
 RIP: 0010:0x0
 Call Trace:
  <IRQ>
  __napi_poll.constprop.0
  net_rx_action
  handle_softirqs
  __irq_exit_rcu
  irq_exit_rcu
  sysvec_irq_work
  </IRQ>

The window is real: request_irq() itself enables the line (the driver
does not pass IRQF_NO_AUTOEN) and the MAC interrupts are only masked later
in __lpc_eth_shutdown(), after a sleeping dma_alloc_coherent().

Found by a static analysis of probe() ordering in network drivers.

Move netif_napi_add_weight() before request_irq() and undo it with
netif_napi_del() in the error path shared by all later failures.

Fixes: b7370112f519 ("lpc32xx: Added ethernet driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on the v7.3 KASAN+LOCKDEP evidence kernel: before the change,
3/3 runs of the unmodified module crashed as above; after the change,
the same trigger delivered 1200 IRQ events through lpc_eth_poll(), the
device registered as eth1, and no warning was logged.  Built against
the v7.3 source (c03c1a14507d) with W=1 and default options, before and
after the change: 0 warnings, 0 errors; checkpatch --strict clean.

 drivers/net/ethernet/nxp/lpc_eth.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/nxp/lpc_eth.c b/drivers/net/ethernet/nxp/lpc_eth.c
index 8b9a3e3bba30..d4b1efad11a2 100644
--- a/drivers/net/ethernet/nxp/lpc_eth.c
+++ b/drivers/net/ethernet/nxp/lpc_eth.c
@@ -1285,6 +1285,8 @@ static int lpc_eth_drv_probe(struct platform_device *pdev)
 		ret = -ENOMEM;
 		goto err_out_disable_clocks;
 	}
+	netif_napi_add_weight(ndev, &pldat->napi, lpc_eth_poll, NAPI_WEIGHT);
+
 	ret = request_irq(ndev->irq, __lpc_eth_interrupt, 0,
 			  ndev->name, ndev);
 	if (ret) {
@@ -1373,8 +1375,6 @@ static int lpc_eth_drv_probe(struct platform_device *pdev)
 	pldat->duplex = DUPLEX_FULL;
 	__lpc_params_setup(pldat);
 
-	netif_napi_add_weight(ndev, &pldat->napi, lpc_eth_poll, NAPI_WEIGHT);
-
 	ret = register_netdev(ndev);
 	if (ret) {
 		dev_err(dev, "Cannot register net device, aborting.\n");
@@ -1405,6 +1405,7 @@ err_out_dma_unmap:
 err_out_free_irq:
 	free_irq(ndev->irq, ndev);
 err_out_iounmap:
+	netif_napi_del(&pldat->napi);
 	iounmap(pldat->net_base);
 err_out_disable_clocks:
 	clk_disable_unprepare(pldat->clk);
-- 
2.43.0

