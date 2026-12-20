Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774171;
	b=DrUFdfTbxsszRKmILZ49vsSaUzSYZl4lSe5IpYRKHUrCEPdv5gq9KT7DSvu+l65MMomf
	 m0lbyuUKkmM7qhrj+mFHgp2qpi8lP0PaTTDi+7aAGIukqNRGq6J4A/KLZalWWITjDhOBC
	 Z8Xdy95HSwPOW/s9j6OAuoFYlUpHmPIxOzQpHIcmwsPGIktoiTrwz1ZUx2A/Qb3F5pq9R
	 gxyN9ZrenJWJXVR29hTElSf2jIhZBvtZpWy2Pc/dbkRiNWCHk3SzcRCmwbzED5Gvrx+Bj
	 0qr/dJ125BoSJphe2oTP+5cCZ3iykWp8+KmkeSJwPeKpD6I/bpFSj7dzyraOhJiag2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774171;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=SDrwY3J363GrfYsKAbArn5lZk3xTO7bO1NbKz/y+UI8=;
	b=TTxu/VKstyrlwLHH/fUVCs9qwpUEqum4B9cqyAwfx05sYnmmLFi9ufdrkdEqFcci9AEa
	 9tEec/vIE/OtLcLTh7opqD6mKQHdssc5jT7y6I8p9RXRxgvGa7B2hakLDOZsbr7n8V3yW
	 9Mh6ZKGhXPrAJLbxSCPnNpx+cRx6JAPHcj3vcHg6lfeDyGzhqMlORq6ovRXSr550eRUSD
	 Ip8F4pOgiQdHEGcELwLTixcmtAoLtYf9FwFP8TVwKVIQggYXBX+VhqHdo0HvQKubziBf/
	 F3Z3SfYUySn2uIgAIR1F63dwUN/7pJqqKC0ksvDoQdis1Ey+WU+X712tdUsdLVmwCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b="GTKHHZV/";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8971606A684;
	Sun, 20 Dec 2026 13:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8971606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=GTKHHZV/
Received: from PC-202605011814.localdomain (unknown [221.228.238.82])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925edfb;
	Sun, 20 Dec 2026 21:42:46 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Sebastian Reichel <sre@kernel.org>
Cc: Carlos Chinea <carlos.chinea@nokia.com>,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] hsi: omap_ssi: Initialize and protect omap_port->errqueue
Date: Sun, 20 Dec 2026 22:42:46 +0900
Message-Id: <20261220134246.4173589-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa293b0cb5f03a1kunm7ea3d07fb4db3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGBpPVh1JHRlJQk4dHxgZQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUpVSUlDVUlIQ1VDSVlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=GTKHHZV/wN/bDjR7nFiVLgUIV+iLIkkMUO62iylnNz/Pf2g2ePjTGDgGFD587tV2CM1o5fOq3xM7Gyf6mQ0y4jRqPC21DtALm/1j3L/ovmQiezCGOEybUWTXlxTah8FvWQIRifmQCmWBHH4RdP0Oa83vXBMDnv4T9Rrv4A77YBQ=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=SDrwY3J363GrfYsKAbArn5lZk3xTO7bO1NbKz/y+UI8=;
	h=date:mime-version:subject:message-id:from;

omap_port->errqueue has three bugs on the DMA timeout error path:

1. ssi_queues_init() initializes txqueue, rxqueue, and brkqueue, but
   never calls INIT_LIST_HEAD(&omap_port->errqueue), causing a NULL
   pointer dereference on the first DMA timeout.
2. In ssi_gdd_complete() (tasklet context), the message is dequeued
   under omap_port->lock, the lock is dropped, and the message is then
   added to omap_port->errqueue without holding any lock.
3. In ssi_process_errqueue() (workqueue context), omap_port->errqueue
   is traversed and mutated without omap_port->lock, and
   msg->complete(msg) is invoked before removing the entry from the
   list.

Initialize omap_port->errqueue in ssi_queues_init(), move timed-out
messages onto omap_port->errqueue under omap_port->lock in
ssi_gdd_complete() using list_move_tail(), and splice
omap_port->errqueue onto a local list under
spin_lock_bh(&omap_port->lock) in ssi_process_errqueue() before
detaching and completing each message outside the lock.

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no OMAP SSI hardware was
available). An LLM assisted with this patch.

Compile-tested only (ARCH=arm CONFIG_COMPILE_TEST + CONFIG_OMAP_SSI W=1
build of drivers/hsi/controllers/omap_ssi_core.o and omap_ssi_port.o
with Clang 21.1.8, zero warnings).

Fixes: b209e047bc74 ("HSI: Introduce OMAP SSI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/hsi/controllers/omap_ssi_core.c |  4 +---
 drivers/hsi/controllers/omap_ssi_port.c | 10 ++++++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/hsi/controllers/omap_ssi_core.c b/drivers/hsi/controllers/omap_ssi_core.c
index d0269793d2628..e022c0c4c19e4 100644
--- a/drivers/hsi/controllers/omap_ssi_core.c
+++ b/drivers/hsi/controllers/omap_ssi_core.c
@@ -192,10 +192,8 @@ static void ssi_gdd_complete(struct hsi_controller *ssi, unsigned int lch)
 		msg->status = HSI_STATUS_ERROR;
 		msg->actual_len = 0;
 		spin_lock(&omap_port->lock);
-		list_del(&msg->link); /* Dequeue msg */
+		list_move_tail(&msg->link, &omap_port->errqueue);
 		spin_unlock(&omap_port->lock);
-
-		list_add_tail(&msg->link, &omap_port->errqueue);
 		schedule_delayed_work(&omap_port->errqueue_work, 0);
 		return;
 	}
diff --git a/drivers/hsi/controllers/omap_ssi_port.c b/drivers/hsi/controllers/omap_ssi_port.c
index a6d654be8c4a5..c75fe45337ef0 100644
--- a/drivers/hsi/controllers/omap_ssi_port.c
+++ b/drivers/hsi/controllers/omap_ssi_port.c
@@ -169,13 +169,18 @@ static void ssi_process_errqueue(struct work_struct *work)
 	struct omap_ssi_port *omap_port;
 	struct list_head *head, *tmp;
 	struct hsi_msg *msg;
+	LIST_HEAD(list);
 
 	omap_port = container_of(work, struct omap_ssi_port, errqueue_work.work);
 
-	list_for_each_safe(head, tmp, &omap_port->errqueue) {
+	spin_lock_bh(&omap_port->lock);
+	list_splice_tail_init(&omap_port->errqueue, &list);
+	spin_unlock_bh(&omap_port->lock);
+
+	list_for_each_safe(head, tmp, &list) {
 		msg = list_entry(head, struct hsi_msg, link);
-		msg->complete(msg);
 		list_del(head);
+		msg->complete(msg);
 	}
 }
 
@@ -1062,6 +1067,7 @@ static void ssi_queues_init(struct omap_ssi_port *omap_port)
 		INIT_LIST_HEAD(&omap_port->rxqueue[ch]);
 	}
 	INIT_LIST_HEAD(&omap_port->brkqueue);
+	INIT_LIST_HEAD(&omap_port->errqueue);
 }
 
 static int ssi_port_get_iomem(struct platform_device *pd,
-- 
2.34.1

