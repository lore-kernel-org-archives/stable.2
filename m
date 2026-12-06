Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796542962;
	b=dOAdIyckzEupUkD66aaizzZIi+MuDO5t6TP20F2bUHcRXJBiOvldsNZGmdxo9arhKEiT
	 cirtI2kgiM9On9deKd4Ka+NtlvNO3/tXd4AiDke0XScEln4Fb9Qax8HdqJFUsyiuMDGi9
	 hRqjfOIXBI0mASGUZitNVbaRCNGdVvGd2AoUXs1H8UoL0ZN1CZJr2QC2W33IsmF+4r92a
	 KYP861SBViOgK1TX/xy2t8z+a8O2UIz8eOHIRc3ovouIDVEXLssONfqXD6NxM4drMZCGf
	 iyYQysTnRGKhVrlWIzS2QdO98mjOHP2RtQGsA7875/nEP7z4gh+cubi7S+yGXRqDWbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542962;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dQ4xSVr7B4zZtJYKqFYxNG9O581LpKT0gW9GKxGDIXI=;
	b=jX0EiWkMHci1pHZ00jZoFg40BUcJqie8HsSVnm/5kQrhLE7Y99LpLu8SZnur8jvEwDN1
	 1jfHYlif2q5ykGfjCsYh0irKS2SIH7WuRAfURDgScMCPFmDC3aLUCCorJ4++se6JJZ/Ra
	 TUW6OkDg+k45EiuBZZO5LfLvCN+I6O85rWmkecE33mRtXfgSFnMLdw2V+jo6F0b3h4Jt1
	 D9qZybxirMbkziBOeYlnaVOUQLb7d+s1I/mOm0PIQuGiOMVsmfXEja6KjnJyeGPKXhqyc
	 8f4pGc6ez+kL/b/yj9l2PbYujQC9uUzgjJFT/GDhijoSRKbOZIjWalKZdzwnQ2fAqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KpUfIzN2;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DA1606A31F;
	Sun,  6 Dec 2026 07:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KpUfIzN2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=dQ
	4xSVr7B4zZtJYKqFYxNG9O581LpKT0gW9GKxGDIXI=; b=KpUfIzN2gG+332zryT
	RkWrCeGJ5uOsWdmSr21cpD94aqdPMA31RAq2jYD5pADdYU/BpAuqjImqU0OV/CDU
	ePYgnAKL1vKD7xTRhOhSwus1hcNINW85P7/S9c9TWMw1tkdpCURS9w9yqtCgo3sq
	UKVJnXEqB1c72i7Qs0/+Jn1oQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgB3x52vERVrcZmpKA--.27864S2;
	Sun, 06 Dec 2026 15:41:36 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Sunil Goutham <sgoutham@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] octeontx2-af: mcs: validate ctrlpktrule index and ownership
Date: Sun,  6 Dec 2026 15:41:34 +0800
Message-ID: <20261206074134.88987-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:QCgvCgB3x52vERVrcZmpKA--.27864S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Gry3Wr4DKF4UuFy3KF45KFg_yoW7Zr18pa
	y0v347uFZ2qr42qr1qyFn8Za15J392qan7Wr48JwnxWw13CrW8Xw129r9YvwnIkrZ7JrWS
	9r48uFWUuwn0v3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXb15UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RCQ4GsVEbAkRQAA3z

Both mcs_free_ctrlpktrule() and mcs_ctrlpktrule_write() are reached from
PF/VF mailbox handlers without validating req->rule_idx or enforcing rule
ownership:

1. mcs_free_ctrlpktrule() passes u8 req->rule_idx unchecked to
   mcs_free_rsrc(), causing an out-of-bounds read on
   ctrlpktrule2pf_map[] when rule_idx >= MCS_MAX_CTRLPKT_RULES.  Even
   when mcs_free_rsrc() rejects an unowned rule with -EINVAL, the return
   value is ignored and the hardware rule enable bit is still cleared
   (with shift UB when rule_idx >= 64), allowing a VF to disable another
   PF/VF's MACsec control packet rule.
2. mcs_ctrlpktrule_write() never checks rule_idx bounds, rule_type
   validity, or ctrlpktrule2pf_map[] ownership, allowing a VF to
   overwrite or enable another tenant's rule, compute underflowed or
   out-of-range MMIO register indices, or trigger BIT_ULL() shift UB.

Validate req->rule_idx against map->ctrlpktrule.max and check rc before
disabling the rule in mcs_free_ctrlpktrule().  In
mcs_ctrlpktrule_write(), serialize with rvu->rsrc_lock, verify rule_idx
bounds and pcifunc ownership, validate rule_idx against the per-type
register range, and reject unknown rule_type values.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: cfc14181d497 ("octeontx2-af: cn10k: mcs: Manage the MCS block hardware resources")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 .../net/ethernet/marvell/octeontx2/af/mcs.c   | 33 +++++++++++++++++--
 .../marvell/octeontx2/af/mcs_rvu_if.c         |  2 ++
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/mcs.c b/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
index 6784c0a6b..d74ebdc53 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
@@ -601,21 +601,35 @@ int mcs_free_ctrlpktrule(struct mcs *mcs, struct mcs_free_ctrl_pkt_rule_req *req
 		return 0;
 	}
 
