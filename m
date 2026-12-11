Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981403;
	b=UIWKTLfDJc9MCva6k0OyVJ+MYcF3uaNTxtNHkvXZhsqr/HcluhjMn+7Ln3mNvDVWKiMT
	 3ZoQGDQbguw3yoJ74SWsXH6UcrtkEcyNYFUDz2YF+ESpqiVewgVtOJBEkkvbPQC79hiY+
	 dsiO8K7Vn+YazgDgfcjeTM/+LadiwtPMFUF0oK+q8APn125ABX/aJ0q/NT9ZXbhAyrTDc
	 rpe0yVxjEwyu/e8nqu3inXQ0V6oDxqgX4vcc/xdzxaEbTzgLcNcAqzo6cSDUc+slgrFJl
	 DkIcgyxd7SZBXTZXMSFHgA+rX10qp73EYT6ygucz7SnPbYtHr0uYO9X/772e7e1WL2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pzq81563K3hP17px4XKan1v4FXWoM4a1xOluNbLT8Bc=;
	b=D7UI/9m1dCKLBAVu/AGhgp5QyXmpPxWDLhwZpXsVpXp/gCTlPrujFbXt5p6HhtXVHAd1
	 ovw7wVXO9f4tuqaCusPQ3p1p//vri41ELAxFvqFSvp3sqbqPv6c36whrIPFM1tk4gj154
	 M5RBa2H1hzOMdigbQ176fCUAOv34Rgx8ZvINcpJuvpi3j8oQEAsHDX9vgsoaO9rgIh7IK
	 cass89XFD9nIfqKgQ4JllcufyjN0bvjHmYcebB0I+jGQrF70kS1/t1a9eXiNM5JagVu9X
	 7OPqwqpCoyhc4cg4VVz+/5RGVrpQrxYJKP9/ivvQBKaHM9p+IY1W5ScP9NzWs8G06tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUBhDw+D;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E062606A339
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E062606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUBhDw+D
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b3ae17c535so42275c88.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981402; x=1797586202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pzq81563K3hP17px4XKan1v4FXWoM4a1xOluNbLT8Bc=;
        b=FUBhDw+D1MWndsDqI5xS+ciM4jNrdlfzXANVvN41GEiay6E1bydTuA4ktLqS+9jTGV
         71TpLdH6UOg0i+en9zWFodloCwkTzHDmydir1UDJpfzIGWCiLP4x3xsjPdQbLP9yldjp
         HYHJmnqG0CneH6njNjAJuvr1T+ZfGyFZuPkG/X2uyjl4fnLX278RU9OcFUTqMtbLs22R
         jslJLOSIKWBTw2U2LWjCb3DWI14QogIvTUMEO5oZRq3RRue6B+tHgMdtc3ryuR+MEm7C
         Sh/aJDchX8MuZLrjyN6lFloG4LukQjuYBDXOu+iJKgt0oTECK0cbM8h1wFt6fh5B1uEj
         0e/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981402; x=1797586202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pzq81563K3hP17px4XKan1v4FXWoM4a1xOluNbLT8Bc=;
        b=wQ5tVOkvAMRgqckvgop+/4WbobYSVHq3MfwX5CE8bZ+AjCYwMAJPM9Nc3yoGCJtAoN
         ao6Lr07KNQGrbRg+hy7Wv1F0VQBKg9c+TYC2+3F7F7A49V9lOpsdLK+C18svIOOFVt+Z
         eq2lNzd/FfI47ai6q314N9Gh/LqsanlZIkVSuaTXBSeXwcU8RzD+wYaoaPLw3c0DDH3L
         cwhNC7rTywfezfyf7gA3Yvxf3auwKFpD/DQZdEvcqmCffXulWIyYUz+mqgqKo98upWQf
         qIDfbQ4d6HzkBHYmKqQ8v5sbVjvS74FUTCn0xGYlWJCU60FC0Flq2oa/pS+RPBzVBQkO
         dvIA==
X-Forwarded-Encrypted: i=1; AL+hErGzC2b2h+bXxGash34DApZATIQFHzsbbycPyNbhXb8x2pRl6grRd6TNdSTquhu5TPV1ru3FH6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUoc+jEb3Pd9EbrWZh0sSpSoU8Rn0UbxUG0Htkx4ThZ3nIC5sh
	5GAKNCXxUshkT9Sq1UMhvxnV1OdpjkaYq9BaoMkrStfCXAqbk+dSixNC
