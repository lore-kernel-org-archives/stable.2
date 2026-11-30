Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046208;
	b=KNwjaHUY4CA8DG62dEENOzEcUnta1lMXl4P/9ecL6VfxWFoUC660wXlxZFlrTOEA4blQ
	 ESWTZBf6PodCHo0VJetsGBK3RTXA4/t6I2UZoB7LJOZu0AbnF6kXDyGya5tQmNx19ubVa
	 trRXFQCgiCwB4OsGu/XFkPlS+Il3PVAsGwkDk9SN8aYE/BQiFcaQgsurYaNgsujLfbsJc
	 UnJPccPmjSFw5MuJ022PKMb0X48KPP7vpBhkznc49h8gd2CaFBGCdoOK80Qxx1ztEKjQK
	 GgfEmf4Irm9YUTvsQHyv6ktMXHFvNVKl3/0B3EgyZpBVMXhqgGa0YozJXzUACQ3vvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046208;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lB8zgyLqFSMkubh6EUnfVTwPozLI76ywxXGKJJEkHzI=;
	b=THxn6o1E5j1czyutOQUIzRuuHl4UU+t7fs/okilQZCowrnD7024JMXb1lUria44h1ZSX
	 D7ohu3XinR1FbNMfl4UdISH552XwmL7MZeSRvb63SK0eDPa8EwyDIW9/YroBlH/FDdVUc
	 rMuV+8wrpcf2SGcGrka5EOmNwJmcVkylHDtVJyYs2/acfNRT7HkK3H0J/KgEMDwnDlA/o
	 ztmOiLPmoO0guWJx/6w9TroCQ4uMGtZPGc9s/73Vt/lQWu5VezQzj8w65+18h68DE/MJP
	 mAOGNe0MadxnCyPjXa6F2aveESyb3lzKjm+cTr3cZLdDVrmaT2A9JRvvXVfsx0CTogw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DEDiWXpK;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEBC606A320;
	Mon, 30 Nov 2026 13:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEBC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DEDiWXpK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=lB
	8zgyLqFSMkubh6EUnfVTwPozLI76ywxXGKJJEkHzI=; b=DEDiWXpKZvRLn1dtZI
	ymCMpL0OEUuHGLiR9WCdp2rH6tbRq70zdPNr9rNiylhsyLwceJrZNhZhczU1C5F6
	kMs2XP9mlAb5pE/KZn1c7nT1gQmb/X3OuiZYAglVdCkj75GLIoUvfaIV2MB2NhIA
	8c0a9WrS8xutjQm5LEdWpHASs=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXv6tWfQ1rCFYVLg--.22615S2;
	Mon, 30 Nov 2026 21:42:47 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] dmaengine: mediatek: mtk-cqdma: fix list entry type, channel check, and locking in tx_status
Date: Mon, 30 Nov 2026 21:42:45 +0800
Message-ID: <20261130134245.1412154-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDXv6tWfQ1rCFYVLg--.22615S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZrWrAF1rtFWfXF4DCw1DGFg_yoW5Gw1xpr
	4Ut3y5ArW5tFs3Wr4kKr1jvw4rA3Z5KrZ8ur43uas8Cr4UAr1FqryxCa4Y9Fy3Jrn7Aa4k
	JFsFqasa9w4jyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jp_M-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7heS4msNfVfKtwAA34

mtk_cqdma_issue_vchan_pending() links active descriptors onto pc->queue via
struct mtk_cqdma_vdesc::node, but mtk_cqdma_find_active_desc() walks
pc->queue using struct virt_dma_desc::node. This shifts each recovered
descriptor pointer so vd->tx.cookie reads the wrong field; if it matches
cookie, to_cqdma_vdesc(vd)->residue reads past the end of the allocation,
and otherwise active transfers falsely report zero residue.

Because multiple virtual channels share pc->queue and maintain independent
per-channel cookies, matching pc->queue without checking cvd->ch == c can
also match another virtual channel's descriptor. Finally,
mtk_cqdma_tx_status() reads cvd->residue after dropping vc.lock and
pc->lock, racing with tasklet completion and descriptor free.

Walk pc->queue as struct mtk_cqdma_vdesc, check cvd->ch == c, and read
cvd->residue while holding vc.lock and pc->lock.

Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
(slab-out-of-bounds before the fix; 0 KASAN findings after).

Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Also check cvd->ch == c when scanning the shared pc->queue so active
  descriptors from other virtual channels with the same cookie are not
  matched (thanks to Sashiko AI review).
- Add Cc: stable@vger.kernel.org.

diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
--- a/drivers/dma/mediatek/mtk-cqdma.c
+++ b/drivers/dma/mediatek/mtk-cqdma.c
@@ -419,12 +419,12 @@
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
@@ -451,13 +451,12 @@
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
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

