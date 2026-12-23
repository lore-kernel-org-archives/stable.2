Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024972;
	b=BhmDbWzRhibY067kY8JGLad3j6wIEZNtLV/a0eI+U3e9EvipNr/2c8Y/Jay3mJFEWYwE
	 ELm/EO1tH2hvxPWYZDgCg1rnOrZGy/D5gNBTKiVLniHsas9i27QcNPd89TOmuoJlwnXUm
	 hJXX0KBfODqn+MN1bKlo7yd8TBuNyGo5nT7FEczK4/tlBlnyxZed/9KNSjiZW6r7REHTi
	 ixbBR8fE6x9ONcm9+p8fmrb9wppySlW8aWc7iNkwS+OZFb/C2xPDSNsLOXmLixoh4koHW
	 eK0Uo4wyHknSP70T5hcsbzMXP/yl6BCvoMzwZflyb9wFx0ZOuzM0KBNV4hfJN6Qvl3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sfnZhcz0mQj+p8FnqtyuUC03JykRTNWj5gDKtLwSE1Y=;
	b=JU3c79mspqb8AW/VwHZEq08zFjiscNPvYlzeL2SpsvUN5YSF553TOwBrCP+gMTerC1xg
	 7XzJTgHWZpWmqI4Q0Ff1hWu169SnpplOmL5UoKOl3ODVmdeV+zYGFle8ctvJq6+lIoh/d
	 KChqVVLSyZoWr2WJBoWvUnWAD8skkPgfbQ08ygOywYwcv35za3m5I1n1y7Qy6W1/fSKGQ
	 8q2ZAENy+dWU/nouEkbE4nNCxuZdJKLOGCh+WHgBfZ35XjkV1qr5OCuIiXClpgRPn6oNq
	 jWu6Ewq6kbTmq4MjckqXEg8/ABsrWr1PVmONOJSVDyEXgKpQx9+bNbaYKW6MYlNp8SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qnz9bzwl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA44606A31A;
	Wed, 23 Dec 2026 11:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qnz9bzwl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8E21F000D9;
	Wed, 23 Dec 2026 11:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024971;
	bh=sfnZhcz0mQj+p8FnqtyuUC03JykRTNWj5gDKtLwSE1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qnz9bzwln/rfXshhzMae/Ty1LQ3EqoZ5inXou5l3t6w+tWZUf97GNbODtGTwopUdK
	 WJJr0sHuOareya6uVZ5QS/2FCfgBLcSbSRzJVJwtDP16W5jc9FJbYv9KNQqh8iiuMZ
	 gDDv8vcP8/7CeBgSj7eLFj5398o8kXom2rF3we/MqdborDAUeYUETRRcWM5M5rcFLT
	 9LnIrY3I7EdUvK6Qp9W9q/sdTM4uhfM+yasOxs8jY0PkbZ0bRUilWgNQQzm58cmsHj
	 b60lW/7SOFf8qVZmiNG6KMB860pD+RKbsqEnlzDSKbC8VOOg5MwAuNZ/2gL4r9EYo7
	 fpiypYcrTRufg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 04/10] tee: qcomtee: Defer tee_device_register() until probe initialisation completes
Date: Wed, 23 Dec 2026 11:20:31 +0000
Message-ID: <20261223112206.439748-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223112206.439748-1-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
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

qcomtee_probe() registers qcomtee->teedev before allocating
qcomtee->wq, opening qcomtee->ctx, initialising
qcomtee->xa_local_objects, and querying the QTEE version.  If user
space opens the device during that window, ioctls can dereference the
uninitialised workqueue or xarray.

