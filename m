Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810662;
	b=BUqtXvGKX0MYUQ3taDM2vNF8op0uuoVbUrT6vrpyvaXh9Rd0toKo0VLrE8Pd9zPf9DUb
	 +2i7q+naO58SIA0DLA6JeHmdqw9bOMERxv4KwyeA41leeZYcxgl/GBiFkrs1iNdiybXYc
	 JOxxDveXbuyKCeaiCVCOSL/vVu+ej4HiGFjCkC1Gf/uDroHFmyodgz0D0e2Wbb+DKYbZj
	 fbiqUAqfQo9Wovbnj09LHDLOoHMjlz/TaBm7VADpMcsvNQGGl4K9/gsbNqsLnb1f2AEUg
	 JwF8AGgL0NaTgQ8T+nRfAzVVK/0uZo+V1pugTSWoL5PLj0Qfwi9hlFjZwukI8vDlD9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810662;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=HjjyO8vcN3UbwviBpRcDSkFXHfq3a5EuTnN1yciDsHU=;
	b=5XD3/FdPxhaZYHXiQFHDiuuPk/ZgumwUa01p3PxO2YLe8cNpMCcEctpB9Sw+A8sJL8XI
	 zljTynbL1Ff2aTcd3q3Ofk5A+Jt17DmlD+pZQA71iK7n+K04f7VeNooiOz7W00W/oy71c
	 Fkbe6fGGO8mXZ5Vy4DgR1U6Wbf8qvd4/tfNWVoqZMjTLIbfUisP45Y2XfAYuBpMY0BRWp
	 TlMTZI1hJo2xoHgbnfZEAbT+RQ4sGx+CWGRS9SwFR1NpFW38vTgIPUhrvZN4kGaHcwvM7
	 CtmBB9ftiK1QvD1KKVNpRqye/MUZxlDfKXhhRjrUJZst/lmDeUIrmGen8Bm1qBGWIEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EukKOng3;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7342606A31D;
	Wed,  9 Dec 2026 10:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7342606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EukKOng3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Hj
	jyO8vcN3UbwviBpRcDSkFXHfq3a5EuTnN1yciDsHU=; b=EukKOng3t+gv+n/u90
	R+zQM1SYXBJdoskAkwd8aegIdEoFxo/Onv+Ieb4iRgby7RrQp2p8UUL66sG5PT9u
	8PyGSQ+E+NO03XnwKRj3kdI8ZhfDUCewT0edA03CJGB+8YeD+6ZcuuVs8CYS2PFY
	h6fR9Od7ErkLfJoU3Tt2blPEI=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDn16J+JxlrqWskNg--.24311S2;
	Wed, 09 Dec 2026 18:03:44 +0800 (CST)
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
Subject: [PATCH net v2] octeontx2-af: mcs: validate ctrlpktrule index, type, and ownership
Date: Wed,  9 Dec 2026 18:03:39 +0800
Message-ID: <20261209100339.2310082-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206074134.88987-1-zihengw03@163.com>
References: <20261206074134.88987-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDn16J+JxlrqWskNg--.24311S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3tFyfXw45CryDGF15tF1DJrb_yoW8WFyUto
	ZxGa98AFySk348A3yUt3ZrX3s7Xr1qkws8Gr4kGFWqqrWDuF45G347JayYgas0v3WFkFyf
	Za97JF4rXa1qqasrn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU3nmiUUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QALW2sZJ4CDVAAA3-

The MCS control packet rule mailbox handlers (alloc, free, and write)
miss bounds and type validation and re-read request fields directly from
shared BAR4 mailbox memory across validation and MMIO accesses:

1. rvu_mbox_handler_mcs_alloc_ctrl_pkt_rule() has no default case for
   unknown rule_type values (leaving offset uninitialized), and
   mcs_alloc_ctrlpktrule() searches up to rsrc->max instead of the
   per-type slot limit, allowing allocations of one rule type to spill
   into another rule type's range.
2. mcs_free_ctrlpktrule() passes u8 req->rule_idx unchecked to
   mcs_free_rsrc(), causing an out-of-bounds read on
   ctrlpktrule2pf_map[] when rule_idx >= MCS_MAX_CTRLPKT_RULES.  Even
   when mcs_free_rsrc() rejects an unowned rule with -EINVAL, the return
   value is ignored and the hardware rule enable bit is still cleared
   (with shift UB when rule_idx >= 64).
