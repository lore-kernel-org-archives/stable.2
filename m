Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035678;
	b=om2E+JMKZ90nCAMu30qURYLT3Tn0yeDyn2bpZn39irFOVam3qa+CsgbVhHBpq9eRPs9Y
	 74Uh82abx/2aZfq1Dh+Xlev65u7Tx2oA5VuOm/nGb1WE6D1A5zoG8HMe/sMpyTmbsxFM+
	 MJhJqFSR/VuEPHo0qhpZa4tvLxPp+9hUpgzb6zmWyvEI6wizPpbPQs43sorF14dtZR+ei
	 POX8pyjHI0PiDgPmioJhx/jmhGhApcT5BlwULv1qdjZKQVICn8cqgQsCe/er5TRSG0l49
	 thza36TpY1F7GRYz9XNv0nDI3PABL3O1dmcm7Ozr/ur/umOJEQKCFerrlWz3j+hxSPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
	b=fJgwoDZkrZrBMi9t6kCedzCTJlT2dabLU5NYZLKDxPivYwunz2E2YNizli1yCMDoev9K
	 vyBGR79Sw8zZrbadlehQEzXLZsxH5odEWnV/UdS/BvFREmpRmvR7T8UhljfukO26CpJKi
	 eh/l+ew7unVRpaMRDbX4VFZ7Hy3n9iH96eA7SDuFSds38g7cyJ0T0dk1IZul82LJ6aj7X
	 HASs6KiD8t5LmFw5P34IXDX2wl1ZeXvNZEOfFUmA4nzwAR4J+Myj1KN1jI1ohqdKraNwM
	 N7XvoxSEo4OqG6follMIwwpxkL4OW6CuRBKY0MtjVc2PfAZxdpiU2Cu1Yz2ZmMSAemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jgve23gu;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB4F606A32F
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB4F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jgve23gu
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14d650fedso117402a12.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797035677; x=1797640477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=Jgve23gugnlE6wzGPFDQ2vR+B1dOzExDQVQ2VxFNJQ03XBq0luJKbYxnoOyDJ5IdyS
         fRlVdmShS9iGj5AgIQoFIDLGZ3HOrGntUrPJHdwYo117+MI131Qn9FsVzRHY5VwmmXCz
         oer/qAzMi6bhBuwU9V2GWckfOs9acfRNKUjxe4t/m+EaTs4PXVJpUmhpaIMw751w95R0
         +tCm/qge/AJm+hvDD7cSlR8gjtG8Y/DES3DzJMcKlXhhyocnk+d8sbKPAbTcbGjts9Sj
         Bemy96e1f686+KnaYeXhsZct6e+y5ZrGjmvdNHawxtQAk52ZUqIQmgmFQ1+50MtXwMdn
         Crzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035677; x=1797640477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=qk2gwOPRqbn+WWQBfbev89QfwOqReQN/1yufl1kpvwQNor//vzBpyoeQL63AagBtdS
         lstf8zMq74Iq4OWkIMgcbbYcoALvf0SzFpuCXLT4S2Vb7KpiFsYFqj+nKvEspdn8eM6e
         mpYZhPYnmKbDJEMm0wfdrv/ICpH1W2AVOR91sBmgXfziwKJuZWSJhjCBH+xN2wZk8yBi
         i9O/GJaVNnbKu3jiiu8ZlRRmNj57muKrfsQEhoTaOO14MYChVB2MvEpRstysoBpRcwgl
         X93ACryYTEihvA5Icb2mPgpqoFbX270ZyqB60KeY4L9qVvkTVV65DRazm9nuUJq5dGuB
         s1DQ==
X-Forwarded-Encrypted: i=1; AL+hErHEBrCJG+idRsKBDnceqbn4ScZhNWO0LoyswzbBSnFVp4uLqVl3g+LOTQIsaExv8q3vA1Mwlxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjaHCHPSwe0U2G/46wHzV/xC+IDtDQmB1awEBu30rXGQjaNICY
	M2xNeiE+9FvlAOIoJdAvxD5PPL/e8W7dZkH4ZL7Z7dGBcGvw5Zb2V2y6
