Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613355;
	b=VjtLXympsDIuN+EfXREkPgYYOd5SmYWaA/XXlFWPdJImNugb/yYLvLVbr+Y2ZEhs1iwM
	 PY5cc2RfdUipJe9DTx0GbmvKxlk5AvJZp3Se8++e4UF589w+CfaX2251LIyK9ykYT6TUB
	 8/a4i+UJXsG1/v3SBcf8Bu9cCb757FXPYw/BL2QVXZDOl9JTZW7xHZOYTZe38rELb4ZV2
	 F8b7MeDsWRBgmLlWri8LMm9gTERmJc0O04Qj/oCsBGSVg/aOdmhlEHrgxZUkuAlLSRgZe
	 t7nXyrZ0x1sGxGmMNxzuOL2SFIzCOr3O9lq1lh8Hq4hX+ZcaJCkdzrrj/QZWAH+6tSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613355;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JW+syuREIBxYQr0rOPlml6nzjoA0LQgNMKnMPPxhDUs=;
	b=s1DH0vVzS9mDyNvteP1YrudSHyMgVCMIf0a6WXqw7M9V/2Mz6Us172b3zv8Elcq/MoQr
	 Lvb6cbihuTpbTmL4wCE8JV+ZcQAaHewpE342iYGnNDvW9PL/P5N4AK8CWoTV3W1/T19qZ
	 R0V3SbH5Q/l/jn4rx2W7sSrxxpORvFH4BbQcwA52RzLUDAvqO/9/FXJY1j0UnCccARUlN
	 CcIefMyoKc9Awp3cObQL+LQU9xPsxmjTXwCmkamDJgD5At9mlZIDTsBgyrI7yoEgCjl53
	 5D8bni8UTHH8ErSGNJn06eBXzeMzv73ycDGo/xAtebxdJ88rNIOmlt4b9J56Ri36w/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nD6rqZcN;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAD0A606A31D;
	Mon,  7 Dec 2026 03:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nD6rqZcN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=nD6rqZcNsZNk9NouqrykzS+3eefFNQiafckb/xSJcNjcxVc6H1oBZRjmmBu2mny06XhJu4smLTh5L
	 ZdtxCPZ+NR69Quf0crzxkqlcZYhdWacBsXIWVv7iUByj4K51tH9ryKLXZxAWS9jcZz1bThPfDv51Wf
	 FqANJ4eeADOFd5HU=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1624e6a13-f2b85;
	Mon, 07 Dec 2026 11:15:51 +0800 (CST)
X-RM-TRANSID:2ee26b1624e6a13-f2b85
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1624e6b00-ea668;
	Mon, 07 Dec 2026 11:15:51 +0800 (CST)
X-RM-TRANSID:2ee86b1624e6b00-ea668
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: xuanzhuo@linux.alibaba.com,
	guwen@linux.alibaba.com,
	lulie@linux.alibaba.com,
	13057616121@163.com,
	Hongyu Guo <guohongyu@cmss.chinamobile.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] eea: do not credit TX completions without a matching descriptor
Date: Mon,  7 Dec 2026 11:08:32 +0800
Message-ID: <20261207030832.363137-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

From: Hongyu Guo <guohongyu@cmss.chinamobile.com>

eea_clean_tx() credits num_free for every completion it takes off the
CQ, even when it maps to no in-flight descriptor: an id outside the
ring, or a meta whose data is NULL. num_free is the only transmit
throttle, so a device that emits such completions inflates the credit
count past the free descriptors: the queue never stops, the free-meta
list runs dry, and __eea_tx_desc_fill() dereferences the NULL returned
by eea_tx_meta_get().

Advance the CQ without crediting the ring for such completions, and
fail eea_tx_desc_fill() when no free meta is available, unmapping a
fragment whose descriptor was never taken.

