Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533919;
	b=Z9u3fcRAUeYtBZ9e7cPcKcyJ8STSvdG2GVZtrFH4pIeBmft7JcOm/fZNJzW0mvOwqa8k
	 QaOkmUq3Z/VWz7eziNfje9yM7UhW/OIMMyCN/+iw031ee1gA8AwpsKTex0MvHp1d1XLHo
	 1EGFdtOj1GKZx9nj5fI9vcW6iCDyyjkn7zLl5mpiuWE4jljx8dA4Fk4rcpMzydK0FO1E4
	 MsTir5JPvhDh8CZ7baCLXOhs9PdxNqNjcawFB7ZDVaDupS/pmgvD+jZpU2z4m4n0XE17c
	 fOLudO7gHhdaoyGtcHR0pPOLvetCUgCQXjS3ZHo47a7mZfCbuM/myUgo/eXR6dIwRjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BhKBrToThTOc62I5I6VJkplmqPWga9MYPU33ALV1N/Q=;
	b=VCp9z2ZZ2Lhiffku2ztR8vZ9BoqAd4w4VJk2TavdpCrnq1YM53TYTsFGanZ+uomnCi8S
	 /zgT6P7ruq51gJ3Oyv0lzvhCZtfgFq44VJniik3ZQw6jfQ3brNkP/v9kWAVxBZ70kkEk7
	 8o3zpiUQUSSenMjeAXu/wMdI9UdK9ZoEC/ov7XpSvRaKvPqi8B/2mG112O/wiv+yiRxb1
	 6r2+fLJrSiZUVYPUNSrF8liPZNTvEPWjveVf5b3SNSr0jx0qRj4wvCo46yBfk/u1EclUa
	 WXuiVKp2zvlEriOUKlIqfUY88cfUzax6kndtO1QZY3bGCphgFSk4VoddE8Kt7bZytDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQjoayZb;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EA9606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EA9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQjoayZb
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b7839816d1so7921170c88.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533918; x=1799138718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhKBrToThTOc62I5I6VJkplmqPWga9MYPU33ALV1N/Q=;
        b=jQjoayZbhOcbnK+843v+90G0PzCsIEY1xZGLZ1tVRabg6EEdMpq4wy8incAGrA386u
         l7v36GpNtJcwMkpC7dre12jpT8jOWs+Qwh30SQi1X/LmIOwGavSJhODKthjcLjG9CWsU
         qlgu+8hiKCFx7fpUxUSM8o76O6FGCTTUZYZTi2P9z3WAvy1nVdeplqVG1+lnivDH4mRb
         CbBWGk0pFzGg37fsmfAf9u5GxDrKauze+aalz6H1amYdo75mEVhdSZPRyMzFfpQsHLYD
         e5PJ4n4fzRmlbNNzuL/WcclxJBx+Uk985tFjjRoTwWk0yXTy4AWHlWdIJ84jlgO4ch7z
         5pgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533918; x=1799138718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BhKBrToThTOc62I5I6VJkplmqPWga9MYPU33ALV1N/Q=;
        b=2sGUigvM19J+2pzFmFYtKaZjEmX82K7zo2GiLUpiqBxyGQSxik5s7Qi7B1ItBsd+NL
         gsQB/TAoYWd/csTZv93YoZhO6koovdeiq+2JDvGtc+HsLK8MSO0gnul3i/UvKjeV6GFP
         UBmeSFhmWCEUcNcfCdjP+VZyMyXE9NoeN93+vf8s1wviFly+xYEf+Dwm1s7XXUEezbkW
         yuivwVheUPlaA5EG9M8lfWDEiJpnCvbzctHKebo1XFQpiJLxHP6672z0bg1UfwUlQBSA
         TSSi03b/IO7usE4pLh5LEHqNOUDpaBPj3ZRL4Zu3+OMrJwTSNvTXPDSX71Q+jCUMilDM
         Zagw==
X-Forwarded-Encrypted: i=1; AL+hErHnxDFDO5JLRXlNGG7gyUeOCkXRAE69cWJMQvbMQe63U+QRxTUnu4QkHfYdfX7jrG3d7n9j28k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsCprzcDtKaOGEYWi+zu6E+DPkAHlg1Q6A3LUmblHWnIsruj+8
	d4x7Wqu3s72Ba7w6lAFdReBQHAsuy9SpQwOl/Nf5APh9NxtbHxOb8Ft/
