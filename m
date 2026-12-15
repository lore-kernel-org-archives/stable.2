Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347103;
	b=uJW4RY5+40xWUD9+reAH1hbjj+qgHk9OxwC7Q3DjKO/RDrQU+0FQRkeXXA8+xpJajYK+
	 sD5SS5BkqgDQZomuLmz7bG1HhqdIjREBJw6tBtAzNPmXtYcRWnqvHWKUupQxMaRlbSTye
	 AO/gugLJ536fqGKVNO1+/Mj233Sn7ga3TP1Roz6znSdsEcobtLKIJPTtw6PnHQr8vFJzX
	 mKS5MyvqK5CsHC+MEK3QdqxnEEuf1Y6UZ1MLy5i+LrI5g+XefxRbHOeW6nop2/XCb9wnI
	 EfF86zjoDJS0RYdQcTfaIUNYPXnC/0CcC6tstWfWHVC7bDLNkpOybC/geXPinA67+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347103;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p+UmbEvnNiStcwq8unK9ZoGEd8w6Ei25vhiA+YjKsnM=;
	b=5jB28hND2NE3VZ32CwMP5ABKfQ0yvwTRNMm6SfnF3ptnfQaIVgVDY06/ogJhieWIMPTh
	 QjviOmBzwjci34asewEUHyQq5dJMUtCoLG+G9kC6xx75CiUC4hZKFyhD52+Q1CHk1lg2n
	 SEIozk1dOarKk0lc8VNtthsoxIa/JuZrii5wwFWSTgAigV8iO4mFwjaVYHmS5TjgDGgqL
	 Rs3hkc2wc+yE575JsCt/NDfHorgyWIRwq+uWot4yMGTz4l8GIaBXHQK1O08Oz2fVAP5i1
	 0QzYGPwsJqsOrxaV5VbJMy7RfZM1RU0buMPge2xcdjKklOMy5T2zNEA8nCf7BLWmJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uv1q6EH+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32412606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uv1q6EH+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 872061F01564;
	Tue, 15 Dec 2026 15:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347103;
	bh=p+UmbEvnNiStcwq8unK9ZoGEd8w6Ei25vhiA+YjKsnM=;
	h=Subject:To:Cc:From:Date;
	b=uv1q6EH+G1f4Qymz7SvsP9i+s2Eb91QpNRA14LXZRm9DOLkrKrmYzIaeUYdJxDDa0
	 3q9/pvvnFsGr/ArV+Bme/ejmRHbVlwg/FsnpTPv8a6/W3Emr+EaTBVulHViqQrZJXN
	 qq2rl/yH/2V67CtZvCy5m8x/QEVa3+QtoXUCsQ+4=
Subject: FAILED: patch "[PATCH] drm/xe/vm: restore userptr invalidations on VMA op unwind" failed to apply to 6.12-stable tree
To: matthew.auld@intel.com,himal.prasad.ghimiray@intel.com,matthew.brost@intel.com,thomas.hellstrom@linux.intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:59:10 +0100
Message-ID: <2026121510-crisply-polka-6851@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 9f2f8677e35a3542cb35270fefffc4742a65f056
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121510-crisply-polka-6851@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 9f2f8677e35a3542cb35270fefffc4742a65f056 Mon Sep 17 00:00:00 2001
From: Matthew Auld <matthew.auld@intel.com>
Date: Fri, 20 Nov 2026 13:02:16 +0000
Subject: [PATCH] drm/xe/vm: restore userptr invalidations on VMA op unwind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When xe_vma_op_commit() commits DRM_GPUVA_OP_UNMAP or
DRM_GPUVA_OP_REMAP, prep_vma_destroy() sets XE_VMA_DESTROYED while the
old VMA's GPU page tables remain live. If a subsequent step fails and
unwinds (for example splitting a userptr VMA where new_vma() fails, or a
later op in an array of binds failing), a concurrent MMU notifier
invalidation is lost on non-fault-mode VMs:

  CPU0 (VM_BIND / MADVISE)            CPU1 (MMU notifier)
  ------------------------            -------------------
  down_write(&vm->lock)
  xe_vma_op_commit()
    prep_vma_destroy(vma)
      flags |= XE_VMA_DESTROYED
  ...
  /* later step fails */
                                      xe_vma_userptr_invalidate_start()
                                        down_write(&notifier_lock)
                                        mmu_interval_set_seq()
                                        /* XE_VMA_DESTROYED set: skips
                                         * vm->userptr.invalidated
                                         */
                                        drm_gpusvm_unmap_pages()
                                        up_write(&notifier_lock)
  xe_vma_op_unwind()
    flags &= ~XE_VMA_DESTROYED
    xe_vm_insert_vma(vm, vma)
  up_write(&vm->lock)

