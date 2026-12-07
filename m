Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613407;
	b=WTiTx5xDwj9GyfS9KIuFki0ktLZJAOmOD3Nj0Xqk5D3OuMwTAwkSl0SqK71u/ZGBEpTp
	 dNjtVzurjsYVEHEJyNY8h5U0kla3h5wic9J3XR/XwYf7Ta3Uyy+zUW3lglbaAtbQQi1uD
	 erP701Oo97DWk2VPnMOurV3rpfCRYFoDzjREMC5XXwbx4iIpuuNivF7dL/8ARn9QlvJQP
	 a60fmLUYsVLgCRlSENluQNHejwhxJkPnk6rbQAfQMi4YYchSfHDEo4s3bxTs2b4pwIQQU
	 hhbRwVdU5j9zin73ykC/Ov4c57WRQ6M7Bq4DZm9vbN0OIiwS5OBeHxj1tjSahOzFuvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jkRdJVpaPE2vVxnsg9/wryUnh/kNEJh3Y6kFDjz7Rw8=;
	b=DB74NAGyBytf8bPWNE+VQeaAaxdwGQUos5FLgKfk+snqdHNLh/qMaVdPauKY61BrA92F
	 7AEmUS9Bz0ZiiDrO1KpQIhQstt8YHWWDmb/yVp3oxgTjrL45oUVs5fHV8Pf7eNrF5WQaN
	 riDJxtgDL/Ko8d1NLqwOkJBr1ZzYTJy2Fbha9o72ljRywZhNyrcId7XbHPzY2DM0PlO4W
	 al55tVcSP9FCvnHLvaFDIOBzNCv1xRKM3JX5D1Av4cOr3UxxWvnVR6bngu8aHKlkgt0d3
	 dHt5i5rCTaXQRJa1SxdVLJqpotZgXqVVjZ2VLsv0RDDVB8t2+48cuKh/JsNWiBEnqGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UK73Kk/n";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774A7606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UK73Kk/n
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so3333980c88.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613406; x=1797218206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jkRdJVpaPE2vVxnsg9/wryUnh/kNEJh3Y6kFDjz7Rw8=;
        b=UK73Kk/nu9mSIBeGZqN+YUuV6UsLT5geRQls+GQUfTRn9L2Tq/FuZG+agypOUZOBoE
         0Rlvo67L8xOzcz+PwBJEJpbaN1SYqvxQRBp2sZ4zAowhGOL71okypNQNuuVsEXvsbYJl
         TQAJ8ThZkUvDFWQPzsaKd23DEg1FieWZdszuBpl4Ts9F6AqW6E3VngeUStQntGRIF72G
         t/gjeM76M4/3Ds+EHyXaOqqeuM3zIW0I1otoNbpztf9+i6RBPZh/d2V3Y0qiLTf15ot8
         JxNq45UGpmbUDutb8+wnOJG4VfVgWEKDVsiFC33TpJQqyAXUHzwhyu5waUKviGuby05a
         ssig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613406; x=1797218206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkRdJVpaPE2vVxnsg9/wryUnh/kNEJh3Y6kFDjz7Rw8=;
        b=n2ImH1QQ0cor8BSJjC9g8FSUPS9LWb6+uMvG7SkbUE8etx4SP8qYXHfxWgZ1vj6vjh
         SVOXig+T0bFHyj2jyYQxgre1ztGMaAJaAmCWlw4Ng5num/Kfk8zD9b4PfV8U6sAEbAxu
         IAKfkdhnLnV6aQc8C4CnLYcViGzeIrCpXdHyUBZVn6R6ZqOfMInTHDcQUAzZUnGxVLly
         jN2CK5+W8UzuaWmmDMzzHkIne7rzSbOoUVKIHXhjPYGywaAj3ZMD9McG38+42NJ5VXZy
         YC2ZmvqpqGe4PVi7sk7Hj11s5uBfV7Xuvl8OiDhOzvjyea5/enRBFTD03qSZobVCBufF
         bzjg==
X-Forwarded-Encrypted: i=1; AL+hErE4qFJE0c51tLw/NOajHQK8PXGblt75qT7xfTnlHf3gf3DjtZu4Sy9+oV/C1JF3l/6g+KT3mac=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sOL54CG5140tzORD5KTNFd3hG/NWYKcu+nxiqVGurOC7TfqtL
	ajSdIVXGQwqC10CNwCa2wq6ckW4M66wOgnmXBMIkUkTRo0HXfYuDaGWn
