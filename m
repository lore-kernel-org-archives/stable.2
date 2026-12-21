Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878938;
	b=Sh24nxarzxcq2+lFXJS0a+cel3EhlLX8YEP9ClnX+gr2e1VfnUcBqkxe2GDMBnwcYhZA
	 UQyJUhqbD+AHkt5LL7eqN70B33c9lVXs8YA7jV1PZv0lHdSoLNhJDtmmdlEm93DS9rN95
	 gV8RRKCGQiPlRkca2DO+yZttDcONc5dm+zFTQ3H5vy7n+kJSSm2g63rbfgmSq78Z3KUI2
	 07gN+jEWPrD/QT1XjERy5slbpX2ppuvThgvymSRpe7xJdi+bcgH48+WKwntjbmmyUZogd
	 l0BIZDBlVVADuMIR1tQoBrVCEvMTs7kxiVuoWQrzUSfa/D7Cs7fG+qSH3dcNxbcQzvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7SDX/5J6kIlLkOk5+5QtoDfLkD5BWTnYRF7LlEezy+g=;
	b=Mh+MiDmCj0Sq6/QBeVNhcOBzGRfipBp6ywCNjldMEOOqOE5Pu92NyExFYTIvbTsUeqJA
	 KRIjW4wM9l9XpCKWiCCtrjifNNWzf5xQ47RBa5xuuzbldY2CUE3DeWosVjlqv6tOmfOAo
	 CyxR6nL6esysIfMbLGTiIcn9uD3OEX25kmO8ALUug59IXT8NoIhSacgcPiCEUWU9WyMDc
	 p/gde8SguUV2F+0oiXBtO1OTInFcS1d3M4aHAl7t3xR9QnLN/xlz6gUraxbnzPU/0dBh/
	 aMhmztSdAMMnrfAoo2cV90aRUSdsPeE9DDlsUxPzfIr5cJ5hoorHdjAU2UsUNll30uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RA/816Ce";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7907D606AB01;
	Mon, 21 Dec 2026 18:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RA/816Ce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922711F000DA;
	Mon, 21 Dec 2026 18:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878938;
	bh=7SDX/5J6kIlLkOk5+5QtoDfLkD5BWTnYRF7LlEezy+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RA/816CemaVzJqjsl2FN8SN+qspogEctIbkYRpP18wL0NaDzWm1KpxUvG4dryLiKu
	 4vR0QDK9ACOtX9CC+oEG2O+kwNO2GQNUnC0IwGrnTiz8+siQ2FzSBvF3v7yQXhm1gl
	 OKeyo4o3+6mkFLeGk8SW2CEg4AKKWWNmDhgmtlG4PwUtnnxFty/dRcCuXeW17pKCOk
	 UKcpUQTekZef4esyId1mtKKWgPXWOjF5nSpzQpDSLwL5nLPp+Q0Y1Zh2SBnvgUIm77
	 iY6b/fCfAjVXI+rdLAmEr/J6keUoPltTTPS1tiPvYL7J2j2ha2mIHRVz6mx30FauPp
	 BI2CI/XKX9HAw==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Arun Iyengar <aiyengar1990@gmail.com>,
	David Laight <david.laight.linux@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	stable@vger.kernel.org
Subject: [PATCH net v3 1/2] net: stmmac: Explicitly limit normal descriptor buffer sizes
Date: Tue, 22 Dec 2026 02:48:33 +0800
Message-ID: <20261221184837.3003136-2-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221184837.3003136-1-wens@kernel.org>
References: <20261221184837.3003136-1-wens@kernel.org>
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

Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
64-, or 128-bit buses); otherwise hardware behavior is undefined.

Currently, stmmac_setup_dma_desc() sizes normal-descriptor RX buffers
through stmmac_set_bfsize() using BUF_SIZE_2KiB (2048) and larger steps.
As a result:

- ndesc_init_rx_desc() works around the 11-bit overflow with
  BUF_SIZE_2KiB - 1 (2047), producing an unaligned RX buffer size. On
  Allwinner H616 (dwmac-sun8i, 32-bit DMA, chain mode) at MTU 2030,
  RDES1 = 0x10007ff (RBS1 = 2047) only fills 2044 bytes per buffer [2]:
  2042..2044 B frames (w/ FCS) pass while 2045..2047 B frames spill into
  a second descriptor and are dropped (rx_length++).
