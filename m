Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124335;
	b=qem2AqDxx4Z+wLIuDTEkMVU3orxr1frRmCXjCQhfvPftlZuA9xbigDAj4pP3k29X/Wdk
	 vuAwUYVu0ZaY4tFr171qN7EtSlSHZcBE3dnhLieebGofi126ex8bSSnURs8+GC9UfPl19
	 zhNzCTqYosHFgZ6X1ze4qzwuP/cpa8y4TKCVa3CV70Quk+1w2QS6ZQiFl2hbrzoY2sO9U
	 Z6R/Z91vT+Soh84HNzcxA5Ju3WZQ8NN/+QaqvT86vx+Y0+HcufuHMnQYn8fQxYvqclFSQ
	 7FtMP+AqPcdDdZjG29izVzr4GjkaLFCWpvRqmpzSq5QKbXrnPAo8vLVcsu9uAXr4bvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124335;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=YL3JuPRtXUJ4oRpjX7K3CnFu3PGNpKjXCQgUOWO1Btk=;
	b=Ob0xCWrClPzbeWgyLDviMUkgqFmTZciMlFxExAV6pJoj6HigbitUfsEGaLfLfUHaaXQJ
	 9RpBjmYm8p0RjocV0VBpDEXXRPOwnpgc/YVupK95YD8YgfjKoALsS9Z0lHPj8Ad3/lNLu
	 ysniLAaPVoBACWASiXcBJOiB6Dl4ZbA6jv+imtztG1tQgesVbwPYSqRoTySf9vqwI4mDZ
	 4t3LSPwXcKS5H7s4jhGQuwTJtgJ2pToVwm2AZnq4h8TkBNBtZOWu8CAzQt/TPUietIiWH
	 Xl/XakFsSL+6kVgXzZ4j7gaU3WCZ3gtd5ZXUGJ4nWNkpPJNsIIUs7sLB9dzcD6KJIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=mAHmM+Ch;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B94606A32A;
	Tue,  1 Dec 2026 11:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B94606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=mAHmM+Ch
X-UUID: e7e54024ed7911f1b9cf3d4034dccee2-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=YL3JuPRtXUJ4oRpjX7K3CnFu3PGNpKjXCQgUOWO1Btk=;
	b=mAHmM+ChrqiZQFYyu4iUAAAuMfZ9R4rpQm4sbAci7O7qonIIgqDA+9ps628OzR4t7XfXj0pTkgdT6wAwsavKzQ/tIuCGVIsOlSUMdlJZl/J63BRzX0dSlCmD8kdc7UzQseRLTEHSeXGh4Ln8qZyt2vrI0UhVEdY0qmw4BSqXSL0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:062166f8-21fd-4e2b-bcac-f575b19ce363,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:55e94f1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e7e54024ed7911f1b9cf3d4034dccee2-20261201
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <jason-jh.lin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1621374226; Tue, 01 Dec 2026 19:25:26 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 19:25:24 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 19:25:24 +0800
From: Jason-JH Lin <jason-jh.lin@mediatek.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Matthias Brugger
	<matthias.bgg@gmail.com>
CC: Jassi Brar <jassisinghbrar@gmail.com>, Jason-JH Lin
	<jason-jh.lin@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, Zi-Hao
 Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, Fei
 Shao <fshao@chromium.org>, Chen-yu Tsai <wenst@chromium.org>,
	<Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <stable@vger.kernel.org>
Subject: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in write_pa helpers
Date: Tue, 1 Dec 2026 19:23:23 +0800
Message-ID: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
X-Mailer: git-send-email 2.45.2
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
Content-Type: text/plain
X-MTK: N

From: Jason-jh Lin <jason-jh.lin@mediatek.com>

cmdq_pkt_write_pa() and cmdq_pkt_write_mask_pa() build the WRITE_S
target address as SPR << 16 | (arg & ~BIT(1)), but only load the SPR
with CMDQ_ADDR_HIGH(pa_base) and pass only the register offset as the
WRITE_S argument. When pa_base is not 64K aligned, its low 16 bits are
lost and the write lands at (pa_base & ~0xffff) + offset, while the
packet still runs to EOC without error.

Fold pa_base + offset into both halves, so the SPR gets
CMDQ_ADDR_HIGH(pa_base + offset) and the WRITE_S argument gets
CMDQ_ADDR_LOW(pa_base + offset).

Fixes: 40dc5bbad63b ("soc: mediatek: mtk-cmdq: Extend cmdq_pkt_write API for SoCs without subsys ID")
Cc: stable@vger.kernel.org
Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
---
 drivers/soc/mediatek/mtk-cmdq-helper.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/mediatek/mtk-cmdq-helper.c b/drivers/soc/mediatek/mtk-cmdq-helper.c
index fb82f2a85a21..99d5750b6dc4 100644
--- a/drivers/soc/mediatek/mtk-cmdq-helper.c
+++ b/drivers/soc/mediatek/mtk-cmdq-helper.c
@@ -247,11 +247,12 @@ int cmdq_pkt_write_pa(struct cmdq_pkt *pkt, u8 subsys /*unused*/, u32 pa_base,
 {
 	int err;
 
-	err = cmdq_pkt_assign(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_HIGH(pa_base));
+	err = cmdq_pkt_assign(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_HIGH(pa_base + offset));
 	if (err < 0)
 		return err;
 
-	return cmdq_pkt_write_s_value(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_LOW(offset), value);
+	return cmdq_pkt_write_s_value(pkt, CMDQ_THR_SPR_IDX0,
+				      CMDQ_ADDR_LOW(pa_base + offset), value);
 }
 EXPORT_SYMBOL(cmdq_pkt_write_pa);
 
@@ -284,12 +285,12 @@ int cmdq_pkt_write_mask_pa(struct cmdq_pkt *pkt, u8 subsys /*unused*/, u32 pa_ba
 {
 	int err;
 
-	err = cmdq_pkt_assign(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_HIGH(pa_base));
+	err = cmdq_pkt_assign(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_HIGH(pa_base + offset));
 	if (err < 0)
 		return err;
 
 	return cmdq_pkt_write_s_mask_value(pkt, CMDQ_THR_SPR_IDX0,
-					   CMDQ_ADDR_LOW(offset), value, mask);
+					   CMDQ_ADDR_LOW(pa_base + offset), value, mask);
 }
 EXPORT_SYMBOL(cmdq_pkt_write_mask_pa);
 
-- 
2.43.0

