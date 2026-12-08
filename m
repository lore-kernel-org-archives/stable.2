Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708518;
	b=bNZdr1hfi3kVR41VydRqK/0o4akvI5mkZ0TDQe9fO+k+lrZpw3AM9eHD6dtMzBnj9yyS
	 HS1O7JWZo/B9SiNl2AMgBavS+bn5nWD00SPBEUgYYsuuYHPC++QwYjhEOT+NReGHnVgyI
	 6pTNpI9xUpeuTOAyEZKHGwDoQjd9ZjWdbMd+gc5F2j42fTTaEas0C4rJeAHSWTJYwMt55
	 jm8Dd1RlMpO4JdoRUrzckSyfhx2/p/CeRiS0S9Rk3xGBBd3WxGhLvzlKRTekVZIRvIKPQ
	 H94EtqynA6vtosX7rdQxbwXrS9A0RyEO1mov5513ty3hLlnX7okQtGo+rSccogulm1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CL1fO1uM0rF/hKTfoR7IdqqERMgRGYVJDVk7yER9p1I=;
	b=wBOWpQXLk4VhcyBphRJuOdGTNG/91HCi7NxYYYuTqiow7bymDawfUdqGnDTY3iO3hLIg
	 RieWqg0h5d0mzwzOuhuiBZZojjUcNems+uACLFe1ZTxMrdQxQi7X4L3Pu27mldLWWI3lY
	 LdYgcTApFPLyIlHtELtp4bHAtJ61bFJG+DqQPqN/8XGahO3FcksC3ZlDHH3kXiTgB8sos
	 DWvArEO6thca7czTSK7kFJVpK9dKxPsHL8mHZNNAL6G5snAlsqdgwCOcCaxFfTy1OTK9I
	 PY+vnxxotfFgDJCckQt/YABG6zeX90dsfSasqR6OMDrqx+M1lMzbZjcEcH9Rs22+Tew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tozwum8B;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D2C606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tozwum8B
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5df1f13so4939423c88.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796708517; x=1797313317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CL1fO1uM0rF/hKTfoR7IdqqERMgRGYVJDVk7yER9p1I=;
        b=Tozwum8BxY0dfhIH/1R8tjOO3y7/JvCrzLP2zJSAhGfn+60N3doaO5yXwzi/Y3wyFx
         ak3tDURd77nR04AopAplZoBPbZBiR6JmYDQ9AHQjwOYj4sWfyX3aacvv2d0iSFDb6fP+
         5q1ck7uyl6QcIHaXJJnodeOr8oL7wz8m7gAmCzAggY1yLGcXS3BaFCFcTyH2O+3krujj
         eJBmxCkwhCp2pG0me7DPTaBYx1rzU3h0vNpgAC56WbLHed5jdYxr9KOh6PvodMBqByAm
         dxmUaRDAk7G64zzcjngDK745Mi5UteGcbv9PPVcOyprNwRmV7Xooa1iC4ET+Y1ebCgBZ
         sP1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708517; x=1797313317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CL1fO1uM0rF/hKTfoR7IdqqERMgRGYVJDVk7yER9p1I=;
        b=gYWQwxMOvJTS1n2ZROxo4u5Bs90DGOOJg+NtY6WFfozRhyG+MYj47RCVSaFGU2jU5I
         USktp1+U4NEyPXX/MqD6lRz9AL15E83iPCwPwYugu5bk6+q1yTS7T0mUcbfEtWD96YeD
         fmjLfTR16xIKprsIz7rrEhBwQFWOxoyBQFRsy3MPVA2nSMpNM44G7xkpMZhILFxYrU03
         ljFbYKgmfDF0zZCtueF+83G/FsW4OKxOKPRdcHg7BK4xn9xsrA8wolC1U+1LlZkWNtrj
         FUnrjEstfgES03UQ+nmMfsBOap8jNSuAn2kEchXX1lFqOrMALcAozU0M8LQiQ4V37XM7
         r32Q==