- ndesc_rx_set_on_ring() splits buffers >= 2048 B by programming a
  non-zero RBS2, even though the second buffer address (RDES3) is never
  programmed for normal descriptors. On Rockchip RK3328 (DWMAC1000
  v3.50a, 64-bit DMA, ring mode) at MTU 2030, hardware truncates
  RBS1 = 2047 to 2040 B, writes trailing bytes to 0x0, and passes stale
  unwritten buffer data back to userspace with CHECKSUM_UNNECESSARY and
  zero errors.

Leave BUF_SIZE_2KiB (2048) unchanged so enhanced-descriptor, GMAC4, and
XGMAC cores are unaffected, and explicitly limit normal descriptor
buffer sizes from their 11-bit descriptor masks:

- Add a new macro for the 16-byte-aligned 11-bit RX buffer size limit
  (2032 bytes) and use it for allocating RX buffers and setting the buffer
  size field in normal RX DMA descriptors.
- In stmmac_setup_dma_desc(), use either the default buffer size or the
  new limit for normal descriptors without calling stmmac_set_bfsize(),
  and remove the broken RBS2 programming from ndesc_rx_set_on_ring().
- Replace BUF_SIZE_2KiB - 1 with FIELD_MAX(TDES1_BUFFER1_SIZE_MASK)
  (2047) in norm_set_tx_desc_len_on_ring() so the normal-descriptor TX
  buffer 1 limit is likewise derived directly from the 11-bit mask.

Note that until normal descriptors either cap max_mtu to one aligned RX
buffer or support multi-descriptor RX, reducing RBS1 from 2047 (2044
effective bytes on 32-bit DMA) to the spec-compliant 2032 means RX
frames of 2033..2044 bytes span two descriptors and are dropped by
ndesc_get_rx_status().

This patch was inspired by Arun Iyengar's recent patches. The author
found the referenced manuals and reviewed the bus width alignment
requirement; the patch and commit message were drafted with Antigravity
(AI coding assistant) under the author's direction and review.
Hardware-tested on Rockchip RK3328/RK3568 and Allwinner
H3/H616/T527/A733.

[1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
    section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
    Intel Arria 10 Hard Processor System Technical Reference Manual
    (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
    https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-processor-system-technical-reference-manual/mac
[2] Arun Iyengar, "[PATCH net-next v2 2/2] net: stmmac: dwmac-sun8i":
    https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-2-aca0cf23cf17@gmail.com

Fixes: 48febf7e6476 ("stmmac: allow mtu bigger than 1500 in case of normal desc (V4)")
Fixes: 583e63614149 ("net: stmmac: use correct DMA buffer size in the RX descriptor")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Changes since v2:
- Leave BUF_SIZE_2KiB at 2048 so enhanced-descriptor, GMAC4, and XGMAC
  cores are unaffected (no order-0 -> order-1 bump for MTU 2007..2022),
  and define NDESC_RX_BUF_MAX =
  ALIGN_DOWN(FIELD_MAX(RDES1_BUFFER1_SIZE_MASK), 16) for normal
  descriptors in stmmac_setup_dma_desc() and ndesc_init_rx_desc()
  (addresses Sashiko Low finding, per discussion with Maxime).
- Correct first Fixes tag from 286a83721720 to 48febf7e6476.
- Fold runtime reproduction symptoms (H616 RDES1=0x10007ff drop and
  RK3328 RDES3=0 silent payload corruption) into the commit message.
- Drop Maxime's and Lorenzo's Reviewed-by tags due to code changes in v3.

Changes since v1:
- Remove broken RBS2 programming in ndesc_rx_set_on_ring() and cap
  dma_buf_sz for normal descriptors in stmmac_setup_dma_desc().
- Switch norm_set_tx_desc_len_on_ring() to
  FIELD_MAX(TDES1_BUFFER1_SIZE_MASK).

Testing details:
- Ring mode (normal descriptors): Rockchip RK3328 (ROC-RK3328-CC,
  DWMAC1000 v3.50a) verified on unmodified kernels at MTU 2022/2030
  with UDP frames across 2032..2047 B (RDES1 = 0x800007f0, RBS1 = 2032,
  RBS2 = 0, RDES3 = 0).
- Chain mode (normal descriptors): Allwinner H616 (Orange Pi Zero 2)
  verified on unmodified kernels at MTU 2022/2030 across 2032..2047 B,
  and Allwinner H3 (Banana Pi M2+, arm32) verified at MTU 2020..9000
  (RDES1 = 0x010007f0, RBS1 = 2032).
- DWMAC4/5 (BUF_SIZE_2KiB = 2048 unchanged at MTU 2020): Allwinner T527
  (Orange Pi 4A, v5.20a), Allwinner A733 (Radxa Cubie A7A, v5.30a), and
  Rockchip RK3568 (ROCK 3A, v5.10a) verified across MTU 2020..9000.
- Compile-tested with W=1 C=1 (sparse) on arm and arm64.
---
 drivers/net/ethernet/stmicro/stmmac/descs.h     |  4 ++++
 drivers/net/ethernet/stmicro/stmmac/descs_com.h | 12 ++----------
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c |  4 ++--
 .../net/ethernet/stmicro/stmmac/stmmac_main.c   | 17 +++++++++++------
 4 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/descs.h b/drivers/net/ethernet/stmicro/stmmac/descs.h
index 0af819a98fda..f513dd2e72d1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/descs.h
+++ b/drivers/net/ethernet/stmicro/stmmac/descs.h
@@ -10,6 +10,8 @@
 #ifndef __DESCS_H__
 #define __DESCS_H__
 
+#include <linux/align.h>
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 
 /* Normal receive descriptor defines */
@@ -36,6 +38,8 @@
 #define	RDES0_OWN		BIT(31)
 			/* RDES1 */
 #define	RDES1_BUFFER1_SIZE_MASK		GENMASK(10, 0)
+#define	NDESC_RX_BUF_MAX		\
+	ALIGN_DOWN(FIELD_MAX(RDES1_BUFFER1_SIZE_MASK), 16)
 #define	RDES1_BUFFER2_SIZE_MASK		GENMASK(21, 11)
 #define	RDES1_SECOND_ADDRESS_CHAINED	BIT(24)
 #define	RDES1_END_RING			BIT(25)
diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
index 9d1a94a4fa49..9ac37f53d556 100644
--- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
+++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
@@ -55,16 +55,8 @@ static inline void enh_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
 }
 
 /* Normal descriptors */
-static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, int bfsize)
+static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end)
 {
-	if (bfsize >= BUF_SIZE_2KiB) {
-		int bfsize2;
-
-		bfsize2 = min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
-		p->des1 |= cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MASK,
-						  bfsize2));
-	}
-
 	if (end)
 		p->des1 |= cpu_to_le32(RDES1_END_RING);
 }
