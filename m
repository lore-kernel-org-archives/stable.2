Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070342;
	b=nnpHPBA25DPKMCPjxAE+OfXwQMkmYjmxLL+7Hl9HkuinYzwDqY+WE0y5nLYM40kNZf2c
	 ks/de44WmQOhjpyuBXRXzDJl/5KciGwVe8W046B9xFdshlkR/ZizzFqVKWmd/bsC274S4
	 2JeMWYFKujBYlSYceuIL+bRfeEdrRxt6DlaPY58+xFxry1C3Myw5rervNkQ/NLxnJqxmC
	 KyTEN2Z7XCLMQl1ny7uf5dtTWY8bj7DpJErcNqJ3mUZ9+jkSCZ/mkX0qbUxNceHOMy5Mj
	 hgJcq0USDOwu3/T6rX4AgTks/IpRORtzWbgjJEnu1up5b5bo6sADIS8pilhL8ZWMQKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LaX1uvympo7H9bjnKTjC5Q27i9bhPTk2J7Ld4mVwkNA=;
	b=z8fsSsqb9HHRsHLoymf5WishaDeEm1F3wkLxlPJg9IoSbiCiOjn7q0i17SbuE5YDZIOZ
	 ew7zcz0u8JfilAfMD020UjOBLwaMNzi7OqyeICMvNjnYBOw+5zitSagoxXyeGEG9oqEBM
	 UuWbtE5TruPuEfOGj7Ab3ScWcZTp4cGCvpIV6RYLgv0dJD1kOabFaEd5pekhrjD0CAyBD
	 Bs7vByhe3r92LDaOj8BLQByvtuKCzcjxvRAZO0pe7IcFbD6viTGmyt0KxrYIJG1exY/ri
	 Vwxmu0lF5VrXnxx5sW9RGzFI0bBf42uybkp6QRFaYuI6RCCautHgqVZOgxYle3ecNUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDDb7hZF;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB3560A261F
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB3560A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDDb7hZF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38751528506so247483eec.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070340; x=1797675140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaX1uvympo7H9bjnKTjC5Q27i9bhPTk2J7Ld4mVwkNA=;
        b=PDDb7hZFxuo69O3MbphzThEeHexsP4wFfSDyAuUqgPRpWr/OzyIqsl+KGPhG+1ZkF5
         vYN7v1d4AfTtwCrEBejfKoA8N5QCgqoSyr8znFSuSzuHRxayj7gkJhIRWeyR25aauTuJ
         ywmRR3XkoOm7qdwIrKRdF4u7+FpzUIUf2pFWdqdmKizmDvuBzTfjzd0Mka0wnBt7m1b6
         qFP5dzST4f6mHXCwYNnIWBZztnfie3gOwYNCDdUv/TKbfCieAcGKMakz2c11RB9mCVCw
         MzUOlt3errU3Qg5jvfQcHjFWjAwDv/vJKv3ytfj3ckU47hGjKOAxs/g4culgdGfXzARF
         au4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070340; x=1797675140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LaX1uvympo7H9bjnKTjC5Q27i9bhPTk2J7Ld4mVwkNA=;
        b=mjkvpijOX0W3L9aiA/IFonZNeLOn9Ivmsm8cam7ye945L7a6eLzT4LYOA63vS+a7oa
         3hviYww5duSVsJzA70f8y74BgdW5UfM8Jgg/GF32aHr+x5TqjzBjDtlrjr+A9WsladFB
         Al4Qphwv1O+oi6zTc+Qq1xUfH7Zp+dg/E1oc2+GPSCjcDQXWpIHxHo3EkwH8rC7l8xay
         inCly/8TzvrM8O7TepwPNOEVC7aB9VbHnCXn+EDmSpmQ+76q/u2UdR4ANrwPgHbpFV9j
         9CCXWOyjB+Smj78SL6jeCyN1MZoHvVFf1ENSklKIdcp7lSw45hIiSfbvyPRhLl7VGFTv
         dFKg==
