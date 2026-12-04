Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361170;
	b=CuFfBBfoJR7QkvOmNnOcQhj03PuQ/xKhtH96fj2sFox7BmNrtY93HMrx/N9CZfe3LvBn
	 vi9+hDrlI2uMDqcrJfYcDaMp89LCnF0sNlLau0eBwUhj3aBy+2h5Qce1qZicARVKIJ/sC
	 f+MAlCsFZgd8I/RlUS2v5+48t9hJrPGvx+F3QjPXxaNqMvVsudPiLTxGxPpJfkK6VvoSx
	 E0JuUyfTI6P1BOFAHBJ0ovtYzPXWrzEEOTL5isQoGTeNDewg2vhTMX75mb2dxEipEmW2o
	 HS2wWF+gTFCyQpttIc7kvUZ5NE9VBPkd3JO3aA4kHNn1dBfMYgHK0TfJeEbX4sUuHbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sPDm9n7BtEl2OGVPYJ2duzgtotY7thVrzAx83aEh0pc=;
	b=U+hOWbMJP56eHGaP3MkRKEExB4P7LppOhxUdSqo8SUVDMs8IQ0cUsQTW2ctpBY/r/rf9
	 nyYLs7F6uYV7mUAVm+2DtvbWe9+oBhbFEz6i53epYOF01+J2wdcYCJSLUlgRG6nfTSVX7
	 0cUzhCYP9atpFICgZcsAlQpu42Jo21/OklL6elHLfWDLGwNmBOCaophUpdvb1rrNn0QD3
	 77EJiPUkSEeWtzBJdaLBDde11Lce27Vxa/Ne3vhBJsZju4/aVxEv5u3E4qK65CiFyqUt2
	 Y3vrkOrQVNLZGZpfQm84Zp+Av3dQGEuCrsu4WYIdztLwIzMy8NGmihooN3pMh8wjYzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcRSY2EP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAE9606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcRSY2EP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4031F000C2;
	Fri,  4 Dec 2026 05:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796361170;
	bh=sPDm9n7BtEl2OGVPYJ2duzgtotY7thVrzAx83aEh0pc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AcRSY2EPCA5Rd2SaMze+agoys+JLFenLUHZ5lxJiJKhvU+4Ze4fbEDFJ8bnAFSGpT
	 6s3lIiJ89m6ckmmJc3ulgLqxVGg2pin1m93ZWv1UIKCnfoft7wAEqG1UfgVX0VEjqr
	 g1FFQ3T0MZQy2p3wCM3GboTfI3077kfDCuyzFvTuGpzj2VVSs/qDDzLAvSZj4CXhXa
	 vMgPZk9j7jB8cQssv1hw1tDxI453dXOOJ+zf0aBBS+YQD9hrR/0AEM4MasqRr9KKUc
	 lT0/9ieC6oMd0iVUozmvChRxjEDzbkCmKCWsPY5+pE7xRSw3Q2UFRXTgRjyX34Rgs+
	 8LSU4ZyckLKcw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Schmidbauer <opensource@grische.xyz>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets
Date: Fri,  4 Dec 2026 00:12:48 -0500
Message-ID: <20261204051226.2736416-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120252-lagging-dehydrate-85d5@gregkh>
References: <2026120252-lagging-dehydrate-85d5@gregkh>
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
[ sashal: Dropped the now-unneeded DMA_CONTROL_DT comment-only context line and adjusted context where the receive store-and-forward setup lacks the DMA_CONTROL_DFF flag. ]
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
index 118a22406a2e9..35067347e2581 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c
@@ -15,6 +15,7 @@
 #include <linux/io.h>
 #include "dwmac1000.h"
 #include "dwmac_dma.h"
+#include "stmmac.h"
 
 static void dwmac1000_dma_axi(void __iomem *ioaddr, struct stmmac_axi *axi)
 {
@@ -157,6 +158,13 @@ static void dwmac1000_dma_operation_mode_rx(struct stmmac_priv *priv,
 {
 	u32 csr6 = readl(ioaddr + DMA_CHAN_CONTROL(channel));
 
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

