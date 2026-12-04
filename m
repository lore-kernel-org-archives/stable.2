Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796366106;
	b=BjBVIcK3apAIPvJD8+TpgUOxklfISaIewGQBLOkEsOKlfj5wOvHq5LkaF4cGqFO6HBTo
	 muTI+xcB3DzZ0zMuy5X1W/AZgt1+vIhxSRNZ23CtaDxyNgE8nbbBkcMxfS4coEIgPyJYk
	 hw21ShX5DF4Vy6Jxvpm5VSTC8/anBkICE8cg3ogWoNE13m1T73lVWoATHD3uYyoBwPC8f
	 EXwuNh5yiotczggQNEaEJCkiWS9KrFQjD5+5WRpJbFZhYLNbCo8x1JfsSiMfkaVj1YKGh
	 BcBk0A8HorH5EuV1n6zSVollSE7KXFI2mRWuOGJWcUkHadiZj/AtyWvH44toHX70KLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366106;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mkgchy8nxYJ5ZJUPCKipEP5CHel76XuRtYN8zxJEQ0Y=;
	b=yrBEqeYThIAzBbLt1y7u7GxgBjEq9vOjQxLdV6XFJcQuTaO2QWJin9c6shPIu2p7a7z8
	 nRq7CfCPXDHzk4N8C5nlER+6UwIIM5HivoY73/jbp0v5MMs+ji/fdohhfbfyXZgVatGkt
	 zoBtAMLvJAT7zAnvXBEC41rDyTsHWnpPZUjE8VCiV1U7V91LAMPT4kG/UpguCtImgu+6q
	 TorS1ATgR34zkSxancBcczY9D7X4ZoC0sBTImR70sQovj39RiWkkxw/tO4WCzF8cTy64Z
	 Qs1GVXWdO+daVkvS1LwI7eKOs+/WCSVBFIyYbyZL0ChrbIhbtQexxSSplicoMHfmU9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuyKQ1Mg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDCC606A332;
	Fri,  4 Dec 2026 06:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuyKQ1Mg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366105;
	b=aDtfSVK4ydqULrtGTbLiig/jzarNrAAAijhveZn1hz/gU3n4bJol4/9KKxG3xtLjRZ3h
	 1WVtj/KqBzReMhF1GF9iQxH3Go/YuBMJygcV4BIq3wsQzGGXuWwW2hs/5HHa503IR+C/s
	 BqCv2Quzoz+pzkCzs+ity+zFS28tJbYR8wG9Uk0l8eIXY1LlgN3dBt6wMAe22pM3fOorp
	 LB8EQkBt4QsFK4C9RkDuDiIGecmz67bnoASHdt9bflV25DwXqz2CyvfuZBwM5IBDY/KLH
	 pUvhZkQAS46ThXPey44WbwwVyFi++AXobu/XUz0NHTfJegPRAJLDuoy03yLkLil8o8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366105;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mkgchy8nxYJ5ZJUPCKipEP5CHel76XuRtYN8zxJEQ0Y=;
	b=NHtZU365gAAK84uraw3sRl0OOS0cHbO5wailZQs5uW03eGFHn3KIojKFGhD0vKoWXrFO
	 mpXT/5l7g7tMpSeeBRlfJPN/eLZWq4lvZhFLRqTaMjyktKJy3LmnQYbO2xS7+pLvc9FPR
	 G9IQZ2izHThtwf1zd4ZJhi8+gxCeX2/Cge4CMwWdHVO96s6OHfLxsJ9smLtDP33uvpadT
	 SkvUQ+edWYJ1sgYBHLLXsEXFi183dqvZ3gc6Jg9noG4MY++dQzD/+OiifKCHFyZGHzbSJ
	 w3vLFB33UJ1U8oNkn+1DzqK6ZYTKU4XxU/zjfPsS8P9dR2ir+GP53EnDw8ibmzS4+oA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1AA531F000C2;
	Fri,  4 Dec 2026 06:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366105;
	bh=mkgchy8nxYJ5ZJUPCKipEP5CHel76XuRtYN8zxJEQ0Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TuyKQ1Mgt03wVeFw3j3hwnGYkuSLkqqzEuDTQl47z98kUKYPl1wUKlcoU2roOcyv3
	 cz2Pj7g6KBwqfu1eUzQS2A0kQaZvVHJl2l1F3rK2HyK1SNNYak36XYKgCa2lp06Zik
	 kIRAgc/e5ZpaMpjw1PYSqq1gIyWOlIIeamAZSCAIv7BVRIa6QD4qLrXDLavf4DqGkE
	 pz4VqXCFmCDby1quUL7y7jTmg4NS3goTttMZUGVPAxssL90B0Wtk0KvEX9JPNTWS4J
	 lUkZVv9zNFzMnimYZbQ+kqqmx7L4LBCzWqXzqmUznxEyxNg2kCoj2nXD51R8YmX12M
	 Za4EWsmpKt9yA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F5704D969;
	Fri,  4 Dec 2026 06:35:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:35:04 +0000
