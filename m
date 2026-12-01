Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124436;
	b=H4nCFHFNs5dj3ecnrtGGEpTkAgewZN2S6iHHyY1PYTSAJZRY/gDXuN//d/vVWbiJNgzZ
	 QFfq3XrGYP2kkw2wEktzoHUS02VuhjutU8RMkvM1gfWC5/cs5xYbgEcCsKGH3FN1VOY4U
	 pizqYa4yJFAfBrj+LheTWP5JjP/7aHTN+L3jkvS3Tik3AdST2rAbWnABm2pgrvF6bl7kP
	 CYL8vJJTC3sGvBhVUq79Hyl512V+7PmmXNXx/G4zn0ZHnCGYpF6XSIKjrFbQaUKKTeAIo
	 nyyVU/2YD6iEeB/dkzo3Kx3of6ZZ7PZJt+UbWCPAYdi1mgEwA+7hT4iCdKezF3DbfBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124436;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=/BTyU+HtcEDpSs8Bi/6UG0DGimzryWy5qq85P5AzUGU=;
	b=BQ7p5GQ7gkH+1IAX4k7DxhyQVJMmvQKsZkYf5r5klee11Gm5UWWu1MKUCn6wUo97ApHz
	 /GYwqlWk2wNkUwHBBibtAqqddTbPZshHKvUs1KPfgthLp4oVh3d9u2ERMONGb8hYQZgQC
	 1hpxtxMwan2rKXtJw+Yu3BLKIBLzx5bjVj7EytO7k1apv83ItwypYNDZJdOJn6aK+9wev
	 FQnqgLTRw5/Il4PVGKMvUK4ytqPgltJLjqdg8R6/kHlNUVNB658uQXfudhvbldp5Z6KGE
	 4z54jLYMZn7L0IO40AO60ULjYNaNFd6/zm3aDTaGXG5/Z5hsgYrWCciu5x1PbnjwXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IibGDGUz;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFBE606A32A;
	Tue,  1 Dec 2026 11:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFBE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IibGDGUz
X-UUID: 253262d6ed7a11f1a7aecdb2598be72c-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=/BTyU+HtcEDpSs8Bi/6UG0DGimzryWy5qq85P5AzUGU=;
	b=IibGDGUzQzVv1XTEY8kq3C26APRt7Huvn2Mo3OuI7fOWf71Re9IZ8knKKpn3qgsBFN9CcUVmED8DyG3gsUqfz2jiL74L5jrfcvz+An2yWQ/YMZD28OL6kWZLgtBeauKMwIdRzqimaFz+6ygaGFC4LcooD8Yn1x6Xv6SlvqIFbP4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:95a58090-a8ce-411f-bd12-a28f76d1fe34,IP:0,U
	RL:0,TC:0,Content:100,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:100
X-CID-META: VersionHash:b0318ac,CLOUDID:1ded4f1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|836|865|888|898,TC:-5,Content:3|
	15|50|99|100|101|112,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SEMANTIC_ACC
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 253262d6ed7a11f1a7aecdb2598be72c-20261201
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <jason-jh.lin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1918282374; Tue, 01 Dec 2026 19:27:09 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 19:27:07 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 19:27:07 +0800
From: Jason-JH Lin <jason-jh.lin@mediatek.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, Chun-Kuang Hu
	<chunkuang.hu@kernel.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: Matthias Brugger <matthias.bgg@gmail.com>, Jason-JH Lin
	<jason-jh.lin@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, Zi-Hao
 Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, Fei
 Shao <fshao@chromium.org>, Chen-yu Tsai <wenst@chromium.org>,
	<Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <stable@vger.kernel.org>
Subject: [PATCH 1/2] mailbox: mtk-cmdq: Add mminfra_offset to the error resume address
Date: Tue, 1 Dec 2026 19:26:10 +0800
Message-ID: <20261201112707.644513-2-jason-jh.lin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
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

After an error, cmdq_task_handle_error() moves the thread PC to the
next task with next_task->pa_base >> shift. All other writes of a task
address to CMDQ_THR_CURR_ADDR go through cmdq_convert_gce_addr(), which
also adds mminfra_offset. On SoCs with a non-zero mminfra_offset (e.g.
MT8196, SZ_2G), the thread resumes from the wrong PC after an error.

Use cmdq_convert_gce_addr() here as well.

Fixes: ddb5d0c941c6 ("mailbox: mtk-cmdq: Add mminfra_offset configuration for DRAM transaction")
Cc: stable@vger.kernel.org
Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
---
 drivers/mailbox/mtk-cmdq-mailbox.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mailbox/mtk-cmdq-mailbox.c b/drivers/mailbox/mtk-cmdq-mailbox.c
index f1eb886368cc..191122b4c94f 100644
--- a/drivers/mailbox/mtk-cmdq-mailbox.c
+++ b/drivers/mailbox/mtk-cmdq-mailbox.c
@@ -300,7 +300,7 @@ static void cmdq_task_handle_error(struct cmdq_task *task)
 	next_task = list_first_entry_or_null(&thread->task_busy_list,
 			struct cmdq_task, list_entry);
 	if (next_task)
-		writel(next_task->pa_base >> cmdq->pdata->shift,
+		writel(cmdq_convert_gce_addr(next_task->pa_base, cmdq->pdata),
 		       thread->base + CMDQ_THR_CURR_ADDR);
 	cmdq_thread_resume(thread);
 }
-- 
2.43.0

