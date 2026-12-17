Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471152;
	b=PNhSHPlrMHaXOxcZajE4Z7maJ9/w0tPTkI3TtC8THLy8KDdiCIqcgSgcBTsy+nMAI9qM
	 4+U4QFoR/FTE6r/4+TNvpqQ+RXKfAPqmKAf7ysSP0nwNnjd6VtrZCWMkAsdHqTvI+lDI4
	 T6u5QnycBVW9xeQe4dp/OdeKuyAalBxbO1hbC9EarmZwxX0tlbhj26WStin7D3zdNRyV7
	 nRTGbb/daiKmN5Jy72Pt/3ktgB7tq3YvnUnYYsC6fAprTKI/JAw7Lq5uGYvr780E8m4Hd
	 e8BJwtlw/cmZePGf6qBDamEc31mqwXy/UMLlxzisBaVg+ET9VqxZ+cc+8ftH+EGNbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471152;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/8cQulg6+OW4KR/4lExDggZTE+bwJKqQLuy2eC0p0Wo=;
	b=IwFaKlVwYlTHL3uiBe6YrglaD3144U+L7vql/1z5hNj2592iChOGH+q0TC1Hsb1p1Eg6
	 /5njYu1Ny5/MoE5jHltC8+CLlqtXb9WqQAeet3lsy4+oBI2d4ZG6+cNQyAYZj7bP+LhKr
	 1FJMtl2BjCqRnTJ5GFLsk27/lrL4cRQUlJxdrn0/jw4AbciWlT4XPC/l6P5mq7+arLFlr
	 /McBO4q0cPNrkKZ+LRhSz1ZA3bm9ZxUBcDrUAmLvc+YJiZcgrua2/a/n4KDRzwP63hCt/
	 EbfDRTcTVP5zdhwU2QHew35jduEKHDFuS/tkn+JvR1HHIECuwftu8jHQSHlCicAjE6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FJCAXJMt;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF9D606A336;
	Thu, 17 Dec 2026 01:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF9D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FJCAXJMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797471152; x=1829007152;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=/8cQulg6+OW4KR/4lExDggZTE+bwJKqQLuy2eC0p0Wo=;
  b=FJCAXJMta6Po1c7A2Y4YnVrjbByCYMQ3OUzxFMcuf697qoa8V+Laww9I
   87YQ9Q76ONyO2TeKJPe0FmFjEsmSvQe6pOTRycv89RhJnq4Bq8aVI54pE
   U9H2+T5sCWmAF5n30VKiOAnMr55x51ZMORWEMVZuTUW7PpsHPoAl7gKj5
   yFAjSNEhbIGDPfnJk/eKCT7Q0YAqs5A2i+vMP/98A2udcB4m7001Hsxal
   OLoFbpgU2CMsYTGww5d5Ld/CN0jr9mg2m+KI7vIl54VIQ1Ul4yANibKGE
   u1mqwmDUV3yMOmh7VjuHDMnh2rUfJWxFopOwgED66P8VdN5s/CAmfPJ63
   A==;
X-CSE-ConnectionGUID: 0LKscrCLQKKdJygzomgTgA==
X-CSE-MsgGUID: kjE8e3u0Qf2rVKHhM3DjRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6607269"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6607269"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 17:32:31 -0800
X-CSE-ConnectionGUID: m1wQPYW/QeOGynB4lHIcLA==
X-CSE-MsgGUID: J2UdhHZsTfeg1iPSyzcrAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17687508"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 17:32:28 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	himal.prasad.ghimiray@intel.com,
	arvind.yadav@intel.com,
	matthew.auld@intel.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	baoli.zhang@linux.intel.com,
	stable@vger.kernel.org
Subject: [PATCH] drm/xe: Fix NULL sg table dereference when binding a DONTNEED VMA
Date: Thu, 17 Dec 2026 09:32:24 +0800
Message-ID: <20261217013224.2207406-1-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

Syzkaller hit a WARNING followed by a NULL pointer dereference in
xe_pt_stage_bind() on a Nova Lake integrated GPU. It can be reproduced
by binding a system memory BO, running the shrinker with
"echo 2 > /proc/sys/vm/drop_caches", marking the BO's range DONTNEED
with DRM_IOCTL_XE_MADVISE, and then unbinding part of that range:

  WARNING: drivers/gpu/drm/xe/xe_res_cursor.h:219 at xe_pt_stage_bind+0x1d31/0x20e0 [xe], CPU#1: xe275-repro/3494
  ...
  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:xe_pt_stage_bind+0x1b0d/0x20e0 [xe]
  Call Trace:
   bind_op_prepare+0x345/0xae0 [xe]
   op_prepare+0x941/0xab0 [xe]
   xe_pt_update_ops_prepare+0x3ab/0x650 [xe]
   ops_execute.part.0+0x2cf/0x1cc0 [xe]
   ops_execute+0x2f0/0x470 [xe]
   vm_bind_ioctl_ops_execute+0x39a/0x770 [xe]
   xe_vm_bind_ioctl+0x1ebc/0x2460 [xe]