+	if (req->rule_idx >= map->ctrlpktrule.max)
+		return -EINVAL;
+
 	rc = mcs_free_rsrc(&map->ctrlpktrule, map->ctrlpktrule2pf_map, req->rule_idx, pcifunc);
+	if (rc)
+		return rc;
+
 	dis = mcs_reg_read(mcs, reg);
 	dis &= ~BIT_ULL(req->rule_idx);
 	mcs_reg_write(mcs, reg, dis);
 
-	return rc;
+	return 0;
 }
 
 int mcs_ctrlpktrule_write(struct mcs *mcs, struct mcs_ctrl_pkt_rule_write_req *req)
 {
+	struct mcs_rsrc_map *map;
 	u64 reg, enb;
 	u64 idx;
 
+	map = (req->dir == MCS_RX) ? &mcs->rx : &mcs->tx;
+	if (req->rule_idx >= map->ctrlpktrule.max ||
+	    map->ctrlpktrule2pf_map[req->rule_idx] != req->hdr.pcifunc)
+		return -EINVAL;
+
 	switch (req->rule_type) {
 	case MCS_CTRL_PKT_RULE_TYPE_ETH:
+		if (req->rule_idx >= MCS_CTRLPKT_ETYPE_RULE_MAX)
+			return -EINVAL;
 		req->data0 &= GENMASK(15, 0);
 		if (req->data0 != ETH_P_PAE)
 			return -EINVAL;
@@ -627,6 +641,10 @@ int mcs_ctrlpktrule_write(struct mcs *mcs, struct mcs_ctrl_pkt_rule_write_req *r
 		mcs_reg_write(mcs, reg, req->data0);
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_DA:
+		if (req->rule_idx < MCS_CTRLPKT_DA_RULE_OFFSET ||
+		    req->rule_idx >= MCS_CTRLPKT_DA_RULE_OFFSET +
+				     MCS_CTRLPKT_DA_RULE_MAX)
+			return -EINVAL;
 		if (!(req->data0 & BIT_ULL(40)))
 			return -EINVAL;
 
@@ -637,6 +655,10 @@ int mcs_ctrlpktrule_write(struct mcs *mcs, struct mcs_ctrl_pkt_rule_write_req *r
 		mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_RANGE:
+		if (req->rule_idx < MCS_CTRLPKT_DA_RANGE_RULE_OFFSET ||
+		    req->rule_idx >= MCS_CTRLPKT_DA_RANGE_RULE_OFFSET +
+				     MCS_CTRLPKT_DA_RANGE_RULE_MAX)
+			return -EINVAL;
 		if (!(req->data0 & BIT_ULL(40)) || !(req->data1 & BIT_ULL(40)))
 			return -EINVAL;
 
@@ -654,6 +676,10 @@ int mcs_ctrlpktrule_write(struct mcs *mcs, struct mcs_ctrl_pkt_rule_write_req *r
 		}
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_COMBO:
+		if (req->rule_idx < MCS_CTRLPKT_COMBO_RULE_OFFSET ||
+		    req->rule_idx >= MCS_CTRLPKT_COMBO_RULE_OFFSET +
+				     MCS_CTRLPKT_COMBO_RULE_MAX)
+			return -EINVAL;
 		req->data2 &= GENMASK(15, 0);
 		if (req->data2 != ETH_P_PAE || !(req->data0 & BIT_ULL(40)) ||
 		    !(req->data1 & BIT_ULL(40)))
@@ -677,15 +703,18 @@ int mcs_ctrlpktrule_write(struct mcs *mcs, struct mcs_ctrl_pkt_rule_write_req *r
 		}
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_MAC:
+		if (req->rule_idx != MCS_CTRLPKT_MAC_EN_RULE_OFFSET)
+			return -EINVAL;
 		if (!(req->data0 & BIT_ULL(40)))
 			return -EINVAL;
 
-		idx = req->rule_idx - MCS_CTRLPKT_MAC_EN_RULE_OFFSET;
 		reg = (req->dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_MAC :
 		      MCSX_PEX_TX_SLAVE_RULE_MAC;
 
 		mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
 		break;
+	default:
+		return -EINVAL;
 	}
 
 	reg = (req->dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_ENABLE : MCSX_PEX_TX_SLAVE_RULE_ENABLE;
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c b/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c
index cd9cca5a9..d2cbc5bf2 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c
@@ -848,7 +848,9 @@ int rvu_mbox_handler_mcs_ctrl_pkt_rule_write(struct rvu *rvu,
 
 	mcs = mcs_get_pdata(req->mcs_id);
 
+	mutex_lock(&rvu->rsrc_lock);
 	rc = mcs_ctrlpktrule_write(mcs, req);
+	mutex_unlock(&rvu->rsrc_lock);
 
 	return rc;
 }

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