X-Gm-Gg: AZFdTZdT5yPSgOehlwX97M3BENJNTLHVfz1MYHu8Jsjj05lzCjl6IiHQhyJh3g7F+Hj
	3ojLCYeXq2TwOhGwV9352ZOhBugZxFPt+KO7UR6nVJ3vkS8MPh4CzFxe/30W0ll7C05YfSyDDnE
	1VQcsJSANv4nW/ZbHHAT99Rsb65ASXq2IIka8nH8Gor46km7hWNzKwey0jlsY/ulyyGO1NZ3zuG
	QBZhiarx9f9/4caNtdS8tgSiIUS7NbjnnfCgxoCT+OqqffOOODaWxoi+URU5lCOCNJGczuNM2WR
	548snEUl3y9G5tclPoOVZLjoVB8ltenqPucbHEa9yB/eHr6b2DXximJ+6pYXYZ8ws7/QmRrewpj
	GcX++M3Lxb9C7uH3d7dXX7E3vpswENPkpjQ77vI7dSPs4Jfd5vytb3Wccs8yS/K2mCuZCJdiSPZ
	DYC1lqrAeHjzBn8zGk9dKAmNraoQ+BwsWLJrrQMLU45Y8QnUC1ghYOnR5cJy6bKo6GrJ5aDuzzk
	zGSqaCixbtCri081Mvl571NgLHJOQ+CJMFfYqyrvrRXHqa8KAjpJ5919p3yv6gUWFP1YVFvEWaa
	Jx3qeQFhKK0pYQ3/877W/WK+nOiKDesHy1UFHVIkdAqf+zxYthqPXvlwrpv9C7T0fIf1/m8RK+E
	TBVE=
X-Received: by 2002:a05:6a00:3beb:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8e893a79e1dmr3102194b3a.0.1797035677028;
        Fri, 11 Dec 2026 16:34:37 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a3606dsm2714396b3a.54.2026.12.11.16.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:34:35 -0800 (PST)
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
Subject: [PATCH v7 1/4] drm/msm: Mark the VM unusable on VM_BIND unmap errors
Date: Sat, 12 Dec 2026 09:34:20 +0900
Message-ID: <20261212003423.999-2-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212003423.999-1-arpe1618@gmail.com>
References: <20261212003423.999-1-arpe1618@gmail.com>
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

msm_ioctl_vm_bind() updates the VMAs of the VM right away, and queues
the matching pgtable updates on the job, but the VM_BIND jobs of
different queues are not ordered against each other. If userspace does
not order them, a job can unmap a range before the job of another queue
that maps it has run. If nothing is mapped in the range at that point,
the unmap finds nothing mapped, and the map that runs after it leaves
pages mapped that no VMA tracks and that nothing keeps alive.

msm_iommu already returns an error when part of the range to unmap is
not mapped, but vm_unmap_op() ignores it. Return the error, and handle
it in msm_vma_job_run() like a failed map: skip the remaining maps of
the job and mark the VM unusable, after which SUBMIT and VM_BIND fail
with -EPIPE. Check and set vm->unusable under mmu_lock, which
serializes the pgtable updates of the VM, so that the maps of every job
that runs later are skipped, including a map that was queued before
the unmap but runs after it. msm_gem_vm_unusable() is also called
outside of the jobs, so set it under mmu_lock there as well.

This does not catch an unmap that runs while the range still holds the
pages of an older mapping, e.g. one whose own unmap is queued on a
third queue: that unmap succeeds, and so does the map that runs after
it.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-214650@kernel.org
Suggested-by: Rob Clark <robin.clark@oss.qualcomm.com>
Link: https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
Unchanged since v5, where it was reworked as Rob suggested. The
tracking of whether the map that an unmap undoes has been applied is
gone. v4 also marked the VM unusable when msm_ioctl_vm_bind() failed
after queuing pgtable updates, which that tracking required; that is
left out as well, so the ioctl error path is as in msm-next. The cover
letter lists what remains open.

