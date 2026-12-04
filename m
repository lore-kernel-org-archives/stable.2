Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354145;
	b=a6vWHAEMauiU1zro2WmA012lLvo+GWWe0+coixELeT5vxnQB92chuYkgQVV8RbudOoM2
	 U/qx1YIEP5/RLNPLLpRlniICvODG1nFikIKt1Rf8pr0KSG+2JrpSQRcVDswLFqiddmXmn
	 QAxdnoI1ZS+fkk8T/O9dnsvVbOgtLSssqAqfH3867hKcty1iFjKHyMq+3ISW+WcxqxkoM
	 8iHPok4e7GF8zm0H24fhVkeyi8sB+mcRwFNQy+Xb4luq7Oo6xiguws0NawlcYzLcdewmM
	 JEiQEIJKrTEjih5ipkpfgBeDKRWNsLdkGiZLPEc8tDXk9ogXmXSfupTsxAxStADaTbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354145;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=COfRpTMv5zyR/Qyd0kgZ7WX/XfB2RgPqU4w2eoqk1iw=;
	b=qBun1qBR4St5XbQeK1379rGy5bk4XHmjGp7d5vqi3F+d7suERphGr00q6QHhGFPRdQTm
	 VOal4yLd8DejsdXhl0K1zYg6x+BqW/s1cGvFYxYSIozx4z1It8xiY0zaHh2I27YapkLXw
	 bDaOTcd+1n84kPvvSXW1xtLqDYg52vMMfVtAIZBRYw8kjUYD3NIP0m0VHbwOFQRBkW5pe
	 wbkaEDC5WMCm3fV32Vw2HJO+2PiEUth2Jn7PH+k4XrUWfETHYixhWfV+yzVPWC+QsW3uH
	 aYZb375wN1x8SgU2sibiiYk+ieOrO2L9/SvaiUiwSognWYXvkcS9UD080StAheHbGyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qZr1GlDs;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9658606A322;
	Fri,  4 Dec 2026 03:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9658606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qZr1GlDs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=CO
	fRpTMv5zyR/Qyd0kgZ7WX/XfB2RgPqU4w2eoqk1iw=; b=qZr1GlDsteDN4P/cdd
	ioAQAtiDPotFHTElXs0rEhjdTnLkgJ0pKYzEDd37dvIvq5w3VwUpdbEigqh+rpQF
	+mO/NlY52sytRBNWTXbx/5g7lDxO0wyAprBSNaJSYdL34j7XnS7lpOPxlaZOtPst
	waD+VMhpRgPqbSirDJoyDJPOA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wA3_844MBJrECD4Lw--.31615S2;
	Fri, 04 Dec 2026 11:15:05 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>
Cc: dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: xilinx_dma: check done_list before list_last_entry() in cyclic mode
Date: Fri,  4 Dec 2026 11:15:04 +0800
Message-ID: <20261204031504.1758753-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wA3_844MBJrECD4Lw--.31615S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF4UZw1rWF48XF1DGF1Utrb_yoW8GF1UpF
	4rG3y2kryxta4rZFy8GF9I9FWjv3W3Cry29rW3Cas3Zr43Xr40v3W3Jas09r98Xry8XF1r
	XFWaqr98CrW7ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jm0PfUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Rl5yWsSMDmvuwAA3g

In xilinx_dma_start_transfer(), when chan->pending_list is empty and
chan->cyclic is true, list_last_entry() is called on chan->done_list
without checking whether chan->done_list is empty. If done_list is empty,
list_last_entry() returns a bogus descriptor pointer derived from the
list head and the subsequent segment loop traverses invalid memory.

Guard the cyclic re-queueing path with !list_empty(&chan->done_list).

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: f61d145999d6 ("dmaengine: xilinx: xilinx_dma: Fix residue calculation for cyclic DMA")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/dma/xilinx/xilinx_dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
index b89f2c3c1..d4461003c 100644
--- a/drivers/dma/xilinx/xilinx_dma.c
+++ b/drivers/dma/xilinx/xilinx_dma.c
@@ -1618,7 +1618,7 @@ static void xilinx_dma_start_transfer(struct xilinx_dma_chan *chan)
 		return;
 
 	if (list_empty(&chan->pending_list)) {
-		if (chan->cyclic) {
+		if (chan->cyclic && !list_empty(&chan->done_list)) {
 			struct xilinx_dma_tx_descriptor *desc;
 			struct list_head *entry;
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

