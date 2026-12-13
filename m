Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165105;
	b=5Qh/vqGuHvx62Ugp+FOm45otCJqM8J3EWh28UxIK8gVo0whm5VZG25pT9zLOJiRTp2eG
	 +PastwAcHAp+iss02IXvn1eUZYIRkivGCFeyCONSRuoWTk2BZcVY20sI7TYZMVyXfu93m
	 jV7pPtxTwzHpXOKcuyTHQHHgsBXy9gC0C4NmHQCnSvLloGm1dKfEvCfcLFF1N0jYDZYw2
	 rGo1CKktrp1Vr0kv28zCyLcTkIP/MLs2/Mw4vccUBqyIOEFFjJ4VEb8ZSlyCoZyGPzvWV
	 DEnvhRaxkLnT+Oi96QO9WBOI9udsqylYMX43T1Op1HtobuuZow2Gje6FCBYMMuUHP4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
	b=5JYDtOJJMS8gTtxCZ8d8djMorES/k9CPmBHaDGT7oWle2dl5Gn5qyXp9oa5r3tClwMgt
	 RUQV26UxDaSPkIhIuee+RaxUf+m3DBNr70kSzL+1Purr/njlYlUErFfiY1UMOxotjcWut
	 SAm/3TUL+Q/sZtDcckTBd4YPJRCxzlNKXcZeL8q6ys3z+zoCcXJ7ue4UWSg/epx6PrFsa
	 s0DW7ifqYZEh+xtrKfBNevzb8ckSNaZAGvEGaHixMYzEFKRrk8mDPDkViwOhvFt/sDmyS
	 allu9qM+Ls2QvMZ3fDITylIEPwGHVTs54gv4Zt8qDL72yz0TSpUuN5z4H+NIZ38q/ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rthRZyJh;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D00606A32C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D00606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rthRZyJh
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8bef8d4fb90so160988b3a.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165104; x=1797769904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=rthRZyJhGYhW4I+E6g3wUo79du7xOR1Ram1n9uxoZKYMBEvlYcUX+8QZCn5v/Srq39
         7zin3Rg3SMBCbs+IdQu1X6nTjQeeXgU0A0qpap1XGr9ZsaLdBkCFoVXEDfEYCQsCeMiH
         7wVgjcflr8nTvFZoIZVST5RHQiX30LHxXwxRX2azWQ6MEEM/6P2Np25ssE23eJKwV91W
         tZpxpIOS+udTH/Bg3+LX1XwvN6ILUp4V8I2/BZUYhyvyYpUXt7fK1SzzM9Y980nBI1a6
         iMQJBaEtfdKg5Vkcv1A3E/RZyD1OcsFFO3LzP27Mi6/AGOa4q7eNNkujhs4urWd8zQOT
         lEyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165104; x=1797769904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=qSEJWWcv2sbOH2ffE5UDOJ0VHnR7R4SpQ6MUm8NDel0HyrY/QtPCdjqtAl2CBLhx0b
         YtQBt9xgJpWUnYu9jFQpSiJYJsoKCP64e84d423AizCvq/qWJXRykxH5H+eKj8/3KBfx
         6giCmTkWR8BjAcXo3YSOrX+b3wdHiwj94TdLVwlgsdM7o8dHhrDhHkYCOZ/Y1YFAIqpG
         +SgZSXvxCXwECWpqjcidiUN+IyT9rGNHDkfsL/Xoui7WNxngON/kOdUOBF15vHxfYmjL
         RjW2WtrJNlRSm6cHub5Qn/bsb7lR1D4xltZlj2Pd41Rny64R1lTc/CtXLv2B+TNNXUMo
         tSDw==
X-Forwarded-Encrypted: i=1; AL+hErGoGfSoCZaT/urWR98zjMGJ/y8C7kVOVDQC2yJRctL4BK9oaydJVqSVdD9eRunGMceScNzO8Wg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMv5+qqryNV2z50O/CKzoTIdzgtCjcj4syLWmvLdq1E84gmXUa
	BroafK9zpcHKjjcQvyaRXLyTc0cAwyO4/6vZfOBgsfXTIdmvadWLZU0M
X-Gm-Gg: AZFdTZceKk3iuzSFh+yU/+fxEHbuepxguThUogJ+T8KNu6g7VHYXgM4LpJiGDzsvs6t
	AoMeZZnX5fWAhIVZ1bdpkM35C1Q0boQw05VUTwxtb2RwMbGhv2AiQzpJw35VuaZlpXUkXheb0eI
	hUe3dunQEveHltc886UPpj4tcT/BbcJy+lPjeVfNhDbk0X5irDteTX8LvsKQoarU47syKmQ+Tu8
	PjAIpcEK+NCgcEJH57uju/2jKxbqB/hur3SG9h6qPXPcd1KUBpCRbM8T0VvCtE4m/Orq4h6H3j+
	v62dgGiFvLE5yEvn+d9V1CgflMNgZnHCShiFVnEwgdWzPU0MhISETv8iBrGegwezvTBHcPBNjRK
	u9iG3rGpA0fz41XaUjLxIAIzV7uDK2zbebEvZSIu+Ap+wV4+mk8vMe0dhOaXeeCcVYOqdHk9Mbp
	coYoZPyxz2gShJ31Zv8o84HUpXYBgDCvnGYeFVFOZ0hRoskgr2/9tQi/LGXSf0gq8A18EWmVqIi
	leBSBqBEf3wJvodAiSXjkO2rGSLmRXxBnbSQSOVBE5abqba4joEN/d6zkxXOz1jCqrhRKB/5aU8
	S/0LA3fsuX6nxqwD3Ibl+09ZL31fvNw14wNSEogLCKTTiIQsMA9m+GvGlpipCkH0s/4sNNi7DZY
	pwKM=
X-Received: by 2002:a05:6a00:3beb:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8e893a79e1dmr6406150b3a.0.1797165104324;
        Sun, 13 Dec 2026 04:31:44 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:31:42 -0800 (PST)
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
Subject: [PATCH v9 1/7] drm/msm: Mark the VM unusable on VM_BIND unmap errors
Date: Sun, 13 Dec 2026 21:31:24 +0900
Message-ID: <20261213123131.1149-2-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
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

