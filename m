Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004035;
	b=FW2qVg8qGeWXI8Z57396DurraWECAyTm67UwzjVgCTvnBRvibCt3WZUQ8KE/2eukQX1s
	 KDLb7M5j2QL074u6oHFOsrqODK+pgwnK5VbQAhhpn86JJbkIeixPBOsRKetnoW6phodd3
	 FLPeAnybdQUHkFpc9Rk4U8Vv/xRhuzxrMnKo9xf8sQaLO0zEY3gCPe6iA5SXBqTMnunCE
	 pUz9afwylhxW3GQc6ZG+6ALX39otBhqcF6IhDAHeWlxgt7i9JfrslcPzZtAfkhiz7feYq
	 Lj3kdukWXEYwVd1gFdnbCWCIuwrCzTuiZe08oldkuhd4Gu6mY2Q0saK1xvCZoQENrnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I1n9xpHVqRRVImsnST4Z8y7NAjSAvtky/M2xusDKWX0=;
	b=mYCnHQW0pPkA7EtUz4gYUO2L9sCwwhsSfj75sBYbJz5fR1nF6hDwg+JdZieCZgywlM2v
	 k/h8hD5BGTp3m4rQ74N99jM10EEChBJ7KazDIkf71JLSDld/E8+P7qFTIDOWTEAf+jIQY
	 bBaZHxiOcJgkeyq8vH3o2mkWqgBayuSD2f+I3Og1f4S44IleWmaoq8Jfkqiof9k6WmZ44
	 LK/Wy+PtmlnfYang2UiI2PS0TOqM9jddY6cW0gI8gHEARMTe+pUiW6DUEPovpfM+rcoYy
	 lFw3oBfUgRzjdRtEcotY6h6DX7KJEcwBCIyPd0FCDzwrfVIviYSvuue7EnBy4uQx4hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GK5dywbh;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843D0606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 843D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GK5dywbh
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386a2dc17adso112430eec.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004035; x=1797608835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I1n9xpHVqRRVImsnST4Z8y7NAjSAvtky/M2xusDKWX0=;
        b=GK5dywbhDHvyMaY27BlHGruBKkthT2dJifR3ir56kaQTlhR4CVmcc6sMSQLn+6ebBd
         i3Z5K+MkxULVj46xQ8xOMUiOy2HZduI3VRdgo5/y2zx3VKaWx6qGCXK3kcHp222GKZgz
         70gADgUSsV51v7dXfoPYGuuFZnDToXl6/9Au4BjroWKtq3XPQ98UrwYP8JE/WF6Z8Jwz
         3nftjhnBc6xeEiW59mrNG9tIRZ2OUp2ARPneX4jDGOekN8WiBdSuShM9OP+m0zM7bs3L
         qa3JBXilXFT/HJd5M38s6C7ShRDOI26LDA/lO5z/lcib1uwC6YsU5RglWq3fkqX+SjxN
         cleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004035; x=1797608835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I1n9xpHVqRRVImsnST4Z8y7NAjSAvtky/M2xusDKWX0=;
        b=QH37o86lD+TrJRaowXhNWXMXc3sWCqKG8ezXsSrz7IaEtTZfPv1vpuTPYgAJ6DO68c
         kjMbuKyHX42EQGIdJzRmZ7Mgc/ANGXdsb960iXhJVzb9REx8acNPgh3XEaawSwOnHIR7
         R9pyz8MWIXAYjQ6/ZTvEjUS9ZyK1CqwdR3vr6e3XuMEOncVRGQDDZVX9V69WoB1bhZc1
         19MpEzeoYSjwQb6o5M1EQF7+LbwGYR7VVUhUCKVXSlPUI0Laxyho6VHob7zjL0wcWNRV
         xJlz/Jn2M8ZXNcmxpnn/cEFqzqwbEHOqQ5Cvi6dVX5w7hGbF1N/DAn1oKWMQ2FmJACXz
         sd+Q==