Register qcomtee->teedev only after all driver state is initialised.  On
registration failure (or device removal), mark the driver closing under
qcomtee->ctx_lock, close qcomtee->ctx, unregister qcomtee->teedev, and
destroy qcomtee->wq afterwards so any racing user-space open cannot
dereference a destroyed workqueue or freed async context.  Hold a
reference to qcomtee->ctx from each user-space context opened before
teardown begins and release it in qcomtee_release() before
tee_device_put().

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-3f8363f0-a31c-45d7-93bd-4688fa9eb7f1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Synchronise driver teardown against racing user opens with
   qcomtee->ctx_lock/closing, hold a refcount on qcomtee->ctx from each
   user context until qcomtee_release(), destroy qcomtee->wq after
   tee_device_unregister(), and add kernel-doc for the new fields
 - Drop Sumit Garg's v1 Reviewed-by following rework
 - Rebase onto latest linux-next

 drivers/tee/qcomtee/call.c    | 43 +++++++++++++++++++++++++++++------
 drivers/tee/qcomtee/qcomtee.h |  8 +++++++
 2 files changed, 44 insertions(+), 7 deletions(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index c891226fb626..6cf6ca2bf451 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -563,7 +563,9 @@ static int qcomtee_supp_send(struct tee_context *ctx, u32 errno, u32 num_params,
 
 static int qcomtee_open(struct tee_context *ctx)
 {
+	struct qcomtee *qcomtee = tee_get_drvdata(ctx->teedev);
 	struct qcomtee_context_data *ctxdata __free(kfree) = kzalloc_obj(*ctxdata);
+
 	if (!ctxdata)
 		return -ENOMEM;
 
@@ -583,6 +585,18 @@ static int qcomtee_open(struct tee_context *ctx)
 	if (!tee_device_get(ctx->teedev))
 		return -EINVAL;
 
+	spin_lock(&qcomtee->ctx_lock);
+	if (qcomtee->closing) {
+		spin_unlock(&qcomtee->ctx_lock);
+		tee_device_put(ctx->teedev);
+		return -ENODEV;
+	}
+	if (qcomtee->ctx) {
+		teedev_ctx_get(qcomtee->ctx);
+		ctxdata->async_ctx = qcomtee->ctx;
+	}
+	spin_unlock(&qcomtee->ctx_lock);
+
 	idr_init(&ctxdata->qtee_objects_idr);
 	mutex_init(&ctxdata->qtee_lock);
 	idr_init(&ctxdata->reqs_idr);
@@ -613,11 +627,15 @@ static void qcomtee_close_context(struct tee_context *ctx)
 static void qcomtee_release(struct tee_context *ctx)
 {
 	struct qcomtee_context_data *ctxdata = ctx->data;
+	struct tee_context *async_ctx = ctxdata->async_ctx;
 
 	idr_destroy(&ctxdata->qtee_objects_idr);
 	idr_destroy(&ctxdata->reqs_idr);
 	kfree(ctxdata);
 
+	if (async_ctx)
+		teedev_ctx_put(async_ctx);
+
 	/* There is nothing shared in this context with QTEE. */
 	tee_device_put(ctx->teedev);
 }
@@ -724,12 +742,9 @@ static int qcomtee_probe(struct platform_device *pdev)
 		goto err_pool_destroy;
 	}
 
+	spin_lock_init(&qcomtee->ctx_lock);
 	qcomtee->teedev = teedev;
 	qcomtee->pool = pool;
-	err = tee_device_register(qcomtee->teedev);
-	if (err)
-		goto err_unreg_teedev;
-
 	platform_set_drvdata(pdev, qcomtee);
 	/* Start async wq. */
 	async_wq = alloc_ordered_workqueue("qcomtee_wq", 0);
@@ -745,10 +760,12 @@ static int qcomtee_probe(struct platform_device *pdev)
 	if (IS_ERR(ctx)) {
 		err = PTR_ERR(ctx);
 
-		goto err_dest_wq;
+		goto err_unreg_teedev;
 	}
 
+	spin_lock(&qcomtee->ctx_lock);
 	qcomtee->ctx = ctx;
+	spin_unlock(&qcomtee->ctx_lock);
 	/* Init Object table. */
 	qcomtee->xa_last_id = 0;
 	xa_init_flags(&qcomtee->xa_local_objects, XA_FLAGS_ALLOC);
@@ -757,6 +774,10 @@ static int qcomtee_probe(struct platform_device *pdev)
 				      QCOMTEE_FEATURE_VER_OP_GET_QTEE_ID,
 				      &qcomtee->qtee_version);
 
+	err = tee_device_register(qcomtee->teedev);
+	if (err)
+		goto err_close_ctx;
+
 	pr_info("QTEE version %u.%u.%u\n",
 		QTEE_VERSION_GET_MAJOR(qcomtee->qtee_version),
 		QTEE_VERSION_GET_MINOR(qcomtee->qtee_version),
@@ -764,10 +785,15 @@ static int qcomtee_probe(struct platform_device *pdev)
 
 	return 0;
 
-err_dest_wq:
-	destroy_workqueue(qcomtee->wq);
+err_close_ctx:
+	spin_lock(&qcomtee->ctx_lock);
+	qcomtee->closing = true;
+	spin_unlock(&qcomtee->ctx_lock);
+	teedev_close_context(qcomtee->ctx);
 err_unreg_teedev:
 	tee_device_unregister(qcomtee->teedev);
+	if (qcomtee->wq)
+		destroy_workqueue(qcomtee->wq);
 err_pool_destroy:
 	tee_shm_pool_free(pool);
 err_free_qcomtee:
@@ -791,6 +817,9 @@ static void qcomtee_remove(struct platform_device *pdev)
 {
 	struct qcomtee *qcomtee = platform_get_drvdata(pdev);
 
+	spin_lock(&qcomtee->ctx_lock);
+	qcomtee->closing = true;
+	spin_unlock(&qcomtee->ctx_lock);
 	teedev_close_context(qcomtee->ctx);
 	/* Wait for RELEASE operations to be processed for QTEE objects. */
 	tee_device_unregister(qcomtee->teedev);
diff --git a/drivers/tee/qcomtee/qcomtee.h b/drivers/tee/qcomtee/qcomtee.h
index f39bf63fd1c2..61fb29b60473 100644
--- a/drivers/tee/qcomtee/qcomtee.h
+++ b/drivers/tee/qcomtee/qcomtee.h
@@ -7,6 +7,7 @@
 #define QCOMTEE_H
 
 #include <linux/kobject.h>
+#include <linux/spinlock.h>
 #include <linux/tee_core.h>
 
 #include "qcomtee_msg.h"
@@ -21,6 +22,8 @@
  * struct qcomtee - Main service struct.
  * @teedev: client device.
  * @pool: shared memory pool.
+ * @ctx_lock: spinlock protecting @ctx acquisition against teardown.
+ * @closing: true once driver teardown has started.
  * @ctx: driver private context.
  * @oic: context to use for the current driver invocation.
  * @wq: workqueue for QTEE async operations.
@@ -31,6 +34,9 @@
 struct qcomtee {
 	struct tee_device *teedev;
 	struct tee_shm_pool *pool;
+	/* Protects @ctx acquisition against teardown. */
+	spinlock_t ctx_lock;
+	bool closing;
 	struct tee_context *ctx;
 	struct qcomtee_object_invoke_ctx oic;
 	struct workqueue_struct *wq;
@@ -68,6 +74,7 @@ int qcomtee_object_do_invoke_internal(struct qcomtee_object_invoke_ctx *oic,
 
 /**
  * struct qcomtee_context_data - Clients' or supplicants' context.
+ * @async_ctx: reference to the driver private context for async operations.
  * @qtee_objects_idr: QTEE objects in this context.
  * @qtee_lock: mutex for @qtee_objects_idr.
  * @reqs_idr: requests in this context that hold ID.
@@ -77,6 +84,7 @@ int qcomtee_object_do_invoke_internal(struct qcomtee_object_invoke_ctx *oic,
  * @released: state of this context.
  */
 struct qcomtee_context_data {
+	struct tee_context *async_ctx;
 	struct idr qtee_objects_idr;
 	/* Synchronize access to @qtee_objects_idr. */
 	struct mutex qtee_lock;
-- 
2.98.0.rc2.307.g244b56dba8-goog