Once vm->lock is dropped, the VMA remains in the VM with live GPU PTEs
pointing at unmapped pages, while neither exec nor the rebind worker
knows to repin and rebind it.

Add unprep_vma_destroy() to check xe_vma_userptr_check_repin() while
clearing XE_VMA_DESTROYED under the notifier lock and queue invalidated
non-fault-mode userptr VMAs onto vm->userptr.invalidated.

Fixes: b06d47be7c83 ("drm/xe: Port Xe to GPUVA")
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org # v6.12+
Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Reviewed-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Link: https://patch.msgid.link/20261120-userptr-repin-v2-1-65e1f6e582ef@intel.com
(cherry picked from commit a26465d2077e8a92e1bda9823e2957d8bf10a9d9)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index 6bc320f7caf4..e47fbdc7c94e 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -43,6 +43,7 @@
 #include "xe_tile.h"
 #include "xe_tlb_inval.h"
 #include "xe_trace_bo.h"
+#include "xe_userptr.h"
 #include "xe_vm_madvise.h"
 #include "xe_wa.h"
 
@@ -2360,6 +2361,26 @@ static void prep_vma_destroy(struct xe_vm *vm, struct xe_vma *vma,
 		xe_vm_remove_vma(vm, vma);
 }
 
+static void unprep_vma_destroy(struct xe_vm *vm, struct xe_vma *vma,
+			       bool post_commit)
+{
+	xe_svm_notifier_lock(vm);
+	vma->gpuva.flags &= ~XE_VMA_DESTROYED;
+	if (IS_ENABLED(CONFIG_DRM_GPUSVM) && !xe_vm_in_fault_mode(vm) &&
+	    xe_vma_is_userptr(vma) &&
+	    xe_vma_userptr_check_repin(to_userptr_vma(vma))) {
+		struct xe_userptr_vma *uvma = to_userptr_vma(vma);
+
+		spin_lock(&vm->userptr.invalidated_lock);
+		list_move_tail(&uvma->userptr.invalidate_link,
+			       &vm->userptr.invalidated);
+		spin_unlock(&vm->userptr.invalidated_lock);
+	}
+	xe_svm_notifier_unlock(vm);
+	if (post_commit)
+		xe_vm_insert_vma(vm, vma);
+}
+
 #undef ULL
 #define ULL	unsigned long long
 
@@ -3052,13 +3073,8 @@ static void xe_vma_op_unwind(struct xe_vm *vm, struct xe_vma_op *op,
 
 		xe_vm_assert_write_mode_or_garbage_collector(vm);
 
-		if (vma) {
-			xe_svm_notifier_lock(vm);
-			vma->gpuva.flags &= ~XE_VMA_DESTROYED;
-			xe_svm_notifier_unlock(vm);
-			if (post_commit)
-				xe_vm_insert_vma(vm, vma);
-		}
+		if (vma)
+			unprep_vma_destroy(vm, vma, post_commit);
 		break;
 	}
 	case DRM_GPUVA_OP_REMAP:
@@ -3076,9 +3092,6 @@ static void xe_vma_op_unwind(struct xe_vm *vm, struct xe_vma_op *op,
 			xe_vma_destroy_unlocked(op->remap.next);
 		}
 		if (vma) {
-			xe_svm_notifier_lock(vm);
-			vma->gpuva.flags &= ~XE_VMA_DESTROYED;
-			xe_svm_notifier_unlock(vm);
 			if (post_commit) {
 				/*
 				 * Restore the old va range, in case of the
@@ -3090,8 +3103,8 @@ static void xe_vma_op_unwind(struct xe_vm *vm, struct xe_vma_op *op,
 					op->remap.old_start;
 				op->base.remap.unmap->va->va.range =
 					op->remap.old_range;
-				xe_vm_insert_vma(vm, vma);
 			}
+			unprep_vma_destroy(vm, vma, post_commit);
 		}
 		break;
 	}

