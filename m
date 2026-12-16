Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380602;
	b=5TGFBTO2g7jzlQ6Hi8pb1KKGCi5WhffxtXXQUkBeecon36hCyOcr7CJV38Xq1qLR1FZv
	 bXoVEKZSmw5yc7S3zfjyma37ztxRU5Vr/jE3Exf+XJMa87NqutEMjhl5b9AMhyrEKSdTb
	 kSV4hvy30QqU55fMGoRrIpUQ70iZf1bHsj55u7oTBKXTw6n56TP0jdP8Xa7Bjk1XMzkEu
	 A9YwBF6Jq/Y7+oIA+Lm0dzYVAVc8HL+vKQaRGLf6B51i3ekygpN8esfYVUbFS7c/wAhWd
	 ZaCYd6kGsvaY30juBIcb05jckaLJLpXRkvl2wTVbAqbLrk0WcjHwXbY5NcC++d213Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B7Lx6pzN4pg3Qh7aeQbMPg7bo2p6j/fcC7IqWErOpb0=;
	b=lI5sh+PNy9W38htsMJ8DAGXFWckIbPjlMrKiIFiLvaqD8OQlCdU7wh83uxhjLfbevf9G
	 +8dFqxdBn/wu7pLUndI5Px073waWUSSLILT42c/r8fBAiZQmapVT9RLpw89amlEP10cV4
	 TjCRQSSTQi2SqnYjw07GNOOPLpi1fe5WitkDdPNFjzBX0bAH1uBgUunDAlly1yB6Q61H6
	 yxATTB5V1b7C1VSH7555JQsD1J0LJRu+9IpHcn4x87EhOUQP7jTX2H/Ho23UHu5/Evxwa
	 qc+q3GOXlCa7mra+4yx4gN3U3qGrwHh6DFIzBG33GhhZFRnSdCyiOVK7OHXQP8Af/3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en1dX8j5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D5A606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en1dX8j5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C96A1F01567;
	Wed, 16 Dec 2026 00:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380602;
	bh=B7Lx6pzN4pg3Qh7aeQbMPg7bo2p6j/fcC7IqWErOpb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=en1dX8j5yRalifkcK3pW+UNqUGtmV8OMrgH1QDzVeK4zcg8xCaGVLVOoK/NHna//+
	 oBPMBUzOWEU82Jv4i6JuLTXpijiB5+74+JPUThOyIbL6fuTaMMOK1sXUTxLAxnmuZU
	 qgoMMMYcvcuz4TydL+bPB3vQ8hDB092lCpPhjBdBrBuaOO1U12vHMeDFyRk1pwAm9T
	 NshZ1SrDjXr4y6VeTBhroKpZw04oSKJjk1shSeyW/2QarTuO05gnvcudnH3w9Hu3FF
	 RZjlFCi3Whl/h68sAE3g/2dcLBT9p6F5bhIubY/iu2mRf9GrGtQqv6mTrX8FLJnuBj
	 BCgr1C6w9OZLw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Matthew Auld <matthew.auld@intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/xe/vm: restore userptr invalidations on VMA op unwind
Date: Tue, 15 Dec 2026 19:23:20 -0500
Message-ID: <20261216002258.907166-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-crisply-polka-6851@gregkh>
References: <2026121510-crisply-polka-6851@gregkh>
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

From: Matthew Auld <matthew.auld@intel.com>

[ Upstream commit 9f2f8677e35a3542cb35270fefffc4742a65f056 ]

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
[ sashal: inlined the upstream recovery helper in xe_vma_op_unwind() using the existing userptr infrastructure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_vm.c | 64 ++++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index 7fb407d9e9caf..24ac4120fd1b4 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -2430,6 +2430,8 @@ static void xe_vma_op_unwind(struct xe_vm *vm, struct xe_vma_op *op,
 			     bool post_commit, bool prev_post_commit,
 			     bool next_post_commit)
 {
+	struct xe_vma *vma = NULL;
+
 	lockdep_assert_held_write(&vm->lock);
 
 	switch (op->base.op) {
@@ -2440,21 +2442,10 @@ static void xe_vma_op_unwind(struct xe_vm *vm, struct xe_vma_op *op,
 		}
 		break;
 	case DRM_GPUVA_OP_UNMAP:
-	{
-		struct xe_vma *vma = gpuva_to_vma(op->base.unmap.va);
-
-		if (vma) {
-			down_read(&vm->userptr.notifier_lock);
-			vma->gpuva.flags &= ~XE_VMA_DESTROYED;
-			up_read(&vm->userptr.notifier_lock);
-			if (post_commit)
-				xe_vm_insert_vma(vm, vma);
-		}
+		vma = gpuva_to_vma(op->base.unmap.va);
 		break;
-	}
 	case DRM_GPUVA_OP_REMAP:
-	{
-		struct xe_vma *vma = gpuva_to_vma(op->base.remap.unmap->va);
+		vma = gpuva_to_vma(op->base.remap.unmap->va);
 
 		if (op->remap.prev) {
 			prep_vma_destroy(vm, op->remap.prev, prev_post_commit);
@@ -2464,32 +2455,43 @@ static void xe_vma_op_unwind(struct xe_vm *vm, struct xe_vma_op *op,
 			prep_vma_destroy(vm, op->remap.next, next_post_commit);
 			xe_vma_destroy_unlocked(op->remap.next);
 		}
-		if (vma) {
-			down_read(&vm->userptr.notifier_lock);
-			vma->gpuva.flags &= ~XE_VMA_DESTROYED;
-			up_read(&vm->userptr.notifier_lock);
-			if (post_commit) {
-				/*
-				 * Restore the old va range, in case of the
-				 * prev/next skip optimisation. Otherwise what
-				 * we re-insert here could be smaller than the
-				 * original range.
-				 */
-				op->base.remap.unmap->va->va.addr =
-					op->remap.old_start;
-				op->base.remap.unmap->va->va.range =
-					op->remap.old_range;
-				xe_vm_insert_vma(vm, vma);
-			}
+		if (vma && post_commit) {
+			/*
+			 * Restore the old va range, in case of the
+			 * prev/next skip optimisation. Otherwise what
+			 * we re-insert here could be smaller than the
+			 * original range.
+			 */
+			op->base.remap.unmap->va->va.addr =
+				op->remap.old_start;
+			op->base.remap.unmap->va->va.range =
+				op->remap.old_range;
 		}
 		break;
-	}
 	case DRM_GPUVA_OP_PREFETCH:
 		/* Nothing to do */
 		break;
 	default:
 		drm_warn(&vm->xe->drm, "NOT POSSIBLE");
 	}
+
+	if (!vma)
+		return;
+
+	down_read(&vm->userptr.notifier_lock);
+	vma->gpuva.flags &= ~XE_VMA_DESTROYED;
+	if (!xe_vm_in_fault_mode(vm) && xe_vma_is_userptr(vma) &&
+	    xe_vma_userptr_check_repin(to_userptr_vma(vma))) {
+		struct xe_userptr_vma *uvma = to_userptr_vma(vma);
+
+		spin_lock(&vm->userptr.invalidated_lock);
+		list_move_tail(&uvma->userptr.invalidate_link,
+			       &vm->userptr.invalidated);
+		spin_unlock(&vm->userptr.invalidated_lock);
+	}
+	up_read(&vm->userptr.notifier_lock);
+	if (post_commit)
+		xe_vm_insert_vma(vm, vma);
 }
 
 static void vm_bind_ioctl_ops_unwind(struct xe_vm *vm,
-- 
2.53.0

