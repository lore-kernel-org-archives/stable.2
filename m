Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573400;
	b=T7CmYDtTtbb4rBiFpgUvRXCHn9C8iD2C7axEw9kG/Ks4NgTW/hIKx6DyhPnzCcbsgCwk
	 Zzcte+8s+9KKicPWIdLUNPpkQmlc/s0fE6ZPscOpoOtpttCD2TsdBVKWzJu+zMBy+cFg0
	 lL1DFD6pBgbWPAet45HjveyUNhgLzf13KtF3EmS/xVm0nNLATjKT6peggaG8mBvlsvz2v
	 lW83XrodCQwfsGWyVeMoEeUVPTiqoObnGkso9mWvmYOmHadoL7opZWryw2Ef1cVrp9qzz
	 5u7NJec/+Y03uaMGOIxMgQ5SzsPTcm4tTbLp3dxFvhKWAYqGPf6p6lCpPW6ewJKI4ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mZdTl/fy3n7Sgt656WkWmJq3Km5hoA5Uw+mR7RHVGt4=;
	b=r2YrA5ylyeQDXBygcnZ7XTgz7ib5XyxASYfsYTiPSq0kJ542+p8L+ZZbHuWJEMb0+42i
	 uD/J96CuYpY4uMbVVlo31F4IQRWhY59ij1W5DCDLzjnUpdjmvi7CLpHE2xmr+HKdN9cyd
	 sXiJj646I19ONTg/7eQvj42U3jpMgLobJluNl1vm8Ue2Ah8+Mh9v0pVSWhUxUW6o5zQGX
	 rJAGaGjD5eIAJPiiomVOWjCtoPV7Jcz7ByWG67Tgd4MUbC5+oSmC03gztKaNZTvtpV8+0
	 Xe4LdyKOY31KwpklVuHPVWSMDj7QCs+p22mlwlXqv7ZNU9pvHdRIvUki6cCrGn2YGdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBtg+IFi;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7092606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7092606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBtg+IFi
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1d6231bbce7so618431c88.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573399; x=1799178199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mZdTl/fy3n7Sgt656WkWmJq3Km5hoA5Uw+mR7RHVGt4=;
        b=XBtg+IFiSGzRVDdG4W0fEW9vdyGXAKCxYeovfVSmxi1b5pc8RoodLN7x+Tn7jT/iOe
         TPHYFKniBu0zZM6stzR7dBfjff9wYyeiInlFYB+OmW+bUUZHyqkRV7Cm6eWUNuT9ZMpD
         uRCRArIHC7zXdfozuP+ZXwdppmAkxX4O4RdKxBHtw1+SOpXCSsVogqWZ1ZcWnihPUcnb
         AWipDYpbrcAaxgawOhBUYT6RhOemo2tV5s7LpVDycd6JK4zNRc7btLM863QvjKeF3kma
         mOJEuLp18v+vuz1qCfR6RoAuY5Pz3JQbFKIlsXV+DypLbJtgJIVWR4P9L/YFL+UJE2uf
         YkNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573399; x=1799178199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mZdTl/fy3n7Sgt656WkWmJq3Km5hoA5Uw+mR7RHVGt4=;
        b=KKeuFgRdxsxYKwTLTnNiGxxhH3UqFMk0CW3xfvB50GaxjVg88psRWPzpv+fUXYkf8f
         kWouFixmdgueUFuIXy1G+3GYGnp4EIlvV5gVUX347+yHKti336ulHwFuKxbjxbEVMv+U
         dy7yQxj8B6pdtzvamNCWpDBlpAha3nEjY8o0JYDk4XGwrcDjeBuPNUqd2TGIogP8d2D1
         oFeAtRu0G2LQjQvZCV1Y58hsIkZvcQcm2IFjyUGULlxGyb2P+prQLNG0TkxNK6uKzEW/
         naf1LBQFx8Gl2cKsfejP/lmmiImoOLK7hxAjh31Jyis33BOKVYgb8YSyoe/e4BNRyesL
         qcPQ==
X-Forwarded-Encrypted: i=1; AL+hErE2UtxHX1fz2ZGh1UzPjcy4Ms8PlQHSibPXHh7OG7tu5jZad2xtvFJATUz4jhZ08VxEZ90uz0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ipL0O6vdV4lbT4wxDMKhPIaU4vnegAZYpqUtdJrJzjnSiqkp
	HqlD89q/LuW7l00eBe8JVumM/cUj7pDQhCi6wXyoOATF8fazu+RZp2udRtyU08Z4TX8=