X-Gm-Gg: AZFdTZf7/KPmWKEkBPpVLws4D8HZK5V6AxcPpwJKD4oh3f0FRqRvAQXTuqaS0ctdmim
	xkPFWsOEciu26tAPq/KHv6Z8jQjpkyOonmysXWeMOA0Of0qODue/1+dZvfY5q7lxyDPG3S4qw10
	mHe8dF1yUNO1HstPTFQyByxfAs4fUn8A196zC5rg8vm9O3as042gNPi385lby7np3UXpNiXyu8H
	D8yEOIP7mxA+ylJATE/f6iz5L2FIxNQKZRi84khB5o4wxveU+wOhWzr7bnqvjPt3/l8xn7HCh+c
	d/3LMWJdlVmebkdd8RQsFv4MTUVBOXDLRokY4q8oaCFRxoqWTNXjThlkg3iTi8GrauhxnQCASlD
	XLcJsWrGaYK2RuyAxpxESIA7G7/GFKJP+2pUXGBCEPmkN8xHyDwebNAh4Lv+eYHCHhg3qcV3eN3
	rvJSrYObB2wFSufyJls86X0hFoF0tvpSbAEpjHcSBtFRJDzaqJJJ9jxMcSBB4YyKPVydJQwIYPX
	9kZ7LTNzBvTPt8/UR6/J9vuzdoIO5LnOzWBgGr7JWOMTPToojzyQrYSX3MtVDvts3kJNEkURzWJ
	n9f/POgyAkQULZM/Y6H60JxHgUWTRvLgBbXHOnrVE8qGC4lbGCHI2m+NB0VkV4iSdDo=
X-Received: by 2002:a05:701a:ca04:b0:1b5:d170:5ae7 with SMTP id a92af1059eb24-1b5d70f6ad8mr10492332c88.15.1796613406468;
        Sun, 06 Dec 2026 19:16:46 -0800 (PST)
Received: from narcisav-mac.thefacebook.com ([2620:10d:c090:400::5:c0f9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm30776797c88.9.2026.12.06.19.16.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 19:16:46 -0800 (PST)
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
Subject: [PATCH net v4] eth: bnxt: split TX buffers that don't fit in a single BD
Date: Sun,  6 Dec 2026 19:16:37 -0800
Message-ID: <20261207031637.42671-1-narcisav.kernel@gmail.com>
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
Also drop skbs that still need more than TX_MAX_FRAGS data BDs in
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
v4:
 - bring back the TX_MAX_FRAGS check in bnxt_start_xmit(), the skb can
   still change after bnxt_features_check() (e.g. a SW VLAN push) and
   only xmit sees the final skb (Sashiko)
 - update the commit message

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

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 126 ++++++++++++++++++----
 drivers/net/ethernet/broadcom/bnxt/bnxt.h |  21 +++-
 2 files changed, 120 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 52606db3f7b4a..66d7656797bfb 100644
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
@@ -546,8 +604,16 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		goto tx_kick_pending;
 	}
 
+	/* Data BDs after the long BD and the extended BD */
+	nr_bds = bnxt_tx_nr_data_bds(skb);
+	if (unlikely(nr_bds > TX_MAX_FRAGS)) {
+		netdev_warn_once(dev, "SKB needs too many (%d) TX BDs, max supported is %d\n",
+				 nr_bds, TX_MAX_FRAGS);
+		goto tx_free;
+	}
+
 	free_size = bnxt_tx_avail(bp, txr);
-	if (unlikely(free_size < skb_shinfo(skb)->nr_frags + 2)) {
+	if (unlikely(free_size < nr_bds + 2)) {
 		/* We must have raced with NAPI cleanup */
 		if (net_ratelimit() && txr->kick_pending)
 			netif_warn(bp, tx_err, dev,
@@ -565,7 +631,7 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	tx_buf = &txr->tx_buf_ring[RING_TX(bp, prod)];
 	tx_buf->skb = skb;
-	tx_buf->nr_frags = last_frag;
+	tx_buf->nr_frags = nr_bds;
 
 	vlan_tag_flags = 0;
 	cfa_action = bnxt_xmit_get_cfa_action(skb);
@@ -689,11 +755,11 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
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
@@ -731,13 +797,17 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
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
@@ -757,8 +827,13 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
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
@@ -784,7 +859,7 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 
 tx_done:
 
-	if (unlikely(bnxt_tx_avail(bp, txr) <= MAX_SKB_FRAGS + 1)) {
+	if (unlikely(bnxt_tx_avail(bp, txr) < BNXT_TX_MAX_SKB_BDS)) {
 		if (txr->kick_pending)
 			bnxt_txr_db_kick(bp, txr, prod);
 
@@ -794,26 +869,25 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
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
@@ -14350,6 +14424,12 @@ static netdev_features_t bnxt_features_check(struct sk_buff *skb,
 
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
index 41d05efd6307a..14948b7800dcf 100644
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