X-Forwarded-Encrypted: i=1; AL+hErFX6NEXBcSun3WBBdBbVzs1eQF0FhbWfq55A1banJZWxex5VVLU4SG28r4UzuTN/K1ZO0Nfrdc=@vger.kernel.org
X-Gm-Message-State: APuU4Z89fDWbH7yVQs55EtkwdYRdbhp05NpPj93RQpSrpeb7Ehj1UCud
	GRclq2RS3HhI0OHg1Fbl/I9o3t7XR/CjkLA5lJdTNsiFbGTnYg8l1y4Y
X-Gm-Gg: AZFdTZfgEsPDjZYgWT6ApHlmyCYnXqNUBGsjLyYEHNb9XFfZv3bEXdBlsW0/bpHwlYF
	VeMfqd0ZwwPBd5f6cU2absjjlxgEjyrESsIVZtwjjzE3aBj3w3gsve3EmBAksMZ2suFpmJyVnjF
	UInuHpnFokOX3IqzsKbDOO5aVbiPxDRQERQedw6UuauGoV6xb0x1QFJ8Mzef94+g/rt/h3VC2yd
	y3HMmW9JPgiyd1R+d/ZZllTqMl/UgLb4XHm3cw8uVDwAXuFFpybd3AyHDtautjh8dh+9fbY60xj
	Z1lXJWIU/qxMc02tIUaO45CE5Dc8Kjrd2RGgfgAsIlQGCjO44WKD5QelGv0cf+QCyE7ftooI684
	otBzKpSzuY9DHhMd0JSm8kCUAL7V6Tpnlm/PrFxUraz9m7P72ypbEi4M7h6N4jP8PAaEIzcc3NP
	Zaogwo68PNF09TujosKVCDA2jlC+8dkSJu3AGqG8GlD/ONXvkGyvgZueKUHw5AAlTyWHARNSqvI
	T2Ia/6Q5O2CrLIRBMrTnVD4enNzY7y5XZ4QZCVYjYSoljLU/MxOGqYYWx2e/2cOR2yyvAjKph1t
	pGMq0/nAruI63q078iowoQjMXdIlqPKozONP8WjAbx1rYvEOUIIFd0Kr/ZuPQS+OVwe+u1MEu6z
	IHkU=
X-Received: by 2002:a05:701a:cbd2:20b0:1b5:5a76:dfea with SMTP id a92af1059eb24-1b614ce4cd4mr4073931c88.0.1797004034525;
        Fri, 11 Dec 2026 07:47:14 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm7128196c88.1.2026.12.11.07.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:47:14 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v6 4/4] drm/msm: Destroy the VM_BIND entities before their scheduler
Date: Sat, 12 Dec 2026 00:46:49 +0900
Message-ID: <20261211154649.1780-5-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211154649.1780-1-arpe1618@gmail.com>
References: <20261211154649.1780-1-arpe1618@gmail.com>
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

The entity of a VM_BIND submitqueue is attached to the per-VM scheduler,
and msm_gem_vm_close() calls drm_sched_fini() on that scheduler when the
file is closed, which frees its run queues. The submitqueue, and with it
the entity, is only destroyed on its final put, though, and every
VM_BIND job holds a reference to it, also after userspace has closed
the queue.

msm_gem_vm_close() waits for the fences of VM_BIND jobs first, but when
a job is killed, e.g. on SIGKILL while the process exits, the scheduler
signals the fence of the job before it frees the job. The free can then
drop the last reference to the queue after drm_sched_fini() has run, and
the final put calls drm_sched_entity_destroy(), which reads the freed
run queue in drm_sched_entity_flush().

Keep the VM_BIND queues of a VM on a list until their entity has been
destroyed. Once msm_gem_vm_close() has waited for the VM_BIND jobs, and
before it tears down the scheduler, have it destroy the entities of the
queues that are still on that list, closed or not. The final put of a
queue now only destroys its entity if that has not happened yet, in
which case the scheduler is still alive.

This does not change which VM_BIND jobs are cancelled: after that wait,
the entities have no jobs left, unless merging the fence of a job into
vm->last_fence failed. Closing a queue still neither waits for its jobs
nor cancels them.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. It has not been reproduced, and the change
has only been compile-tested.

