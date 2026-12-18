Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574995;
	b=3x91aoJWoqQyfGbhwf1iB/sTLsBd2uQFC+UElyHxDljsm6USVx1TMJD1objYWqv0l/ZV
	 Mb9D3biazX6wx2D73e9OhCy5ampw+flaI4DptK+fMFaXH2RDWQ/ophGeOwKYNA3xXCe6F
	 9iOugnmhhIHzGilmz/5SFVhl/l2kWPx75nZt8P9dC/UjeljQJGJz3ok91eEqF/z1a9g15
	 8KqUfZhJ9kFJzC7rkUqu5M0XGIewtT4SHJbTmKjeb5C6rHxOwfd1a4AWfqluncb71haMQ
	 aIdD7CEKP+2tJj2Bwth8VkZm9UAv1t/JDi1El7pCGENHS8Wg4O3N3BLPUE/X9yVrNgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574995;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VXGCKm0gZonI5HQF+SavZEdxe1oyv1s9Ign7k6MvKLA=;
	b=nStzR5+BiCnjtTrul/AvKDhtOzgXmDkr4RlyfR+c/ui5NHxvg6EIJkQNWV4QYB3+NYJ3
	 S9kEUy/J4mgvt4TupMQ0SMsm87f4kV/fpBOc4V7ezNloTy7P/p5QKNrxpjvYcDlEQ201T
	 jGvbhFWfiFI+VMPHL5WP2x5XbxwC9X077NS5icluGL9CniNzEE8/jwhTb8lCBpiys3CtD
	 H2N2U6NwGbuveXW5ndfM02K5nRe3bcEADeyrqUSvZ2Kc+6sgSOIYXoeD9O1/HTgu7xFUL
	 s6j5TncE2xlFhGRjB3kAQZmP9RSEFRh4e6A+hYj07k3Byt9+hbGCG5gGlFhm8DdAv4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmmGeUHB;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37B0606A32C;
	Fri, 18 Dec 2026 06:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmmGeUHB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797574996; x=1829110996;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VXGCKm0gZonI5HQF+SavZEdxe1oyv1s9Ign7k6MvKLA=;
  b=fmmGeUHB7xOqT+23Tnc3x+DTgJ3Lafg/UuwFfwUXaFvc9qpYIcZm0eTv
   V+RfUuRCg/jSU711ypXH/70tPatd7fWSXyexNMX4DkH9WY/fpkCnqaUxp
   mZehWjyXbFFMQ5NZA1frsTPgsjOJH/INLBQIVn0ogLcA2FhfeYHm69mGl
   ALSf7TUOY9pExiJKZv0ijfp/cIF2B/ltQ2r+9DEiEwc5tdFBOHwWvlHJS
   G+s/Ar8xy6yt8HFy7geBanNDaxhFIUtwnsB7ydOW0lTG2sauORYe/aPbH
   Y9HMQZyUvtGrDQCb/CkI7jcH0nzI+XNBMp7F2dLkpUKAhYOEbafhH3jsF
   Q==;
X-CSE-ConnectionGUID: WnhoDxdbQ8mCBJQ7o/HbWg==
X-CSE-MsgGUID: HW+ttNy5Swi10B+MuhsFnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6629370"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6629370"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:23:15 -0800
X-CSE-ConnectionGUID: AXkDdp91SqudIjFFe/GlMQ==
X-CSE-MsgGUID: JQ3h0F5BT2CHpG1VR/ZixQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18066770"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:23:11 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	matthew.auld@intel.com,
	rodrigo.vivi@intel.com,
	himal.prasad.ghimiray@intel.com,
	honghuan@amd.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	baoli.zhang@linux.intel.com,
	stable@vger.kernel.org
Subject: [PATCH v2 5/5] drm/xe: Don't add fences to the BO of a never bound VMA on unbind
Date: Fri, 18 Dec 2026 14:22:43 +0800
Message-ID: <20261218062243.106482-6-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
References: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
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

Syzkaller hit the BUG_ON() in dma_resv_add_fence() that catches a fence
added without a reserved slot:

  kernel BUG at drivers/dma-buf/dma-resv.c:319!
  RIP: 0010:dma_resv_add_fence+0x783/0x840 drivers/dma-buf/dma-resv.c:319
  Call Trace:
   unbind_op_commit+0x34a/0x7f0 drivers/gpu/drm/xe/xe_pt.c:2576 [xe]
   op_commit+0x796/0xa30 drivers/gpu/drm/xe/xe_pt.c:2650 [xe]
   xe_pt_update_ops_run+0xfcf/0x1de0 drivers/gpu/drm/xe/xe_pt.c:2861 [xe]
   ops_execute+0x2f0/0x470 drivers/gpu/drm/xe/xe_vm.c:3446 [xe]
   vm_bind_ioctl_ops_execute+0x39a/0x770 drivers/gpu/drm/xe/xe_vm.c:3615 [xe]
   xe_vm_bind_ioctl+0x1ebc/0x2460 drivers/gpu/drm/xe/xe_vm.c:4118 [xe]

unbind_op_prepare() skips a VMA that isn't bound on the tile, so it
doesn't reserve fence slots on the VMA's BO. But once any operation in
the bind updates the page tables, op_commit() runs for all of them, and
unbind_op_commit() adds the bind fences to the BO of an external BO VMA
anyway. If the BO's resv has no free slot left, this hits the BUG_ON().

This happens, for example, when a BO is bound to a fault mode VM without
DRM_XE_VM_BIND_FLAG_IMMEDIATE and then unbound, before the GPU faults it
in, in the same bind ioctl as an unbind of a bound VMA.

Add the fences only if the VMA was bound on one of the tiles, the same
condition the userptr handling below already uses. Nothing was unbound
from the BO otherwise, so there is nothing for it to wait for.

Fixes: e8babb280b5e ("drm/xe: Convert multiple bind ops into single job")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_pt.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index b35c4901d77e0..76066cb22fc8b 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -2629,7 +2629,12 @@ static void unbind_op_commit(struct xe_vm *vm, struct xe_vma *vma,
 
 	xe_assert(vm->xe, !xe_vma_is_cpu_addr_mirror(vma));
 
-	vma_add_fences(vma, fences, fence_count, usage);
+	/*
+	 * Nothing was unbound from the BO of a VMA that isn't bound on any of
+	 * these tiles, and unbind_op_prepare() reserved no fence slots for it.
+	 */
+	if (was_present)
+		vma_add_fences(vma, fences, fence_count, usage);
 
 	vma->tile_present &= ~tile_mask;
 	if (!vma->tile_present) {
-- 
2.43.0

