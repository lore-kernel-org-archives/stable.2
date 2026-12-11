Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004027;
	b=m7LBkLzDCQChOaLh/rJ3uv4HR56zEQV5jTo4Wjo4xsNbAtgAi5qC7I0i+vK/3QxqCFAB
	 PqnoF9vdL25n8ZotYmhUgEjIPcdtrXz8vjXbBJ8SntkRTgazJJHMRRiDGOciFJ+9Fgufy
	 GP8aelduYCxEgPpRLt0meYH64ZJhlU5SErU/7zHcY2sLHa5e3Uz8fEAfQbwrzaJV9nT57
	 NIWrxcYlEv8dXNB3t7SHiv2qaJ/T4z+ZQfiYbAiBgdjpOCXN5TabUOjFBBDACTen05Xa0
	 LC6SDQxKatoVL7qn9E7IKo6Dou/vLPrSgAlHIbGaE0xyreQrgyWqY916aNTksxEdLnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GgKDpVUcwjyp+Mz9h7yXMvSa1tDFmQ4cLTI7TfsYooM=;
	b=UebIDy5kBYtUoye3NmgMR530WwmjKIRoeF+7c3TACn1qPzFjHK+rV2ZRD/MJ0/L+jan8
	 OdEPB8qXyeROK4RuLNcMXYJJG4VW1zlnTiyHKi1vI9ttYIiRKjfD1lGtWtECYkohkvWSL
	 ONeqETP62x+pWEginpKzET+nxFOiM3ZM1Qx0OC8lvVSj6jyXjrd4r+Z2WzrMqwJekdo9j
	 D//FzJiLhy1Dhjf/zbmM3UCxBv//qnNHf0+xCetrRLhOOjHPgZ88D+IEUIMo6hmoQPRDA
	 ZxZE0jEYoHt2Ucktc3TgpOLfA755Rh9lJ2MvA4PO8FH5MxckZxQKSyZhij5WdPnf2bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bp17BSm3;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251A1606A68D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251A1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bp17BSm3
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b61c698e77so40750c88.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004026; x=1797608826; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GgKDpVUcwjyp+Mz9h7yXMvSa1tDFmQ4cLTI7TfsYooM=;
        b=Bp17BSm3TJ9IWeaEXdXBhOVrb7+RvJYfRoD2HnBLtq72vTMAu1O3Z2jnePEBIkFFOM
         PisKmV851dyAuwM/tpmX3tTeKxMyrVkDsvSoH2oIO58neP6aKPyhHI4rtL1kkluKB+WH
         gp6K8M1ZdR3E4Hc0n5GsLe+P1lce8liC51dhy3OLwla+bslc5uAo/yThMjippaVgA3yR
         5IukUpwt7plwkDSV9lYSsJIWXUhnwY0c+GFTockZy9mNBopbMhSfX+NTwqNvdJ8QEnz7
         ncuRt8UmnYxJk8jI4dIQtFzWA4lghcMTnUJ5Wx39q2LKnwQE7AVoh0kb0+fZa+C6xV4R
         nX7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004026; x=1797608826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GgKDpVUcwjyp+Mz9h7yXMvSa1tDFmQ4cLTI7TfsYooM=;
        b=AoJxwpzInV7RBKt8xuLbH1JV0mIUXlp0E0O+DO0T3+gj92KRsQ0Kyo5/TNjlcYowMH
         /VhNw83WeIL/J3daBD2iPZfqFt+bjnUn2Ix1h/DWDFle3DnzNs8MR+YRTj7d+lzVq8dt
         Uyip3VJC4vyuTogY8McnyTjfqEsqvtRWjvm9JIHkFY2AoVLQvUkmI4DmDIkFOj4S4ALw
         7vsfHt9FUMjxS+0O1X/zo33qZ++hPRu/Xh7XVqSev6H4rXSkfYxOJdIgzMy3U4YI8MKu
         ULgo2AGSySun3AhRh7m+qNDISFHEsK1zAXMHKtL/PQ/G2/EpN48rW6xecwUr26lDSNs3
         vjug==
