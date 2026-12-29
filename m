Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536386;
	b=knNj4tIpYgbWgRjJ7eOQ+QPC7GBeySc6Gky5f/6lnHTXBMvDHDgRgzW+shveJLk2UCrg
	 GcEQqzyyA4mRj8nGsBAbiNr2++g3JgCXS/FEbnIK2kYyS/ifcklTTDuWOdTd0TwrzmZ4F
	 eFZWNoNnV4evY6cmcLAW3yFUqVpcKbzFr0dZsSZOVqwXTItz1XCUiLny0n7bCmSiscE2a
	 lvwkzi5FeMlul6InGLITCQVWVjY6FCa8+5cSHldNB20ijMUkVQUvDPvXb7Ghxa8CEvwrJ
	 p7jG8gO2HcVGsiTNTB9nSrBxJp8hTvS6w9ZiYDje7iOG0a9AKwIMT7GckrJMwfgb4tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWSvpfNKXGWuw5ey4oQd/3IbXBoxTnfxQkPnwv2jDU0=;
	b=qijaPn7y/bnA6rn8wL1z16mN1RKYBo9/WJBfKPCNjjF4rmOELWsdSfwoMLP9QCu1tpJu
	 RuFd2XUw7cDOMoxH/ZnTnGZOko9shSyENaSgbW1wysKN4+lYvCrK5MRUgJ3eu8M3uOncy
	 z5yZSFFBNEAvcd+AQG3W5A3xYBDEQJJ0+7ZRiRJE1O/daCHHEbbGxuX8Qk4JnaPdUYo61
	 h8ScwTiY6xI7ZPTMX+5mawmCroV8ASD86k57x2rzjWff8/4ttNggsdxMUM9iqrjOG3xus
	 hrngPd4Hi6uPEw+F54oRJa4YFw/jn03JLF+gzN4D1kbjuOzGOZkaq5vWBFkhxUumSNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpUCb2yV;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E771606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E771606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpUCb2yV
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso4148797b3a.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798536385; x=1799141185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWSvpfNKXGWuw5ey4oQd/3IbXBoxTnfxQkPnwv2jDU0=;
        b=QpUCb2yVFz60byd6oQCIt8tz5N280GOGxjbV5Iz7l/UucIFypAJqLYbSh9E79bIpWb
         a36iUJRUBUaPkCY8cCSBcN+8+WFuy4jqXpnqAqi2sCuzJvRljXheV4oqOAaheeTroYzO
         WRBdL3to2k5IayCyfQ3FPJW63IpHc65PtalAgqWp3PzWeHnVy1sVe3m4cAEwyfte/1C+
         GHAnl0oqq6vsNNG+bdP6LXXTsCwTF+3kgfhgNfMhWpGtwpbdI06BbuMIprbfS7+2ETM6
         1ePzU5bArWAv9a58V1TPhyA+rjDHM0xEi3a6fkFv1YeDoeFww+ZMcDdSyjG93/8vu5sz
         uZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536385; x=1799141185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWSvpfNKXGWuw5ey4oQd/3IbXBoxTnfxQkPnwv2jDU0=;
        b=k5O6gHw7uOIJY91vppD4963lWCrsHSbQs8HTsQmL5+VIeXhv7iFkW6gHulV6vYiDwp
         r/hxEcs/G9zDORekOwSo+qg5I9n84vtzv2IaAGZICVjNRKZBISmHp9PELoDTenPAu14T
         1HeYQyX3MsU/NJm1az557Gje5jmchxEMWAZu1PD9mqICjRkUlQwhIzz9BOj/p2bu1fa4
         AGoSdY0ek9MfyPNaEVWUG3GxGcZzQShhDoT3hdKIgQ+9HSrapDEjlmcmdJiOsOARkZf2
         MZqZK32hBkcqV63H8Fq1GCYH361f9xQD6uL4vRFtV2QkNUJSEuLZrtpuoinWcz+cP51J
         Kppg==
X-Forwarded-Encrypted: i=1; AL+hErGjEMZyNH/n/MpEO5jTuIA2reqol1JmTfynndLz5swfnGIDoP3Eem7cdMxDCfc40NYuBoT0WSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzM4JF9avk2wTXF5HWByNuM58vIJvcDgu1lAGH3zLnzSQPpoHn
	R/3b2vgDZueb433mxjN1jH2RCXvRfrnqTj1Un64aDZmTscS49sIGrCjWp/KyphpC
