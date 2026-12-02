Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193971;
	b=XlQcYcrmMAiEvSZ7/OY9AwqT/SRR3WymQggQ4hdSVlaDOlFi+7nrJrzVGl/F952Ck6Ny
	 m7imt1rxQABGomUFsGBaDD+4mccu/MtIXDCpZW+n+3O7fGymTU2I6b0cwtfLCbSDseGUi
	 M/cq2+0vfW6ALALktjxmBgjmYni90xEh0BSsWDQz/9xWV6UpwuLhMtc/0H1fGzojOyGsO
	 7mVIUgEw6ogUd3odly+as1NS0pgbUISFclPvmMx2ljk0elB+UtD9FVq3Ehwacu8fHAG98
	 vI171IPbj0xM+BSFpRD10F0H2/H1QTThimvHdwesVQ03pswlIElD5jXbk4zGPXJuYjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193971;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2HglomrdhTnDqiLk3U5YlfETGdTygLI7z71DxPwaE7w=;
	b=L7Pf67/8NBAzvX/aTBQKB/kTpEhUGUugov5h9Xzw4TungcleZa3mJ4p6FJj9zIQ20LyQ
	 zFY4uwU5uJ2A7eD9YTnDCK/CHGGT0sjjKnYqwT9BqjveLglGV2n5eUq3Qd3fT/vkUkbi/
	 XDX2qRsQC27W6lTicb68PIehkSowup/TJk55iIgQZH5Bt+1g7yN3F8KnQQHhzgpVbhZ9n
	 gju3TzO2AUAM0I03XYoDXrSv+emyrUimZF8IPbdb5igAgo2AYDB82uZ7XTXhfA6bjqrX9
	 k/DJd7epfDeNv4vdoV5zI8MtghVEf07Sw/ua4QiwbIvnX7jhRllwqOxgCrqKfjGPXcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f+jwMoFT;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A74A606A31A;
	Wed,  2 Dec 2026 06:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A74A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f+jwMoFT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2H
	glomrdhTnDqiLk3U5YlfETGdTygLI7z71DxPwaE7w=; b=f+jwMoFTHAeuHf7ZZs
	X4YVbHtK6yKUn956DF78McB6WJkhirW2UNLq4emxU+Dhv2kSPeU6BmzyZvCSLeLK
	+Ad9fOLDqwbIOubrGzfpiz+aDOCkGvXXjIKNY88YfkuWaklb96oTr4OY++K19+g1
	VuyhMYq8LYyqlvi+uP/w+lCD0=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3P6aRvg9remMYLg--.36750S2;
	Wed, 02 Dec 2026 14:45:38 +0800 (CST)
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
Subject: [PATCH v3 1/2] dmaengine: mediatek: mtk-cqdma: fix active descriptor lookup in tx_status
Date: Wed,  2 Dec 2026 14:45:36 +0800
Message-ID: <20261202064537.1605363-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3P6aRvg9remMYLg--.36750S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZrWrArWkZFW7AFWkKryDWrg_yoW5Gr4UpF
	WUtw15WrW5tF1xWr4vkwnF9ayfAFn5K390vw45uasxCr45ZrnYqryxCa4a9F9rKrZ3CFn7
	JrsFqasI93WUA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXeOAUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RRzw2sPvpR1sQAA3D

mtk_cqdma_issue_vchan_pending() links active descriptors onto pc->queue
via struct mtk_cqdma_vdesc::node, whereas mtk_cqdma_find_active_desc()
walks pc->queue using struct virt_dma_desc::node.

Because the recovered pointer is shifted inside struct mtk_cqdma_vdesc,
vd->tx.cookie reads an unrelated field instead of the descriptor cookie.
In typical runs this fails to match cookie so mtk_cqdma_find_active_desc()
returns NULL and mtk_cqdma_tx_status() silently reports zero residue,
which hid the bug; if the misread field happens to match cookie,
to_cqdma_vdesc(vd)->residue reads past the end of the allocation.

In addition, multiple virtual channels share pc->queue and maintain
independent per-channel cookies, so scanning pc->queue without checking
cvd->ch == c can match another virtual channel's active descriptor.

Walk pc->queue as struct mtk_cqdma_vdesc and check cvd->ch == c.

Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
(slab-out-of-bounds before the fix; 0 KASAN findings after).

Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Split the lookup fix and locking fix into two patches (Frank Li).
- Explain why the wrong list entry type went unnoticed previously
  (Frank Li).

v2: https://lore.kernel.org/r/20261130134245.1412154-1-zihengw03@163.com
v1: https://lore.kernel.org/r/20261130103317.1383850-1-zihengw03@163.com

 drivers/dma/mediatek/mtk-cqdma.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
index a7000608d..758452c5d 100644
--- a/drivers/dma/mediatek/mtk-cqdma.c
+++ b/drivers/dma/mediatek/mtk-cqdma.c
@@ -419,12 +419,12 @@ static struct virt_dma_desc *mtk_cqdma_find_active_desc(struct dma_chan *c,
 							dma_cookie_t cookie)
 {
 	struct mtk_cqdma_vchan *cvc = to_cqdma_vchan(c);
+	struct mtk_cqdma_vdesc *cvd;
 	struct virt_dma_desc *vd;
 
-	list_for_each_entry(vd, &cvc->pc->queue, node)
-		if (vd->tx.cookie == cookie) {
-			return vd;
-		}
+	list_for_each_entry(cvd, &cvc->pc->queue, node)
+		if (cvd->ch == c && cvd->vd.tx.cookie == cookie)
+			return &cvd->vd;
 
 	list_for_each_entry(vd, &cvc->vc.desc_issued, node)
 		if (vd->tx.cookie == cookie)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