3. mcs_ctrlpktrule_write() never checks rule_idx bounds, rule_type
   validity, or ctrlpktrule2pf_map[] ownership, allowing out-of-range
   or underflowed MMIO register indices, BIT_ULL() shift UB, or
   overwriting another rule's registers.
4. Re-reading request fields from shared BAR4 memory across validation
   and MMIO writes allows in-handler double-fetch inconsistencies, and
   masking req->data0/data2 in place writes back to BAR4 memory.  (Note:
   the wider RVU core issue where __rvu_mbox_handler() writes
   msg->pcifunc in BAR4 before dispatching to handlers affects all AF
   mailbox handlers and needs a separate RVU core change.)

Snapshot the mailbox request fields with READ_ONCE() into local
variables in all three ctrlpktrule handlers so each field is read once
within these handlers and not modified in place.  Reject unknown
rule_type values and bound mcs_alloc_ctrlpktrule() to the per-type slot
range.  Validate rule_idx against map->ctrlpktrule.max and check rc
before disabling the rule in mcs_free_ctrlpktrule().  In
mcs_ctrlpktrule_write(), serialize with rvu->rsrc_lock, verify rule_idx
bounds, ownership, and per-type register range, and reject unknown
rule_type values.

Found by LLM-assisted static analysis. Compile-tested on x86_64; no
OcteonTX2/CN10K hardware available for runtime testing.

Fixes: cfc14181d497 ("octeontx2-af: cn10k: mcs: Manage the MCS block hardware resources")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Snapshot shared BAR4 mailbox request fields with READ_ONCE() into
  local variables across alloc/free/write ctrlpktrule handlers and avoid
  in-place writes to req->data0/data2 (reported by Sashiko-bot).
- Add default -EINVAL handling and per-type upper bounds in
  rvu_mbox_handler_mcs_alloc_ctrl_pkt_rule() / mcs_alloc_ctrlpktrule()
  so allocations cannot spill into another rule type's slot range.
- Update rvu->rsrc_lock comment in rvu.h and clarify scope relative to
  __rvu_mbox_handler().
- v1: https://lore.kernel.org/r/20261206074134.88987-1-zihengw03@163.com
 .../net/ethernet/marvell/octeontx2/af/mcs.c   | 129 ++++++++++++------
 .../net/ethernet/marvell/octeontx2/af/mcs.h   |   2 +-
 .../marvell/octeontx2/af/mcs_rvu_if.c         |  46 ++++---
 .../net/ethernet/marvell/octeontx2/af/rvu.h   |   2 +-
 4 files changed, 117 insertions(+), 62 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/mcs.c b/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
index 6784c0a6b..c0086fc5a 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
@@ -562,15 +562,17 @@ void mcs_clear_secy_plcy(struct mcs *mcs, int secy_id, int dir)
 	}
 }
 
