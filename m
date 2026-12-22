Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905325;
	b=RzkhDIDVtNoHSEFjgmjWCEKLnPwdE16Xv1A04aGgQ87ZniaSfF+JBaXk527pQDAXLoAH
	 thA962mXP02eKq1awQz2BC68TpRMaxHIsu6YnQcW/qFgbwA7IyEXxyTSyLhARBLCcFM6A
	 lnr3cC+7IlzF9UoCDYL6lS4Rv+XSV498UzAi6VVj8nkexfj1lYPiYtXrpwvHvTIXh0Wc2
	 Eg9HBLk8P9tElbcP6ULuImFQeyoBk+fh3ZjSFLRZXhrLdhKOsBwLjOWQNo65RFiw4lOZW
	 G9Bzugwl5QAFV82a7ZhNsxq6j5ICeBUn0viD7ndOV0x1ZgDkBef15bFjoC8G1K2UYmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905325;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3NrE94uwXulSiVX+lfIhI5VVEcf/1+uqHE/Hqeg9teA=;
	b=gX1IoSJ9v7SrX4mYuZ0SFgIbWvkOpwL1agizn1TRy6GcNiuYCV7OLLxm0HJM48W2yorA
	 BI0rLADZ46Y+0ZKT+C71QRaSFNj0cR43P/FViWZoSTDLyYjVeVD48qsnhr45sJ7uOTDgk
	 H8C1WDmdwkDpCh1VB5che0p/M+Rx3r3CR7vGTUphhaxISuigHfX2lwHLm4GSsqcWf++zA
	 swKGQ8XNDLlRc+GlJ06I+vyMQj8dQ1wW6XrVBNeUL20RDZS1TebyT8KkJ0InTmGafxDYk
	 WOZVXpKvvGY8/tqgvtw+vAFk/B3uvv/Xiibm2Zs/S4c8qBGIQHlqb/ASArVwZR+62Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RWCfvMvT;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72CC606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RWCfvMvT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797905325; x=1829441325;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=3NrE94uwXulSiVX+lfIhI5VVEcf/1+uqHE/Hqeg9teA=;
  b=RWCfvMvThwLB27m9nM9ML4DKUDaBHpju0psLXT5Mj1ebdYmSjf78bIJA
   u8Grz/Vsgxn0Hpy5CrUBnMeJMeenriZwXC5vBELNayR3xE6czoM+9DXkp
   LgsA+rBkKJhXqOj9nQmqDcM0vcNpo0q7ykWnf+uMV8i5283OMPi8Ufm94
   sOjX+hRT1PveJGgEpALM0Y1BxJ2so7Z19LFFaOzUfy9u3v2sxpcf+vG64
   F3lYZMXOSjmVP069FwiC5QjrCArivvnzQY1TdpGG87HFkWyKGW6ro2lb+
   OxyXiVRE7din+jup9SJCE5uYebwktAjzsrQcPxXzS3OuZhHQoheNk/J1p
   A==;
X-CSE-ConnectionGUID: /E/WMifbSQSC4BdM2Q1wHQ==
X-CSE-MsgGUID: QxMeYsFDTCatArQFM5RDgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7016590"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7016590"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:08:44 -0800
X-CSE-ConnectionGUID: TUiMeZtNQAO0vdgAi+8DAA==
X-CSE-MsgGUID: jd14wD/zSUivqFO4pIHTcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19000209"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:08:44 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: stable@vger.kernel.org,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH] drm/xe: Bind prefetched SVM ranges under the range lock
Date: Mon, 21 Dec 2026 18:08:39 -0800
Message-Id: <20261222020839.1756597-1-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a prefetch-only VM bind IOCTL downgrades vm->lock to read mode,
page faults (which also take vm->lock in read mode) can run concurrently
with the prefetch. The prefetch collects pages for each SVM range under
range->lock, drops the lock, and then binds the ranges later in the
IOCTL pipeline from vm_bind_ioctl_ops_execute(). In between, a page
fault can take range->lock and call xe_svm_range_get_pages() on the
same range, replacing the range's pages while bind_range_prepare() ->
xe_pt_prepare_bind() is walking them, resulting in a use-after-free.
Threading the prefetch widened the window, but the inline prefetch path
is affected too whenever vm->lock is downgraded.