X-Forwarded-Encrypted: i=1; AL+hErEH8xC7BO3lewn97wgQrN7RYJY/kLk0yhcdsnPqe/3v5xg4SiyReeOn8sX4u8ZHrj8QFqq1Z7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+UeNp7uoWS24m4jHP8ufwzkNYReLeErX+SUranQfkRJ00Z6/J
	5iPQNFEPpMywG3x5DLGCk+WiYlhS3pGGELuWbnpMhPTMC1yHcIKL9FwC
X-Gm-Gg: AZFdTZcH7hzbvgObnrevrCQhhBcJING/uZpT7rrc8c7AlIAq7sU0mlR7c4ocmPTIVH+
	uQU5MC5l5E7JKZYZriUUz5FyJUvzXGUi1Rcq3jHsJ2f9g6fA3ghT/0jAQw2YwpB+khVELTqvv6m
	WcNW/Jj7aMTkaPMfYgm/CsTXXAEn9yVXRqeuAD/B09aSXCDW2pLd4rVm/TUxPxqYOWzEPpW4Xt+
	ZisTNpntbXHzyqaCTphGQflcoLNsQBixigGnA/1E/N5JjYcOkVCUQcefhWYYM23ogcnHURVgrM8
	vHZ3zhOTxR2ff5ytiw+PqjZQg/ZLaMwf06AByvj4/mlycNx6Vyv980DRWtfAodT0sh3usm1UCwr
	23+SklmzEaiZRcdvmUA5ADcE5n4KDKkGXl6JxgMgtwuzyTxxU/hMomwbV+5wXYb+bMNeORGQlbw
	iXvHDPv+6coXcd3ldXqzqfl/q8cBZWIESTab1gjOaLDeK77QaZokPRk7K0OLuaY8ehFmzaQvQpM
	YQvSWpSyJnYxfdxANaXvWMLi9Rf8lwFAaNx1E15mkePzJsHqNCH8cOlop5ELOXmEuEpxD3w5GtX
	4CjXzN/CY+dEPi3IBNMQhCMjiZz3jeAO2BxksJC+PFmz1iaxyC4gF7XW4V8kVFHdCm1Xz6h0fnG
	aXxj+5gbim6sBPoeuVuXPb9N3
X-Received: by 2002:a05:7022:b190:20b0:1b5:d170:5f55 with SMTP id a92af1059eb24-1b614d4554fmr4391323c88.1.1797004026013;
        Fri, 11 Dec 2026 07:47:06 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm7128196c88.1.2026.12.11.07.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:47:05 -0800 (PST)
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
Subject: [PATCH v6 2/4] drm/msm: Release the pins and ops of a killed VM_BIND job
Date: Sat, 12 Dec 2026 00:46:47 +0900
Message-ID: <20261211154649.1780-3-arpe1618@gmail.com>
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

msm_vma_job_run() applies the pgtable updates that vm_bind_job_prepare()
queued for a VM_BIND job, drops the GEM object references that
vm_op_enqueue() took for them, and unpins the BOs of the job. When the
entity of a job is killed, e.g. on SIGKILL while the process exits, the
scheduler frees the job without running it. msm_vma_job_free() then
frees the queued ops without applying them and without dropping their
references, and leaves the BOs pinned. Besides the leaks, the VM no
longer matches its pgtables: for example, the pages of a VMA that was
unmapped from the VM are still mapped.