X-Forwarded-Encrypted: i=1; AL+hErEu0AFTuQev1+JF8HPG7pA8xSQ/H9lgsCtuALzwpKxI5wnVuPsxZyRtOPs6p4g2+29WBYZOCKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jWlS6XLAkycQFVMOgF4rIA1wshuz/yJJLmasU5NLdMiGKIePd
	tcGnkyWEujOdXCIV2MKxj14qldfrC3Is5NKIO+sqRCuYBulTX+2ejEsb
X-Gm-Gg: AZFdTZf1YDg8xBJ8w1WRmSqLFRT0D2KXofC5vHAL5c/Mg5rMvmGlenJVKmiVW2LICdp
	D/KqARh8QtxDh5ggV7hZFktG48ol7f3JYySU5rQzXHXaaCyKGnQXUO/nSg/cH8u5lUI1IBW3UXR
	DcxsvcqGnkneRoyHJD6vF0MJZga4kyrr3lR24HHofiVbKx06mWeKxh+Kf3YnXUkrGCoxGvgw1/F
	rb5hJaNNCiRU0Qki/4fSy8XJQ3cpOSoJe6qAehTMYLmr6aDBsh3kL11Ihg2yBNO8SC1mada9XpK
	mFmlmLsQ+mQCWZQLdh5EXF2NVqSgceicYf7xrvNrK/A7bVx+/H5NwpQZKfk+jz9/ePcABHPczls
	p5bSO1PcETIgXHbzVMU4RC6n96EYaoGRgdqFypHVEtsHBavIg4wZAv7a3KYGgxuzDxC3Qq5ikyZ
	uAsggfachQlsrmd9PvMoXVuMAqweXw5I9OXZeF+vRG2Slt9auJPwkRYhtHiq0TUpsWgkruQIgk6
	sQaL3s97RZRGD37h7Rg1ffqqW3hgFHowXZ0CsVnt1JLEG3MZD2jB9ykDlfjSwR9+NPUsqEuJDOQ
	gX81Ovo9x6s/AH2Q/+U+36bBruVo8r+RE+RwxNNKQL9TijOm/dwWtDepvLSpwg==
X-Received: by 2002:a05:7022:7f06:b0:1b5:5a87:5862 with SMTP id a92af1059eb24-1b5d7125d83mr11710740c88.21.1796708516525;
        Mon, 07 Dec 2026 21:41:56 -0800 (PST)
Received: from narcisav-mac.thefacebook.com ([2620:10d:c090:400::5:f086])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm38266507c88.12.2026.12.07.21.41.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:41:56 -0800 (PST)
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Coco Li <lixiaoyan@google.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v5] eth: bnxt: split TX buffers that don't fit in a single BD
Date: Mon,  7 Dec 2026 21:41:41 -0800
Message-ID: <20261208054141.95947-1-narcisav.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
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

The TX BD length field is 16 bits wide. Since BIG TCP raised
tso_max_size to GSO_MAX_SIZE, skbs can exceed 64KB.
A single frag can be 64KB or larger, e.g. with MSG_ZEROCOPY from a huge
page or in the case of a frag filling a whole 64KB page on arm64.

The driver silently truncates the length of these oversized buffers.
For example, a 65536 byte frag becomes a zero length BD, so the NIC sends
malformed LSO packets or stalls the TX queue.

Split these buffers over multiple BDs, at the largest 4KB multiple that
fits a BD (0xF000), so that a 64KB frag (e.g. a full page on 64KB-page
systems) becomes 60KB + 4KB rather than ending with a 1-byte BD.

Splitting can add up to 8 BDs to a GSO_MAX_SIZE skb. Raise the minimum
TX ring size (BNXT_MIN_TX_DESC_CNT) and the point at which the TX queue
is stopped, so that a packet of the largest size always fits. With
MAX_SKB_FRAGS at 17, the minimum TX ring size grows from 19 to 27 BDs.

