Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360907;
	b=tirbZopaDEbQq1K8wybtn1XK8Syw691TFgA5AO4QFmhsrZ/WryAHheGwnD5eceX/eZ5r
	 ahIpej/2CcgxggSwBFWYRQmLGSrQdViKL9vVDQKCjil1rHUqqYcb8S9MrxKK/AQQdEQLh
	 NeMYqSNcXqmg5aDZv8xMHfaF0+xflmkF8TpFj19zPW+ZhnkfHw/1WadQLxSJcTSwinulf
	 88yP4RlhrsVjA3I7lC3MumEPRQ5hxMT+LllxnaAfDHqbmiRHv56ymdSthM0rpHMqsOXyo
	 xdUu8daGzx724x5sH7MiwXzj0KHEgbiLmh3j16CBIAKnEUYHjVKkG4acZr6HNg1KuEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GdtI7E/u99JgxdBhQU5/gyI7MKlqAeKph5UqlRwTUPo=;
	b=3ziniH2r2/b12SZzl2RaqTPTDuLbo/P4J5YOD5a6WEL33TjMMp6W4TqrG79Fwd9I3hvT
	 Ro9/E5YqUTWyI9BfRfPL+CD/bC90suCKSbyu8g3xB1EIR1udCDQ31ZFPw8usEvPlU4OIr
	 jXoiYfXMzJt/7ZqetikoSJoyGyRE9kjjH1/RWEGPCr/fwVTRZ08jDuj2EhbRefXm/a92h
	 O9LDNH4+oU8zC/6Rr1YyM3ZKkvIV1ZSZcmr3TAKvE3OhALX7rwYpVtLTv7AStNKa0L6cj
	 u4IYSJjUlhU1TOkjeAo+/EMgapWKL+0dpllV2y/YF2R3hhY/55Ji++kc3HxVvkzc9dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDxykZFA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7363D606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDxykZFA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0A291F000C2;
	Fri,  4 Dec 2026 05:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360907;
	bh=GdtI7E/u99JgxdBhQU5/gyI7MKlqAeKph5UqlRwTUPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jDxykZFAZDxWA/OKl5fjzbvVeTYZJAi3YSjM6mq7r1nFKps/PTiolr7q13e5+FkG2
	 Xr4Nyzxm9yPwiFJU19hO53oWcISl3y/HpIkE1A4H3czKETLRfg9qnIQEh1mcGxAz3V
	 +bj9E8PLDyU110zYnPmEohXXRJEzRopV8L2G5wVBSJ3BhT86e94eSyZpijpqrTy2jL
	 91oXV2Mll5C9Z4Ny50S6JFPSMxV5kaemVy5TBFrd3savTWYM4lIy6Qf7sDXUMmxdvd
	 IqvLLuTRQ6jgGHZlWJBWQMCNy8ASFQxaajitxeiTQ+OiRSgQYi9fuUU0J+ePBByyXf
	 +qx/BqmUmk3cA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Schmidbauer <opensource@grische.xyz>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets
Date: Fri,  4 Dec 2026 00:08:25 -0500
Message-ID: <20261204050801.2720619-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120251-removable-backrest-2b6a@gregkh>
References: <2026120251-removable-backrest-2b6a@gregkh>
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
[ sashal: Adjusted the header hunk for the existing two-line DMA_CONTROL_DT comment and define, and the C context line has csr6 |= DMA_CONTROL_RSF; without DMA_CONTROL_DFF. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac1000.h     | 3 +--
 drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c | 8 ++++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000.h b/drivers/net/ethernet/stmicro/stmmac/dwmac1000.h
index 12c82235c1d7e..604a2034c111c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000.h
@@ -206,8 +206,7 @@ enum rx_tx_priority_ratio {
 #define DMA_BUS_FB	  	  0x00010000	/* Fixed Burst */
 
 /* DMA operation mode defines (start/stop tx/rx are placed in common header)*/
-/* Disable Drop TCP/IP csum error */
-#define DMA_CONTROL_DT		0x04000000
+#define DMA_CONTROL_DT		0x04000000	/* Disable Drop of TCP/IP csum errors */
 #define DMA_CONTROL_RSF		0x02000000	/* Receive Store and Forward */
 #define DMA_CONTROL_DFF		0x01000000	/* Disaable flushing */
 /* Threshold for Activating the FC */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c
index cacbf6d4365c7..7033212af8a53 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_dma.c
@@ -15,6 +15,7 @@
 #include <linux/io.h>
 #include "dwmac1000.h"
 #include "dwmac_dma.h"
+#include "stmmac.h"
 
 static void dwmac1000_dma_axi(void __iomem *ioaddr, struct stmmac_axi *axi)
 {
@@ -153,6 +154,13 @@ static void dwmac1000_dma_operation_mode_rx(struct stmmac_priv *priv,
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