X-Gm-Gg: AZFdTZcfVDteqPjd6yW8qah56IJh9xhpUOd8XXGGFVcOWPo83Svce+Lf8xH/CM4+phh
	0cLSz90VftTBuZdzf2qzwt0WwXEUrh3jral7Cy/cXeHRIJmRgB2M65jNd3Ne5doWSTKzP1iMCx1
	vTbUOekyM7GPYm23zYPNpHtGYKrTZ34TYcZrseOFLc4qNwo3+BsS8Bo0YI4+Z8vwwnVB/qafuOy
	OwhgfiSbbYN/OsSbYJgltEVnRGroRC/VBoDj5AbPDaJlyONmWT8Skxdu2kjbqh0hkz5tkZLDgei
	TZmytwnl81yqvJM3IGhRbJgCbmt9vNZHeQRceoqi0SBvFmsO5vRIrzS/P4ir6kjyFrdpj9S+Ajf
	XzkGKDc0m0wDOtRFj+3iMcqwfEM6x+caV9VccXl8uy1n/2kg47DGGRlAeb9YHx2TCjdCB1j+Lvc
	L3mcu830Fwdwlinv/Yq7Dg+bFuda7yDxa7Mm4g7Ubb9HGV7Zj0WtJqECr55ehxQ4i7HQr/e8pow
	bw3P8mSbEEwLZDgrxlbstXMn5Zn0XhQBNw/PeGpKl7SsEtgOg59yCDuEKBD78DERqA/VfGG0HCI
	PYyQI6DkHI67U7SxNScf7I03vuQCD3aXvwrPkdLpZm9kfdSns0Qg/swKX1hWC64U8qOIATuUeMz
	6Ld5iBe6tcQro
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr36723415eec.7.1798573398392;
        Tue, 29 Dec 2026 11:43:18 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:43:18 -0800 (PST)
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
Subject: [PATCH v6 2/4] drm/virtio: stop the queues before deleting them on suspend
Date: Wed, 30 Dec 2026 01:12:57 +0530
Message-ID: <20261229194259.3341229-3-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229194259.3341229-1-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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

The queue also looks empty before the completions which emptied it have
released their objects, so wait for the workers as well before stopping it,
or the release of a resource would never reach the host.

Stop each queue under its lock once it has drained, so that no command is
added afterwards, and after the device reset wait for the workers before
deleting the virtqueues. Reopen the queues on resume once the device is
ready. Stop the cursor queue first: at this point only the control queue is
still fed by workers, so no command is lost if the suspend is abandoned
because a queue does not drain.

Two users touch a virtqueue without the lock. A kick is sent after the lock
is dropped, so send it inside an RCU read-side section and wait for a grace
period before deleting the virtqueues. A caller waiting for free space can
wake after the virtqueue is gone, so check for space inside an RCU
read-side section too.

Found by review. The lost release was reproduced in QEMU by holding back
the completion of a transfer until suspend waits for the queue. The other
races were not reproduced.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c   |  27 +++++-
 drivers/gpu/drm/virtio/virtgpu_drv.h   |   6 +-
 drivers/gpu/drm/virtio/virtgpu_plane.c |   4 +-
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 116 ++++++++++++++++++++++---
 4 files changed, 135 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index edd287e03e8..196003a57a9 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -219,19 +219,35 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 
