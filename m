Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776550;
	b=a+0eDpFOFwEWdMyNm3W2Tn5OZ2oMSZIvvpHVMZVwBZlxdX033ZBvXTWlLPWrken/9da6
	 Q53a0yHtWz5CTseSBcwARLmHLt4vvM49z+wkkEPZCdpWNlXVlLJgvI7a/ClC0dsJ0ugGN
	 H+08p/8/ycfH7p1yQ6DEcdzvWBsL4/tED/qp7h2T8hpx2/w6pENauA9eq3+wywAiyCqG1
	 3IuBDa6Z7VVf2kVUWuHuh4CvPHsP8d9CzDHAFtkBmA6dUUCuMqgAwYrbspi7SNiseEM1w
	 Ap4iXTZRtbsDX0rklgcGe5Ovas9s5hzZmznmQZP0ZBr8RxjdNWYf3mTUcqXef0Ih4MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776550;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=JHiwlqi11NNbd8FY6rHE66Msnl97oZfNL3PEkX9LdPI=;
	b=lq1K7kY5w77AUWvzs5hRn1O2sTRTHL6UD8obQCPzw51rsZL8LDoy1ZkL99GQcO80Y/tH
	 DA7eFUKr+K4EoCOBlGZLNWcLe7bdeCXv+cho517Y0OhdtRFuH0GeofpNu+tyigxsgnHaX
	 GeZDoVUmMLu+Nur3jzRITxY+o5JmWrxxAb8kkk/HtUg3t2NBQ0z4T0j3LMND0ISNZMaWF
	 mazqzA0WikGlZpPaSj1m2o7eVkg3BH0E8npIRTljK6IX4W5q+1DI0nH17ANr623JepOvk
	 lKjZY8XKBGXZK63ABGi/Tj4/Wz1K7IQP4B9/9y41eTwH/E20ekPjoot8Pg9RM9Xff+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=ie0FG6Iy;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7389606A31A;
	Sun, 20 Dec 2026 14:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7389606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=ie0FG6Iy
Received: from PC-202605011814.localdomain (unknown [58.241.16.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7192a78fe;
	Sun, 20 Dec 2026 22:22:23 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Sebastian Reichel <sre@kernel.org>
Cc: Carlos Chinea <carlos.chinea@nokia.com>,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] hsi: omap_ssi: Fix omap_port->errqueue initialization, locking, and teardown
Date: Sun, 20 Dec 2026 23:22:23 +0900
Message-Id: <20261220142223.4193327-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa293d50f2c03a1kunm6f5d1790b68f4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGB8aVhlOSElISU5PHkNOHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJT0pVSk1VSE9ZV1kWGg8SFR0UWUFZT0tIVUpLSEpPSE
	xVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=ie0FG6IysWhPysUrz58bpx4BJ37W3cH/Yk4UrGt1NPgYj6Hb7W7qiVK9BuHAjyRaddadymmOEnTQKZxmhDisEqd6KA/rXjzlUOa1ug7IP/E2tgSV3/45A17xfwQy+d5tw8T2PHktT67mwtqh6fQUz4ZtOl/n4CxweK/GUPKso+k=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=JHiwlqi11NNbd8FY6rHE66Msnl97oZfNL3PEkX9LdPI=;
	h=date:mime-version:subject:message-id:from;

omap_port->errqueue and errqueue_work have several bugs on the DMA
timeout error path:

1. ssi_queues_init() initializes txqueue, rxqueue, and brkqueue, but
   never calls INIT_LIST_HEAD(&omap_port->errqueue), causing a NULL
   pointer dereference on the first DMA timeout.
2. In ssi_gdd_complete() (tasklet context), the message is dequeued
   under omap_port->lock, the lock is dropped, and the message is then
   added to omap_port->errqueue without holding any lock. In addition,
   for HSI_MSG_WRITE transfers, ssi_gdd_complete() retains a runtime PM
   reference for ssi_pio_complete(), which is leaked on the early return
   after a DMA timeout.
3. In ssi_process_errqueue() (workqueue context), omap_port->errqueue
   is traversed and mutated without omap_port->lock, and
   msg->complete(msg) is invoked before removing the entry from the
   list.
4. ssi_flush() and ssi_release() (via ssi_cleanup_queues()) neither
   flush omap_port->errqueue nor wait for an in-flight errqueue_work,
   allowing msg->complete(msg) to run after the client has flushed or
   released the port. Similarly, ssi_port_remove() cancels
   errqueue_work before unregistering clients and synchronizing against
   ssi_gdd_tasklet, and does not drain remaining errqueue messages.

Initialize omap_port->errqueue in ssi_queues_init(). In
ssi_gdd_complete(), move timed-out messages onto omap_port->errqueue
under omap_port->lock with list_move_tail() and drop the runtime PM
reference for write transfers. In ssi_process_errqueue(), splice
omap_port->errqueue onto a local list under
spin_lock_bh(&omap_port->lock) before detaching and completing each
message outside the lock. Flush omap_port->errqueue and call
flush_delayed_work(&omap_port->errqueue_work) outside omap_port->lock
in ssi_flush() and ssi_release(). Finally, in ssi_port_remove(),
unregister clients and synchronize against omap_ssi->gdd_tasklet before
canceling errqueue_work and flushing any remaining errqueue entries.

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no OMAP SSI hardware was
available). An LLM assisted with this patch.