With CONFIG_MAX_SKB_FRAGS raised above the default, an skb can need more
data BDs than a packet can have, either because splitting added BDs or
because it has more than TX_MAX_FRAGS frags. Clear the GSO features of
such skbs in bnxt_features_check() so the stack segments them.
Also linearize skbs that still need more than TX_MAX_FRAGS data BDs in
bnxt_start_xmit(), so that the BD count in the long BD never wraps.
The check in bnxt_features_check() is not enough, since the skb size can
be modified afterwards. For example, validate_xmit_vlan() can push a
4-byte VLAN tag into the head after bnxt_features_check() has counted the
BDs.

Found by enabling BIG TCP on a Broadcom NIC host.
Tested on x86_64 with the tso.py selftest and with tcp_mmap sending
MSG_ZEROCOPY BIG TCP traffic with frags larger than 64KB.

This patch relies on commit 3cb430e62c83 ("net: bnxt: Use dma_unmap_len
for TX completion unmapping"), so it can only be backported to stable
trees as far back as 7.1.

Fixes: b6488b161ab2 ("bnxt: Use generic HBH removal helper in tx path")
Cc: stable@vger.kernel.org # 7.1.x
Signed-off-by: Narcisa Vasile <narcisav.kernel@gmail.com>
---
v5:
 - linearize skbs that need more than TX_MAX_FRAGS data BDs in the
   existing linearize check in bnxt_start_xmit() instead of dropping
   them (Michael)

v4: https://lore.kernel.org/netdev/20261207031637.42671-1-narcisav.kernel@gmail.com/
 - bring back the TX_MAX_FRAGS check in bnxt_start_xmit(), the skb can
   still change after bnxt_features_check() (e.g. a SW VLAN push) and
   only xmit sees the final skb (Sashiko)
 - drop the Reviewed-by tags from Michael and Joe: the code is v3 plus
   the check above, i.e. v1 minus a comment line

v3: https://lore.kernel.org/netdev/20261204060015.15576-1-narcisav.kernel@gmail.com/
- No code changes
- Update commit message to remove a stale reference and note
  the dependency on commit 3cb430e62c83 for backports. (Joe)
- Add CC line for stable to limit backports to 7.1 (Joe)
- Kept the Reviewed-by tags from Michael and Joe, since no
  code changes were made in this version.

v2: https://lore.kernel.org/netdev/20261201030158.28732-1-narcisav.kernel@gmail.com/
- Remove the check in bnxt_start_xmit() for skbs needing more
  than TX_MAX_FRAGS data BDs, as it can't trigger (Michael)

v1: https://lore.kernel.org/netdev/20261119223854.3050-1-narcisav.kernel@gmail.com/

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 131 +++++++++++++++++-----
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  21 +++-
 2 files changed, 121 insertions(+), 31 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 3c5cb617f1edb..b8e06501ae35b 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -478,6 +478,64 @@ static void bnxt_txr_db_kick(struct bnxt *bp, struct bnxt_tx_ring_info *txr,
 	txr->kick_pending = 0;
 }
 
+static unsigned int bnxt_tx_buf_extra_bds(unsigned int len)
+{
+	return len > BNXT_TX_MAX_BD_LEN ?
+	       DIV_ROUND_UP(len, BNXT_TX_SPLIT_BD_LEN) - 1 : 0;
+}
+
+static unsigned int bnxt_tx_buf_first_bd_len(unsigned int len)
+{
+	return len > BNXT_TX_MAX_BD_LEN ? BNXT_TX_SPLIT_BD_LEN : len;
+}
+
+static unsigned int bnxt_tx_nr_data_bds(const struct sk_buff *skb)
+{
+	const struct skb_shared_info *shinfo = skb_shinfo(skb);
+	unsigned int i, bds;
+
+	if (likely(skb->len <= BNXT_TX_MAX_BD_LEN))
+		return shinfo->nr_frags;
+
+	/* Count data BDs, excluding the first head BD and the extended BD. */
+	bds = shinfo->nr_frags + bnxt_tx_buf_extra_bds(skb_headlen(skb));
+	for (i = 0; i < shinfo->nr_frags; i++)
+		bds += bnxt_tx_buf_extra_bds(skb_frag_size(&shinfo->frags[i]));
+
+	return bds;
+}
+
+/* Fill the BDs for the tail of a mapped buffer that didn't fit in its
+ * first BD.  Only the first BD of the buffer holds the DMA unmap info.
+ * Returns the last BD filled.
+ */
+static struct tx_bd *bnxt_tx_split_buf(struct bnxt *bp,
+				       struct bnxt_tx_ring_info *txr,
+				       u16 *prod, dma_addr_t mapping,
+				       unsigned int len)
+{
+	struct bnxt_sw_tx_bd *tx_buf;
+	unsigned int bd_len;
+	struct tx_bd *txbd;
+
+	do {
+		*prod = NEXT_TX(*prod);
+		txbd = &txr->tx_desc_ring[TX_RING(bp, *prod)][TX_IDX(*prod)];
+		tx_buf = &txr->tx_buf_ring[RING_TX(bp, *prod)];
+		dma_unmap_len_set(tx_buf, len, 0);
+
+		bd_len = min(len, BNXT_TX_SPLIT_BD_LEN);
+		txbd->tx_bd_haddr = cpu_to_le64(mapping);
+		txbd->tx_bd_len_flags_type =
+			cpu_to_le32(bd_len << TX_BD_LEN_SHIFT);
+
+		mapping += bd_len;
+		len -= bd_len;
+	} while (len);
+
+	return txbd;
+}
+
 static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	struct bnxt *bp = netdev_priv(dev);
@@ -489,8 +547,8 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	unsigned int length;
 	u32 len, free_size, vlan_tag_flags, cfa_action, flags;
 	struct bnxt_ptp_cfg *ptp = bp->ptp_cfg;
+	u16 prod, last_frag, nr_bds, txts_prod;
 	struct pci_dev *pdev = bp->pdev;
-	u16 prod, last_frag, txts_prod;
 	struct bnxt_tx_ring_info *txr;
 	struct bnxt_sw_tx_bd *tx_buf;
 	__le32 lflags = 0;
@@ -507,10 +565,12 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	txr = &bp->tx_ring[bp->tx_ring_map[i]];
 	prod = txr->tx_prod;
 
-#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
-	if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS) {
-		netdev_warn_once(dev, "SKB has too many (%d) fragments, max supported is %d.  SKB will be linearized.\n",
-				 skb_shinfo(skb)->nr_frags, TX_MAX_FRAGS);
+#if (BNXT_TX_MAX_SKB_BDS > TX_MAX_BD_CNT)
+	/* Linearize skbs that need more BDs than one packet can use. */
+	nr_bds = bnxt_tx_nr_data_bds(skb);
+	if (unlikely(nr_bds > TX_MAX_FRAGS)) {
+		netdev_warn_once(dev, "SKB needs too many (%d) TX BDs, max supported is %d.  SKB will be linearized.\n",
+				 nr_bds, TX_MAX_FRAGS);
 		if (skb_linearize(skb))
 			goto tx_free;
 	}
@@ -546,8 +606,11 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		goto tx_kick_pending;
 	}
 