X-Forwarded-Encrypted: i=1; AL+hErHQFEh7ENnsVTzz0u05iQh6N59jvZHWPKG2R+ZuNrkABI7svxo7Z2VGNHchKVrBA/RB40GRuX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG8K9RFA28rZCSpYjxGibaR5WvKjnihvAs+B1I8shPHPjoslyj
	eVeYkehKAwdx3qTB/n+yIuAv3+FBaQTe2fJq9gbQdHz1u5Kn/L4CmQOM
X-Gm-Gg: AZFdTZcJPLQvqnZoRMCGiz87crrMDlAEFZLYesOdS5ZiA+6pb6FIr+XBznRwmtuRyui
	qEeGwixBegFMR572RED5a6p/68TYFQg8pM+eP/M1rnOOC9TIXGuPxCLQaR5Q5ehmQhaCMf0eZ67
	4fG68zp5B0uuUuI7j4hcVOrpdwlpJec4104mYeUEsJJzoy5uxcVOgFSg8JB+Sa1JnY+E6cawntb
	XG6RC5gw3xxSdsOKu1Z8A/a1KBhhaIx9F7fZ1pUf+1MbK6Orvj3ujEJE5Io9OVGe5ai+nOwneg5
	M/metRXWkvit/iIzCSuOD9c+DCLrhusn32df40QRl3uHryuav8TuNmZZCqbaqiNOfck80OoZISP
	SlmS6P0HuH1omcQ0vjV1IMRoQrr7TUJ3iG9NoY6e0LsPOU3MPmbOIzB/DSOFGKVMNtrtBMPByO2
	APq+S8o8wiEYKLaACocNoQMap8+MfDysKiKVhNIqn2PANCUooVLvzgAtX5lPd2w4ZiW+UXTwd09
	NPwf+GsIHZI1lu+s+iCRFlDgZn1Y5GH1oYGDQy6s56rNXB6nLp2ewepkDbiVzbPbgX9WCBTvaly
	sH4aXwZQ4K8w7b4xIvXQOyOSNSvS4/eZkL8hrWQeliwbGJx3OUqEHuOmR+wygEyuJll1u4mHXs6
	rYxU=
X-Received: by 2002:a05:693c:4018:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-389f481710amr1973691eec.1.1797070339749;
        Sat, 12 Dec 2026 02:12:19 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:12:19 -0800 (PST)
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
Subject: [PATCH v8 4/5] drm/msm: Keep the objects of queued VM_BIND unmaps pinned
Date: Sat, 12 Dec 2026 19:11:51 +0900
Message-ID: <20261212101152.1472-5-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212101152.1472-1-arpe1618@gmail.com>
References: <20261212101152.1472-1-arpe1618@gmail.com>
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

