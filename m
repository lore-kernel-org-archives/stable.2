Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070329;
	b=ielbwAEX3dCgQ/bUCuqXgXZJ86bh8LYM7qa+K0TZvtebhulRdc7pIvp723hK7CVX8US1
	 CGPAPvlZYejMGuIQYx0R7FrxwA5LGEMWqCB5qh70xMSINarActqzlya0eu2RglopVjkm2
	 hjCRu5IiAsZqakXuswERGjCEUP4ILVPhZNfjgZxSEgmrqxV+vwFWbCJzyvV9Z+OBJo2U3
	 JrbNBIoJHP2f8ZgrAtd5dzfW4bpRm9G+5cfq05K6mV/s+DM1T7XJVwIa77qUZSGQN7d67
	 MLdUaHgLvp06hgYTfXLcSritT7Qz+gqF4LXDE2qDoMkYgO94dGabYIW7eeYAW48F+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
	b=eyaMdQKpqP4sovRpoX+oaxgAGAYHU/S6w5kyFtkR1Eu9UA3O0rHqRUWAf9VYG8ed2tzt
	 f1xHYTFbovwt+61iuZIbXlb4k7iBFgpTpVbjAEIG3IhwlHeEEdS5s0KYxGhElq6anIJV8
	 KBDIfpFAXunTgI6kbwJC2AVpiDRHZQC2pXmsetNmEK7uUu8JyizOfZbkW1A19PibjWlut
	 LWVISw8mShRpw+zIu/iv0Bcn5mr/1Tk8dcke4rzRs7x9Jx51xw6e2htoF0TILrTd98NXC
	 hpGRAqhfXjhJQJNk8I5KwhcjfqCahbdaN/eQB+Nwrh9Y+z4dEQKjRYPPuJFk3SbUP+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI9PaZ4s;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A28606A687
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A28606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI9PaZ4s
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-384d59d1ee1so156372eec.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070328; x=1797675128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=YI9PaZ4sGGvbmslHamtj+YBhXgRHdaaGTamYyOre2gRR7FE8GIsTXlY62XRMHiyV7s
         JkW2DSe8A+GEflDfApYGL9eDGkS+RIOXWxbTxPtepm4c2pU74kJxyYPyIvxf9ArGWvw9
         mgYf3fEA563A4Rbz0Bs9a1WffSKEaZ+h/vKPN3/0N+mToblvl0MVhwnxeOZw/+aZ4MSm
         HRTKNx6t8S3lD0dfurdoR6EF1+SP2lX997LP8Ng0XS6lP/xIO4nZpgW6oIj7G9OALDjR
         gNReb/8FuHiZ5gyetEEXwBS6xDoQ9OJZg9TQrGCdinUKeuty8JzkpaTUEkXg/hyKbrpk
         7GYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070328; x=1797675128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=AIE75zUSaDAAAsh4nvkI3VeRzDE4dGaihRY8an/A9VH6dHwAz+uLzBJ0c3wlNThsXq
         NhBuTqhzUlpW62HMwREISPWVnSqjR4Nu/R3MOB4NvJr0YA1LpZJ36IwMyGK+dim05v+m
         AO/I8zRPG+70MXFL8zEUdlgvaaS2QhZ9u9z7BbbpFr73BQVGu2106aNvHYVG84SJMPXc
         1Ld848g4nJf859tD+FYPtmwC42qqofz1g2PV9LUzgg1uhopZ+5lmfHMaT51CWk48CUF5
         ip1Ysfesa93Xvyx2HqezcJwLK5E9/qw5zHjuKa23WdrWCvkhQ5kvX0auRHPPfnah9fPe
         1iug==
X-Forwarded-Encrypted: i=1; AL+hErGzIFkXsKkDF22bHqGrDsPXfOzK874VnQY+Cn+VLVgtwg8BjWM/b+wcDS7jEgjXdsUMp8sPD+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS0tbADJhOGibavZTDmsKK6MiiT4O3LWJ20Oz8m1r9p64F0Mj5
	JgMlN0DSjJ7dx81O7uvKzXZozH9lyEdWnQvkskL0Fr66T+Ox/q9djN6l
X-Gm-Gg: AZFdTZdPD/ilxXdCgRfMHk24o8s3BhFEqHNHtLv4jMrexmbQzjegInnjyYWOX7/loCC
	DaNurY/YxUOe80aCo9G9J0sNGcAUMVO7zrdrU6N6PsRnWsbH/bO+yJpBORvdKgHFDjo/RgZLv4M
	MWB5kgXuGMPYo3Dh6yGfbwpMbSXxrHwMqE1Y1v/Y3YmvGGRAV+QrPGMNY4K3r8/w7iF7pMiR6qL
	FSqg/arP8p/4jeSHdPzHTwlxuasuh5noj/Y1hrgUvyItjHG6qzmaFDHOdwtWS6WPLjVNU2i4RbU
	WVc7KE4403ZrA6PKTmNeXVLsTeAHCN+mVMl0VpWkWsXaOIaKn2YPPhpjUAPgG12JR5rdVFwAgEg
	8PW8mgxUBWZmvwmJt9X/Nfm5qM9vXfPrKONbZbDzQcvnva1S4ZebKtveNp18+zpf8ilaDVfKt7G
	kn4jfkJnxkq0CgerzQ7tL9dDhCqz7DApQMUqTROPXYuu0wAfLgbEoEaE9j9Kao97QCDK68NBp2H
	lgsCCJ3+yqSaGuikG4XJDGEznwxO10nyaMVfZkPNOSDBZJWvAtddUtmF9RcxqiI5YEIyVgycXuy
	kUTmUrHJRo46bFYa/V8r0roKkVuQAIBHDhkV2QEJ9k1zOfqaYY5vypXygez955TAn45SMRIWhPi
	Fggo=
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr4764253eec.0.1797070327895;
        Sat, 12 Dec 2026 02:12:07 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:12:07 -0800 (PST)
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
Subject: [PATCH v8 1/5] drm/msm: Mark the VM unusable on VM_BIND unmap errors
Date: Sat, 12 Dec 2026 19:11:48 +0900
Message-ID: <20261212101152.1472-2-arpe1618@gmail.com>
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

