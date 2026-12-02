Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194002;
	b=io6dR6doSWH7inwl7YSgG0ab0toizW7EJXN5rW5+2PZiaXymSZqUMjEfuc7mC2E7AEku
	 C0FK5uBtKVV3duFCBrw+frsJ9lp0mqwEYEjVWxoTSoomyne+SJl/QvHsgXFEdwkOP8MSg
	 Z6LYoc2wcP/Rq0UZeEGUyYasmQsdLiu5gHWX8YnfZGHU5cl1X8cJsLPpzbipT27qewVU/
	 anPCCWcC4c9LBEctwmud68kpA433fO4If2iAy48eK5OY0BEdBUd7YHjNaJerdCsA/QsrS
	 wg5zknjSpYVcmCKSXROkBWgSibDRE29eMZVIlxp0xuDVtBXnnOAyLXIcLrzlpP2kisw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=4VO/+FPeLnHtr+9cm5uqvrJfibWBwIi2D8WiU+YtskU=;
	b=iYqVykR34kLezM+pnMa6SlwVS7yywMlzJn+g8GPtx3FAUcDNkUUXDmmUiRqJoZi+3dQY
	 sLlMKJ/o917DGqjKtMA2m+3H5btIC5CwD8IuO0BMXYhxV9EO95lXh3yqXzlPVmU7GJ0Ec
	 06pnOVVf+pFUiR4i0ubGw07hvIjpRVnuvoRMsShu9/qNV6VWFRyDo0dvEU+ENQ5EW8Xw9
	 iEoIrzvI4vR64Nsh+LjPGUYYTrabrPemOgGndDFRXo3FvcgkVv9rmlwqcXYX+IRvKoZ7D
	 w4k0rKqNmtXgOTGVtmzWdySXE7i/6UGKMbri5IeR/uvpAX49eeTHRnXRilc8grzZ0bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gvs8+K4U;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703AB606A322;
	Wed,  2 Dec 2026 06:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gvs8+K4U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4V
	O/+FPeLnHtr+9cm5uqvrJfibWBwIi2D8WiU+YtskU=; b=Gvs8+K4USZtf7n108m
	2Md0G9jqxsaItV1ehWhKb9Tifi+DJS06n2MP/MGnUSHShhUl4ndAZJrzS6G5/s2l
	F22YdmfDyseVIXDb6983uNfQwIoYo1twNV3dmM71JmwEFlaBlHy+aM/0EOqlsZjZ
	Alp58SKibPASP77jdEGY5X4WY=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD333umvg9rAA_FIQ--.38876S2;
	Wed, 02 Dec 2026 14:45:59 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	Frank Li <Frank.li@oss.nxp.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] dmaengine: mediatek: mtk-cqdma: read residue under locks in tx_status
Date: Wed,  2 Dec 2026 14:45:37 +0800
Message-ID: <20261202064537.1605363-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202064537.1605363-1-zihengw03@163.com>
References: <20261202064537.1605363-1-zihengw03@163.com>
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
X-CM-TRANSID:PCgvCgD333umvg9rAA_FIQ--.38876S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrW5ZF47GFyUZF4DAFyUGFg_yoW8Aw43p3
	4UK3y5CryjqF1xXF4kK3WjqFW5A3sagrWY93y3Zwn3Cr45Ary5Zr1Sk3yjgF12y3s2qFyk
	tF17tF9xCw4jyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGlk3UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Qd3x2sPvqd5iQAA3X

mtk_cqdma_tx_status() looks up the active descriptor while holding
cvc->pc->lock and cvc->vc.lock, then drops both locks before reading
to_cqdma_vdesc(vd)->residue.

Once the locks are released, mtk_cqdma_tasklet_cb() and vchan_complete()
(or mtk_cqdma_terminate_all()) can concurrently update residue or free
the descriptor, causing a use-after-free when reading cvd->residue.

Read cvd->residue before releasing cvc->vc.lock and cvc->pc->lock.

Found by LLM-assisted static analysis and compile-tested on x86_64.

Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Split out from the lookup fix into a separate patch (Frank Li).

v2: https://lore.kernel.org/r/20261130134245.1412154-1-zihengw03@163.com
v1: https://lore.kernel.org/r/20261130103317.1383850-1-zihengw03@163.com

 drivers/dma/mediatek/mtk-cqdma.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
index 758452c5d..1b4fb373f 100644
--- a/drivers/dma/mediatek/mtk-cqdma.c
+++ b/drivers/dma/mediatek/mtk-cqdma.c
@@ -451,13 +451,12 @@ static enum dma_status mtk_cqdma_tx_status(struct dma_chan *c,
 	spin_lock_irqsave(&cvc->pc->lock, flags);
 	spin_lock(&cvc->vc.lock);
 	vd = mtk_cqdma_find_active_desc(c, cookie);
-	spin_unlock(&cvc->vc.lock);
-	spin_unlock_irqrestore(&cvc->pc->lock, flags);
-
 	if (vd) {
 		cvd = to_cqdma_vdesc(vd);
 		bytes = cvd->residue;
 	}
+	spin_unlock(&cvc->vc.lock);
+	spin_unlock_irqrestore(&cvc->pc->lock, flags);
 
 	dma_set_residue(txstate, bytes);
 
-- 
2.43.0