When vm_bind_job_prepare() queues an unmap, it closes the VMA right
away, so the shrinker no longer sees that mapping when it purges or
evicts the object, and only the job removes those pages from the
pgtables. Commit dca2f1b25860 ("drm/msm: Keep objects of queued VM_BIND
unmaps busy") adds the job's fence to the object to keep the shrinker
away until then. When the entity of the job is killed, though, e.g. on
SIGKILL while the process exits, the scheduler signals that fence
before it frees the job, and msm_vma_job_free() applies the unmaps only
then, since patch "drm/msm: Release the pins and ops of a killed
VM_BIND job". In between, the object is neither busy nor pinned, so the
shrinker can purge or evict it while its pages are still mapped.

Pin the objects of the queued unmaps once vm_bind_job_prepare() has
returned, while they are still locked, in one go under gem_lru_mutex,
as vm_bind_job_pin_objects() does for the BOs of the job, unless no
unmap of an object was queued. Unpin them once their unmaps have been
applied: in msm_vma_job_run() along with the BOs of the job, and for a
killed job in msm_vma_job_free(), taking the object lock as
vm_bind_job_free() does for the BOs. vm_bind_job_apply_ops() hands the
ops of the unmapped objects back for this, as it runs under mmu_lock.

When the ioctl fails after queuing unmaps, which since the previous
patch takes a failed memory allocation, it frees the job without
applying them, and leaves their object references in place, as their
pages may still be mapped. The objects of those unmaps are pinned as
well, also when vm_bind_job_prepare() itself failed, and stay pinned,
so that the shrinker cannot free those pages either.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
v8: vm_bind_job_pin_unmapped() returns early when no unmap of an object
was queued, so a VM_BIND ioctl that only maps no longer takes
gem_lru_mutex for it, as Sashiko pointed out in its review of v7.

v7: the objects are pinned in one go once vm_bind_job_prepare() has
returned, instead of under gem_lru_mutex for each unmap that
vm_op_enqueue() queues.

The objects of the unmapped VMAs stay locked from
vm_bind_job_lock_objects(), which locks them through
drm_gpuvm_sm_{map,unmap}_exec_lock(), until drm_exec_fini(), and the
shrinker only trylocks objects, so it cannot get to them between the
closing of their VMAs and the pin. An unmap is only queued for a VMA
that is marked mapped, and the shrinker clears that mark when it unmaps
a VMA before dropping the pages, so a pinned object is resident.

For a job that runs, the pin overlaps with the fence of dca2f1b25860
("drm/msm: Keep objects of queued VM_BIND unmaps busy"), which is in
msm-next with a stable tag, and this applies on top of it.

 drivers/gpu/drm/msm/msm_gem_vma.c | 101 ++++++++++++++++++++++++++----
 1 file changed, 90 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 10464b01a37e..4655cf73ac76 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -121,6 +121,8 @@ struct msm_vm_bind_job {
 	struct list_head vm_ops;
 	/** @bos_pinned: are the GEM objects being bound pinned? */
 	bool bos_pinned;
+	/** @has_obj_unmaps: has the unmap of a GEM object been queued? */
+	bool has_obj_unmaps;
 	/** @nr_ops: the number of userspace requested ops */
 	unsigned int nr_ops;
 	/**
@@ -496,6 +498,9 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 	if (op->obj)
 		drm_gem_object_get(op->obj);
 
+	if (op->op == MSM_VM_OP_UNMAP && op->obj)
+		arg->job->has_obj_unmaps = true;
+
 	return 0;
 }
 
@@ -717,10 +722,13 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops = {
  * Apply the pgtable updates queued for a job, and drop the references that
  * the ops hold.  If ret is an error, or one occurs, the remaining maps are
  * skipped, but the unmaps are still applied, as the pages they unmap must
- * not be freed while they are still mapped.
+ * not be freed while they are still mapped.  The ops that unmapped objects
+ * are moved to @unmapped instead, for the caller to unpin those objects once
+ * mmu_lock is dropped, and then to free the ops with vm_bind_ops_free().
  */
 static int
-vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
+vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret,
+		      struct list_head *unmapped)
 {
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	int err;
@@ -762,6 +770,12 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 			err = vm_unmap_op(vm, &op->unmap);
 			if (err && !ret)
 				ret = err;
+
+			/* Pinned, see vm_bind_job_pin_unmapped(): */
+			if (op->obj) {
+				list_move_tail(&op->node, unmapped);
+				continue;
+			}
 			break;
 		}
 		drm_gem_object_put(op->obj);
@@ -784,17 +798,32 @@ vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 	return ret;
 }
 
+/* Drop the object references of the ops, and free them: */
+static void
+vm_bind_ops_free(struct list_head *ops)
+{
+	struct msm_vm_op *op, *tmp;
+
+	list_for_each_entry_safe(op, tmp, ops, node) {
+		drm_gem_object_put(op->obj);
+		list_del(&op->node);
+		kfree(op);
+	}
+}
+
 static struct dma_fence *
 msm_vma_job_run(struct drm_sched_job *_job)
 {
 	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
 	struct drm_device *dev = job->vm->drm;
 	struct drm_gem_object *obj;
+	struct msm_vm_op *op;
+	LIST_HEAD(unmapped);
 	int ret;
 
 	vm_dbg("");
 
-	ret = vm_bind_job_apply_ops(job, 0);
+	ret = vm_bind_job_apply_ops(job, 0, &unmapped);
 
 	/* This also dumps the VM log: */
 	if (ret)
@@ -806,19 +835,25 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		msm_gem_unpin_active(obj);
 	}
 