-int mcs_alloc_ctrlpktrule(struct rsrc_bmap *rsrc, u16 *pf_map, u16 offset, u16 pcifunc)
+int mcs_alloc_ctrlpktrule(struct rsrc_bmap *rsrc, u16 *pf_map, u16 offset, u16 max, u16 pcifunc)
 {
+	unsigned int limit;
 	int rsrc_id;
 
 	if (!rsrc->bmap)
 		return -EINVAL;
 
-	rsrc_id = bitmap_find_next_zero_area(rsrc->bmap, rsrc->max, offset, 1, 0);
-	if (rsrc_id >= rsrc->max)
+	limit = min_t(unsigned int, max, rsrc->max);
+	rsrc_id = bitmap_find_next_zero_area(rsrc->bmap, limit, offset, 1, 0);
+	if (rsrc_id >= limit)
 		return -ENOSPC;
 
 	bitmap_set(rsrc->bmap, rsrc_id, 1);
@@ -581,15 +583,18 @@ int mcs_alloc_ctrlpktrule(struct rsrc_bmap *rsrc, u16 *pf_map, u16 offset, u16 p
 
 int mcs_free_ctrlpktrule(struct mcs *mcs, struct mcs_free_ctrl_pkt_rule_req *req)
 {
-	u16 pcifunc = req->hdr.pcifunc;
+	u16 pcifunc = READ_ONCE(req->hdr.pcifunc);
+	u8 rule_idx = READ_ONCE(req->rule_idx);
+	u8 dir = READ_ONCE(req->dir);
+	u8 all = READ_ONCE(req->all);
 	struct mcs_rsrc_map *map;
 	u64 dis, reg;
 	int id, rc;
 
-	reg = (req->dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_ENABLE : MCSX_PEX_TX_SLAVE_RULE_ENABLE;
-	map = (req->dir == MCS_RX) ? &mcs->rx : &mcs->tx;
+	reg = (dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_ENABLE : MCSX_PEX_TX_SLAVE_RULE_ENABLE;
+	map = (dir == MCS_RX) ? &mcs->rx : &mcs->tx;
 
-	if (req->all) {
+	if (all) {
 		for (id = 0; id < map->ctrlpktrule.max; id++) {
 			if (map->ctrlpktrule2pf_map[id] != pcifunc)
 				continue;
@@ -601,97 +606,133 @@ int mcs_free_ctrlpktrule(struct mcs *mcs, struct mcs_free_ctrl_pkt_rule_req *req
 		return 0;
 	}
 
-	rc = mcs_free_rsrc(&map->ctrlpktrule, map->ctrlpktrule2pf_map, req->rule_idx, pcifunc);
+	if (rule_idx >= map->ctrlpktrule.max)
+		return -EINVAL;
+
+	rc = mcs_free_rsrc(&map->ctrlpktrule, map->ctrlpktrule2pf_map, rule_idx, pcifunc);
+	if (rc)
+		return rc;
+
 	dis = mcs_reg_read(mcs, reg);
-	dis &= ~BIT_ULL(req->rule_idx);
+	dis &= ~BIT_ULL(rule_idx);
 	mcs_reg_write(mcs, reg, dis);
 
-	return rc;
+	return 0;
 }
 
 int mcs_ctrlpktrule_write(struct mcs *mcs, struct mcs_ctrl_pkt_rule_write_req *req)
 {
+	u16 pcifunc = READ_ONCE(req->hdr.pcifunc);
+	u8 rule_type = READ_ONCE(req->rule_type);
+	u8 rule_idx = READ_ONCE(req->rule_idx);
+	u64 data0 = READ_ONCE(req->data0);
+	u64 data1 = READ_ONCE(req->data1);
+	u64 data2 = READ_ONCE(req->data2);
+	u8 dir = READ_ONCE(req->dir);
+	struct mcs_rsrc_map *map;
 	u64 reg, enb;
 	u64 idx;
 
-	switch (req->rule_type) {
+	map = (dir == MCS_RX) ? &mcs->rx : &mcs->tx;
+	if (rule_idx >= map->ctrlpktrule.max ||
+	    map->ctrlpktrule2pf_map[rule_idx] != pcifunc)
+		return -EINVAL;
+
+	switch (rule_type) {
 	case MCS_CTRL_PKT_RULE_TYPE_ETH:
-		req->data0 &= GENMASK(15, 0);
-		if (req->data0 != ETH_P_PAE)
+		if (rule_idx >= MCS_CTRLPKT_ETYPE_RULE_MAX)
+			return -EINVAL;
+		data0 &= GENMASK_ULL(15, 0);
+		if (data0 != ETH_P_PAE)
 			return -EINVAL;
 
-		idx = req->rule_idx - MCS_CTRLPKT_ETYPE_RULE_OFFSET;
-		reg = (req->dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_ETYPE_CFGX(idx) :
+		idx = rule_idx - MCS_CTRLPKT_ETYPE_RULE_OFFSET;
+		reg = (dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_ETYPE_CFGX(idx) :
 		      MCSX_PEX_TX_SLAVE_RULE_ETYPE_CFGX(idx);
 
-		mcs_reg_write(mcs, reg, req->data0);
+		mcs_reg_write(mcs, reg, data0);
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_DA:
-		if (!(req->data0 & BIT_ULL(40)))
+		if (rule_idx < MCS_CTRLPKT_DA_RULE_OFFSET ||
+		    rule_idx >= MCS_CTRLPKT_DA_RULE_OFFSET +
+				MCS_CTRLPKT_DA_RULE_MAX)
+			return -EINVAL;
+		if (!(data0 & BIT_ULL(40)))
 			return -EINVAL;
 
-		idx = req->rule_idx - MCS_CTRLPKT_DA_RULE_OFFSET;
-		reg = (req->dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_DAX(idx) :
+		idx = rule_idx - MCS_CTRLPKT_DA_RULE_OFFSET;
+		reg = (dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_DAX(idx) :
 		      MCSX_PEX_TX_SLAVE_RULE_DAX(idx);
 
-		mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
+		mcs_reg_write(mcs, reg, data0 & GENMASK_ULL(47, 0));
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_RANGE:
-		if (!(req->data0 & BIT_ULL(40)) || !(req->data1 & BIT_ULL(40)))
+		if (rule_idx < MCS_CTRLPKT_DA_RANGE_RULE_OFFSET ||
+		    rule_idx >= MCS_CTRLPKT_DA_RANGE_RULE_OFFSET +
+				MCS_CTRLPKT_DA_RANGE_RULE_MAX)
+			return -EINVAL;
+		if (!(data0 & BIT_ULL(40)) || !(data1 & BIT_ULL(40)))
 			return -EINVAL;
 
-		idx = req->rule_idx - MCS_CTRLPKT_DA_RANGE_RULE_OFFSET;
-		if (req->dir == MCS_RX) {
+		idx = rule_idx - MCS_CTRLPKT_DA_RANGE_RULE_OFFSET;
+		if (dir == MCS_RX) {
 			reg = MCSX_PEX_RX_SLAVE_RULE_DA_RANGE_MINX(idx);
-			mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
+			mcs_reg_write(mcs, reg, data0 & GENMASK_ULL(47, 0));
 			reg = MCSX_PEX_RX_SLAVE_RULE_DA_RANGE_MAXX(idx);
-			mcs_reg_write(mcs, reg, req->data1 & GENMASK_ULL(47, 0));
+			mcs_reg_write(mcs, reg, data1 & GENMASK_ULL(47, 0));
 		} else {
 			reg = MCSX_PEX_TX_SLAVE_RULE_DA_RANGE_MINX(idx);
-			mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
+			mcs_reg_write(mcs, reg, data0 & GENMASK_ULL(47, 0));
 			reg = MCSX_PEX_TX_SLAVE_RULE_DA_RANGE_MAXX(idx);
-			mcs_reg_write(mcs, reg, req->data1 & GENMASK_ULL(47, 0));
+			mcs_reg_write(mcs, reg, data1 & GENMASK_ULL(47, 0));
 		}
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_COMBO:
-		req->data2 &= GENMASK(15, 0);
-		if (req->data2 != ETH_P_PAE || !(req->data0 & BIT_ULL(40)) ||
-		    !(req->data1 & BIT_ULL(40)))
+		if (rule_idx < MCS_CTRLPKT_COMBO_RULE_OFFSET ||
+		    rule_idx >= MCS_CTRLPKT_COMBO_RULE_OFFSET +
+				MCS_CTRLPKT_COMBO_RULE_MAX)
+			return -EINVAL;
+		data2 &= GENMASK_ULL(15, 0);
+		if (data2 != ETH_P_PAE || !(data0 & BIT_ULL(40)) ||
+		    !(data1 & BIT_ULL(40)))
 			return -EINVAL;
 
-		idx = req->rule_idx - MCS_CTRLPKT_COMBO_RULE_OFFSET;
-		if (req->dir == MCS_RX) {
+		idx = rule_idx - MCS_CTRLPKT_COMBO_RULE_OFFSET;
+		if (dir == MCS_RX) {
 			reg = MCSX_PEX_RX_SLAVE_RULE_COMBO_MINX(idx);
-			mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
+			mcs_reg_write(mcs, reg, data0 & GENMASK_ULL(47, 0));
 			reg = MCSX_PEX_RX_SLAVE_RULE_COMBO_MAXX(idx);
-			mcs_reg_write(mcs, reg, req->data1 & GENMASK_ULL(47, 0));
+			mcs_reg_write(mcs, reg, data1 & GENMASK_ULL(47, 0));
 			reg = MCSX_PEX_RX_SLAVE_RULE_COMBO_ETX(idx);
-			mcs_reg_write(mcs, reg, req->data2);
+			mcs_reg_write(mcs, reg, data2);
 		} else {
 			reg = MCSX_PEX_TX_SLAVE_RULE_COMBO_MINX(idx);
-			mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
+			mcs_reg_write(mcs, reg, data0 & GENMASK_ULL(47, 0));
 			reg = MCSX_PEX_TX_SLAVE_RULE_COMBO_MAXX(idx);
-			mcs_reg_write(mcs, reg, req->data1 & GENMASK_ULL(47, 0));
+			mcs_reg_write(mcs, reg, data1 & GENMASK_ULL(47, 0));
 			reg = MCSX_PEX_TX_SLAVE_RULE_COMBO_ETX(idx);
-			mcs_reg_write(mcs, reg, req->data2);
+			mcs_reg_write(mcs, reg, data2);
 		}
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_MAC:
-		if (!(req->data0 & BIT_ULL(40)))
+		if (rule_idx != MCS_CTRLPKT_MAC_EN_RULE_OFFSET)
+			return -EINVAL;
+		if (!(data0 & BIT_ULL(40)))
 			return -EINVAL;
 
-		idx = req->rule_idx - MCS_CTRLPKT_MAC_EN_RULE_OFFSET;
-		reg = (req->dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_MAC :
+		reg = (dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_MAC :
 		      MCSX_PEX_TX_SLAVE_RULE_MAC;
 
-		mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
+		mcs_reg_write(mcs, reg, data0 & GENMASK_ULL(47, 0));
 		break;
+	default:
+		return -EINVAL;
 	}
 
-	reg = (req->dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_ENABLE : MCSX_PEX_TX_SLAVE_RULE_ENABLE;
+	reg = (dir == MCS_RX) ? MCSX_PEX_RX_SLAVE_RULE_ENABLE : MCSX_PEX_TX_SLAVE_RULE_ENABLE;
 
 	enb = mcs_reg_read(mcs, reg);
-	enb |= BIT_ULL(req->rule_idx);
+	enb |= BIT_ULL(rule_idx);
 	mcs_reg_write(mcs, reg, enb);
 
 	return 0;
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/mcs.h b/drivers/net/ethernet/marvell/octeontx2/af/mcs.h
index f927cc61d..3e515a9e3 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/mcs.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/mcs.h
@@ -204,7 +204,7 @@ void mcs_get_port_cfg(struct mcs *mcs, struct mcs_port_cfg_get_req *req,
 		      struct mcs_port_cfg_get_rsp *rsp);
 void mcs_get_custom_tag_cfg(struct mcs *mcs, struct mcs_custom_tag_cfg_get_req *req,
 			    struct mcs_custom_tag_cfg_get_rsp *rsp);
-int mcs_alloc_ctrlpktrule(struct rsrc_bmap *rsrc, u16 *pf_map, u16 offset, u16 pcifunc);
+int mcs_alloc_ctrlpktrule(struct rsrc_bmap *rsrc, u16 *pf_map, u16 offset, u16 max, u16 pcifunc);
 int mcs_free_ctrlpktrule(struct mcs *mcs, struct mcs_free_ctrl_pkt_rule_req *req);
 int mcs_ctrlpktrule_write(struct mcs *mcs, struct mcs_ctrl_pkt_rule_write_req *req);
 bool is_mcs_bypass(int mcs_id);
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c b/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c
index cd9cca5a9..6968e2926 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c
@@ -762,48 +762,58 @@ int rvu_mbox_handler_mcs_alloc_ctrl_pkt_rule(struct rvu *rvu,
 					     struct mcs_alloc_ctrl_pkt_rule_req *req,
 					     struct mcs_alloc_ctrl_pkt_rule_rsp *rsp)
 {
-	u16 pcifunc = req->hdr.pcifunc;
+	u16 pcifunc = READ_ONCE(req->hdr.pcifunc);
+	u8 rule_type = READ_ONCE(req->rule_type);
+	u8 mcs_id = READ_ONCE(req->mcs_id);
+	u8 dir = READ_ONCE(req->dir);
 	struct mcs_rsrc_map *map;
 	struct mcs *mcs;
+	u16 offset, max;
 	int rsrc_id;
-	u16 offset;
 
-	if (req->mcs_id >= rvu->mcs_blk_cnt)
+	if (mcs_id >= rvu->mcs_blk_cnt)
 		return MCS_AF_ERR_INVALID_MCSID;
 
-	mcs = mcs_get_pdata(req->mcs_id);
-
-	map = (req->dir == MCS_RX) ? &mcs->rx : &mcs->tx;
+	mcs = mcs_get_pdata(mcs_id);
 
-	mutex_lock(&rvu->rsrc_lock);
+	map = (dir == MCS_RX) ? &mcs->rx : &mcs->tx;
 
-	switch (req->rule_type) {
+	switch (rule_type) {
 	case MCS_CTRL_PKT_RULE_TYPE_ETH:
 		offset = MCS_CTRLPKT_ETYPE_RULE_OFFSET;
+		max = offset + MCS_CTRLPKT_ETYPE_RULE_MAX;
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_DA:
 		offset = MCS_CTRLPKT_DA_RULE_OFFSET;
+		max = offset + MCS_CTRLPKT_DA_RULE_MAX;
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_RANGE:
 		offset = MCS_CTRLPKT_DA_RANGE_RULE_OFFSET;
+		max = offset + MCS_CTRLPKT_DA_RANGE_RULE_MAX;
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_COMBO:
 		offset = MCS_CTRLPKT_COMBO_RULE_OFFSET;
+		max = offset + MCS_CTRLPKT_COMBO_RULE_MAX;
 		break;
 	case MCS_CTRL_PKT_RULE_TYPE_MAC:
 		offset = MCS_CTRLPKT_MAC_EN_RULE_OFFSET;
+		max = offset + MCS_CTRLPKT_MAC_RULE_MAX;
 		break;
+	default:
+		return -EINVAL;
 	}
 
+	mutex_lock(&rvu->rsrc_lock);
+
 	rsrc_id = mcs_alloc_ctrlpktrule(&map->ctrlpktrule, map->ctrlpktrule2pf_map, offset,
-					pcifunc);
+					max, pcifunc);
 	if (rsrc_id < 0)
 		goto exit;
 
 	rsp->rule_idx = rsrc_id;
-	rsp->rule_type = req->rule_type;
-	rsp->dir = req->dir;
-	rsp->mcs_id = req->mcs_id;
+	rsp->rule_type = rule_type;
+	rsp->dir = dir;
+	rsp->mcs_id = mcs_id;
 
 	mutex_unlock(&rvu->rsrc_lock);
 	return 0;
@@ -819,13 +829,14 @@ int rvu_mbox_handler_mcs_free_ctrl_pkt_rule(struct rvu *rvu,
 					    struct mcs_free_ctrl_pkt_rule_req *req,
 					    struct msg_rsp *rsp)
 {
+	u8 mcs_id = READ_ONCE(req->mcs_id);
 	struct mcs *mcs;
 	int rc;
 
-	if (req->mcs_id >= rvu->mcs_blk_cnt)
+	if (mcs_id >= rvu->mcs_blk_cnt)
 		return MCS_AF_ERR_INVALID_MCSID;
 
-	mcs = mcs_get_pdata(req->mcs_id);
+	mcs = mcs_get_pdata(mcs_id);
 
 	mutex_lock(&rvu->rsrc_lock);
 
@@ -840,15 +851,18 @@ int rvu_mbox_handler_mcs_ctrl_pkt_rule_write(struct rvu *rvu,
 					     struct mcs_ctrl_pkt_rule_write_req *req,
 					     struct msg_rsp *rsp)
 {
+	u8 mcs_id = READ_ONCE(req->mcs_id);
 	struct mcs *mcs;
 	int rc;
 
-	if (req->mcs_id >= rvu->mcs_blk_cnt)
+	if (mcs_id >= rvu->mcs_blk_cnt)
 		return MCS_AF_ERR_INVALID_MCSID;
 
-	mcs = mcs_get_pdata(req->mcs_id);
+	mcs = mcs_get_pdata(mcs_id);
 
+	mutex_lock(&rvu->rsrc_lock);
 	rc = mcs_ctrlpktrule_write(mcs, req);
+	mutex_unlock(&rvu->rsrc_lock);
 
 	return rc;
 }
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu.h b/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
index a6183674c..abeb0e0c2 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
@@ -589,7 +589,7 @@ struct rvu {
 	struct rvu_hwinfo       *hw;
 	struct rvu_pfvf		*pf;
 	struct rvu_pfvf		*hwvf;
-	struct mutex		rsrc_lock; /* Serialize resource alloc/free */
+	struct mutex		rsrc_lock; /* Serialize resource alloc/free/write */
 	struct mutex		alias_lock; /* Serialize bar2 alias access */
 	int			vfs; /* Number of VFs attached to RVU */
 	u16			vf_devid; /* VF devices id */

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

