Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443123;
	b=Dy/s7MMJSpGprNBgied+KMF4MAWAAGgJnzTPUTAwnneQeKnzv+wWIePmUN+ooDtH2aXI
	 2t5RxEcQpU4qIzoWgAUHCDgUagwxIl1pBMMkgJkTsQWKuqI0vPNevbIewCffXPcoFPf92
	 JS6xMbKXVGTypolViF1L4B5ViUs/klpcyoDtiUB35QSKERVRBNPnYr6eraDZE16TNZs52
	 RrGanx/iBJZR2nf0DtdAoNjQkyjcfVrG70RBKJSTrIwgvcol1jenjvU7uXXCyyJ90n776
	 M0qdtZYFEIHpjjfD6LomAk4s5WgBDbJRhm0tfaC33a7j0dAn77h+9kPSnKY1NC4rNWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443123;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lyIHJrd32gCn1HDUmdspgaRkuXkGhK8Fx8wu+Voi48A=;
	b=PLA0kXm+c+BsmtkZ7R6mwLia7nsdhhuU7OKW3AVEhlJEBccGEh73wMzTOVYxnSs57pQt
	 WQit24T9igKtyrFycgYfr4basRqqL3jRdhllewrtWmbmTXHHRZv52kNV1zCGwmEu6DBEp
	 MNFQRSag4dzYeY2vzfNXm5ZvOmRKhyt6D5+sAP8ag42Pg6lvb3QxjgF+35RoaJ3+x8Y2V
	 OXSt/dsFhzKgJVPjfTpciTsctw9L4zwjZnOZBjQhK35XFVwZC7uTSReJsKIgCRchbGqlO
	 zP6T5X7rYn7LClc4V6CdPs8fvpqtv/K+VvljZzWJvDNyRJQLeyKFnDnXc9koPrLxkFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F684606A31F;
	Mon, 28 Dec 2026 07:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F684606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: c0d28682029011f29a56ed5b684f684d-20261228
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN
	HR_FROM_NAME, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, UD_TRUSTED, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_C_CI, GTI_FG_IT, GTI_RG_INFO, GTI_C_BU
	AMN_T1, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:8963feb2-ed02-424d-803c-07a441bd9179,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:8963feb2-ed02-424d-803c-07a441bd9179,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:e067f73daf501b90ddba900f6481927f,BulkI
	D:261228153156ONIS9CCH,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|850|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c0d28682029011f29a56ed5b684f684d-20261228
X-User: zhangminghui01@kylinos.cn
Received: from localhost.localdomain [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 530364986; Mon, 28 Dec 2026 15:31:53 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Suraj Gupta <suraj.gupta2@amd.com>,
	netdev@vger.kernel.org
Cc: Minghui Zhang <zhangminghui01@kylinos.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH net] net: xilinx: axienet: fix ethtool stats buffer overflow
Date: Mon, 28 Dec 2026 15:31:52 +0800
Message-Id: <20261228073152.586872-1-zhangminghui01@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

axienet_ethtool_stats_strings[] has 9 stats, and
axienet_ethtools_get_sset_count() reports 9. But
axienet_ethtools_get_ethtool_stats() writes data[9] and data[10].
This writes 16 bytes past the buffer allocated by ethtool. It also
skips data[4] and data[5], so the PFC and user defined counters are
wrong.

Write data[4] to data[8] to match the string table.

Found by Sashiko AI review and confirmed by code inspection. Not
triggered at runtime. No AXI Ethernet hardware, so only compile-tested
on arm64 defconfig (GCC 10, W=1) and checked with a static index script.
The seqcount livelock from the same report is out of scope.

Fixes: 76abb5d675c4 ("net: xilinx: axienet: Add statistics support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/20260724141729.1126E1F000E9@smtp.kernel.org/
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 5b4998e2ca14..650bc1e48fc8 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -2402,11 +2402,11 @@ static void axienet_ethtools_get_ethtool_stats(struct net_device *dev,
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
 
-- 
2.25.1