The scheduler only frees a killed job once its dependencies have
signalled and the job queued before it on the same entity has run or
been killed, so the jobs that it depends on, and those queued before it
on its entity, have run and applied their updates by then, unless they
were killed themselves. In msm_vma_job_free(), apply the queued updates
the way msm_vma_job_run() does on error: skip the maps, but apply the
unmaps, so that the references that the ops hold are only dropped once
their pages are unmapped, and mark the VM unusable. Killed jobs can be
freed concurrently, but as they only unmap, their order does not
matter. If one of the unmaps comes before the map it undoes, which a
job of another queue has not applied yet, that map is skipped, as the
killed job marks the VM unusable under mmu_lock before it drops the
lock. Move that part of msm_vma_job_run() into a helper for this. Also
clear bos_pinned once msm_vma_job_run() has unpinned the BOs, as
msm_job_run() does for submits, and unpin the BOs of a job that still
has them pinned, taking the object lock, as the job's fence does not
keep them busy anymore.

The scheduler signals the fence of a killed job before it frees the
job, so a job that waits for it can apply its updates first. A map into
a range that the killed job still has to unmap then fails, as the pages
are still mapped, and marks the VM unusable.

msm_ioctl_vm_bind() frees the job when the ioctl fails, without waiting
for its dependencies or the previous jobs of its queue, so the queued
updates of such a job must not be applied. Move the freeing itself
into vm_bind_job_free(), and call that directly from there.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-214234@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
Unchanged since v5.

At commit 2e6a8a1fe2b2, msm_vma_job_run() still unpinned the BOs under
the object lock, and msm_gem_vm_unusable() did not exist yet, so older
stable trees need an adapted backport.

Julius Bairaktaris' "drm/msm: Keep objects of queued VM_BIND unmaps
busy", now in msm-next, keeps the objects of queued unmaps busy with
the job's fence. For a killed job, the scheduler signals that fence
before it calls free_job(), so these objects are no longer busy for the
short time until this patch applies the unmaps. Patch 3 keeps them
pinned until then. Without this patch, the unmaps of a killed job are
never applied.

Not addressed here, as before this patch:
- The error path of msm_ioctl_vm_bind() still frees the queued ops of a
  failed job without applying them or dropping their references. Their
  unmaps could only be applied after the job's dependencies and the
  previous jobs of its queue, i.e. by queuing the job anyway.
- The issues in the error handling of vm_bind_job_prepare() that
  Sashiko listed for v2: a VMA left in the VM when vm_op_enqueue()
  fails, which a later remap of a MAP_NULL area turns into a NULL
  dereference, and the vm_bo reference in msm_gem_vm_sm_step_remap().

 drivers/gpu/drm/msm/msm_gem_vma.c | 96 ++++++++++++++++++++++++++-----
 1 file changed, 83 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 9b641fae5f1e..46f91a426882 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -713,16 +713,17 @@ static const struct drm_gpuvm_ops msm_gpuvm_ops = {
 	.sm_step_unmap = msm_gem_vm_sm_step_unmap,
 };
 
-static struct dma_fence *
-msm_vma_job_run(struct drm_sched_job *_job)
+/*
+ * Apply the pgtable updates queued for a job, and drop the references that
+ * the ops hold.  If ret is an error, or one occurs, the remaining maps are
+ * skipped, but the unmaps are still applied, as the pages they unmap must
+ * not be freed while they are still mapped.
+ */
+static int
+vm_bind_job_apply_ops(struct msm_vm_bind_job *job, int ret)
 {
-	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
-	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
-	struct drm_gem_object *obj;
-	int ret, err;
-
-	vm_dbg("");
+	int err;
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
@@ -732,7 +733,8 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	 * pgtable updates of the VM, so that once it is set, the maps of every
 	 * job that runs later are skipped.
 	 */
-	ret = vm->unusable ? -EINVAL : 0;
+	if (vm->unusable && !ret)
+		ret = -EINVAL;
 
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
@@ -779,6 +781,21 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	vm->mmu->prealloc = NULL;
 	mutex_unlock(&vm->mmu_lock);
 
+	return ret;
+}
+
+static struct dma_fence *
+msm_vma_job_run(struct drm_sched_job *_job)
+{
+	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
+	struct drm_device *dev = job->vm->drm;
+	struct drm_gem_object *obj;
+	int ret;
+
+	vm_dbg("");
+
+	ret = vm_bind_job_apply_ops(job, 0);
+
 	/* This also dumps the VM log: */
 	if (ret)
 		msm_gem_vm_unusable(job->vm);
@@ -789,16 +806,23 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		msm_gem_unpin_active(obj);
 	}
 