X-Gm-Gg: AZFdTZfxE9o4QCYg+dGipqjXIQtKDa2IYoKgj5U7nKiH1j9FAIl7IBboBB/HgwFLSDo
	OjtlsCKWHRijTV5nCtejrEg2A2HEXYvSDfEhqhQOeosQZJ68zK1se4S73bn2c3hQYCtTdlqq6R4
	EqqgMFZ7JRHntfxrOZ5d8nGrc6oUmd/WuwFqZWWzRA7G3PSSpMVsKzashhZKBiox0fRov0+s8Uo
	vL0rDYkclK0Qi8W5hHbe/sDM54gjFGRbWqLV/TyN5RjKaUAR4mvDwOdoSpQHkOUqFFo25owbGEw
	KvjKo6qzB/6a8kPDK2WbhU3R1qrL3uMva2oyo1mC5FnEIREBzNVD++hD0ixhRuqVJ/uAyqCXcvG
	OPExdTxHrNxX9Xbt/KwNhmeGJ2qpGZ6xDIKmGolIk5jPSHyhCDYwwOZVNYrSnXmTWzR+H/vnaQA
	U6JYvUS3Vuv7W7noZavYcjPDtklCri/qf40I+l8SDuL+PfFp/TvFJehJHveLq8xodJ2PkeK2rtZ
	1AGCkX92I4dD9eNYjmZH3XazEFQzC6l3gckkMVM/SNngtpXt9tkBmuAreCFpptrStvwQ1f2iA0x
	HNP5LwwtIKNuPoKVQRYKYGt6FsSWaIhrqrsK00+7/328pd3cbu+Hc1opPKr0AyVkTCm16SxrtTC
	aCFAXmuUe+TdXZoQa0kZcPpNXqb3hQm7KHg==
X-Received: by 2002:a05:701a:8152:10b0:1b7:7bb5:2d6 with SMTP id a92af1059eb24-1c9b373473emr24973587c88.3.1798533917775;
        Tue, 29 Dec 2026 00:45:17 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm89018870c88.7.2026.12.29.00.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:45:17 -0800 (PST)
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
Subject: [PATCH v2] drm/virtio: don't use freed virtqueues after a failed resume
Date: Tue, 29 Dec 2026 14:15:09 +0530
Message-ID: <20261229084509.2891465-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229080949.2868013-1-wahidzk0091@gmail.com>
References: <20261229080949.2868013-1-wahidzk0091@gmail.com>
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

virtgpu_freeze() deletes the virtqueues but keeps ctrlq.vq and cursorq.vq,
and virtgpu_restore() replaces them only when virtio_gpu_find_vqs()
succeeds. If it fails, or if the virtio core fails the resume before
calling it, the driver stays bound and the render node stays usable, so
the next command is added to a freed virtqueue. An ioctl from an
unprivileged client of the render node does that:

  BUG: KASAN: slab-use-after-free in virtio_gpu_queue_fenced_ctrl_buffer+0x1146/0x13e0
  Call Trace:
   virtio_gpu_queue_fenced_ctrl_buffer+0x1146/0x13e0
   virtio_gpu_cmd_create_resource+0x326/0x420
   virtio_gpu_object_create+0x883/0xa10
   virtio_gpu_resource_create_ioctl+0x431/0x9e0
   drm_ioctl_kernel+0x1e8/0x3d0
   drm_ioctl+0x5f7/0xbc0

Unbinding the driver afterwards hits a BUG_ON() in
virtqueue_detach_unused_buf().

Clear the pointers when the virtqueues are deleted. Commands are then
dropped as they are once the device is unplugged, a second suspend returns
early, and deinit leaves the virtqueues alone. A later resume which
succeeds sets the pointers again. virtio_gpu_resource_create_ioctl() queues
without notifying, so the notify functions check the pointer too.

A dropped command never released the objects it carried. That happens on
unplug too, but now userspace can reach it, so release them. Without this,
unbinding after such a later resume warns "Memory manager not clean during
takedown".