X-Gm-Gg: AZFdTZfpAoKy8njO7wfgPWn0K22UjhKySGDfeK6DK3amn07R2KScB60O8vJ3P3K5J55
	NWSL8H+/Ty8YD4PoBFjJs6F8MFkNKORJMB7xvU0WLtAWCcCDA3Qd9gSRRMCQuP94AcMwXGtru2f
	4zAx+H9qV5fDY8H7PfovwMbkhGLqn4Tm9xpLCQxfQCf9EYe+YQXYHqL2vgAREPyXUgm2bmgPMIt
	nWZIVdkMfrXx/aGaU0Cs9IuM49RLBjJ+cFKzW3GaOI29QHVEyGzROg9UGp3MFhK8sDy5vkjtPRj
	o/ZOZoD6zmoBmCjezJrP05+MoDvVvfgR1nDydBHl7TNWVfIaUVqpAhUkU9nsq3q/lcxVUAL4Tzw
	Tq462f/IZmR5yEreM3Bfpg/gOtyIxMfHJ5b9yAs6uYpgVyl9i+tKwbmN2a4JkZJS77aA+ru9GoA
	Zs7kUDmrFe8ZNujb7uFIngxmgGnwecmAKY+T9ot9vuX48GTrcWTrT8bg4OCEezpSXFz/Pl7Ie6s
	TRKxW2ZR+KKUiSM4HhABtc51qc2ZLCcyqpptUUU5SqZ9/WLtW4swvK7Z38FisUj8m9/bxKB0SzW
	c8Qidaom4VQZ7PeQ6KR40Y/iNZFcybBn/bAC4JBkUuomj8GaFgudDaaV1FX67eOi2YvjxR0E+Gh
	WlB/q9nvL86BJ0rlFo/ks5igfkKbh+0onEw==
X-Received: by 2002:a17:90a:6c97:b0:3bb:bc7d:417 with SMTP id 98e67ed59e1d1-3bbbc7d06ffmr11716472a91.32.1798536384518;
        Tue, 29 Dec 2026 01:26:24 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm20208371a91.1.2026.12.29.01.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:26:24 -0800 (PST)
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
Subject: [PATCH v3] drm/virtio: don't use freed virtqueues after a failed resume
Date: Tue, 29 Dec 2026 14:56:16 +0530
Message-ID: <20261229092616.2927058-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229084509.2891465-1-wahidzk0091@gmail.com>
References: <20261229084509.2891465-1-wahidzk0091@gmail.com>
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

A dropped command may carry a fence which would never be signaled, and
userspace or the driver may be waiting for it. Signal it with -ENODEV.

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
v3, from the Sashiko review of v2:
- Signal the fence of a dropped command. After a failed resume an
  unprivileged execbuffer waited on its fence forever with v2.
- Call drm_dev_exit() before releasing the objects, as releasing an
  imported buffer can queue a command and wait for it.

v2, from the Sashiko review of v1:
- Release the objects of a dropped command directly. v1 scheduled
  obj_free_work, which on unplug could be after virtio_gpu_deinit() had
  flushed it, and then run on a freed vgdev.
- Check the pointer in virtio_gpu_notify() and virtio_gpu_panic_notify().
- Clear the pointers before del_vqs(). This narrows, but does not close,
  the window against a reader which does not hold the queue lock. That
  window was there before this patch.

Not covered: after a failed resume the ioctls still run and their commands
are dropped. A blob mmap or a resource UUID query whose command was dropped
still waits forever, and a dropped capset query leaves an invalid cache
entry. Should restore() also stop userspace, for example with
drm_dev_unplug()? That would not help when the virtio core fails the resume
before calling restore().

Also tested with a client which keeps its fd and a buffer open across the
failed resume, closing before or after unbind. Closing after unbind warns
on the destroyed obj_restore_lock, with or without this patch.

 drivers/gpu/drm/virtio/virtgpu_drv.c |  7 +++++
 drivers/gpu/drm/virtio/virtgpu_kms.c |  7 +++--
 drivers/gpu/drm/virtio/virtgpu_vq.c  | 43 +++++++++++++++++++++-------
 3 files changed, 45 insertions(+), 12 deletions(-)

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
index d99fb9e326e..3dd657c703a 100644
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
 
@@ -425,6 +428,30 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * A command which cannot be queued still has to give up its objects and
+ * signal its fence, which would otherwise never happen.
+ */
+static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_vbuffer *vbuf,
+				 struct virtio_gpu_fence *fence)
+{
+	if (fence) {
+		dma_fence_set_error(&fence->f, -ENODEV);
+		dma_fence_signal(&fence->f);
+		if (fence->e) {
+			drm_send_event(vgdev->ddev, &fence->e->base);
+			fence->e = NULL;
+		}
+	}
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
@@ -436,10 +463,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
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
 
@@ -459,10 +484,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 		 * synchronize_srcu() wait in drm_dev_unplug().
 		 */
 		if (vgdev->vqs_released) {
-			if (fence && vbuf->objs)
-				virtio_gpu_array_unlock_resv(vbuf->objs);
-			free_vbuf(vgdev, vbuf);
 			drm_dev_exit(idx);
+			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 			return -ENODEV;
 		}
 		goto again;
@@ -580,7 +603,7 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	atomic_set(&vgdev->pending_commands, 0);
@@ -594,7 +617,7 @@ void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
@@ -620,7 +643,7 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
-- 
2.56.1