+	/* The job's fence also keeps the unmapped objects busy: */
+	list_for_each_entry(op, &unmapped, node)
+		msm_gem_unpin_active(op->obj);
+
 	job->bos_pinned = false;
 
 	mutex_unlock(&dev->gem_lru_mutex);
 
+	vm_bind_ops_free(&unmapped);
+
 	/* VM_BIND ops are synchronous, so no fence to wait on: */
 	return NULL;
 }
 
 /*
  * Free a job, whether it ran or not.  Ops that are still queued are freed
- * without being applied.  Their object references are not dropped, as the
- * pages of their unmaps may still be mapped, but note that this does not
- * keep the shrinker from purging or evicting those objects.
+ * without being applied.  Their object references, and the pins of the
+ * objects that they unmap, are not dropped, as the pages of their unmaps may
+ * still be mapped.
  */
 static void
 vm_bind_job_free(struct msm_vm_bind_job *job)
@@ -880,17 +915,31 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	 * already applied to the VM's address space, but not to its pgtables.
 	 * The scheduler has waited for the job's dependencies, and for the job
 	 * before it on the entity to run or be killed, so apply its unmaps now,
-	 * before the references to the unmapped objects are dropped.  This
-	 * also gives up on the VM, as its maps are skipped.  Killed jobs only
-	 * unmap, so the order in which they are freed does not matter.
+	 * before the unmapped objects are unpinned and their references are
+	 * dropped.  This also gives up on the VM, as its maps are skipped.
+	 * Killed jobs only unmap, so the order in which they are freed does
+	 * not matter.
 	 *
 	 * The scheduler signals the fence of a killed job before it frees the
 	 * job, so a job that waits for it can apply its updates first.  A map
 	 * into a range that this job still has to unmap then fails, and marks
 	 * the VM unusable.
 	 */
-	if (!list_empty(&job->vm_ops))
-		vm_bind_job_apply_ops(job, -ECANCELED);
+	if (!list_empty(&job->vm_ops)) {
+		struct msm_vm_op *op;
+		LIST_HEAD(unmapped);
+
+		vm_bind_job_apply_ops(job, -ECANCELED, &unmapped);
+
+		/* As for the BOs in vm_bind_job_free(): */
+		list_for_each_entry(op, &unmapped, node) {
+			msm_gem_lock(op->obj);
+			msm_gem_unpin_locked(op->obj);
+			msm_gem_unlock(op->obj);
+		}
+
+		vm_bind_ops_free(&unmapped);
+	}
 
 	vm_bind_job_free(job);
 }
@@ -1445,6 +1494,32 @@ vm_bind_job_pin_objects(struct msm_vm_bind_job *job)
 	return 0;
 }
 
+/*
+ * Pin the objects of the unmaps that vm_bind_job_prepare() queued, also when
+ * it failed after queuing some of them.  Their VMAs are closed already, so the
+ * shrinker can no longer remove these pages from the pgtables, but it cannot
+ * get to the objects yet, as they are still locked.  The job's fence keeps
+ * them busy until the job runs, but the scheduler signals the fence of a
+ * killed job before the job is freed and its unmaps are applied.  So keep the
+ * objects pinned until their unmaps are applied, see vm_bind_job_apply_ops().
+ */
+static void
+vm_bind_job_pin_unmapped(struct msm_vm_bind_job *job)
+{
+	struct drm_device *dev = job->vm->drm;
+	struct msm_vm_op *op;
+
+	if (!job->has_obj_unmaps)
+		return;
+
+	mutex_lock(&dev->gem_lru_mutex);
+	list_for_each_entry(op, &job->vm_ops, node) {
+		if (op->op == MSM_VM_OP_UNMAP && op->obj)
+			msm_gem_pin_obj_locked(op->obj);
+	}
+	mutex_unlock(&dev->gem_lru_mutex);
+}
+
 /*
  * Unpin GEM objects.  Normally this is done after the bind job is run.
  */
@@ -1686,6 +1761,10 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		goto out;
 
 	ret = vm_bind_job_prepare(job);
+
+	/* Also on error, as some unmaps may have been queued already: */
+	vm_bind_job_pin_unmapped(job);
+
 	if (ret)
 		goto out;
 
-- 
2.43.0