Fixes: 92395af63a99 ("drm/msm: Add VM_BIND submitqueue")
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
v6: reworked after Sashiko's review of v5. v5 destroyed the entity when
userspace closed the queue, which made DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE
wait for and, on a fatal signal, cancel the jobs of the queue. Now
closing a queue behaves as in msm-next, and msm_gem_vm_close() destroys
the entities after its wait for the VM_BIND jobs.

If the reference count of a queue has already dropped to zero when
msm_submitqueue_destroy_vm_bind_entities() finds it, the final put is
waiting for bind_queues_lock. The entity then has no jobs, so it is
destroyed under the lock, and the final put skips it.

Trees older than v7.3 lack ea69d489d3a6 ("drm/msm: Rework queuelock"),
and there ctx->queuelock is a spinning rwlock, which
msm_submitqueue_create() and msm_submitqueue_remove() hold where this
patch takes bind_queues_lock. Those trees need ea69d489d3a6 or an
adapted backport.

 drivers/gpu/drm/msm/msm_gem.h         | 12 ++++++
 drivers/gpu/drm/msm/msm_gem_vma.c     |  8 ++++
 drivers/gpu/drm/msm/msm_gpu.h         |  4 ++
 drivers/gpu/drm/msm/msm_submitqueue.c | 58 ++++++++++++++++++++++++++-
 4 files changed, 80 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a14..6b101307100a 100644
