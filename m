Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563674;
	b=AB80zdTh8LIxhOAODpOSYTNF60aocBC0PGW4XClpAlBRMDq1Clw3r7obLPwxkNMlDHGI
	 udDdRAaiK70bgBBi9QMOMaNMWwOornoexcN9jaD+My2B/A90eST9zPhSOQwxAksfA+gt6
	 QU9vbMVEEgCun8rr0Rp1KHKUiEIt93O2hbRlG4b91DRGcnVjqOQeBEN6rQYjHzcRTAzjJ
	 LoXZ4IrH9Vdb7VCtm/gKAmafKUtqX+glblAnrO6eb9vKqYmIVAmIaKuSUOy5pVE2AFn21
	 7nUes7nV93kYsakBMGuwljCKnPxZtV2wt2heAPn+DoaZAbBkF4EU/4+OIQtD9W0gbPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jce8q6V0Ktc4zZAfh5hpqWqFHfp8ouzivOsAzl7hLp0=;
	b=xbIsej1c8yb8B0gx5WtgtBEDZaDPnj4b9Dk8u2b1VH6GupkdItYEjrcErdpk4lWP6XXp
	 ThbyM75TWRv35JvJ0pCfxQM46obER3pavvS2Xv75d6tWMM7WQjRl0M3kj8WWfVLtzR0Xz
	 TigJ7m0zvRrib9KdD3B6KafbupGvkTgnawpjYDF3Hwlx64TR/qXbFrFTuGfaipbB/V+jM
	 xOBiItpGobZdp+9l+PR+2ZzkxVJDb7t+VSHH6YMbYM+Fo4Reah52Lm4/ErMCP5Z24R/K2
	 aOfWvV8nukDfPyfvkvPOkx1vz+M/zLdIHls6FmLSDM+Xhyiy0grbmDArXzO1Ucd5nrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrwMRW1A;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325D8606A684
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 17:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325D8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrwMRW1A
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2510907a12.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563672; x=1799168472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jce8q6V0Ktc4zZAfh5hpqWqFHfp8ouzivOsAzl7hLp0=;
        b=zrwMRW1A1osemJrecz5Ui3Yb7gO/DmbSplOY6oMsmTuUeOs/Fh+pMsvpJ+DsTqzdoB
         hio49FGc30saUOSN9WeLWOuV06/7sgOw3WSklOc5/HR3LwaVjgi74z7jJ7jHc0AefdDQ
         heFUGkMfs6cwNUGEkXpod6r4UoIHUMmjEuJyFGiE2WcHGDbe4KjSQOzgg8LyOdcExLpL
         erzeZe1GYYJ4805zjkVP+UQsTI8Wob/Sd+j6ls43q+b2UgJv97Rz2RVowA/fIx+9weox
         9kjeQKccOpMPM9a2qVmHggOg/kRs1vWQzZnLKKIMiiBhSvqDiys0KLXaXw7IuUcxqgFm
         b1/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563672; x=1799168472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jce8q6V0Ktc4zZAfh5hpqWqFHfp8ouzivOsAzl7hLp0=;
        b=uSS/EFn+ur8gaV+doRPKJ6z96lwb7LxKE6DgpPgsU2MnPZrtNOvjhOEC58Z44JxmcG
         S+kcZV+G26Z8BTWakedcedhI84Wfi960YQdW+Rfm0qmAVL09mT4TnNGXDKW1agqY9154
         Is+mxxu4CSMyqDghUNyBjf4VAsmBrrX3Hs0at71LhCGwolf3xB/1P1pT+qYmLS2iKqwg
         CXDNUOvWUyqe40UTnUHgB4Zk7O9Z2fOHgw6CHOE8StAcZFOVJKzvqrLTq4/4fCd+9vhf
         jPNV7iLbMueT9n6vmu0Foc56ltYfTFmRCV8qvdhB/T8ADwp2PxA+e1NYrKw7Tac2ROge
         Jq3Q==