Fixes: aef5055e9764 ("eea: implement packet transmit logic")
Cc: stable@vger.kernel.org
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: Wen Gu <guwen@linux.alibaba.com>
Cc: Philo Lu <lulie@linux.alibaba.com>
Signed-off-by: Hongyu Guo <guohongyu@cmss.chinamobile.com>
---
Changes since v1 (https://lore.kernel.org/netdev/20261204062855.344139-1-guohongyu@cmss.chinamobile.com/):

- eea_tx_desc_fill() now unmaps a fragment when it fails to take a
  descriptor for it. In v1 that mapping was leaked.
- The commit message no longer claims protection against replayed
  completions whose id was reused by a newer packet. The CQE carries
  no generation number, so eea_clean_tx() cannot distinguish such a
  replay from the new packet's own completion.
- eea_ering_cq_ack_desc() now calls eea_ering_cq_skip_desc() instead
  of duplicating the CQ advance.

 drivers/net/ethernet/alibaba/eea/eea_ring.c | 12 ++++-
 drivers/net/ethernet/alibaba/eea/eea_ring.h |  1 +
 drivers/net/ethernet/alibaba/eea/eea_tx.c   | 59 ++++++++++++++++++---
 3 files changed, 63 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/alibaba/eea/eea_ring.c b/drivers/net/ethernet/alibaba/eea/eea_ring.c
index fac7d4647ecb..d5b104df9928 100644
--- a/drivers/net/ethernet/alibaba/eea/eea_ring.c
+++ b/drivers/net/ethernet/alibaba/eea/eea_ring.c
@@ -107,8 +107,10 @@ void eea_ering_sq_cancel(struct eea_ring *ering)
 	ering->sq.shadow_num = 0;
 }
 
-/* cq api */
-void eea_ering_cq_ack_desc(struct eea_ring *ering, u32 num)
+/* Advance the CQ for num completions without returning those
+ * descriptor credits.
+ */
+void eea_ering_cq_skip_desc(struct eea_ring *ering, u32 num)
 {
 	struct eea_ring_cq *cq = &ering->cq;
 
@@ -119,6 +121,12 @@ void eea_ering_cq_ack_desc(struct eea_ring *ering, u32 num)
 		cq->head -= ering->num;
 		cq->phase ^= EEA_RING_DESC_F_CQ_PHASE;
 	}
+}
+
+/* cq api */
+void eea_ering_cq_ack_desc(struct eea_ring *ering, u32 num)
+{
+	eea_ering_cq_skip_desc(ering, num);
 
 	ering->num_free += num;
 }
diff --git a/drivers/net/ethernet/alibaba/eea/eea_ring.h b/drivers/net/ethernet/alibaba/eea/eea_ring.h
index a7ce465943a5..6e43d0179f6d 100644
--- a/drivers/net/ethernet/alibaba/eea/eea_ring.h
+++ b/drivers/net/ethernet/alibaba/eea/eea_ring.h
@@ -93,6 +93,7 @@ void eea_ering_sq_commit_desc(struct eea_ring *ering);
 void eea_ering_sq_cancel(struct eea_ring *ering);
 
 void eea_ering_cq_ack_desc(struct eea_ring *ering, u32 num);
+void eea_ering_cq_skip_desc(struct eea_ring *ering, u32 num);
 
 void eea_ering_irq_active(struct eea_ring *ering, struct eea_ring *tx_ering);
 void *eea_ering_cq_get_desc(const struct eea_ring *ering);
diff --git a/drivers/net/ethernet/alibaba/eea/eea_tx.c b/drivers/net/ethernet/alibaba/eea/eea_tx.c
index c9292bca1a8b..e00c53457649 100644
--- a/drivers/net/ethernet/alibaba/eea/eea_tx.c
+++ b/drivers/net/ethernet/alibaba/eea/eea_tx.c
@@ -117,7 +117,7 @@ static int eea_clean_tx(struct eea_net_tx *tx, int budget)
 			if (net_ratelimit())
 				netdev_err(tx->enet->netdev, "tx invalid id %d\n",
 					   id);
-			eea_ering_cq_ack_desc(tx->ering, 1);
+			eea_ering_cq_skip_desc(tx->ering, 1);
 			continue;
 		}
 
@@ -127,15 +127,19 @@ static int eea_clean_tx(struct eea_net_tx *tx, int budget)
 			eea_tx_meta_put_and_unmap(tx, meta);
 			eea_meta_free_xmit(tx, meta, budget, desc, &stats);
 			desc_n = meta->num;
+			eea_ering_cq_ack_desc(tx->ering, desc_n);
 		} else {
 			if (net_ratelimit())
 				netdev_err(tx->enet->netdev,
 					   "tx meta->data is null. id %d num: %d\n",
 					   meta->id, meta->num);
-			desc_n = 1;
+			/* Completion without a matching in-flight descriptor.
+			 * Drop it: do not return descriptor credits to the
+			 * ring, otherwise num_free grows past the number of
+			 * free descriptors and the queue never stops.
+			 */
+			eea_ering_cq_skip_desc(tx->ering, 1);
 		}