VMAs that the shrinker unmapped are no longer marked mapped, so no unmap
is queued for them, and a VMA whose map has been applied is fully
mapped, as VM_BIND pgtables only use single-page granules. So the new
error should not trigger for userspace that orders its VM_BIND jobs.

 drivers/gpu/drm/msm/msm_gem_vma.c | 49 +++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index b31b0e4bb84b..9b641fae5f1e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -183,14 +183,18 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 	uint32_t nr_vm_logs;
 	int first;
 
+	guard(mutex)(&vm->mmu_lock);
+
+	/*
+	 * Set under mmu_lock, as msm_vma_job_run() checks it under mmu_lock
+	 * before it applies the maps of a job.
+	 */
 	vm->unusable = true;
 
 	/* Bail if no log, or empty log: */
 	if (!vm->log || !vm->log[0].op)
 		return;
 
-	mutex_lock(&vm->mmu_lock);
-
 	/*
 	 * log_idx is the next entry to overwrite, meaning it is the oldest, or
 	 * first, entry (other than the special case handled below where the
@@ -218,8 +222,6 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 		       e->op, e->queue_id, e->iova,
 		       e->iova + e->range);
 	}
-
-	mutex_unlock(&vm->mmu_lock);
 }
 
 static void
@@ -243,7 +245,7 @@ vm_log(struct msm_gem_vm *vm, const char *op, uint64_t iova, uint64_t range, int
 	vm->log_idx = (vm->log_idx + 1) & ((1 << vm->log_shift) - 1);
 }
 
-static void
+static int
 vm_unmap_op(struct msm_gem_vm *vm, const struct msm_vm_unmap_op *op)
 {
 	const char *reason = op->reason;
@@ -253,7 +255,7 @@ vm_unmap_op(struct msm_gem_vm *vm, const struct msm_vm_unmap_op *op)
 
 	vm_log(vm, reason, op->iova, op->range, op->queue_id);
 
-	vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
+	return vm->mmu->funcs->unmap(vm->mmu, op->iova, op->range);
 }
 
 static int
@@ -718,13 +720,20 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
-	int ret = vm->unusable ? -EINVAL : 0;
+	int ret, err;
 
 	vm_dbg("");
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
 
+	/*
+	 * vm->unusable is checked and set under mmu_lock, which serializes the
+	 * pgtable updates of the VM, so that once it is set, the maps of every
+	 * job that runs later are skipped.
+	 */
+	ret = vm->unusable ? -EINVAL : 0;
+
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
@@ -740,7 +749,17 @@ msm_vma_job_run(struct drm_sched_job *_job)
 				ret = vm_map_op(vm, &op->map);
 			break;
 		case MSM_VM_OP_UNMAP:
-			vm_unmap_op(vm, &op->unmap);
+			/*
+			 * An unmap that finds part of its range not mapped
+			 * means that the pgtables no longer match the VM, e.g.
+			 * because it runs before the map that it undoes, which
+			 * userspace queued on another VM_BIND queue without
+			 * ordering the two.  Handle it like a failed map, so
+			 * that such a map is skipped when it runs.
+			 */
+			err = vm_unmap_op(vm, &op->unmap);
+			if (err && !ret)
+				ret = err;
 			break;
 		}
 		drm_gem_object_put(op->obj);
@@ -748,13 +767,19 @@ msm_vma_job_run(struct drm_sched_job *_job)
 		kfree(op);
 	}
 
-	vm->mmu->prealloc = NULL;
-	mutex_unlock(&vm->mmu_lock);
-
 	/*
 	 * We failed to perform at least _some_ of the pgtable updates, so
-	 * now the VM is in an undefined state.  Game over!
+	 * now the VM is in an undefined state.  Game over!  Mark it unusable
+	 * before dropping mmu_lock, so that the maps of the jobs that run
+	 * after this one are skipped.
 	 */
+	if (ret)
+		vm->unusable = true;
+
+	vm->mmu->prealloc = NULL;
+	mutex_unlock(&vm->mmu_lock);
+
+	/* This also dumps the VM log: */
 	if (ret)
 		msm_gem_vm_unusable(job->vm);
 
-- 
2.43.0