X-Forwarded-Encrypted: i=1; AL+hErEOhPXDRVCJL07SvzpQ3yJl0qudysJzUIL46yH5jTOnbA3Ih3kG6wbA4LOhNwnZqTuYUNP7AA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPKT2q/jNwK1SbUXqp+ZfR06PriBPZp2Qo6v5LRXTTJTAPD2ex
	1AG7TtMKVoYK8HctngIR0ZM5SH7uesFfAhfsKvobPNoZG2MVBBad0Y+W
X-Gm-Gg: AZFdTZdLi2Ab26bS0KLVg0E/sLRuZ6BPmS/5lZ16Pwy11hkeI1vjRiCJ5pcCdSLxML5
	7/GawYAhTr0OGVqT+9jdHGxRoXkS8XhO0pccGtQ3VXU/eCVOjKpsP6Xafys1kIlEtvJfRc3SPlI
	h5bS6SDhlgdYAe+lRXGo3+ZAatt2P08/MozKjrNcdLLEx87tUFwLrCrP45pF7i1r1Xru+3TKG04
	HB4lImFcpL+OC/ajOrK8l0RcsL4YfWxsh2X3X2F5VUdWr0reQkL8Z6NSPAZ8mPHnO1p5YfcXg+k
	VFUyjjZmbpqXj67+x+AqtqZsWf0cEpRn/0vz1kZET5WYdixXflAIRgGfWWf8u0HhHGulU0RgLG3
	f+F5sd0WeQH9ggRtD+iAbTAfisEXdZ2J/Q0g6lEZs+bjiZ1rDyeOWtdnZD5oyB8RntEZTZiaAeB
	dZBOHi8Vf8zqEeAG945Ho7Rh4UGe8turM3NLYTM47x48UR2Nv/dV85uXbSDlVnJGuzVUZd/gMX+
	54QiuDvGjO6WFS52bTpFB78vVTRAFce4GwPLJuyqfsdzvl5rYEXkNGYYUeG5XXHtwvVoKP4xRIn
	3VS23kMq/razYR5oo1KLBvlQlWMFeE4Oks2SZXAisiY7mgYfkgZDJWbrnrLRLwuBNCnqIxGDWd4
	8V5AfWfqVPJ6O
X-Received: by 2002:a05:6a20:7fa3:b0:42f:5df7:7088 with SMTP id adf61e73a8af0-430de1f1614mr22312315637.51.1798563672150;
        Tue, 29 Dec 2026 09:01:12 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:01:09 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] drm/virtio: stop the queues before deleting them on suspend
Date: Tue, 29 Dec 2026 22:30:47 +0530
Message-ID: <20261229170049.3268035-3-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229170049.3268035-1-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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

virtgpu_freeze() waits for the queues to drain and then deletes them, but
nothing keeps the queues empty. A completion which arrives during the wait
schedules the dequeue work, which can schedule obj_free_work, and releasing
an object queues a command. A worker can then use a virtqueue which is
being reset or deleted.

Stop each queue under its lock once it has drained, so that no command is
added afterwards, and after the device reset wait for the workers before
deleting the virtqueues. Reopen the queues on resume once the device is
ready. Stop the cursor queue first: at this point only the control queue is
still fed by workers, so no command is lost if the suspend is abandoned
because a queue does not drain.

Two users touch a virtqueue without the lock. A kick is sent after the lock
is dropped, so send it inside an RCU read-side section and wait for a grace
period before deleting the virtqueues. A caller waiting for free space can
wake after the virtqueue is gone, so check for space under the lock.

Found by code review. Not reproduced.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c   | 24 +++++--
 drivers/gpu/drm/virtio/virtgpu_drv.h   |  4 ++
 drivers/gpu/drm/virtio/virtgpu_plane.c |  4 +-
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 91 +++++++++++++++++++++++---
 4 files changed, 107 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index edd287e03e8..1b5ca5e3ce1 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -219,19 +219,32 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 