+	job->bos_pinned = false;
+
 	mutex_unlock(&dev->gem_lru_mutex);
 
 	/* VM_BIND ops are synchronous, so no fence to wait on: */
 	return NULL;
 }
 
+/*
+ * Free a job, whether it ran or not.  Ops that are still queued are freed
+ * without being applied.  Their object references are not dropped, as the
+ * pages of their unmaps may still be mapped, but note that this does not
+ * keep the shrinker from purging or evicting those objects.
+ */
 static void
-msm_vma_job_free(struct drm_sched_job *_job)
+vm_bind_job_free(struct msm_vm_bind_job *job)
 {
-	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
 
@@ -806,7 +830,20 @@ msm_vma_job_free(struct drm_sched_job *_job)
 
 	atomic_sub(job->prealloc.count, &vm->prealloc_throttle.in_flight);
 
-	drm_sched_job_cleanup(_job);
+	drm_sched_job_cleanup(&job->base);
+
+	/*
+	 * A job that was killed before it ran still has its BOs pinned.  The
+	 * job's fence does not keep them busy anymore, so take the object lock
+	 * to unpin them.
+	 */
+	if (job->bos_pinned) {
+		job_foreach_bo(obj, job) {
+			msm_gem_lock(obj);
+			msm_gem_unpin_locked(obj);
+			msm_gem_unlock(obj);
+		}
+	}
 
 	job_foreach_bo (obj, job)
 		drm_gem_object_put(obj);
@@ -832,6 +869,34 @@ msm_vma_job_free(struct drm_sched_job *_job)
 	kfree(job);
 }
 
+static void
+msm_vma_job_free(struct drm_sched_job *_job)
+{
+	struct msm_vm_bind_job *job = to_msm_vm_bind_job(_job);
+
+	/*
+	 * A job that the scheduler frees without having run it was killed,
+	 * e.g. because its entity was destroyed.  Its queued updates were
+	 * already applied to the VM's address space, but not to its pgtables.
+	 * The scheduler has waited for the job's dependencies, and for the job
+	 * before it on the entity to run or be killed, so apply its unmaps now,
+	 * before the references to the unmapped objects are dropped, and give
+	 * up on the VM, as its maps are skipped.  Killed jobs only unmap, so
+	 * the order in which they are freed does not matter.
+	 *
+	 * The scheduler signals the fence of a killed job before it frees the
+	 * job, so a job that waits for it can apply its updates first.  A map
+	 * into a range that this job still has to unmap then fails, and marks
+	 * the VM unusable.
+	 */
+	if (!list_empty(&job->vm_ops)) {
+		vm_bind_job_apply_ops(job, -ECANCELED);
+		msm_gem_vm_unusable(job->vm);
+	}
+
+	vm_bind_job_free(job);
+}
+
 static const struct drm_sched_backend_ops msm_vm_bind_ops = {
 	.run_job = msm_vma_job_run,
 	.free_job = msm_vma_job_free
@@ -1672,8 +1737,13 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	}
 
 	if (!IS_ERR_OR_NULL(job)) {
+		/*
+		 * Not msm_vma_job_free(): the job's dependencies and the
+		 * previous jobs of the queue may not have completed, so its
+		 * queued updates must not be applied here.
+		 */
 		if (ret)
-			msm_vma_job_free(&job->base);
+			vm_bind_job_free(job);
 	} else {
 		/*
 		 * If the submit hasn't yet taken ownership of the queue
-- 
2.43.0