Fix this by binding each range in prefetch_thread_func() via
xe_vm_range_rebind() while still holding range->lock, waiting for the
bind to complete before dropping the lock, as the page fault handler
does. Once all ranges are bound, drop them from the prefetch op so the
deferred IOCTL bind step skips them. Prefetch workers run on behalf of
the IOCTL thread, which holds vm->lock in read mode and waits on them
via flush_work(), so annotate a read acquisition of vm->lock for lockdep
in the worker.

Also add a lockdep assertion to the SVM range bind / unbind prepare
paths in xe_pt.c requiring either vm->lock in write mode or the range
lock, to catch this class of bug.

Fixes: 53e76bde11df ("drm/xe: Allow prefetch-only VM bind IOCTLs to use VM read lock")
Fixes: 65d3bfa42c14 ("drm/xe: Thread prefetch of SVM ranges")
Cc: stable@vger.kernel.org
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_pt.c | 15 +++++++
 drivers/gpu/drm/xe/xe_vm.c | 87 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 101 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 76066cb22fc8..6df3c8a7d4ca 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -2215,6 +2215,18 @@ static int bind_op_prepare(struct xe_vm *vm, struct xe_tile *tile,
 	return err;
 }
 
+/*
+ * SVM range pages can be changed by any thread holding the range lock (e.g. a
+ * page fault calling get_pages), so the range must be stable via either
+ * vm->lock in write mode or the range lock.
+ */
+static void xe_pt_assert_range_stable(struct xe_vm *vm,
+				      struct xe_svm_range *range)
+{
+	lockdep_assert(lockdep_is_held_type(&vm->lock, 0) ||
+		       lockdep_is_held(&range->lock));
+}
+
 static int bind_range_prepare(struct xe_vm *vm, struct xe_tile *tile,
 			      struct xe_vm_pgtable_update_ops *pt_update_ops,
 			      struct xe_vma *vma, struct xe_svm_range *range)
