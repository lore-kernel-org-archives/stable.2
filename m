Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388616;
	b=Q9In6ZQrgTtvjIejBI7WWzvcZSf4DkwRpOT/2UxvCn2EkznB9EmQyCIaq67c1s7+IX6S
	 5XvlbtGXhd2XQ/ylRDAdj4ra2Cp69kpqhR0XTPyxzXBEqlx0HRYpV+0ScLK2l9VFlXBwP
	 qgnCAZP75uUv+8BCOpjCIJYauIyq9vozm8phNKeBGqbeYj/W7sATJiDsoVzJqvzlO56Z9
	 yrLFdmZe/ROGSR4YH3n+zrYyH0YKSqZ/E+sCsGU9+CqlG+pzEleQ8Vg7K9D8392EC/W6Q
	 dl21ZFDg3P6o7r7o7Vq4vEeBMf1rSrjrP0jnf0qV+IDMpkQhbnraskjUqnizIBT5j7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388616;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4zzV8dly0Awn76xo6Mto7ihMuCPipfHtQo9B3Iif7a0=;
	b=ztkUlaTgjvTPG44DzYLasLUHU5CjmF88q983IEdkM9b+WX9YqsRIMwYWpHwI1Qn5XfwD
	 4PR/aSUaz29GBpDeRZ6JXk72rixKgwxCh36wmvM/A5rnwuJJuAHxKs/I1mn0N+DFr5f6P
	 AlUA0NPTZsPjTWkeNbAExlQ6JY6XZXIzFAQ00ZJS+7dmcZMFUgltTyXagGzoO9AvLM3iV
	 ovknGHXJTel9LWU9FoYJzAWlM/ZQYorWbRfhnDe6+YkRNcqbomg/xwAXOQ/XHbqxx/lMk
	 +NcYPDA5VamEE6dLtuHksd5n7UZgAKaNh9VmYbxTSo1qzEmrunfdOYBGjSoIEeGAh/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Bdy0cajb;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAE5D606A68E;
	Wed, 16 Dec 2026 02:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE5D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Bdy0cajb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Bdy0cajbG8rnEf9u4UxhXXMRlZlg7lJ+8woza4VIEG6tTnbod/pneMnHLtRHYcPaU+5GFxBLvSD9A
	 v9z3A8MxbK0iYozomYnw8l1EliuPYc+pLSNa3KxpsJ8j0JkU/ACOEd1z8xarzvNEKE2AEXLUHJ4clp
	 4eAyrG1IB3C5oeEc=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b21f937416-e9193;
	Wed, 16 Dec 2026 10:36:41 +0800 (CST)
X-RM-TRANSID:2ee16b21f937416-e9193
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b21f938769-76018;
	Wed, 16 Dec 2026 10:36:41 +0800 (CST)
X-RM-TRANSID:2ee66b21f938769-76018
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: xuanzhuo@linux.alibaba.com,
	guwen@linux.alibaba.com,
	lulie@linux.alibaba.com,
	13057616121@163.com,
	Hongyu Guo <guohongyu@cmss.chinamobile.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] eea: do not credit TX completions without a matching descriptor
Date: Wed, 16 Dec 2026 10:29:18 +0800
Message-ID: <20261216022918.36188-1-guohongyu@cmss.chinamobile.com>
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

Advance the CQ without crediting the ring for such completions.

Fixes: aef5055e9764 ("eea: implement packet transmit logic")
Cc: stable@vger.kernel.org
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: Wen Gu <guwen@linux.alibaba.com>
Cc: Philo Lu <lulie@linux.alibaba.com>
Signed-off-by: Hongyu Guo <guohongyu@cmss.chinamobile.com>
---
Changes since v2 (https://lore.kernel.org/netdev/20261207030832.363137-1-guohongyu@cmss.chinamobile.com/):

- Drop the eea_tx_meta_get() allocation checks and their error
  paths in the transmit path, as requested by Simon Horman. The
  skip keeps num_free from growing past the free descriptors,
  and the CQ-advance logic and the skip in eea_clean_tx() are
  unchanged.

 drivers/net/ethernet/alibaba/eea/eea_ring.c | 12 ++++++++++--
 drivers/net/ethernet/alibaba/eea/eea_ring.h |  1 +
 drivers/net/ethernet/alibaba/eea/eea_tx.c   | 12 ++++++++----
 3 files changed, 19 insertions(+), 6 deletions(-)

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
index c9292bca1a8b..0a42760be13b 100644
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
-- 
2.43.0



