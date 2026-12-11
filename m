Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981394;
	b=XrAWOhpnZ/3nvije28Nfe/sQFtShjDhoezZL9y66CPJf7jVkIEPLf64PR50jngBA1iPs
	 pD1w/2Q8YldJVlRLjKArlDbpumCxz6lxe0q4h7g1ywMz50Jy6CyrTbQyl8HDSdcZt7OGg
	 rnbCeQeykMeHFm/9mDKPlPzrKPXo9wblL7FqN2zoR/NaugqHpqZ9yZD9EenIQQrPO/aMv
	 Afna180RV5tyen0Vwaem1XtF149joT0wv9X4J0Y70bOvzTHt55Q7UuiI7pHI47fXzIGAQ
	 MGW3iIBSn3bTXU/FXZiVHaONykG8EZ5HxPtclwlz9LhCzPSuRBWTfi2DSCwavsjbOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KfErKoBEJei1rfs8ey5YcvRmUBC5Xxldu0Sk1j/0QeM=;
	b=m9j9peezkaTQRY4Aot6WqD8M8sT8bBOulMOTaUJydNjxsuOp3FSPPrEtkp/GLERqAXZA
	 Uhtf8EXvwSWViuwjUvoXBQ9xCa2N7M5fT12ow9U+3kVHqFFm2FFBitkOYFCfiHRIp5DZ7
	 HQ1IjAaLHTtGtQY0z0yrRf1Rnu0rm7In9l7TeymhaEWtowuNOoK6JEmb4Vu7AcSY/v1eu
	 dbcM0RHeR1W6OEvxsr9uaAyuzQ93Il2BJqQOtwT+pez59/Vq3lCBYYRhCAX5tQsyFh7Iy
	 npRkfZQA0c3ylHCM5ievzkwk3MY/OZ02HthGj3myRV1dpLZ5Skka5GcwNe7gO7GuyNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKG4ihDT;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCA4606A33A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCA4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKG4ihDT
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b265399b07so53960c88.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981393; x=1797586193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KfErKoBEJei1rfs8ey5YcvRmUBC5Xxldu0Sk1j/0QeM=;
        b=mKG4ihDTsezupmuH9F5qLxmDH5hZ88wjg/xzfOrihzqxNBiq0N7X+ehYnEqZVc7F3J
         APF81HKwMLYuqYZkpEZAnwTQraG7BLZZ6+4Fgq4i5ZfP8MRgHfJGHfdt98LRw5aNDgrL
         DetJLYl/EQCRhFxp41kgL3TmId2APbygEMr3izs3yDSp7mYbOeoeFOhP4bY6yxDSQZpu
         XxoF9XUFMSmenuZAHw65EEZ3hLZJA+CMbK/2cW/eDsX6/RvOt15NtU0NvoZGnbuO1oVs
         yV5aEITfyjL3fu6m/LLJY+zx6Ttxn3tktXtiY2VC+GDx2JIcm48b4iuk4cHyT7eu75Bq
         bB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981393; x=1797586193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KfErKoBEJei1rfs8ey5YcvRmUBC5Xxldu0Sk1j/0QeM=;
        b=PSKsgICkoVWZLwrn2u3tutzsXyVEQdAyT+cyNHnVawyKrQFTOA33On5BcW7UYzvvTo
         uLAOfRgf00NlzLDIYXdkGMSc7z+4weVseQLDJ9IczmqrXwnpRLqDaVH8JCGucsdpUBda
         WMBpDubvUKWcnOa3zA0+I/FXcASiyIlMRhoKQ4Z8ehJDHRoJsh0hT15OU8ttbuIMxoMh
         rpdsNbX+w0g1Su1p+3tYGcgQXQYxOmo6xT6AEglfqdNzkdtwi45fYLk9SpbZZ4tDgUZn
         Y7Px64MAUG4Pp28DEu5OX+8hxjyGesDQRVmF9oAaAEXnUvkXqqKi9zHsRVQkNIhOJj/W
         LL9Q==
X-Forwarded-Encrypted: i=1; AL+hErHY1MUfOp5fky1g1XkvsfRpk8+VHRNKAjhhQxtYLXh5hzjxNyn5npzgIzGapo4Dap4e4psFeSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rbFr3Y/FB6WjeIvm9o8WW4jKbw6YrxQuQG21SSEU/k/ueLoSV
	DzDcD7eLQs5uQJtBZD8F3InmshNcd05E8pXNemLAsr/9Ue/L8N5slL1q
X-Gm-Gg: AZFdTZd5stxBusx8tuLhUZ6PTNu6ClWr3W2vkH1udOrYc6h7aN8fXFyIXo8SysPIKtq
	Lc+MTjBWjN0bLR7JUd3koaREJOgTbaxDhB8ReOrFAjenpSHvYNz3AfvA7hmA91VKMt3poTAGn+0
	Sa2VdFOYT528oIG7IOwz0RwDzKw36lfANgMNs1txvYyx4d075JYhf9SwtbLtfyEE8rfwT/BBDOS
	gqrDtf62RrtHV5t8PIDhy+WkXE2sf9mxogr3Jn7xC2C2flmoPAmQLRQw+ABuFKhA5JXiChXMXYO
	yJ1I5qQwPM3GPCLgG484my4y5++P+Lrh6phRBb5Buuiz6+YR38YSFE2esv4Hs2FZA4MO9cnK9cv
	GdtKIrBGUhVJlRF5oBJyJB4nt/CxMtv1bkPyMtReu3PRFL+/AbLfMBPqkwjqPS1TzUZNlT2Qhkw
	pvjFXFgHl07odOhugtr68v72JngeyWX95uDWmICMYJzNv2of+wosOE1rfb7ispyL1zCtJi+AcSd
	1CdOmTn9yD/L+LD0lPG33x0H//Fr673jiVRtzukHGsVIILRut361oVlcNqXoqHIKkVZBbymoTD5
	2xWWdu235kTx+8010po6NaKPQXmvBPh7XuHWGKTj1195L63G9IWj/UBxKQfLOaYZk2MXbGy8qyI
	uYBSP
X-Received: by 2002:a05:7301:6195:20b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-389e33650a5mr2514330eec.0.1796981392694;
        Fri, 11 Dec 2026 01:29:52 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf81sm3862109eec.7.2026.12.11.01.29.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:29:52 -0800 (PST)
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
Subject: [PATCH v5 1/3] drm/msm: Mark the VM unusable on VM_BIND unmap errors
Date: Fri, 11 Dec 2026 18:29:37 +0900
Message-ID: <20261211092939.789-2-arpe1618@gmail.com>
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
v5: reworked as Rob suggested. The tracking of whether the map that an
unmap undoes has been applied is gone. v4 also marked the VM unusable
when msm_ioctl_vm_bind() failed after queuing pgtable updates, which
that tracking required; that is left out as well, so the ioctl error
path is as in msm-next. The cover letter lists what remains open.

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