X-Gm-Gg: AZFdTZdB8pREMiA2mCkRulXk5d8FelOlOHwJVr1Sm3zuauKYUB3ZFe8X9kek6qij5Cb
	LAFvDHaSyEm7USJlWbCjKXwFnNAVAez7D3ZgVT6xjH5OWlNvpOBVWpAFQgxXYu9CGl7C6zKadC1
	O7fK3OQcTNyBaQWV2pVcfFpFy6tTTmEqOktHho0gs2Og+/O+23HE+SySY7GHpkTF0XVqvMob2NX
	iOXPRLlx9sZRyeGkK2XwAlzsJgTdRXZVIxt2l9zNWSifrpm06IylKGNTea0rTz/A1W6N4NcNMyH
	NYm8xYC42eDzbGaf4hSW+KFz/fbhMkZQoUe1Dw4JlSa17Vsn08C8ZR8fZ0KiO014UtiR0nSMmtR
	mvPOSN5U+erb+XzoGj87n8YHkQXPkZYflG4lOp9dzi/uVbGEEA8r2RnmdPWZKzqn7yes4IYFl5R
	k5UsCB+ltUph4OryFzpOXunCtXppaMBg3222IEmYYCsdlWyulFU2s5Wnkt9MXWZiOkMRxkxv9Sl
	J9wvKhAU4XYrXfRq2uKkN+dtVvVxOHSge0dqX68WLRNdvqoE82VLrFLpn0zK1QGbCPfaPHKh227
	gp3iZiu4LnkucIa25yDtjGL98GAiRshbkDs3mMW4rEWjedQSqezOhhwB/8erV9yTwwIwlQFudwC
	Oc2I=
X-Received: by 2002:a05:7300:c7cb:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-389e36008e0mr2517628eec.2.1796981401507;
        Fri, 11 Dec 2026 01:30:01 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf81sm3862109eec.7.2026.12.11.01.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:30:01 -0800 (PST)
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
Subject: [PATCH v5 3/3] drm/msm: Destroy the VM_BIND entity when its queue is closed
Date: Fri, 11 Dec 2026 18:29:39 +0900
Message-ID: <20261211092939.789-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211092939.789-1-arpe1618@gmail.com>
References: <20261211092939.789-1-arpe1618@gmail.com>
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
VM_BIND job holds a reference to it.

msm_gem_vm_close() waits for the fences of VM_BIND jobs first, but when
a job is killed, e.g. on SIGKILL while the process exits, the scheduler
signals the fence of the job before it frees the job. The free can then
drop the last reference to the queue after drm_sched_fini() has run, and
the final put calls drm_sched_entity_destroy(), which reads the freed
run queue in drm_sched_entity_flush().

Destroy the VM_BIND entity when userspace closes the queue, on file
close or with DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE, instead of on the final
put, and refuse new VM_BIND jobs on a closed queue. In the
DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE path, do it after dropping ctxlock, as
destroying the entity waits for the jobs queued on it.

As a result, DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE on a VM_BIND queue now
waits (killably) for the jobs already queued on it, and a fatal signal
during that wait cancels the remaining ones, where they used to still
run. On file close, the jobs still queued when the wait gives up are now
always cancelled, as they already were when the exiting process had
been killed by SIGKILL, instead of being left on the entity. Cancelled
jobs apply their unmaps, release their pins and references, and mark
the VM unusable.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. It has not been reproduced, and the change
has only been compile-tested.

Fixes: 92395af63a99 ("drm/msm: Add VM_BIND submitqueue")
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
The scoped_guard() in msm_submitqueue_remove() relies on commit
ea69d489d3a6 ("drm/msm: Rework queuelock"), so trees older than v7.3
need a manual backport.

If DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE should rather not block, the destroy
of closed VM_BIND queues could instead be deferred to file close, e.g.
with a per-context list of them. That would also keep the ioctl out of
a killable wait for the queued jobs, which the freezer cannot interrupt.

 drivers/gpu/drm/msm/msm_gem_vma.c     |  5 +++
 drivers/gpu/drm/msm/msm_gpu.h         |  6 ++++
 drivers/gpu/drm/msm/msm_submitqueue.c | 50 +++++++++++++++++++--------
 3 files changed, 47 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 46f91a426882..5b0b5be87cdc 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1618,6 +1618,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	if (ret)
 		goto out_post_unlock;
 