@@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct dma_desc *p, int end)
 /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
 static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, int len)
 {
-	unsigned int buffer1_max_length = BUF_SIZE_2KiB - 1;
+	unsigned int buffer1_max_length = FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
 
 	if (unlikely(len > buffer1_max_length)) {
 		p->des1 |= cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,
diff --git a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
index d19bf7ca4db3..8ce97a8fdec3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
@@ -115,13 +115,13 @@ static void ndesc_init_rx_desc(struct dma_desc *p, int disable_rx_ic,
 
 	p->des0 |= cpu_to_le32(RDES0_OWN);
 
-	bfsize1 = min(bfsize, BUF_SIZE_2KiB - 1);
+	bfsize1 = min_t(int, bfsize, NDESC_RX_BUF_MAX);
 	p->des1 |= cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
 
 	if (descriptor_mode == STMMAC_CHAIN_MODE)
 		ndesc_rx_set_on_chain(p, end);
 	else
-		ndesc_rx_set_on_ring(p, end, bfsize);
+		ndesc_rx_set_on_ring(p, end);
 
 	if (disable_rx_ic)
 		p->des1 |= cpu_to_le32(RDES1_DISABLE_IC);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 296ada1990f9..3517f1718552 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4125,13 +4125,18 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv, unsigned int mtu)
 
 	len = mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
 
-	/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
-	bfsize = stmmac_set_16kib_bfsize(priv, len);
-	if (bfsize < 0)
-		bfsize = 0;
+	if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_desc) {
+		bfsize = len > DEFAULT_BUFSIZE ? NDESC_RX_BUF_MAX :
+						 DEFAULT_BUFSIZE;
+	} else {
+		/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
+		bfsize = stmmac_set_16kib_bfsize(priv, len);
+		if (bfsize < 0)
+			bfsize = 0;
 
-	if (bfsize < BUF_SIZE_16KiB)
-		bfsize = stmmac_set_bfsize(len);
+		if (bfsize < BUF_SIZE_16KiB)
+			bfsize = stmmac_set_bfsize(len);
+	}
 
 	dma_conf->dma_buf_sz = bfsize;
 	/* Chose the tx/rx size from the already defined one in the
-- 
2.53.0