--- a/drivers/gpu/drm/msm/msm_gem.h
+++ b/drivers/gpu/drm/msm/msm_gem.h
@@ -78,6 +78,18 @@ struct msm_gem_vm {
 	 */
 	struct drm_gpu_scheduler sched;
 
+	/**
+	 * @bind_queues: The VM_BIND submitqueues whose entity is attached to
+	 * @sched and not destroyed yet, including the ones that userspace has
+	 * closed already but that jobs still hold.
+	 *
+	 * Protected by @bind_queues_lock.
+	 */
+	struct list_head bind_queues;
+
+	/** @bind_queues_lock: Protects @bind_queues */
+	struct mutex bind_queues_lock;
+
 	/**
 	 * @prealloc_throttle: Used to throttle VM_BIND ops if too much pre-
 	 * allocated memory is in flight.
diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 5849e19741d4..da2bec3544a6 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1020,6 +1020,8 @@ msm_gem_vm_create(struct drm_device *drm, struct msm_mmu *mmu, const char *name,
 			goto err_free_dummy;
 
 		init_waitqueue_head(&vm->prealloc_throttle.wait);
+		INIT_LIST_HEAD(&vm->bind_queues);
+		mutex_init(&vm->bind_queues_lock);
 	}
 
 	drm_gpuvm_init(&vm->base, name, flags, drm, dummy_gem,
@@ -1084,6 +1086,12 @@ msm_gem_vm_close(struct drm_gpuvm *gpuvm)
 	if (vm->last_fence)
 		dma_fence_wait(vm->last_fence, false);
 
+	/*
+	 * A VM_BIND queue, closed or not, can outlive the file as long as a
+	 * job still holds it, so destroy the entities before the scheduler:
+	 */
+	msm_submitqueue_destroy_vm_bind_entities(vm);
+
 	/* Kill the scheduler now, so we aren't racing with it for cleanup: */
 	drm_sched_stop(&vm->sched, NULL);
 	drm_sched_fini(&vm->sched);
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index bbf8a42076c6..d75603dfb6ff 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -612,6 +612,8 @@ static inline int msm_gpu_convert_priority(struct msm_gpu *gpu, int prio,
  * @lock:      submitqueue lock for serializing submits on a queue
  * @ref:       reference count
  * @entity:    the submit job-queue
+ * @vm_bind_node: for a VM_BIND submitqueue, node in the VM's list of them,
+ *             see &msm_gem_vm.bind_queues
  */
 struct msm_gpu_submitqueue {
 	int id;
@@ -626,6 +628,7 @@ struct msm_gpu_submitqueue {
 	struct mutex lock;
 	struct kref ref;
 	struct drm_sched_entity *entity;
+	struct list_head vm_bind_node;
 
 	/** @_vm_bind_entity: used for @entity pointer for VM_BIND queues */
 	struct drm_sched_entity _vm_bind_entity[0];
@@ -741,6 +744,7 @@ int msm_submitqueue_query(struct drm_device *drm, struct msm_context *ctx,
 		struct drm_msm_submitqueue_query *args);
 int msm_submitqueue_remove(struct msm_context *ctx, u32 id);
 void msm_submitqueue_close(struct msm_context *ctx);
+void msm_submitqueue_destroy_vm_bind_entities(struct msm_gem_vm *vm);
 
 void msm_submitqueue_destroy(struct kref *kref);
 
diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index cdfc7a6c6848..cf0c26216744 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -89,8 +89,20 @@ void msm_submitqueue_destroy(struct kref *kref)
 
 	idr_destroy(&queue->fence_idr);
 
-	if (queue->entity == &queue->_vm_bind_entity[0])
-		drm_sched_entity_destroy(queue->entity);
+	if (queue->entity == &queue->_vm_bind_entity[0]) {
+		struct msm_gem_vm *vm = to_msm_vm(queue->ctx->vm);
+
+		/*
+		 * Unless msm_submitqueue_destroy_vm_bind_entities() destroyed
+		 * the entity already, its scheduler is still alive.
+		 */
+		mutex_lock(&vm->bind_queues_lock);
+		if (!list_empty(&queue->vm_bind_node)) {
+			list_del_init(&queue->vm_bind_node);
+			drm_sched_entity_destroy(queue->entity);
+		}
+		mutex_unlock(&vm->bind_queues_lock);
+	}
 
 	msm_context_put(queue->ctx);
 
@@ -117,6 +129,43 @@ struct msm_gpu_submitqueue *msm_submitqueue_get(struct msm_context *ctx,
 	return NULL;
 }
 
+/*
+ * Called by msm_gem_vm_close() when the file is closed, before it tears down
+ * the VM_BIND scheduler.  The VM_BIND queues of the file, including the ones
+ * that userspace closed already, can outlive that as long as a job still holds
+ * them, and their final put would then destroy the entity after the scheduler.
+ */
+void msm_submitqueue_destroy_vm_bind_entities(struct msm_gem_vm *vm)
+{
+	struct msm_gpu_submitqueue *queue;
+
+	mutex_lock(&vm->bind_queues_lock);
+
+	while ((queue = list_first_entry_or_null(&vm->bind_queues,
+						 struct msm_gpu_submitqueue,
+						 vm_bind_node))) {
+		list_del_init(&queue->vm_bind_node);
+
+		/*
+		 * The final put is in progress, and waits for bind_queues_lock
+		 * before it frees the queue.  No job holds the queue anymore,
+		 * so there are no jobs on the entity to wait for.
+		 */
+		if (!kref_get_unless_zero(&queue->ref)) {
+			drm_sched_entity_destroy(queue->entity);
+			continue;
+		}
+
+		/* Destroying the entity can wait for the jobs queued on it: */
+		mutex_unlock(&vm->bind_queues_lock);
+		drm_sched_entity_destroy(queue->entity);
+		msm_submitqueue_put(queue);
+		mutex_lock(&vm->bind_queues_lock);
+	}
+
+	mutex_unlock(&vm->bind_queues_lock);
+}
+
 void msm_submitqueue_close(struct msm_context *ctx)
 {
 	struct msm_gpu_submitqueue *queue, *tmp;
@@ -266,6 +315,11 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
 
 	list_add_tail(&queue->node, &ctx->submitqueues);
 
+	if (vm) {
+		guard(mutex)(&to_msm_vm(vm)->bind_queues_lock);
+		list_add_tail(&queue->vm_bind_node, &to_msm_vm(vm)->bind_queues);
+	}
+
 	return 0;
 }
 
-- 
2.43.0