+	if (queue->vm_bind_closed) {
+		ret = -ENOENT;
+		goto out_unlock;
+	}
+
 	if (args->flags & MSM_VM_BIND_FENCE_FD_IN) {
 		struct dma_fence *in_fence;
 
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index bbf8a42076c6..3162bffc7a86 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -627,6 +627,12 @@ struct msm_gpu_submitqueue {
 	struct kref ref;
 	struct drm_sched_entity *entity;
 
+	/**
+	 * @vm_bind_closed: the queue was closed by userspace, and its VM_BIND
+	 * entity is being or has been destroyed.  Protected by @lock.
+	 */
+	bool vm_bind_closed;
+
 	/** @_vm_bind_entity: used for @entity pointer for VM_BIND queues */
 	struct drm_sched_entity _vm_bind_entity[0];
 };
diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index cdfc7a6c6848..83c76c7732b5 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -89,9 +89,6 @@ void msm_submitqueue_destroy(struct kref *kref)
 
 	idr_destroy(&queue->fence_idr);
 
-	if (queue->entity == &queue->_vm_bind_entity[0])
-		drm_sched_entity_destroy(queue->entity);
-
 	msm_context_put(queue->ctx);
 
 	kfree(queue);
@@ -117,6 +114,25 @@ struct msm_gpu_submitqueue *msm_submitqueue_get(struct msm_context *ctx,
 	return NULL;
 }
 
+/*
+ * The VM_BIND scheduler is torn down by msm_gem_vm_close() when the file is
+ * closed, but a VM_BIND queue can outlive that, as long as a job still holds
+ * a reference to it.  So destroy the VM_BIND entity here, when userspace
+ * closes the queue, rather than on the final put.  Both ways a queue is taken
+ * off ctx->submitqueues come through here.
+ */
+static void msm_submitqueue_close_vm_bind(struct msm_gpu_submitqueue *queue)
+{
+	if (queue->entity != &queue->_vm_bind_entity[0])
+		return;
+
+	mutex_lock(&queue->lock);
+	queue->vm_bind_closed = true;
+	mutex_unlock(&queue->lock);
+
+	drm_sched_entity_destroy(queue->entity);
+}
+
 void msm_submitqueue_close(struct msm_context *ctx)
 {
 	struct msm_gpu_submitqueue *queue, *tmp;
@@ -129,8 +145,7 @@ void msm_submitqueue_close(struct msm_context *ctx)
 	 * be any more user ioctls coming our way
 	 */
 	list_for_each_entry_safe(queue, tmp, &ctx->submitqueues, node) {
-		if (queue->entity == &queue->_vm_bind_entity[0])
-			drm_sched_entity_flush(queue->entity, MAX_WAIT_SCHED_ENTITY_Q_EMPTY);
+		msm_submitqueue_close_vm_bind(queue);
 		list_del(&queue->node);
 		msm_submitqueue_put(queue);
 	}
@@ -336,7 +351,7 @@ int msm_submitqueue_query(struct drm_device *drm, struct msm_context *ctx,
 
 int msm_submitqueue_remove(struct msm_context *ctx, u32 id)
 {
-	struct msm_gpu_submitqueue *entry;
+	struct msm_gpu_submitqueue *entry, *queue = NULL;
 
 	if (!ctx)
 		return 0;
@@ -348,16 +363,23 @@ int msm_submitqueue_remove(struct msm_context *ctx, u32 id)
 	if (!id)
 		return -ENOENT;
 
-	guard(rwsem_write)(&ctx->ctxlock);
-
-	list_for_each_entry(entry, &ctx->submitqueues, node) {
-		if (entry->id == id) {
-			list_del(&entry->node);
-			msm_submitqueue_put(entry);
-			return 0;
+	scoped_guard(rwsem_write, &ctx->ctxlock) {
+		list_for_each_entry(entry, &ctx->submitqueues, node) {
+			if (entry->id == id) {
+				list_del(&entry->node);
+				queue = entry;
+				break;
+			}
 		}
 	}
 
-	return -ENOENT;
+	if (!queue)
+		return -ENOENT;
+
+	/* Not under ctxlock: destroying the entity can wait for its jobs */
+	msm_submitqueue_close_vm_bind(queue);
+	msm_submitqueue_put(queue);
+
+	return 0;
 }
 
-- 
2.43.0

