Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366189;
	b=q+v48Ik92u9SoBfuBEaPsWSorAV8e+X/El85gvRq1IDpB4pSUyoXTOzCIZlIlh/YMGRb
	 T9C2gILsiqLd2WTeRJ5N8GJxDlA3iXgneT3UzDiF2jHVgbcQV1Jk9D3WOdcs986wi0CcZ
	 F6Rx9NWltc7yGvKTuv3kbbex9el0UZpBqrud96Bdpi3+YN0vLM+RAoAVMCT7D0lpmVCYq
	 1ZmMe9WaGsnCMzFFCEAbCuyY1LV7YjZp+TptGAykkaJ8pRer9zN4+ZEDTQfIHWBG49nsZ
	 o+3PO2LWpWTgx6pxABuVF5T1+v/ONsBGChqOZqSZzB7SLUCSCaykKUqhqeiaAMi6oig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366189;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q6Z3bNKqyEbrmAhoNetziFQgXrnUMBua6F+USmbDb80=;
	b=yQyOcSyHNsVxOPjtiwrMMHFRwWqAAUkb6PYNVhVMeSiHluuKARn34uDON2R30pMTvwJm
	 4Ze9fKD4JJE6VMP6JvJ1ASGB1hv8RgylLMZ4dD0rFBLyzWOC3kF/45aOa5A76qiW8ByHf
	 5H6mKUWAzuw841nI67UyXR/rKWj1V6o+svf8JMIoVG3lv1bza2E3mbzImv7qDzkGpl87D
	 dgFkvpy1Ou59k3eIWxCGfPqyBkTkqK/pPT6vDnFZhdix75F4Hex2g3iqhwTw1SRc2RPUT
	 WLxiff5shd4hmvAQD84m64eM5z7M2Xe5MM2vquzCMp3HLto8POsPnYEmWExIbhLQgNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=vHaFGHgy;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D748606A322;
	Fri,  4 Dec 2026 06:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D748606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=vHaFGHgy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=vHaFGHgymdx81XyQ5J4cZ+Ev9T/i9RGX9gK0N1APeqAt2az453eEL+2H8VGJ+bs3cqN8vetXJiyjW
	 0VncoSqNYHAaJE6tmlvRKo9hcfofRrzEmt2a20vyNUwsvQr/8GSEWfVD2ObKU5h8WpyLV/Si/be7NC
	 RvuwBBOUL+iDNNC0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b125f69445-6dd67;
	Fri, 04 Dec 2026 14:36:25 +0800 (CST)
X-RM-TRANSID:2ee36b125f69445-6dd67
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b125f67060-8d1f7;
	Fri, 04 Dec 2026 14:36:25 +0800 (CST)
X-RM-TRANSID:2ee76b125f67060-8d1f7
From: Hongyu Guo <guohongyu@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	Philo Lu <lulie@linux.alibaba.com>,
	stable@vger.kernel.org,
	13057616121@163.com
Subject: [PATCH] eea: do not credit TX completions without a matching descriptor
Date: Fri,  4 Dec 2026 14:28:55 +0800
Message-ID: <20261204062855.344139-1-guohongyu@cmss.chinamobile.com>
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

eea_clean_tx() credits num_free for every completion it takes off the
CQ, even when it maps to no in-flight descriptor: an id outside the
ring, or a meta whose data is NULL. num_free is the only transmit
throttle, so a device that emits or replays TX completions inflates
the credit count past the free descriptors: the queue never stops,
the free-meta list runs dry, and __eea_tx_desc_fill() dereferences
the NULL returned by eea_tx_meta_get().

Advance the CQ without crediting the ring for such completions, and
fail eea_tx_desc_fill() when no free meta is available, as the RX
path already does.

Fixes: aef5055e9764 ("eea: implement packet transmit logic")
Cc: stable@vger.kernel.org
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: Wen Gu <guwen@linux.alibaba.com>
Cc: Philo Lu <lulie@linux.alibaba.com>
Signed-off-by: Hongyu Guo <guohongyu@cmss.chinamobile.com>
---
 drivers/net/ethernet/alibaba/eea/eea_ring.c | 16 +++++++
 drivers/net/ethernet/alibaba/eea/eea_ring.h |  1 +
 drivers/net/ethernet/alibaba/eea/eea_tx.c   | 51 ++++++++++++++++++---
 3 files changed, 61 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/alibaba/eea/eea_ring.c b/drivers/net/ethernet/alibaba/eea/eea_ring.c
index fac7d4647ecb..d084c21b5408 100644
--- a/drivers/net/ethernet/alibaba/eea/eea_ring.c
+++ b/drivers/net/ethernet/alibaba/eea/eea_ring.c
@@ -123,6 +123,22 @@ void eea_ering_cq_ack_desc(struct eea_ring *ering, u32 num)
 	ering->num_free += num;
 }
 
+/* Advance the CQ for num completions that map to no in-flight
+ * descriptor, without returning those descriptor credits.
+ */
+void eea_ering_cq_skip_desc(struct eea_ring *ering, u32 num)
+{
+	struct eea_ring_cq *cq = &ering->cq;
+
+	cq->head += num;
+	cq->hw_idx += num;
+
+	if (unlikely(cq->head >= ering->num)) {
+		cq->head -= ering->num;
+		cq->phase ^= EEA_RING_DESC_F_CQ_PHASE;
+	}
+}
+
 /* notify */
 void eea_ering_kick(struct eea_ring *ering)
 {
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
index c9292bca1a8b..cd48f852a94c 100644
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
@@ -261,6 +267,8 @@ static struct eea_tx_meta *eea_tx_desc_fill(struct eea_net_tx *tx,
 
 	meta = __eea_tx_desc_fill(tx, head_meta, addr, len, length,
 				  last, data, flags, true);
+	if (!meta)
+		return NULL;
 
 	if (length > USHRT_MAX) {
 		if (!head_meta)
@@ -269,8 +277,24 @@ static struct eea_tx_meta *eea_tx_desc_fill(struct eea_net_tx *tx,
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
@@ -287,7 +311,8 @@ static int eea_tx_add_skb_frag(struct eea_net_tx *tx,
 	if (unlikely(dma_mapping_error(tx->dma_dev, addr)))
 		return -ENOMEM;
 
-	eea_tx_desc_fill(tx, head_meta, addr, len, is_last, NULL, 0);
+	if (!eea_tx_desc_fill(tx, head_meta, addr, len, is_last, NULL, 0))
+		return -ENOMEM;
 
 	return 0;
 }
@@ -332,6 +357,10 @@ static int eea_tx_post_skb(struct eea_net_tx *tx, struct sk_buff *skb)
 	flags = skb->ip_summed == CHECKSUM_PARTIAL ? EEA_DESC_F_DO_CSUM : 0;
 
 	meta = eea_tx_desc_fill(tx, NULL, addr, len, last, skb, flags);
+	if (!meta) {
+		err = -ENOMEM;
+		goto err_unmap;
+	}
 	meta->unmap_single = !!hlen;
 
 	err = eea_fill_desc_from_skb(skb, meta->desc);
@@ -360,6 +389,14 @@ static int eea_tx_post_skb(struct eea_net_tx *tx, struct sk_buff *skb)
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



