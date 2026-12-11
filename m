Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004023;
	b=2dGszqIXwXfGnoI6Bt8V6SXLqRMBlbzriz0m8lG5tfDS6pSQN7w5IVOuwHOp62NRJSsn
	 988B5uCd80zWGgZPLsq9HXGLY6ioMGrPKc+8k+u95EvAOd/1H3fzzENHcib0RsdsrUZRm
	 /dPPKwH0AIWkCtpnSTIP/p6iBMXm6zSUwYaDNlCH3m/eYRDCmqXTW7NXeu55++Kmaf9z1
	 2BeaDdqfIT7brVSFY8NRLJny6vVM1sW2gXbvirdh8X7DPU9inFaf6tD0w4Eyw6fp6BUAf
	 iGIVGYF2fXP5e8pEceueLieLH9Uy3wNH3Xa78fxqjaS7RIowCKHkAv6zShkc1nFgUWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
	b=NukrXnDoB0XoDJB+cydyVdEQ/Yia9jsJnzHWya046teRFQ1UBqIhNEM9f0v+RJjqc7VI
	 CCMZccXYy3MHPuGpr0w6jwNZW7Sej/R9CnAQVAHygYzTSwMXwO9qH4nwfhOs8L02JIZ4z
	 UtCCSEFqbF3u7SPNMmZqKB/32EEcZfQQxXerdWoyy6dUHcF3o0cMRQ3PbJrJs8lDfUW8q
	 QI/o7q1jVw9PQq2Ghh5Jf4Tc3QOJpqUfw+4IhNerrRcbvQ0jGVGLBIz/+UeMceSR4xhAK
	 /E/jAA8dx1eV9nzp910iKsAC9UQeP39OVEwAVV06ii0r34hPw1QMFQOMdnC0CJMqlWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTOHukXH;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00674606A336
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00674606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTOHukXH
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386b921f2a5so87983eec.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004022; x=1797608822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=DTOHukXHwim9j6zGwbPFdarAGah25UcxypYoNXO+pIa9eV3hwVRYYP5FLPqfY89yWX
         XGtv9Xv98muUnclCxLk5jHMPkWBGT1li8trOoXagB5U1Ua1JTsBUDVxWIyo5nh0AAN/4
         A64OhtSIYRX7vPaCPbGKAxURQJepAhcjb3C3uA1SnYJI19kBJBD7iC/GKOEhd2VF+MxW
         zk/CgI08n+pfEMWp5GcC729awBL3Ho6iBHos5H5B8cgFrE3s6KjkdrBHNpPxD7eL8g0F
         Xyl+Fn7KV7kJmWmvm95ku8LOc4GLlbzJmMlGbXQrILUiuuTPRYZl8ItwH71dHIJMPj9v
         G5sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004022; x=1797608822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gf+oIwinviKgq5SFrzs7h7XtL1uzEd8AIUl8r2qNcy4=;
        b=2t2VCqThJ2WeatT1WHO2KFwh+Vu+AdTnA4FyMeYuoDm0BAZrgFaaZnG0oF0HBlupbP
         28H6NJZEPBt3lH+9rD9CcWdlX/AcTuGZ+53EjS6p45pnNBNBGEvQHnkZ/t2n7eGw0x0c
         mA9fMF0UatWaiN5AUjQyAbSnHE27mWKzkzco5AY5qxiP5SXls2IIN0KZo0xMgUpaMqLQ
         O1SfTUitj0bT+XmyPPue4UhhBd8FCE7eeTLooaXaxXaY8/hvfLOQCELUJbRfDXPet56U
         phUfxlcW5TaXgAvAANjYIooCCNE9tW5rkJr66kJiYqhj29AP18/9/V4IB+DpaaoeEHwj
         eJDg==
X-Forwarded-Encrypted: i=1; AL+hErHNYnVSbH/IQBO5462bt9jzigAdupIWamVptg4+nwYqKkkEdGK64y/93rVuxxkanwQJG2i8RlQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/5ZMmK1bi7z/wudJZbeZcldEae8ymSn9wms3lUS5C4GWKbzx+
	4B1rb5rkv62dnY+OkK0Zg1hA0TZ5l4Y73BQUiCIKAorOFsYneUBCqjR2
X-Gm-Gg: AZFdTZfQONH1W9VUgkmEBxlgeigqbDdnVwYXUDGQ4MKF+AzzhNDhu8JISX5STZ21rmQ
	Oti1Ahzkk3kxH4nwzURwTxU2wD7GxMXbaNU7ivFJAGoRfu1hIoQNEKxvlC6t9pay7kLy0+6ND9+
	4rrBbKV9oAJ+nj7l8ZlIsPZ6cfcZIUCYqyFxLeo1Z5ylEZRW4gJxniyklzvXZ8Ymz9sHdStcEVs
	wuQmjOPFEdbrn6+jAR1HN0ASxDQjNUNTmGPkVXgCmRo75SClaLXJlUbhPd8BBn3U+15gQ0AkPGg
	FRFuTd1RIqtQQb044JNi8FMlDzwrIJGCA2IebOU13CzVPFeF++ignD4H7qPvgf6snp/6zmCG2GJ
	XsrHPSd5h6m0m+w9xA/wj2sJoVZlTbTKrSN8OIdzLWIDIGC2QZhBsIHqBxQo30l2/YI7Uq7RFCd
	3NCi5UB1a+KewZmrpuVcilvUEzlhGTP/LBHngNZhOHHSB50Ac8Su6lKCzZgMNMr3NXo4xTAwW8U
	7uCalKe9iDu56Q7WNxGduEZKT06/H9TuSRvD9ENcO/IVgnb3TkexHLh1gZlO5etLAqiJ69cgAN5
	aPj5rV57spsrm/RIx8uho1de9x1D6vxehQ7ACQYoo12XKtqCaz5ilHFN8Isw+Zpv6f5iO6RMqUF
	0udQq0bD3F9voEeoTO2gcoMFm
X-Received: by 2002:a05:701a:cc1a:10b0:1b6:1c8e:b092 with SMTP id a92af1059eb24-1b61c8eb24amr1224475c88.1.1797004021868;
        Fri, 11 Dec 2026 07:47:01 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm7128196c88.1.2026.12.11.07.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:47:01 -0800 (PST)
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
Subject: [PATCH v6 1/4] drm/msm: Mark the VM unusable on VM_BIND unmap errors
Date: Sat, 12 Dec 2026 00:46:46 +0900
Message-ID: <20261211154649.1780-2-arpe1618@gmail.com>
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