The shrinker moves the idle BO from XE_PL_TT to XE_PL_SYSTEM and unmaps
its sg table. The partial unbind is a remap, and the new prev and next
VMAs inherit the DONTNEED attribute. Since commit 23fb2ea56cb4f
("drm/xe/madvise: Track purgeability with BO-local counters"),
vma_lock_and_validate() doesn't validate the BO of a VMA that is not
WILLNEED, so the BO stays in XE_PL_SYSTEM without an sg table.
xe_pt_stage_bind() only skips the sg walk for a purged BO, and passes
the NULL sg table to xe_res_first_sg().

vma_lock_and_validate() looks at the VMA's attribute, not at the BO's
state, so this also happens when another VMA keeps the BO itself
WILLNEED.

Fix this by clearing the PTEs in xe_pt_stage_bind() when a VMA that is
not WILLNEED is bound to a BO in XE_PL_SYSTEM, as is already done for a
purged BO on a non-scratch VM. The move to XE_PL_SYSTEM marked the BO
evicted, so these VMAs are rebound to its pages once it is validated
again. Scratch PTEs can't be used instead: pte_encode_vma() sets
XE_PTE_NULL only for a purged BO.

Fixes: 23fb2ea56cb4f ("drm/xe/madvise: Track purgeability with BO-local counters")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
Tested on a Nova Lake (NVL-H, 8086:d742) RVP with a v7.3.7 based KASAN
kernel: without this patch, the reproducer below hits the WARNING and
the oops above every time. A variant that also maps the BO at a second
address and leaves that VMA WILLNEED, so that the BO itself stays
WILLNEED, hits them too. With this patch, both pass three runs each, and
so does the reproducer on a fault-mode VM.

Also with this patch: a test that marks the remnants WILLNEED again
after the unbind and writes to them with MI_STORE_DWORD_IMM finds every
value at the right offset in the BO, so the cleared range is rebound to
the BO's pages on the next exec. 960 runs of the reproducers and that
test in 4 parallel loops passed with nothing in dmesg. The IGT
xe_madvise, xe_vm, xe_exec_store, xe_exec_basic, xe_exec_fault_mode,
xe_exec_compute_mode, xe_exec_threads and xe_waitfence subtests (436 in
all; xe_evict skips on this GPU) give the same results with and without
this patch. Build tested on v7.4-rc7 with allmodconfig and W=1.

Reproducer, run as root (error handling trimmed):

	int fd = open("/dev/dri/renderD128", O_RDWR);
	struct drm_xe_vm_create vc = {};
	ioctl(fd, DRM_IOCTL_XE_VM_CREATE, &vc);

	struct drm_xe_gem_create gc = {
		.size = 0x10000,
		.placement = 1 << 0,		/* system memory */
		.cpu_caching = DRM_XE_GEM_CPU_CACHING_WC,
	};
	ioctl(fd, DRM_IOCTL_XE_GEM_CREATE, &gc);

	struct drm_xe_vm_bind b = {
		.vm_id = vc.vm_id, .num_binds = 1,
		.bind = { .obj = gc.handle, .range = 0x10000,
			  .addr = 0x1a0000, .op = DRM_XE_VM_BIND_OP_MAP },
	};
	ioctl(fd, DRM_IOCTL_XE_VM_BIND, &b);

	/* Shrink the idle BO: XE_PL_TT -> XE_PL_SYSTEM, sg table unmapped */
	sleep(1);
	int dc = open("/proc/sys/vm/drop_caches", O_WRONLY);
	write(dc, "2", 1);

	__u32 retained = 0;
	struct drm_xe_madvise ma = {
		.vm_id = vc.vm_id, .start = 0x1a0000, .range = 0x10000,
		.type = DRM_XE_VMA_ATTR_PURGEABLE_STATE,
		.purge_state_val.val = DRM_XE_VMA_PURGEABLE_STATE_DONTNEED,
		.purge_state_val.retained_ptr = (uintptr_t)&retained,
	};
	ioctl(fd, DRM_IOCTL_XE_MADVISE, &ma);

	/* Unbind the middle: the prev/next remnants get bound */
	b.bind = (struct drm_xe_vm_bind_op){ .range = 0x4000,
		.addr = 0x1a4000, .op = DRM_XE_VM_BIND_OP_UNMAP };
	ioctl(fd, DRM_IOCTL_XE_VM_BIND, &b);

 drivers/gpu/drm/xe/xe_pt.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index aeeac0f1ab83e..fc1b36f49f55c 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -857,8 +857,21 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
 
 	xe_walk.target_leaf_level = xe_pt_target_leaf_level_from_bo(xe, vma);
 	xe_walk.needs_64K = (vm->flags & XE_VM_FLAG_64K);
+
+	/*
+	 * Binding a VMA that isn't WILLNEED, such as a remap remnant of a
+	 * DONTNEED VMA, doesn't validate the BO. If the shrinker or an
+	 * eviction moved the BO to system memory, it has no pages to map:
+	 * clear the PTEs.
+	 */
+	if (bo && !is_purged &&
+	    vma->attr.purgeable_state != XE_MADV_PURGEABLE_WILLNEED &&
+	    xe_bo_is_mem_type(bo, XE_PL_SYSTEM))
+		clear_pt = true;
+
 	if (clear_pt) {
 		xe_assert(xe, !range);
+		xe_walk.clear_pt = true;
 		curs.size = xe_vma_size(vma);
 		goto walk_pt;
 	}

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0

