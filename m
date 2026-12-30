Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630029;
	b=G/ETeJ9MaiNypsp1wnsIeLJOt/7pd4ZelUFk5EmWYLywX6+k9I3/WNm2/3HtelWjK5Uw
	 emh2zV0dSHVGi8qNHNJ5QFv5YeYz7xKTpzlbD16a0egQNBSh6ZeQBK9HD/YniDKTc28lK
	 Av72uBtG/RfBY/vGGLc8taDqppH1FVvRNPTV6z00ROccugd0DWWIvqFEfWNcWbI6+wPXp
	 Yj4nz2ejrAPRkIYGURh8vDHER3xwmTHezNhcsQhJR8GaoSUm9CLxbDWFoBwg2coH68f5V
	 EgX8eNs9mfdgn7DGBUQdul4iu1PZNgyWo7JVx4Zkk8f7pMO3zdFQpyqsshnQPKvb4Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630029;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:Date:Subject:To:Cc:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4s1pxFYm12vDJndIQLelDv8FPIewFctNAzVg9FpP4Rw=;
	b=FVhYPcSccpZ5onNLs69V/YGeK0zVO54IlqtV7P7CxAEQwIU/HvvF+1AgEGy5rjIYWDLJ
	 0WFPFk7JjKg1kh2bgo90VRFhPRj5FukdjCmvfJiePq+GeRoEx/yYX7+WD5WggdOmy2b/t
	 R1s98bYxsmK32NhuyuLTZQrEFwxWNVN5YdaX27yGNm3NBWqaKQSIyHqrRr7V2dknyqARM
	 EyRginf0gvg4hgZeo3+YYnEPZ47VyYpY25eBErUfMo6dj8FdbWzRCbPRg0YVh/x9xCezD
	 yP0MeDcocBfY8aThhUazYzaUd9NABp/npD83C8ierDBLIxNMKI5PtxyhSHDO4qEy4wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BEB606A31F;
	Wed, 30 Dec 2026 11:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67BEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: ed45cfee044311f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:d376709e-2bdc-4e1c-8296-c05f82a0a4cc,IP:20,
	URL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-5
X-CID-INFO: VERSION:1.3.19,REQID:d376709e-2bdc-4e1c-8296-c05f82a0a4cc,IP:20,UR
	L:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:fbc262217b112ccdeaae5a9606e8613b,BulkI
	D:2612301927035OE3T53K,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|841|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ed45cfee044311f29a56ed5b684f684d-20261230
X-User: zhangminghui01@kylinos.cn
Received: from [127.0.1.1] [(123.119.146.167)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1982204881; Wed, 30 Dec 2026 19:26:59 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
Date: Wed, 30 Dec 2026 19:26:56 +0800
Subject: [PATCH net v2] net: xilinx: axienet: fix ethtool stats buffer
 overflow
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
    Suraj Gupta <suraj.gupta2@amd.com>,
    netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
    David S. Miller <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Michal Simek <michal.simek@amd.com>,
    Sean Anderson <sean.anderson@linux.dev>,
    linux-arm-kernel@lists.infradead.org,
    stable@vger.kernel.org,
    sashiko-bot@kernel.org
Message-ID: <179863001631.53197.12931595573526665271@kylinos.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

The ethtool stats table has 9 entries. The stats callback skips
entries 4 and 5 and writes to data[9] and data[10] instead. This
writes 16 bytes past the buffer and returns incorrect counters.

DSA can also call the stats and strings callbacks when the hardware
has no stats counters. In this case, the driver must not write data.

Use indices 0 to 8 and check XAE_FEATURE_STATS in both callbacks.

Confirmed by code inspection. Not reproduced on hardware.

Fixes: 76abb5d675c4 ("net: xilinx: axienet: Add statistics support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/20260724141729.1126E1F000E9@smtp.kernel.org/
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---

Changes in v2:
- Check XAE_FEATURE_STATS in both callbacks.
- Leave the separate DSA negative offset issue for another patch.

Testing:
- Cross-compiled the ARM64 driver object with Clang 21.1.8, W=1.
- Ran extracted callback tests on x86_64 with GCC and Clang, using
  ASan and UBSan. Both passed.
- No AXI Ethernet hardware was available. No DSA runtime test.

v1: https://lore.kernel.org/netdev/20261228073152.586872-1-zhangminghui01@kylinos.cn/
v1 review: https://lore.kernel.org/all/179861603202.2435140.15249522542620579111@kernel.org/

 .../net/ethernet/xilinx/xilinx_axienet_main.c  | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 131a6f752f2a..3b7d53e13b02 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -2409,17 +2409,20 @@ static void axienet_ethtools_get_ethtool_stats(struct net_device *dev,
 	struct axienet_local *lp = netdev_priv(dev);
 	unsigned int start;
 
+	if (!(lp->features & XAE_FEATURE_STATS))
+		return;
+
 	do {
 		start = read_seqcount_begin(&lp->hw_stats_seqcount);
 		data[0] = axienet_stat(lp, STAT_RX_BYTES);
 		data[1] = axienet_stat(lp, STAT_TX_BYTES);
 		data[2] = axienet_stat(lp, STAT_RX_VLAN_FRAMES);
 		data[3] = axienet_stat(lp, STAT_TX_VLAN_FRAMES);
-		data[6] = axienet_stat(lp, STAT_TX_PFC_FRAMES);
-		data[7] = axienet_stat(lp, STAT_RX_PFC_FRAMES);
-		data[8] = axienet_stat(lp, STAT_USER_DEFINED0);
-		data[9] = axienet_stat(lp, STAT_USER_DEFINED1);
-		data[10] = axienet_stat(lp, STAT_USER_DEFINED2);
+		data[4] = axienet_stat(lp, STAT_TX_PFC_FRAMES);
+		data[5] = axienet_stat(lp, STAT_RX_PFC_FRAMES);
+		data[6] = axienet_stat(lp, STAT_USER_DEFINED0);
+		data[7] = axienet_stat(lp, STAT_USER_DEFINED1);
+		data[8] = axienet_stat(lp, STAT_USER_DEFINED2);
 	} while (read_seqcount_retry(&lp->hw_stats_seqcount, start));
 }
 
@@ -2437,6 +2440,11 @@ static const char axienet_ethtool_stats_strings[][ETH_GSTRING_LEN] = {
 
 static void axienet_ethtools_get_strings(struct net_device *dev, u32 stringset, u8 *data)
 {
+	struct axienet_local *lp = netdev_priv(dev);
+
+	if (!(lp->features & XAE_FEATURE_STATS))
+		return;
+
 	switch (stringset) {
 	case ETH_SS_STATS:
 		memcpy(data, axienet_ethtool_stats_strings,
-- 
2.53.0