-	error = virtio_gpu_wait_queue(&vgdev->ctrlq, vgdev->ctrlq.vq->num_max);
+	error = virtio_gpu_stop_queue(vgdev, &vgdev->cursorq);
 	if (error) {
-		DRM_ERROR("ctrlq wait failed: %d\n", error);
+		DRM_ERROR("cursorq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
-	error = virtio_gpu_wait_queue(&vgdev->cursorq, vgdev->cursorq.vq->num_max);
+	error = virtio_gpu_stop_queue(vgdev, &vgdev->ctrlq);
 	if (error) {
-		DRM_ERROR("cursorq wait failed: %d\n", error);
+		DRM_ERROR("ctrlq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
+	/*
+	 * Kicks are sent and free space is checked without the queue lock, wait
+	 * for any still running.
+	 */
+	synchronize_rcu();
+
 	virtio_reset_device(vdev);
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
@@ -240,6 +256,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	return 0;
 
 err_resume:
+	virtio_gpu_start_queue(&vgdev->cursorq);
 	virtgpu_hibernation_restore(vgdev);
 
 	drm_mode_config_helper_resume(dev);
@@ -267,6 +284,8 @@ static int virtgpu_restore(struct virtio_device *vdev)
 	}
 
 	virtio_device_ready(vdev);
+	virtio_gpu_start_queue(&vgdev->ctrlq);
+	virtio_gpu_start_queue(&vgdev->cursorq);
 
 	virtgpu_hibernation_restore(vgdev);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index 7ff4ba6de92..2d46daca22b 100644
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
@@ -464,7 +466,9 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work);
 void virtio_gpu_dequeue_cursor_func(struct work_struct *work);
 void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev);
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev);
-int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem);
+int virtio_gpu_stop_queue(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_queue *vgvq);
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
index 9899b91db3a..0b79f498598 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -406,7 +406,7 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
-	if (!vq)
+	if (!vq || vgdev->ctrlq.stopped)
 		return -ENODEV;
 
 	if (vq->num_free < elemcnt)
@@ -423,7 +423,8 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	return 0;
 }
 
-int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
+static int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq,
+				 unsigned int num_elem)
 {
 	int ret;
 
@@ -437,6 +438,72 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * Wait for the queue to drain and, with nothing left in flight, stop it so that
+ * it can be deleted. Workers can queue commands until then.
+ */
+int virtio_gpu_stop_queue(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_queue *vgvq)
+{
+	bool empty;
+	u32 seqno;
+	int ret;
+
+	for (;;) {
+		ret = virtio_gpu_wait_queue(vgvq, vgvq->vq->num_max);
+		if (ret)
+			return ret;
+
+		spin_lock(&vgvq->qlock);
+		empty = vgvq->vq->num_free == vgvq->vq->num_max;
+		seqno = vgvq->seqno;
+		spin_unlock(&vgvq->qlock);
+		if (!empty)
+			continue;
+
+		/*
+		 * The queue looks empty before the last completions have
+		 * released their objects, which queues more commands.
+		 */
+		flush_work(&vgvq->dequeue_work);
+		flush_work(&vgdev->obj_free_work);
+
+		spin_lock(&vgvq->qlock);
+		if (seqno == vgvq->seqno)
+			break;
+		spin_unlock(&vgvq->qlock);
+	}
+	WRITE_ONCE(vgvq->stopped, true);
+	spin_unlock(&vgvq->qlock);
+
+	return 0;
+}
+
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq)
+{
+	spin_lock(&vgvq->qlock);
+	/* Pairs with virtio_gpu_queue_has_room(), which sees the new vq. */
+	smp_store_release(&vgvq->stopped, false);
+	spin_unlock(&vgvq->qlock);
+}
+
+/*
+ * The virtqueue can be deleted and replaced while a caller sleeps. Freeze waits
+ * for a grace period after stopping the queue, before it does that.
+ */
+static bool virtio_gpu_queue_has_room(struct virtio_gpu_queue *vgvq,
+				      unsigned int num_elem)
+{
+	bool ret;
+
+	rcu_read_lock();
+	/* Acquire: pairs with the release in virtio_gpu_start_queue(). */
+	ret = smp_load_acquire(&vgvq->stopped) || vgvq->vq->num_free >= num_elem;
+	rcu_read_unlock();
+
+	return ret;
+}
+
 /*
  * A command which cannot be queued still has to give up its objects and
  * signal its fence, which would otherwise never happen.
@@ -470,10 +537,10 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     int outcnt,
 				     int incnt)
 {
-	struct virtqueue *vq = vgdev->ctrlq.vq;
+	struct virtqueue *vq;
 	int ret, idx;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!drm_dev_enter(vgdev->ddev, &idx)) {
 		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
@@ -484,11 +551,20 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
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
@@ -625,18 +701,26 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
+	struct virtqueue *vq;
 	bool notify;
 
-	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
+	if (!atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
+	if (vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		return;
+	}
+	vq = vgdev->ctrlq.vq;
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
@@ -648,12 +732,12 @@ static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
 static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 				    struct virtio_gpu_vbuffer *vbuf)
 {
-	struct virtqueue *vq = vgdev->cursorq.vq;
+	struct virtqueue *vq;
 	struct scatterlist *sgs[1], ccmd;
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
@@ -664,11 +748,19 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 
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
@@ -686,10 +778,12 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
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