-	error = virtio_gpu_wait_queue(&vgdev->ctrlq, vgdev->ctrlq.vq->num_max);
+	error = virtio_gpu_stop_queue(&vgdev->cursorq);
 	if (error) {
-		DRM_ERROR("ctrlq wait failed: %d\n", error);
+		DRM_ERROR("cursorq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
-	error = virtio_gpu_wait_queue(&vgdev->cursorq, vgdev->cursorq.vq->num_max);
+	error = virtio_gpu_stop_queue(&vgdev->ctrlq);
 	if (error) {
-		DRM_ERROR("cursorq wait failed: %d\n", error);
+		DRM_ERROR("ctrlq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
 	virtio_reset_device(vdev);
+
+	/* Kicks are sent without the queue lock, wait for any still running. */
+	synchronize_rcu();
+
+	/*
+	 * The queues are stopped and the device cannot interrupt any more. Wait
+	 * for workers which may still be using a virtqueue before deleting
+	 * them, obj_free_work last as the ctrl dequeue work can schedule it.
+	 */
+	flush_work(&vgdev->ctrlq.dequeue_work);
+	flush_work(&vgdev->cursorq.dequeue_work);
+	flush_work(&vgdev->obj_free_work);
+
 	/* Commands must fail until virtgpu_restore() finds new ones. */
 	vgdev->ctrlq.vq = NULL;
 	vgdev->cursorq.vq = NULL;
@@ -240,6 +253,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	return 0;
 
 err_resume:
+	virtio_gpu_start_queue(&vgdev->cursorq);
 	virtgpu_hibernation_restore(vgdev);
 
 	drm_mode_config_helper_resume(dev);
@@ -267,6 +281,8 @@ static int virtgpu_restore(struct virtio_device *vdev)
 	}
 
 	virtio_device_ready(vdev);
+	virtio_gpu_start_queue(&vgdev->ctrlq);
+	virtio_gpu_start_queue(&vgdev->cursorq);
 
 	virtgpu_hibernation_restore(vgdev);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index 7ff4ba6de92..0d8120c7205 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -235,6 +235,8 @@ struct virtio_gpu_plane_state {
 struct virtio_gpu_queue {
 	struct virtqueue *vq;
 	spinlock_t qlock;
+	/* Set under qlock: the queue takes no more commands. */
+	bool stopped;
 	wait_queue_head_t ack_queue;
 	struct work_struct dequeue_work;
 	uint32_t seqno;
@@ -465,6 +467,8 @@ void virtio_gpu_dequeue_cursor_func(struct work_struct *work);
 void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev);
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev);
 int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem);
+int virtio_gpu_stop_queue(struct virtio_gpu_queue *vgvq);
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq);
 
 int
 virtio_gpu_cmd_resource_assign_uuid(struct virtio_gpu_device *vgdev,
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index ca6f9202fd4..60768f06f94 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -551,8 +551,8 @@ static void virtio_panic_flush(struct drm_plane *plane)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	struct drm_rect rect;
 
-	/* No virtqueues after a failed resume, queuing would only leak. */
-	if (!vgdev->ctrlq.vq)
+	/* No usable virtqueue, queuing would only leak. */
+	if (!vgdev->ctrlq.vq || vgdev->ctrlq.stopped)
 		return;
 
 	rect.x1 = 0;
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index 219fa859204..dca1d9826be 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -402,7 +402,7 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
-	if (!vq)
+	if (!vq || vgdev->ctrlq.stopped)
 		return -ENODEV;
 
 	if (vq->num_free < elemcnt)
@@ -433,6 +433,50 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * Wait for the queue to drain and, with nothing left in flight, stop it so that
+ * it can be deleted. Workers can queue commands until then.
+ */
+int virtio_gpu_stop_queue(struct virtio_gpu_queue *vgvq)
+{
+	int ret;
+
+	for (;;) {
+		ret = virtio_gpu_wait_queue(vgvq, vgvq->vq->num_max);
+		if (ret)
+			return ret;
+
+		spin_lock(&vgvq->qlock);
+		if (vgvq->vq->num_free == vgvq->vq->num_max)
+			break;
+		spin_unlock(&vgvq->qlock);
+	}
+	vgvq->stopped = true;
+	spin_unlock(&vgvq->qlock);
+
+	return 0;
+}
+
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq)
+{
+	spin_lock(&vgvq->qlock);
+	vgvq->stopped = false;
+	spin_unlock(&vgvq->qlock);
+}
+
+/* The virtqueue can be deleted and replaced while a caller sleeps. */
+static bool virtio_gpu_queue_has_room(struct virtio_gpu_queue *vgvq,
+				      unsigned int num_elem)
+{
+	bool ret;
+
+	spin_lock(&vgvq->qlock);
+	ret = vgvq->stopped || vgvq->vq->num_free >= num_elem;
+	spin_unlock(&vgvq->qlock);
+
+	return ret;
+}
+
 /*
  * A command which cannot be queued still has to give up its objects and
  * signal its fence, which would otherwise never happen.
@@ -466,10 +510,10 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     int outcnt,
 				     int incnt)
 {
-	struct virtqueue *vq = vgdev->ctrlq.vq;
+	struct virtqueue *vq;
 	int ret, idx;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vgdev->ctrlq.vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
@@ -480,11 +524,20 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 again:
 	spin_lock(&vgdev->ctrlq.qlock);
 
+	if (vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		drm_dev_exit(idx);
+		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
+		return -ENODEV;
+	}
+
+	vq = vgdev->ctrlq.vq;
 	if (vq->num_free < elemcnt) {
 		spin_unlock(&vgdev->ctrlq.qlock);
 		virtio_gpu_notify(vgdev);
 		wait_event(vgdev->ctrlq.ack_queue,
-			   vq->num_free >= elemcnt || vgdev->vqs_released);
+			   virtio_gpu_queue_has_room(&vgdev->ctrlq, elemcnt) ||
+			   vgdev->vqs_released);
 		/*
 		 * Set by virtio_gpu_release_vqs() to unblock
 		 * synchronize_srcu() wait in drm_dev_unplug().
@@ -621,18 +674,26 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
+	struct virtqueue *vq;
 	bool notify;
 
-	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
+	if (!atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
+	vq = vgdev->ctrlq.vq;
+	if (!vq || vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		return;
+	}
 	atomic_set(&vgdev->pending_commands, 0);
-	notify = virtqueue_kick_prepare(vgdev->ctrlq.vq);
+	notify = virtqueue_kick_prepare(vq);
+	rcu_read_lock();
 	spin_unlock(&vgdev->ctrlq.qlock);
 
 	if (notify)
-		virtqueue_notify(vgdev->ctrlq.vq);
+		virtqueue_notify(vq);
+	rcu_read_unlock();
 }
 
 static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
@@ -644,12 +705,12 @@ static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
 static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 				    struct virtio_gpu_vbuffer *vbuf)
 {
-	struct virtqueue *vq = vgdev->cursorq.vq;
+	struct virtqueue *vq;
 	struct scatterlist *sgs[1], ccmd;
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vgdev->cursorq.vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
@@ -660,11 +721,19 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 
 	spin_lock(&vgdev->cursorq.qlock);
 retry:
+	if (vgdev->cursorq.stopped) {
+		spin_unlock(&vgdev->cursorq.qlock);
+		free_vbuf(vgdev, vbuf);
+		drm_dev_exit(idx);
+		return;
+	}
+	vq = vgdev->cursorq.vq;
 	ret = virtqueue_add_sgs(vq, sgs, outcnt, 0, vbuf, GFP_ATOMIC);
 	if (ret == -ENOSPC) {
 		spin_unlock(&vgdev->cursorq.qlock);
 		wait_event(vgdev->cursorq.ack_queue,
-			   vq->num_free >= outcnt || vgdev->vqs_released);
+			   virtio_gpu_queue_has_room(&vgdev->cursorq, outcnt) ||
+			   vgdev->vqs_released);
 		/* See comment in virtio_gpu_queue_ctrl_sgs(). */
 		if (vgdev->vqs_released) {
 			free_vbuf(vgdev, vbuf);
@@ -682,10 +751,12 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 		notify = virtqueue_kick_prepare(vq);
 	}
 
+	rcu_read_lock();
 	spin_unlock(&vgdev->cursorq.qlock);
 
 	if (notify)
 		virtqueue_notify(vq);
+	rcu_read_unlock();
 
 	drm_dev_exit(idx);
 }
-- 
2.56.1