@@ -2223,6 +2235,7 @@ static int bind_range_prepare(struct xe_vm *vm, struct xe_tile *tile,
 		to_current_pt_op(pt_update_ops);
 	int err;
 
+	xe_pt_assert_range_stable(vm, range);
 	xe_tile_assert(tile, xe_vma_is_cpu_addr_mirror(vma));
 
 	vm_dbg(&xe_vma_vm(vma)->xe->drm,
@@ -2345,6 +2358,8 @@ static int unbind_range_prepare(struct xe_vm *vm,
 	struct xe_vm_pgtable_update_op *pt_op =
 		to_current_pt_op(pt_update_ops);
 
+	xe_pt_assert_range_stable(vm, range);
+
 	if (!(range->tile_present & BIT(tile->id)))
 		return 0;
 
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index 489fc951a81a..376ccbf8d086 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -3269,9 +3269,47 @@ struct prefetch_thread {
 	struct xe_vma *vma;
 	struct xe_svm_range *svm_range;
 	struct drm_pagemap *dpagemap;
+	u8 tile_mask;
+	bool bind;
 	int err;
 };
 
+static int prefetch_range_bind(struct xe_vm *vm, struct xe_vma *vma,
+			       struct xe_svm_range *svm_range, u8 tile_mask)
+{
+	struct xe_validation_ctx vctx;
+	struct drm_exec exec;
+	struct dma_fence *fence;
+	int err = 0;
+
+	lockdep_assert_held(&svm_range->lock);
+
+	xe_validation_guard(&vctx, &vm->xe->val, &exec, (struct xe_val_flags) {}, err) {
+		err = xe_vm_drm_exec_lock(vm, &exec);
+		drm_exec_retry_on_contention(&exec);
+		if (err)
+			break;
+
+		xe_vm_set_validation_exec(vm, &exec);
+		fence = xe_vm_range_rebind(vm, vma, svm_range, tile_mask);
+		xe_vm_set_validation_exec(vm, NULL);
+		if (IS_ERR(fence)) {
+			drm_exec_retry_on_contention(&exec);
+			err = PTR_ERR(fence);
+			xe_validation_retry_on_oom(&vctx, &err);
+			break;
+		}
+	}
+	if (err)
+		return err;
+
+	/* Wait under the range lock so the pages can't change underneath us */
+	dma_fence_wait(fence, false);
+	dma_fence_put(fence);
+
+	return 0;
+}
+
 static void prefetch_thread_func(struct prefetch_thread *thread)
 {
 	struct xe_vma *vma = thread->vma;
@@ -3322,14 +3360,39 @@ static void prefetch_thread_func(struct prefetch_thread *thread)
 		return;
 	}
 	xe_svm_range_debug(svm_range, "PREFETCH - RANGE GET PAGES DONE");
+
+	if (!thread->bind)
+		return;
+
+	err = prefetch_range_bind(vm, vma, svm_range, thread->tile_mask);
+	if (err) {
+		drm_dbg(&vm->xe->drm, "Bind failed, asid=%u, gpusvm=%p, errno=%pe\n",
+			vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
+		/*
+		 * Don't tell user space to retry, rather let page faults fixup
+		 * the pages.
+		 */
+		if (err == -EAGAIN)
+			err = -ENODATA;
+		thread->err = err;
+		return;
+	}
+	xe_svm_range_debug(svm_range, "PREFETCH - RANGE BIND DONE");
 }
 
 static void prefetch_work_func(struct work_struct *w)
 {
 	struct prefetch_thread *thread =
 		container_of(w, struct prefetch_thread, work);
+	struct xe_vm *vm __maybe_unused = xe_vma_vm(thread->vma);
 
+	/*
+	 * The IOCTL thread holds vm->lock in read mode on our behalf and waits
+	 * for this work via flush_work(), annotate this for lockdep.
+	 */
+	rwsem_acquire_read(&vm->lock.dep_map, 0, 1, _THIS_IP_);
 	prefetch_thread_func(thread);
+	rwsem_release(&vm->lock.dep_map, _THIS_IP_);
 }
 
 static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
@@ -3343,11 +3406,18 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
 	struct prefetch_thread stack_thread, *thread, *prefetches;
 	unsigned long i;
 	int err = 0, idx = 0;
-	bool skip_threads;
+	bool skip_threads, bind;
 
 	if (!xe_vma_is_cpu_addr_mirror(vma))
 		return 0;
 
+	/*
+	 * If vm->lock is held in read mode, page faults can race with us and
+	 * call get_pages on the same ranges, so the bind must be done under
+	 * the range lock rather than later in the pipeline.
+	 */
+	bind = vops->flags & XE_VMA_OPS_FLAG_DOWNGRADE_LOCK;
+
 	ctx.read_only = xe_vma_read_only(vma);
 	ctx.devmem_possible = devmem_possible;
 	ctx.check_pages_threshold = devmem_possible ? SZ_64K : 0;
@@ -3378,6 +3448,8 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
 		thread->vma = vma;
 		thread->svm_range = svm_range;
 		thread->dpagemap = dpagemap;
+		thread->tile_mask = op->tile_mask;
+		thread->bind = bind;
 		thread->err = 0;
 
 		if (skip_threads) {
@@ -3400,6 +3472,19 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
 		kvfree(prefetches);
 	}
 
+	/*
+	 * Ranges are bound, drop them and their PT op accounting so the IOCTL
+	 * bind step skips them. If no PT ops remain, ops_execute() returns
+	 * -ENODATA and the IOCTL signals syncs via vm_bind_ioctl_signal_fences(),
+	 * preserving in-fence and bind queue ordering.
+	 */
+	if (!err && bind) {
+		xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask,
+					      -(int)op->prefetch_range.ranges_count);
+		xe_vma_svm_prefetch_ranges_fini(op);
+		op->prefetch_range.ranges_count = 0;
+	}
+
 	return err;
 }
 
-- 
2.34.1