Reproduced with KASAN in QEMU: suspend with pm_test=devices and use
failslab to fail the allocations under virtio_gpu_find_vqs(). With this
patch there are no reports after the failed resume, on unbind, or when a
second suspend and resume brings the device back. Suspend without the
fault still works, on virtio-gpu and virtio-gpu-gl.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2, all from the Sashiko review:
- Release the objects of a dropped command directly. v1 scheduled
  obj_free_work, which on unplug could be after virtio_gpu_deinit() had
  flushed it, and then run on a freed vgdev.
- Check the pointer in virtio_gpu_notify() and virtio_gpu_panic_notify().
- Clear the pointers before del_vqs(). This narrows, but does not close,
  the window against a reader which does not hold the queue lock. That
  window was there before this patch.

Also tested with a client which keeps its fd and a buffer open across the
failed resume, closing before or after unbind. Closing after unbind warns
on the destroyed obj_restore_lock, with or without this patch.

Not covered: after a failed resume the ioctls still run and their commands
are dropped, so a client waiting on a fence or a blob map from a dropped
command can hang. This patch only closes the use after free. Should
restore() also stop userspace, for example with drm_dev_unplug()? That would
not help when the virtio core fails the resume before calling restore().

 drivers/gpu/drm/virtio/virtgpu_drv.c |  7 ++++++
 drivers/gpu/drm/virtio/virtgpu_kms.c |  7 ++++--
 drivers/gpu/drm/virtio/virtgpu_vq.c  | 32 +++++++++++++++++++---------
 3 files changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff..5a1d7dcde76 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -199,6 +199,10 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	int error;
 
+	/* A failed resume left nothing to suspend and no virtqueues. */
+	if (!vgdev->ctrlq.vq)
+		return 0;
+
 	error = drm_mode_config_helper_suspend(dev);
 	if (error) {
 		DRM_ERROR("suspend error: %d\n", error);
@@ -226,6 +230,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	}
 
 	virtio_reset_device(vdev);
+	/* Commands must fail until virtgpu_restore() finds new ones. */
+	vgdev->ctrlq.vq = NULL;
+	vgdev->cursorq.vq = NULL;
 	vdev->config->del_vqs(vdev);
 
 	return 0;
diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf46a2..368b45779d0 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -352,8 +352,11 @@ void virtio_gpu_deinit(struct drm_device *dev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 	virtio_reset_device(vgdev->vdev);
-	virtio_gpu_reclaim_vbufs(vgdev);
-	vgdev->vdev->config->del_vqs(vgdev->vdev);
+	/* There are no virtqueues left after a failed resume. */
+	if (vgdev->ctrlq.vq) {
+		virtio_gpu_reclaim_vbufs(vgdev);
+		vgdev->vdev->config->del_vqs(vgdev->vdev);
+	}
 	mutex_destroy(&vgdev->obj_restore_lock);
 }
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index d99fb9e326e..1f43358f4a6 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -397,6 +397,9 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
+	if (!vq)
+		return -ENODEV;
+
 	if (vq->num_free < elemcnt)
 		return -ENOMEM;
 
@@ -425,6 +428,19 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/* A command which cannot be queued still has to give up its objects. */
+static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_vbuffer *vbuf,
+				 struct virtio_gpu_fence *fence)
+{
+	if (vbuf->objs) {
+		if (fence)
+			virtio_gpu_array_unlock_resv(vbuf->objs);
+		virtio_gpu_array_put_free(vbuf->objs);
+	}
+	free_vbuf(vgdev, vbuf);
+}
+
 static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     struct virtio_gpu_vbuffer *vbuf,
 				     struct virtio_gpu_fence *fence,
@@ -436,10 +452,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	struct virtqueue *vq = vgdev->ctrlq.vq;
 	int ret, idx;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
-		if (fence && vbuf->objs)
-			virtio_gpu_array_unlock_resv(vbuf->objs);
-		free_vbuf(vgdev, vbuf);
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
 
@@ -459,9 +473,7 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 		 * synchronize_srcu() wait in drm_dev_unplug().
 		 */
 		if (vgdev->vqs_released) {
-			if (fence && vbuf->objs)
-				virtio_gpu_array_unlock_resv(vbuf->objs);
-			free_vbuf(vgdev, vbuf);
+			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 			drm_dev_exit(idx);
 			return -ENODEV;
 		}
@@ -580,7 +592,7 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	atomic_set(&vgdev->pending_commands, 0);
@@ -594,7 +606,7 @@ void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
@@ -620,7 +632,7 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
-- 
2.56.1

