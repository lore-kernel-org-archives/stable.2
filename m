Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361401;
	b=4B73LNdx82uPdPmTh7sySRiUGqnGVfV+IP6fLsMijE93pBncbcvobMLHeKvjETdMJx8a
	 tDmRO+gsp+UQEi8Kltn8Ng+GJsa7DWfyb6+yhzByTdcPXyE09OS+ktXPSTNmLtik6iyCo
	 MyTYHXtV3wpqk+OOPH4snKJ8mKqGyNOCGUOlxyYUQOcz6drxLwwTqMCJmcTMeeHVBBwtw
	 WRIzjXY75w57bjQrnlkSJmLOqnLUuTteWHYGO6YBI6C6qyzibPFlC3X8hHXSPMK0oAIUZ
	 0XNoQAJcpt36HlZdcVxp8VPJ2zxEMtU1U6G1cxcenxv4VCIWP/Lzy2xPB1I19FQpQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x89bhXT/FOH3z4JsX8JZEVLb+e4l0FXvFKjH72KblXQ=;
	b=sd02d1iE+8tMahRlhpKQi9bmLWIX2s19ja3IvzdR/iI7cCoB/AZ/wlfo30Ni+nK/fpvt
	 6MEyKMBt0UvDXOKaeylIxQlYyXEn8Z+rayW6TPc+tzeu0fuqrmmW+KFEAiyYLOpKwQMiq
	 iBA0Jci3fCcBZgjSy09wNTCfo2OjSjnjfDr3Cp8kcnTDtxKJcaJH823crkPRPENheHFbg
	 Ua9ae6tcoWzgchs3U2dDLdEquvSCfvvkM3X835uNNIFlZQyr1TEG6FDUs/GvbjgZgeVPV
	 alnJP8arBP2CDxplZ16hjfZLBe8pCK9HLNuVrx8sLJCzrrimNpYRvZnPwqgp8TiI4NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCD2Y6q5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A35C606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCD2Y6q5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ADD91F00897;
	Fri,  4 Dec 2026 05:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796361400;
	bh=x89bhXT/FOH3z4JsX8JZEVLb+e4l0FXvFKjH72KblXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iCD2Y6q5Lt7pJqf8jLmzQHBneufZ0AzUIFu7s+mIDkD0mX1HYSYXZEs3G+otCN4Mn
	 wPgtybLOyShXBph2NdoUuoL7AuFiXXqPOQ2f5TEptV8Ao62slwXXA4ghqxhjLE0F7u
	 hje9UPzjM/x4TbdzKxZ4UmxtEUoqqAzaNFSw/DmitzWsj7wrL7CjP21cs0N08RGPLh
	 EV/twP1qOPzr0lPVznS4JmcDgFiKDeISLPneAg1vv7B38jiXgUEscXGV61kk5HcKzy
	 +9yRhJHMqhEU05P/qj6t6/en7MAiaQNjtwAufEp3cyeqpIyaLeW1WGS8K3dZeKqPV4
	 H9iZbwbAiVjAA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Schmidbauer <opensource@grische.xyz>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets
Date: Fri,  4 Dec 2026 00:16:38 -0500
Message-ID: <20261204051605.2747714-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120252-succulent-unroll-63bd@gregkh>
References: <2026120252-succulent-unroll-63bd@gregkh>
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

From: Christian Schmidbauer <opensource@grische.xyz>

[ Upstream commit 2dd48c4615a67ebb1762c2b0d79801be1949fcfb ]

When the checksum offload engine (CoE) is enabled, the dwmac1000 MAC
silently drops any frame for which the engine detects a checksum error,
before the driver sees it.

This breaks VXLAN over IPv6 with zero UDP checksums, which RFC 6935 and
RFC 6936 allow for tunnels.

Set DMA_CONTROL_DT so that such frames are delivered instead of dropped,
as commit fe4042797651 ("net: stmmac: dwmac4: stop hardware from
dropping checksum-error packets") did for dwmac4. CoE remains enabled,
so the driver still sees the error status and marks the skb
CHECKSUM_NONE for the stack to verify.

Set the bit only with enhanced descriptors. The normal descriptor parser
does not report a checksum-only error to the stack, so cores that use
it keep dropping such frames in hardware anyway.

Tested on an Aruba AP-325 (ipq806x-gmac-dwmac) with Rx checksum offload
on.

Link: https://lore.kernel.org/all/20250625132117.1b3264e8@kernel.org/
Link: https://github.com/freifunk-gluon/gluon/issues/3783
Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet controllers.")
Cc: <stable@vger.kernel.org> # 6.6.x: ee0aace5f844: net: stmmac: Correctly handle Rx checksum offload errors
Cc: <stable@vger.kernel.org> # 6.6.x
Signed-off-by: Christian Schmidbauer <opensource@grische.xyz>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261114133640.3285413-4-opensource@grische.xyz
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: adapted to the older tree: uses asm/io.h, the single DMA_CONTROL register instead of DMA_CHAN_CONTROL(channel), and RSF alone without DFF in the rx operation mode setup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac1000.h     | 3 +--
 drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c | 8 ++++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000.h b/drivers/net/ethernet/stmicro/stmmac/dwmac1000.h
index 4296ddda8aaa6..02d545ac7b125 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000.h
@@ -226,8 +226,7 @@ enum rx_tx_priority_ratio {
 #define DMA_BUS_FB	  	  0x00010000	/* Fixed Burst */
 
 /* DMA operation mode defines (start/stop tx/rx are placed in common header)*/
-/* Disable Drop TCP/IP csum error */
-#define DMA_CONTROL_DT		0x04000000
+#define DMA_CONTROL_DT		0x04000000	/* Disable Drop of TCP/IP csum errors */
 #define DMA_CONTROL_RSF		0x02000000	/* Receive Store and Forward */
 #define DMA_CONTROL_DFF		0x01000000	/* Disaable flushing */
 /* Threshold for Activating the FC */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c
index daf79cdbd3ecf..ed9acf3514de7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c
@@ -15,6 +15,7 @@
 #include <asm/io.h>
 #include "dwmac1000.h"
 #include "dwmac_dma.h"
+#include "stmmac.h"
 
 static void dwmac1000_dma_axi(void __iomem *ioaddr, struct stmmac_axi *axi)
 {
@@ -155,6 +156,13 @@ static void dwmac1000_dma_operation_mode_rx(struct stmmac_priv *priv,
 {
 	u32 csr6 = readl(ioaddr + DMA_CONTROL);
 
+	/* Deliver checksum-error frames only with enhanced
+	 * descriptors, because the normal descriptor parser does not
+	 * report a checksum-only error.
+	 */
+	if (priv->plat->enh_desc)
+		csr6 |= DMA_CONTROL_DT;
+
 	if (mode == SF_DMA_MODE) {
 		pr_debug("GMAC: enable RX store and forward mode\n");
 		csr6 |= DMA_CONTROL_RSF;
-- 
2.53.0

