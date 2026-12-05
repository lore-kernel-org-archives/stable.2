Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456740;
	b=prtVHsEum7lrY8uFhwBF9yUzo4kxkkNx/maJ3Atn13JNNrYnYhwHioFSI86beuH8Pu86
	 AfizfVGpjPBAFqPWbsv9QpiJvr8WZfXFGZxxx8ZYrSZOZ1iJh0tVCJ8I2ZZvYSAY5eeYc
	 hgvhT/EQWAdxh4up728twlkxX8vUrO0TGIDDNh6EmJIhsScFSB/DPQc4sQqoeg7YEeD6X
	 A8V0GuSXcwZ8vwxCriHSriShNtrC8B3p8bYHkRoJBEQTwKRfuVH87ThHGbi79qKVDydEp
	 ++z9CNTFZ+pmJH/CtZ7QheA3Qk3QIE1dhFvQH7qqm3GjZFM90KRqXc7vqWJUF/BkFzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456740;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=g6mQUz+L/SYPA4IrBox/OG7D0BSTT0CZwhMinaDdV/M=;
	b=JzHoyb+FJOz+g2hMdvOSvzv3wRAliIcmVfb4bmyc237M+i4eWSsljLqQO2TCVUyfqyDx
	 Sq8xHlTD0fRQK9c+96B5bOKh4JVw3gNowqHekujGlzkEOJbjk0R/EJIuZZJqEVW7KYMjG
	 ek9zqlagNfgzcj/rXPQq0kJHxlJ82q/8BW1rSK/jqpx0VJxv6U4kiC1sz/tXZ3foZAydV
	 3dhA+zU9qL+wwH4p6kv0crNpl3LeLLE2Bm6v9AVkXSYsRTKkq1X5SP7d935Da0u7B3Gia
	 nrqNz9QsS4C2SvfUcVaHwinL+TEpwSpJDdC0GZgFx2LoI6YuaRigCA2lqHFybD95qGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LSlP4nNL;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF560606A322;
	Sat,  5 Dec 2026 07:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF560606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LSlP4nNL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=g6
	mQUz+L/SYPA4IrBox/OG7D0BSTT0CZwhMinaDdV/M=; b=LSlP4nNLGvW9JvkJA0
	XU9Eu6VMUyAf5RYMxYqRPZsXN+DgV8gbfwxhRt5d68q0fJNcy1jW9PevC6EH9GeY
	YoyyODspsI6fFQU2UQF0K3g5pJ0x/KTVS4PLp4BHXM6trTQpUU/I7FbUvsgzfRkI
	mntJch/+YSowWjKVD/YZ5C66w=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDn93cZwRNrkFITMQ--.48817S2;
	Sat, 05 Dec 2026 15:45:29 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: pch_dma: check active_list before pdc_first_active() on error
Date: Sat,  5 Dec 2026 15:45:29 +0800
Message-ID: <20261205074529.84411-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:_____wDn93cZwRNrkFITMQ--.48817S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7JF15Wr4UKFy3Gw4xGr1ftFb_yoW8Jr45pF
	9xJ39xCry0qF1ftF4UAa4Uury5Za13JFWjgrWDu3WfZa17Zw4Iv3s8G34YgrW5Gry5ZF1Y
	va1Ut3s8uFsrCw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkjjgUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RkWZmsTwRmopgAA3q

pdc_handle_error() calls pdc_first_active(pd_chan), which wraps
list_first_entry() on pd_chan->active_list, without checking whether
active_list is empty. If active_list was drained before the error
tasklet runs, bad_desc points to an invalid descriptor derived from the
list head and list_del(&bad_desc->desc_node) corrupts the list.

Return early in pdc_handle_error() if pd_chan->active_list is empty.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 0c42bd0e425e ("dmaengine: Driver for Topcliff PCH DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/dma/pch_dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/pch_dma.c b/drivers/dma/pch_dma.c
index 88baf7ffe..3c897797c 100644
--- a/drivers/dma/pch_dma.c
+++ b/drivers/dma/pch_dma.c
@@ -369,6 +369,9 @@ static void pdc_handle_error(struct pch_dma_chan *pd_chan)
 {
 	struct pch_dma_desc *bad_desc;
 
+	if (list_empty(&pd_chan->active_list))
+		return;
+
 	bad_desc = pdc_first_active(pd_chan);
 	list_del(&bad_desc->desc_node);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

