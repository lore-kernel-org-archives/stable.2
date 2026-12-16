Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453264;
	b=Bh5h6/Gvz6Pqusu3wcBV4/joW1etdOQZnpdytkxq2kSxOqxWhVlUJpVkqAH2mEWnnLbQ
	 BhbMzD3w5rqtqxamu7i08XbrqlJg9CESAx47TKJ7n6QJyAqCL9qS0cDBpA5ePWNBlOQbR
	 afIiQEPbdmTiaHMYNLv84b7R+lJLbgn8NYdhN4lKbQ23yyMG5BboQOm0Iat5Bpy+ZEdQE
	 gdzkPqGUpAYuFfhhXqh7joPnFuthgsN8eagudqn6niIf5i8TLJ6lDrICrQN8rTq6P/UQj
	 NkScXq9yTPX4QRnJn9LaXkoYnu69irAfr3qgXFLMnl5I3mRAVSNVwNfkNA/Dwme+96A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0r2vFyJB2cPh0FNNAT3Fn5xZNsc3TwubieDoMnVAta8=;
	b=gFXxGxtC4TC4NgfFncu4hI7sM/P4ECSYQkphpYzNCTWQ+xoEn7wpwyjM7ena7Utdg+Kp
	 I464p9g/AsCmsnqJRy80E8LTYMPiD7KQsAAV3LEUpPETb2kKDRB9ygnqpQkii6cgQcQ+X
	 KAqi0QIoEmaQtMFlVsWeAORo+o7N4fUXppDJr7DMUWMzPylnHallk69/GRm2iAHkvh1HM
	 TjstSsmcz0l64IeAMkCIFProFmtB9na7p0BiTPsQsxtfq8VWPdDUqxzijjM1vp61l7tRv
	 xVqrHD9RYPncrXI9P6KoT3JKG6ilpwFu3+vac0dtpKSzLjmL9th0hAjC19q72gfvZ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSXImwKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB46F606A695
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSXImwKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A981F01562;
	Wed, 16 Dec 2026 20:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453264;
	bh=0r2vFyJB2cPh0FNNAT3Fn5xZNsc3TwubieDoMnVAta8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QSXImwKVzaNYJGCJwLP24Dlo/Vy26/sSjpqIAuAPQF0Q5OOCAgwedL9g++/KJLsL9
	 nri5sbRNcrNwDxYSYh6d+JlonFzUIIXHsC3uZ3uYnAMjirEb36jXIDmdnMfVxA7p3R
	 irCjbfbHR2iTmw4cM2Ld2123lF4iKxnFkWmxGYK+3AC2t0dJkWEJD/Zbm47UEr6mUi
	 SwqocjXi2nUsuJlAkuBBK+4DLgAR2/dZ+50WG+rrQ0twzO+Bkd35QNKU5WgjnxOLNP
	 VsDQGbyPbaxXvyCEqGfWKm9UjbCX1bpBJMKhN3uWA7CHdMu5Afo1U4X9XWYnU8qiUh
	 bbnMY9+zboQxg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sandeep Haemoon <sandeeph@loljews.com>,
	Eugene Markus <eugene@fiftyone-percent.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] net: ethernet: mtk_eth_soc: reset dma_addr for every RX
Date: Wed, 16 Dec 2026 15:34:22 -0500
Message-ID: <20261216203359.1716025-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121501-boasting-program-8917@gregkh>
References: <2026121501-boasting-program-8917@gregkh>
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

From: Sandeep Haemoon <sandeeph@loljews.com>

[ Upstream commit 62a62abea3150f4ada4bda942e5b520a3c54dad1 ]

mtk_poll_rx() keeps one dma_addr_t across the whole poll loop and only
refreshes it when a replacement buffer was mapped for the descriptor
being processed.  The paths that jump straight to release_desc (no
netdev for the source port, MTK_RESETTING set, or a refill allocation
failure) re-arm the descriptor with the buffer it still holds.  The
address written back must therefore come from the descriptor's own
rxd2, and the release path relies on dma_addr being DMA_MAPPING_ERROR
to select those bits.

The declaration was moved to function scope and initialised to
DMA_MAPPING_ERROR by commit e10a35abb3da ("net: ethernet: mtk_eth_soc:
fix uninitialized variable"), which also added the first check for
that sentinel on the release path.  The check was later replaced with
the FIELD_GET(rxd2) fallback below by commit 6e0490fc36cd ("net:
ethernet: mtk_eth_soc: fix SER panic with 4GB+ RAM").  Because the
sentinel is
only still true before the first successful mapping in a poll, that
fallback has only ever been taken before that point.  From the
second iteration on, the previous descriptor's high address bits are
combined with the current descriptor's low bits in rxd1.  With
MTK_36BIT_DMA and DRAM above 4 GiB the hardware then DMAs the next
frame into kernel memory the driver does not own, silently corrupting
it, and the driver passes the stale contents of the untouched buffer up
the stack.  mtk_rx_clean() unmaps the same mismatched address during a
SER, which is the panic that commit was fixing.

Eugene Markus reports that on an MT7988 board with 8 GiB of RAM,
misdirected frames corrupted page-cache and page-table pages.

Reset dma_addr to DMA_MAPPING_ERROR at the start of every iteration,
so a descriptor that is released without a new mapping keeps its own
address bits.

This change depends on the FIELD_GET(rxd2) fallback, so that commit or
its stable backport has to be present: on a tree without it the
release path would clear the high bits instead of preserving them.

Fixes: 2d75891ebc09 ("net: ethernet: mtk_eth_soc: support 36-bit DMA addressing on MT7988")
Cc: stable@vger.kernel.org
Reported-by: Eugene Markus <eugene@fiftyone-percent.net>
Link: https://lore.kernel.org/all/17e86b6f-25af-43fc-b0ca-a0eb982e6cf4@fiftyone-percent.net/
Tested-by: Eugene Markus <eugene@fiftyone-percent.net>
Signed-off-by: Sandeep Haemoon <sandeeph@loljews.com>
Link: https://patch.msgid.link/patch-d7f0fb2678768cc97f1e9fb7ff0a27b5@loljews.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Adjusted the context around the dma_addr declaration because mtk_poll_rx() lacks the adjacent ppe_idx declaration. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 379fc508549d9..78bdfd632689e 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2012,7 +2012,7 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 	u8 *data, *new_data;
 	struct mtk_rx_dma_v2 *rxd, trxd;
 	int done = 0, bytes = 0;
-	dma_addr_t dma_addr = DMA_MAPPING_ERROR;
+	dma_addr_t dma_addr;
 
 	while (done < budget) {
 		unsigned int pktlen, *rxdcsum;
@@ -2020,6 +2020,12 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 		u32 hash, reason;
 		int mac = 0;
 
+		/* The release paths below hand the descriptor back with the
+		 * buffer it still holds, so only overwrite its address when
+		 * a new buffer was actually mapped for it.
+		 */
+		dma_addr = DMA_MAPPING_ERROR;
+
 		ring = mtk_get_rx_ring(eth);
 		if (unlikely(!ring))
 			goto rx_done;
-- 
2.53.0

