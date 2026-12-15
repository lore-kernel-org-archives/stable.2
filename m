Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355660;
	b=l6yFPCLkgRD1R9sZ4jC1mIpcXI9SvPOBv9KrvH0I+GKhtbfIdVEKOxrYm7/LIWxqL3Zs
	 mWAimqI7bgXnexkaFkdLNBaC6te9iJinnSiUPMsljygDU64Zh2sLgOXC29j1yNq7EVowe
	 gtORZigG2dJzV3XB3MQhsSVfA7sFMVu7TG+VuAyJxXBTB7F99Xn0D613lG1KXnFqeGnRy
	 g91gzED7EV36d5AQCeCwCI/GcLkyOL9RklCe4441dg3sY3wyUkdbmdXlTrhtbIvXtaPbA
	 /9cxMeZTvJlAYFTA/6XhKL/icnYf93D80fu+t8Pim9VModhMmvANUFF37pU3ZXyKEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355660;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=utfC7BkJCru2ra501K4++qoG9OhegYImofMZxPZl26c=;
	b=X3O6v1ocv1/3OaFYBtFBH8QQe3lnxFQnA7kAOinx+HBjARF21aK8AE4f04ZSL68GCTr5
	 VQckLy3pvNDni5FehgEDOE34+yR0OA/JXKuWTfRPEQEYSeAfhmZSLGz6f5ElKcPg0eMx7
	 nzwSespWcUC/0TKdVheiCGkns55m/SYudL30PM8z8P/UK/PqgZIRiuVCRLhJjWPhTr7YB
	 9FXFF+l61Sqzik5knThfdRxNy7Pl1chSqBhY3fTwgu5Ex7ELhCo9GzgmWkBdYc9amlPuD
	 kxKmx9dHJJYA2aW0y7XF+AcGcc10dCebTZ0xCv+lYBL0xjFVJnIDsoVed8A/bqYKv7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wGUWYe8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3765A606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wGUWYe8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526361F00936;
	Tue, 15 Dec 2026 17:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355659;
	bh=utfC7BkJCru2ra501K4++qoG9OhegYImofMZxPZl26c=;
	h=Subject:To:Cc:From:Date;
	b=wGUWYe8/0iHODwffjFnW8diQQTX1HmqW+CSAag9OWw+sg1tjqH0PBAsSS/eIfV8rS
	 zgyiJgKnLP0B0Qq5wgxD1VF6j63OjPB3ZYZXiEmy3lttjO/Umy6JuZBSa/e1jb9n+l
	 0AHGBDXBf+ZZvyKT2Y26p0JEVSO1oc+PAGdfCpAU=
Subject: FAILED: patch "[PATCH] net: ethernet: mtk_eth_soc: reset dma_addr for every RX" failed to apply to 6.6-stable tree
To: sandeeph@loljews.com,eugene@fiftyone-percent.net,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:20:01 +0100
Message-ID: <2026121501-boasting-program-8917@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 62a62abea3150f4ada4bda942e5b520a3c54dad1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121501-boasting-program-8917@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 62a62abea3150f4ada4bda942e5b520a3c54dad1 Mon Sep 17 00:00:00 2001
From: Sandeep Haemoon <sandeeph@loljews.com>
Date: Tue, 1 Dec 2026 01:16:10 +0200
Subject: [PATCH] net: ethernet: mtk_eth_soc: reset dma_addr for every RX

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

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe094..6c8b039fad41 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2210,7 +2210,7 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 	u8 *data, *new_data;
 	struct mtk_rx_dma_v2 *rxd, trxd;
 	int done = 0, bytes = 0;
-	dma_addr_t dma_addr = DMA_MAPPING_ERROR;
+	dma_addr_t dma_addr;
 	int ppe_idx = 0;
 
 	while (done < budget) {
@@ -2219,6 +2219,12 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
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