Compile-tested only (ARCH=arm CONFIG_COMPILE_TEST + CONFIG_OMAP_SSI W=1
build of drivers/hsi/controllers/omap_ssi_core.o and omap_ssi_port.o
with Clang 21.1.8, zero warnings).

Fixes: 4e552310cdf0 ("HSI: omap_ssi: call msg->complete() from process context")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
Changes in v2:
- Flush omap_port->errqueue and call flush_delayed_work(&omap_port->errqueue_work)
  outside omap_port->lock in ssi_flush() and ssi_release() so no
  errqueue completion runs after client flush/release.
- Drop the write-DMA runtime PM reference in ssi_gdd_complete() on
  SSI_CSR_TOUR timeout.
- In ssi_port_remove(), unregister clients and synchronize against
  omap_ssi->gdd_tasklet before canceling errqueue_work and draining
  remaining errqueue entries.
- Update Fixes tag to 4e552310cdf0 ("HSI: omap_ssi: call msg->complete()
  from process context").
- Link to v1: https://lore.kernel.org/all/20261220134246.4173589-1-runyu.xiao@seu.edu.cn/

 drivers/hsi/controllers/omap_ssi_core.c |  6 +++---
 drivers/hsi/controllers/omap_ssi_port.c | 23 +++++++++++++++++++----
 2 files changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/hsi/controllers/omap_ssi_core.c b/drivers/hsi/controllers/omap_ssi_core.c
index d0269793d2628..8a78ce3c1a6b1 100644
--- a/drivers/hsi/controllers/omap_ssi_core.c
+++ b/drivers/hsi/controllers/omap_ssi_core.c
@@ -192,10 +192,10 @@ static void ssi_gdd_complete(struct hsi_controller *ssi, unsigned int lch)
 		msg->status = HSI_STATUS_ERROR;
 		msg->actual_len = 0;
 		spin_lock(&omap_port->lock);
-		list_del(&msg->link); /* Dequeue msg */
+		list_move_tail(&msg->link, &omap_port->errqueue);
 		spin_unlock(&omap_port->lock);
-
-		list_add_tail(&msg->link, &omap_port->errqueue);
+		if (dir == DMA_TO_DEVICE)
+			pm_runtime_put(omap_port->pdev);
 		schedule_delayed_work(&omap_port->errqueue_work, 0);
 		return;
 	}
diff --git a/drivers/hsi/controllers/omap_ssi_port.c b/drivers/hsi/controllers/omap_ssi_port.c
index a6d654be8c4a5..ea89666bd5abd 100644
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
 
@@ -560,11 +565,13 @@ static int ssi_flush(struct hsi_client *cl)
 		ssi_flush_queue(&omap_port->rxqueue[i], NULL);
 	}
 	ssi_flush_queue(&omap_port->brkqueue, NULL);
+	ssi_flush_queue(&omap_port->errqueue, NULL);
 
 	/* Resume SSI communication */
 	pinctrl_pm_select_default_state(omap_port->pdev);
 
 	spin_unlock_bh(&omap_port->lock);
+	flush_delayed_work(&omap_port->errqueue_work);
 	pm_runtime_put_autosuspend(omap_port->pdev);
 
 	return 0;
@@ -663,6 +670,7 @@ static void ssi_cleanup_queues(struct hsi_client *cl)
 	u32 tmp;
 
 	ssi_flush_queue(&omap_port->brkqueue, cl);
+	ssi_flush_queue(&omap_port->errqueue, cl);
 	if (list_empty(&omap_port->brkqueue))
 		status |= SSI_BREAKDETECTED;
 
@@ -779,6 +787,7 @@ static int ssi_release(struct hsi_client *cl)
 		WARN_ON(omap_port->wk_refcount != 0);
 	}
 	spin_unlock_bh(&omap_port->lock);
+	flush_delayed_work(&omap_port->errqueue_work);
 	pm_runtime_put_sync(omap_port->pdev);
 
 	return 0;
@@ -1062,6 +1071,7 @@ static void ssi_queues_init(struct omap_ssi_port *omap_port)
 		INIT_LIST_HEAD(&omap_port->rxqueue[ch]);
 	}
 	INIT_LIST_HEAD(&omap_port->brkqueue);
+	INIT_LIST_HEAD(&omap_port->errqueue);
 }
 
 static int ssi_port_get_iomem(struct platform_device *pd,
@@ -1216,10 +1226,15 @@ static void ssi_port_remove(struct platform_device *pd)
 	ssi_debug_remove_port(port);
 #endif
 
-	cancel_delayed_work_sync(&omap_port->errqueue_work);
-
 	hsi_port_unregister_clients(port);
 
+	tasklet_disable(&omap_ssi->gdd_tasklet);
+	tasklet_enable(&omap_ssi->gdd_tasklet);
+	cancel_delayed_work_sync(&omap_port->errqueue_work);
+	spin_lock_bh(&omap_port->lock);
+	ssi_flush_queue(&omap_port->errqueue, NULL);
+	spin_unlock_bh(&omap_port->lock);
+
 	port->async	= hsi_dummy_msg;
 	port->setup	= hsi_dummy_cl;
 	port->flush	= hsi_dummy_cl;
-- 
2.34.1