Subject: [PATCH v2 1/4] accel/rocket: Wait for in-flight jobs before
 releasing the file's BOs
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-rocket-fixes-v2-1-e9f9bb6f1304@gmail.com>
References: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
In-Reply-To: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366104; l=4244;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=lKKlWIKLclIq4gYcMwiG/6R6DHfnb2Z9/TmHv3N2/PM=;
 b=oSgNpKUal+eKrXHvdAn9/Uwgu75cRq0RpgGvpUBvz6LVezgBDDiYmlF5puhF+r7m9mgZiNkP3
 VwloLLqio2fCjwNibCNSKW3NvIRH5BcccFEyO+VuNWyQsp433kGHBmt
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

drm_release() drops the GEM handles before calling postclose, where the
scheduler entity is torn down. Jobs already on the NPU can use any BO of
the file by address, not only the ones they list, so a killed process
gets its BOs unmapped under a running job. The job then times out.

Tear the entity down from the release fop instead, and wait for the
file's last job to finish there.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 24 ++++++++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h |  2 ++
 drivers/accel/rocket/rocket_job.c | 14 ++++++++++++--
 3 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..e45b3c22b31e 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -3,6 +3,7 @@
 
 #include <drm/drm_accel.h>
 #include <drm/drm_drv.h>
+#include <drm/drm_file.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_ioctl.h>
 #include <drm/rocket_accel.h>
@@ -122,7 +123,6 @@ rocket_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct rocket_file_priv *rocket_priv = file->driver_priv;
 
-	rocket_job_close(rocket_priv);
 	rocket_vm_put(rocket_priv->vm);
 	kfree(rocket_priv);
 	module_put(THIS_MODULE);
@@ -138,7 +138,27 @@ static const struct drm_ioctl_desc rocket_drm_driver_ioctls[] = {
 	ROCKET_IOCTL(FINI_BO, fini_bo),
 };
 
-DEFINE_DRM_ACCEL_FOPS(rocket_accel_driver_fops);
+static int rocket_release(struct inode *inode, struct file *filp)
+{
+	struct drm_file *file = filp->private_data;
+
+	rocket_job_close(file->driver_priv);
+
+	return drm_release(inode, filp);
+}
+
+static const struct file_operations rocket_accel_driver_fops = {
+	.owner		= THIS_MODULE,
+	.open		= accel_open,
+	.release	= rocket_release,
+	.unlocked_ioctl	= drm_ioctl,
+	.compat_ioctl	= drm_compat_ioctl,
+	.poll		= drm_poll,
+	.read		= drm_read,
+	.llseek		= noop_llseek,
+	.mmap		= drm_gem_mmap,
+	.fop_flags	= FOP_UNSIGNED_OFFSET,
+};
 
 /*
  * Rocket driver version:
diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 7069ececffc4..f7a77ea98467 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -26,6 +26,8 @@ struct rocket_file_priv {
 
 	struct drm_gpu_scheduler **scheds;
 	struct drm_sched_entity sched_entity;
+
+	struct dma_fence *last_job_fence;
 };
 
 struct rocket_vm *rocket_vm_get(struct rocket_file_priv *rocket_priv);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a39e3..32926afb0144 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -210,7 +210,8 @@ static void rocket_attach_object_fences(struct drm_gem_object **bos,
 		dma_resv_add_fence(bos[i]->resv, fence, usage);
 }
 
-static int rocket_job_push(struct rocket_job *job)
+static int rocket_job_push(struct rocket_file_priv *file_priv,
+			   struct rocket_job *job)
 {
 	struct rocket_device *rdev = job->rdev;
 	struct drm_gem_object **bos;
@@ -246,6 +247,9 @@ static int rocket_job_push(struct rocket_job *job)
 
 		kref_get(&job->refcount); /* put by scheduler job completion */
 
+		dma_fence_put(file_priv->last_job_fence);
+		file_priv->last_job_fence = dma_fence_get(job->inference_done_fence);
+
 		drm_sched_entity_push_job(&job->base);
 	}
 
@@ -585,6 +589,12 @@ void rocket_job_close(struct rocket_file_priv *rocket_priv)
 	struct drm_sched_entity *entity = &rocket_priv->sched_entity;
 
 	drm_sched_entity_destroy(entity);
+
+	if (rocket_priv->last_job_fence) {
+		dma_fence_wait(rocket_priv->last_job_fence, false);
+		dma_fence_put(rocket_priv->last_job_fence);
+	}
+
 	kfree(rocket_priv->scheds);
 }
 
@@ -641,7 +651,7 @@ static int rocket_ioctl_submit_job(struct drm_device *dev, struct drm_file *file
 
 	rjob->out_bo_count = job->out_bo_handle_count;
 
-	ret = rocket_job_push(rjob);
+	ret = rocket_job_push(file_priv, rjob);
 	if (ret)
 		goto out_cleanup_job;
 

-- 
2.55.0