-
-		eea_ering_cq_ack_desc(tx->ering, desc_n);
 	}
 
 	if (stats.packets) {
@@ -214,6 +218,8 @@ static struct eea_tx_meta *__eea_tx_desc_fill(struct eea_net_tx *tx,
 	struct eea_tx_desc *desc;
 
 	meta = eea_tx_meta_get(tx);
+	if (!meta)
+		return NULL;
 
 	desc = eea_ering_sq_alloc_desc(tx->ering, meta->id, last, flags);
 	desc->addr = cpu_to_le64(addr);
@@ -261,6 +267,16 @@ static struct eea_tx_meta *eea_tx_desc_fill(struct eea_net_tx *tx,
 
 	meta = __eea_tx_desc_fill(tx, head_meta, addr, len, length,
 				  last, data, flags, true);
+	if (!meta) {
+		/* The head buffer is unmapped by the caller's error path.
+		 * A fragment was mapped by eea_tx_add_skb_frag() and no
+		 * meta is linked for it, so unmap it before failing.
+		 */
+		if (head_meta)
+			dma_unmap_page(tx->dma_dev, addr, length,
+				       DMA_TO_DEVICE);
+		return NULL;
+	}
 
 	if (length > USHRT_MAX) {
 		if (!head_meta)
@@ -269,8 +285,24 @@ static struct eea_tx_meta *eea_tx_desc_fill(struct eea_net_tx *tx,
 		addr += USHRT_MAX;
 		len = length - USHRT_MAX;
 
-		__eea_tx_desc_fill(tx, head_meta, addr, len, 0, is_last,
-				   NULL, 0, false);
+		if (!__eea_tx_desc_fill(tx, head_meta, addr, len, 0, is_last,
+					NULL, 0, false)) {
+			/* Drop the descriptor taken for the first half of
+			 * the buffer. For a chained fragment unmap its
+			 * mapping here; for a head buffer the caller
+			 * unmaps addr on its error path.
+			 */
+			if (head_meta != meta) {
+				head_meta->next = meta->next;
+				--head_meta->num;
+				dma_unmap_page(tx->dma_dev, meta->dma_addr,
+					       meta->dma_len, DMA_TO_DEVICE);
+			}
+			meta->data = NULL;
+			meta->next = tx->free;
+			tx->free = meta;
+			return NULL;
+		}
 	}
 
 	return meta;
@@ -287,7 +319,8 @@ static int eea_tx_add_skb_frag(struct eea_net_tx *tx,
 	if (unlikely(dma_mapping_error(tx->dma_dev, addr)))
 		return -ENOMEM;
 
-	eea_tx_desc_fill(tx, head_meta, addr, len, is_last, NULL, 0);
+	if (!eea_tx_desc_fill(tx, head_meta, addr, len, is_last, NULL, 0))
+		return -ENOMEM;
 
 	return 0;
 }
@@ -332,6 +365,10 @@ static int eea_tx_post_skb(struct eea_net_tx *tx, struct sk_buff *skb)
 	flags = skb->ip_summed == CHECKSUM_PARTIAL ? EEA_DESC_F_DO_CSUM : 0;
 
 	meta = eea_tx_desc_fill(tx, NULL, addr, len, last, skb, flags);
+	if (!meta) {
+		err = -ENOMEM;
+		goto err_unmap;
+	}
 	meta->unmap_single = !!hlen;
 
 	err = eea_fill_desc_from_skb(skb, meta->desc);
@@ -360,6 +397,14 @@ static int eea_tx_post_skb(struct eea_net_tx *tx, struct sk_buff *skb)
 	eea_tx_meta_put_and_unmap(tx, meta);
 	meta->data = NULL;
 	return err;
+
+err_unmap:
+	eea_ering_sq_cancel(tx->ering);
+	if (hlen)
+		dma_unmap_single(tx->dma_dev, addr, len, DMA_TO_DEVICE);
+	else
+		dma_unmap_page(tx->dma_dev, addr, len, DMA_TO_DEVICE);
+	return err;
 }
 
 static void eea_tx_kick(struct eea_net_tx *tx)
-- 
2.43.0