+	/* Data BDs after the long BD and the extended BD */
+	nr_bds = bnxt_tx_nr_data_bds(skb);
+
 	free_size = bnxt_tx_avail(bp, txr);
-	if (unlikely(free_size < skb_shinfo(skb)->nr_frags + 2)) {
+	if (unlikely(free_size < nr_bds + 2)) {
 		/* We must have raced with NAPI cleanup */
 		if (net_ratelimit() && txr->kick_pending)
 			netif_warn(bp, tx_err, dev,
@@ -565,7 +628,7 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	tx_buf = &txr->tx_buf_ring[RING_TX(bp, prod)];
 	tx_buf->skb = skb;
-	tx_buf->nr_frags = last_frag;
+	tx_buf->nr_frags = nr_bds;
 
 	vlan_tag_flags = 0;
 	cfa_action = bnxt_xmit_get_cfa_action(skb);
@@ -689,11 +752,11 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	dma_unmap_addr_set(tx_buf, mapping, mapping);
 	dma_unmap_len_set(tx_buf, len, len);
-	flags = (len << TX_BD_LEN_SHIFT) | TX_BD_TYPE_LONG_TX_BD |
-		TX_BD_CNT(last_frag + 2);
+	flags = (bnxt_tx_buf_first_bd_len(len) << TX_BD_LEN_SHIFT) |
+		TX_BD_TYPE_LONG_TX_BD | TX_BD_CNT(nr_bds + 2);
 
 	txbd->tx_bd_haddr = cpu_to_le64(mapping);
-	txbd->tx_bd_opaque = SET_TX_OPAQUE(bp, txr, prod, 2 + last_frag);
+	txbd->tx_bd_opaque = SET_TX_OPAQUE(bp, txr, prod, 2 + nr_bds);
 
 	prod = NEXT_TX(prod);
 	txbd1 = bnxt_init_ext_bd(bp, txr, prod, lflags, vlan_tag_flags,
@@ -731,13 +794,17 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	if (unlikely(length >= ARRAY_SIZE(bnxt_lhint_arr))) {
 		dev_warn_ratelimited(&pdev->dev, "Dropped oversize %d bytes TX packet.\n",
 				     skb->len);
-		i = 0;
-		goto tx_dma_error;
+		goto tx_unmap_head;
 	}
 	flags |= bnxt_lhint_arr[length];
 	txbd->tx_bd_len_flags_type = cpu_to_le32(flags);
 
 	txbd0 = txbd;
+	if (unlikely(len > BNXT_TX_MAX_BD_LEN))
+		txbd = bnxt_tx_split_buf(bp, txr, &prod,
+					 mapping + BNXT_TX_SPLIT_BD_LEN,
+					 len - BNXT_TX_SPLIT_BD_LEN);
+
 	for (i = 0; i < last_frag; i++) {
 		frag = &skb_shinfo(skb)->frags[i];
 		prod = NEXT_TX(prod);
@@ -757,8 +824,13 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
 		txbd->tx_bd_haddr = cpu_to_le64(mapping);
 
-		flags = len << TX_BD_LEN_SHIFT;
+		flags = bnxt_tx_buf_first_bd_len(len) << TX_BD_LEN_SHIFT;
 		txbd->tx_bd_len_flags_type = cpu_to_le32(flags);
+
+		if (unlikely(len > BNXT_TX_MAX_BD_LEN))
+			txbd = bnxt_tx_split_buf(bp, txr, &prod,
+						 mapping + BNXT_TX_SPLIT_BD_LEN,
+						 len - BNXT_TX_SPLIT_BD_LEN);
 	}
 
 	txbd->tx_bd_len_flags_type |= cpu_to_le32(TX_BD_FLAGS_PACKET_END);
@@ -784,7 +856,7 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
 tx_done:
 
-	if (unlikely(bnxt_tx_avail(bp, txr) <= MAX_SKB_FRAGS + 1)) {
+	if (unlikely(bnxt_tx_avail(bp, txr) < BNXT_TX_MAX_SKB_BDS)) {
 		if (txr->kick_pending)
 			bnxt_txr_db_kick(bp, txr, prod);
 
@@ -794,26 +866,25 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	return NETDEV_TX_OK;
 
 tx_dma_error:
-	last_frag = i;
-
-	/* start back at beginning and unmap skb */
-	prod = txr->tx_prod;
-	tx_buf = &txr->tx_buf_ring[RING_TX(bp, prod)];
-	dma_unmap_single(&pdev->dev, dma_unmap_addr(tx_buf, mapping),
-			 skb_headlen(skb), DMA_TO_DEVICE);
-	prod = NEXT_TX(prod);
-
-	/* unmap remaining mapped pages */
-	for (i = 0; i < last_frag; i++) {
+	/* unmap the BDs between the extended BD and the failed one */
+	nr_bds = prod - txr->tx_prod - 2;
+	prod = NEXT_TX(txr->tx_prod);
+	for (i = 0; i < nr_bds; i++) {
 		prod = NEXT_TX(prod);
 		tx_buf = &txr->tx_buf_ring[RING_TX(bp, prod)];
-		frag = &skb_shinfo(skb)->frags[i];
+		if (!dma_unmap_len(tx_buf, len))
+			continue;
 		netmem_dma_unmap_page_attrs(&pdev->dev,
 					    dma_unmap_addr(tx_buf, mapping),
-					    skb_frag_size(frag),
+					    dma_unmap_len(tx_buf, len),
 					    DMA_TO_DEVICE, 0);
 	}
 
+tx_unmap_head:
+	tx_buf = &txr->tx_buf_ring[RING_TX(bp, txr->tx_prod)];
+	dma_unmap_single(&pdev->dev, dma_unmap_addr(tx_buf, mapping),
+			 skb_headlen(skb), DMA_TO_DEVICE);
+
 tx_free:
 	dev_kfree_skb_any(skb);
 tx_kick_pending:
@@ -14367,6 +14438,12 @@ static netdev_features_t bnxt_features_check(struct sk_buff *skb,
 
 	features = vlan_features_check(skb, features);
 
+#if (BNXT_TX_MAX_SKB_BDS > TX_MAX_BD_CNT)
+	/* Let the stack segment skbs that exceed the TX BD limit per packet. */
+	if (unlikely(bnxt_tx_nr_data_bds(skb) > TX_MAX_FRAGS))
+		features &= ~NETIF_F_GSO_MASK;
+#endif
+
 	/* SW USO pads at most the last segment; let the stack segment skbs
 	 * where every segment would be shorter than BNXT_MIN_PKT_SIZE.
 	 */
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
index 51c1568432b67..c9ecac37531d1 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
@@ -26,6 +26,7 @@
 #include <linux/interrupt.h>
 #include <linux/rhashtable.h>
 #include <linux/crash_dump.h>
+#include <linux/sizes.h>
 #include <net/devlink.h>
 #include <net/dst_metadata.h>
 #include <net/xdp.h>
@@ -90,6 +91,20 @@ struct tx_bd {
 
 #define TX_MAX_FRAGS		(TX_MAX_BD_CNT - 2)
 
+/* Largest length that fits in TX_BD_LEN. */
+#define BNXT_TX_MAX_BD_LEN	0xffff
+
+/* BD length for split buffers, a multiple of 4K so that 64K frags don't
+ * end with a 1-byte BD.
+ */
+#define BNXT_TX_SPLIT_BD_LEN	(BNXT_TX_MAX_BD_LEN & ~(SZ_4K - 1))
+
+/* Most BDs one skb can need: one per frag, extra BDs from splitting,
+ * plus the long BD and the extended BD.
+ */
+#define BNXT_TX_MAX_SKB_BDS	\
+	(MAX_SKB_FRAGS + GSO_MAX_SIZE / BNXT_TX_SPLIT_BD_LEN + 2)
+
 struct tx_bd_ext {
 	__le32 tx_bd_hsize_lflags;
 	#define TX_BD_FLAGS_TCP_UDP_CHKSUM			(1 << 0)
@@ -824,10 +839,8 @@ struct nqe_cn {
 #define BNXT_MAX_RX_JUM_DESC_CNT	(RX_DESC_CNT * MAX_RX_AGG_PAGES - 1)
 #define BNXT_MAX_TX_DESC_CNT		(TX_DESC_CNT * MAX_TX_PAGES - 1)
 
-/* Minimum TX BDs for a TX packet with MAX_SKB_FRAGS + 1.  We need one extra
- * BD because the first TX BD is always a long BD.
- */
-#define BNXT_MIN_TX_DESC_CNT		(MAX_SKB_FRAGS + 2)
+/* Minimum TX BDs to fit the largest TX packet. */
+#define BNXT_MIN_TX_DESC_CNT		BNXT_TX_MAX_SKB_BDS
 
 #define RX_RING(bp, x)	(((x) & (bp)->rx_ring_mask) >> (BNXT_PAGE_SHIFT - 4))
 #define RX_AGG_RING(bp, x)	(((x) & (bp)->rx_agg_ring_mask) >>	\
-- 
2.53.1-Meta

