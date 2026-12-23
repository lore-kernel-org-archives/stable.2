Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991667;
	b=bp2qQBTbuD8pmkWndBrYYu8d0og0F5yaLaRDEh8/eTWvpMBJuXBVLtpyWW2CsMKwUTCr
	 pmKnu5UUnWvAxLodW3f/DlZP/tva3GRzisM5+AyFwyF+VJOa/9UuPqGi5+uUPuUVlIvOH
	 1tfeK0sH/NO4xQjDh704ufBvtT76mP7VS8M1nd4TY1V2ylauJwlV2+HMJMnIGktBqtTO1
	 Z9pmuPNjBghdS32iE4fhItjNstjAQccsi3LYuv/sZUqA/nuW18hI81rx0v0xofccNTJo0
	 Vbt+bH5Rpci9p2B/l1lWfOCCBh/sbRnkovDcpp+iDtQmg54sv/2dtUOJRS4EZK/hsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9FRybqZ9yDJyMXOdxZePF7VyXKbgGN/i4jaXlR6Plxo=;
	b=sYJ+JogddEXKmoxNtqB/7NN5NiKmrlDgaKhojA6smKGwfEhuZiwFfcSNMsSAd7GWoFGE
	 Y1CaOXkFfL8ovlDFg3PgIRhbRFZVUsKA0xqe2zVqZtno7ZAs/L2b/RvH6Yddkfw4rGhYQ
	 1wQ0I0uaX8QDM8wOQmSkAgJiGdvhCDvWRXqfcO2jLQGU2BJb8pKyHDWHWg6NJCwlZeepm
	 nHuVuz7LoOVvFJL3Mh2ODj9I3XDPhm1OVVON57IJ5VQUVuoSwcQa20q8iTFPu4hqncHcN
	 SZgQsDhXaxMl+sSl76SqkKRqvXVbYQku9eNr4lURj7bUmUUqS/PX3Rjk2bmvXp27fqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VeYP39p7;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD947606A333;
	Wed, 23 Dec 2026 02:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD947606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VeYP39p7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797991667; x=1829527667;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9FRybqZ9yDJyMXOdxZePF7VyXKbgGN/i4jaXlR6Plxo=;
  b=VeYP39p7JCeoOj1LdREKh9tIXO6EqhwgEwawGC2iocxaUD9hW535I4kU
   gKDWYZlZ8GXMigqcrNLT57BObT7iO+9QpLEx4mGiKW8z4IOA94zYoRpZA
   svEAjPTumxLPXvbOjoUhvQHDgEav3Duzu9ZkFK0Wn2RcC2JW59EV0IrpS
   Zxs8HOPDhLy62N/cOu69hEURsqtaDBu1nwH/KjksVex0d4sUnDxh1WFJL
   z8WYpR6rYzH1mGrubv3MdyGeTDAk1fCpfrcq/K/cf6jfUyiHwt/6jyX3T
   KcnWpAzumgiMab/x6W5qeFWiKN9uqmyHboIzPqn4aU31cCoPmB5uoOlzX
   w==;
X-CSE-ConnectionGUID: UyX03gPSSdiZDhXNQF4cdQ==
X-CSE-MsgGUID: yKRg807sQuGU+JTfbBSqXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7022527"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7022527"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:07:46 -0800
X-CSE-ConnectionGUID: YO82w9I1SumVmbXoFtAsCw==
X-CSE-MsgGUID: pmeinRhIQBSi8W0+sH83gQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19890605"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:07:43 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	arvind.yadav@intel.com,
	himal.prasad.ghimiray@intel.com,
	Baoli Zhang <baoli.zhang@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/xe: Leave a remap remnant without pages invalidated on a fault-mode VM
Date: Wed, 23 Dec 2026 10:07:24 +0800
Message-ID: <20261223020724.3967107-3-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
References: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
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

On a fault-mode VM, unbind part of a DONTNEED VMA whose BO the shrinker
moved to XE_PL_SYSTEM, madvise the remaining VMAs WILLNEED, and access
them from the GPU. With the previous patch applied, the access never
completes: the GPU keeps faulting on the same addresses, about 290k page
faults in 5 seconds in testing.

The partial unbind is a remap. It binds the new prev and next VMAs
without validating the BO, and as the BO has no pages they get cleared
PTEs, or scratch PTEs on a scratch VM. bind_op_commit() still clears
their tile_invalidated bits, so they look mapped. When the GPU faults on
them, xe_pagefault_handle_vma() sees a valid mapping and returns without
validating the BO, and the access faults again.

Fix it by binding such remnants with invalidate_on_bind on a fault-mode
VM, the same way as a MAP that isn't bound immediately. Their PTEs are
cleared and they stay invalidated, so the first GPU access faults the BO
back in, or gets scratch PTEs on a scratch VM while the BO is still
DONTNEED.

Fixes: 23fb2ea56cb4f ("drm/xe/madvise: Track purgeability with BO-local counters")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_pt.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 8dd3d306ba764..6b793eece3542 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -2142,6 +2142,17 @@ static int vma_reserve_fences(struct xe_device *xe, struct xe_vma *vma)
 	return 0;
 }
 
+/*
+ * A remap remnant whose BO has no pages to map gets no valid PTEs. On a
+ * fault-mode VM, bind it cleared and leave it invalidated, as a MAP that
+ * isn't bound immediately: else the page fault handler takes the remnant for
+ * mapped and never faults the BO back in.
+ */
+static bool remap_invalidate_on_bind(struct xe_vm *vm, struct xe_vma *vma)
+{
+	return xe_vm_in_fault_mode(vm) && xe_bo_is_no_dma(xe_vma_bo(vma));
+}
+
 static int bind_op_prepare(struct xe_vm *vm, struct xe_tile *tile,
 			   struct xe_vm_pgtable_update_ops *pt_update_ops,
 			   struct xe_vma *vma, bool invalidate_on_bind)
@@ -2409,12 +2420,14 @@ static int op_prepare(struct xe_vm *vm,
 
 		if (!err && op->remap.prev && !op->remap.skip_prev) {
 			err = bind_op_prepare(vm, tile, pt_update_ops,
-					      op->remap.prev, false);
+					      op->remap.prev,
+					      remap_invalidate_on_bind(vm, op->remap.prev));
 			vops->flags |= XE_VMA_OPS_FLAG_WAIT_VM_BOOKKEEP;
 		}
 		if (!err && op->remap.next && !op->remap.skip_next) {
 			err = bind_op_prepare(vm, tile, pt_update_ops,
-					      op->remap.next, false);
+					      op->remap.next,
+					      remap_invalidate_on_bind(vm, op->remap.next));
 			vops->flags |= XE_VMA_OPS_FLAG_WAIT_VM_BOOKKEEP;
 		}
 		break;
@@ -2694,10 +2707,12 @@ static void op_commit(struct xe_vm *vm, struct xe_vma_op *op,
 
 		if (op->remap.prev && !op->remap.skip_prev)
 			bind_op_commit(vm, op->remap.prev, fences, fence_count,
-				       usage, tile_mask, false);
+				       usage, tile_mask,
+				       remap_invalidate_on_bind(vm, op->remap.prev));
 		if (op->remap.next && !op->remap.skip_next)
 			bind_op_commit(vm, op->remap.next, fences, fence_count,
-				       usage, tile_mask, false);
+				       usage, tile_mask,
+				       remap_invalidate_on_bind(vm, op->remap.next));
 		break;
 	}
 	case DRM_GPUVA_OP_UNMAP:
-- 
2.43.0

