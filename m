Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399883;
	b=vj/pelLkpQI0+yFtYXcQT4FIO9prBpv6olt0Me6wmflCNz6bozj3HI8XC52jPFwAHdy0
	 XDoOtfUislj0dHFlRZEA0Ed6Gwzk/vTDOM8N4sT0PbI9veKdOxOpUqHQMzJQKTBytEaIa
	 5QlXXv1TWciyJ9AmRISypdTuKpX18wgarWct7zu82vzE1mPny5MRpiDu5wIpX0yf2BYvY
	 heTXUI1PUKV0mg99dQUiRg/76jzw8La01gvWIBoj2zQ6KNrHpfBgVAdZZtAwRfYq2W4zs
	 aeNTXzTN2dZUdJyufTM/DtoCYkvHW21qDMav4zzYpSgjanWU3YKDahx3PUd8g4d6w8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399883;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ccLY4OCRVxV29cllwJ5TczUakvX1DVhkvFT8gliFfb4=;
	b=omxRyTIy8CeFF8TUMkx4Xn9pI5xp8SM341LQxu5Q/+/MoH1Tx0B6rl6tS+N7YOad0t7A
	 hjVF+bdR7UT24wPgSdol9fOLeOnz40+rTUVBVa/Gkc3iTIlteHs5umiv9coQLGuMclP0C
	 atpHByC75xIjWMSxihnehsEJVvsUqNQH1CmmxxMfbUYLarVppyZTwnqpjXAqIE3EgsjxY
	 VfkpyqCQkbYZyAxRx/tsxQgla5wEqwwn51ybQUF1/mFhV7YJZEJP0pY81FtjQfPBRP1fO
	 G8NIVVPi7PgE99L8Ml5tV90nHDg4xlwxovx1Nv4wb5xEBRHq0jJ0YsxbPHaXXYAG+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qj37G1ki;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DA860A261F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DA860A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qj37G1ki
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797399882; x=1828935882;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ccLY4OCRVxV29cllwJ5TczUakvX1DVhkvFT8gliFfb4=;
  b=Qj37G1ki+j6Humou52tTn6C/P8+p8d/OabbqZQSD0AuGcWRwMfq1Ky1w
   8Ijm97mmSTRDm+nexQk3vHSJ8jnRMfg/0jpIGM5tYGhrYx02QrWdIdSbG
   nfY58zAOCB7/15sc0aC4JOqISMZeQqv7MmOCyu5qlxbcuiCYgBArYfoph
   eh8RgQ7p3/0919VF9VRSSNwfL9Zvam5Duvs0H/qRLgoT+EKH+dEo8/og3
   6djCk7geg+mCJ4sL5mKtstNDwbAAhFpx62PuVbZJZBfJJJdOkpagWJmNv
   1E6TMiiM8hSgE7634e5g6blksRP7fBNeuTjWQGpEnU430GO1xTLNQpnoB
   A==;
X-CSE-ConnectionGUID: ImMikjIETKyE37EA8a2dTQ==
X-CSE-MsgGUID: IUuDjheaSCuPV1Hel0Z4ag==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354599"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354599"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:44:37 -0800
X-CSE-ConnectionGUID: ocUQ02PMRg2fVlZi3uE4Og==
X-CSE-MsgGUID: qLf0xxp5SDibm/In+NhWNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17339237"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:44:37 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v9 20/29] drm/xe: Don't DMA map tt pages after device unplug
Date: Tue, 15 Dec 2026 21:44:20 -0800
Message-Id: <20261216054429.1443990-21-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216054429.1443990-1-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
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

xe_bo_pci_dev_remove_all() drops all DMA mappings on device removal:
non-exported bos are purged and exported dma-bufs are moved out to
system. However, nothing prevents an exported dma-buf from being moved
back to TT afterwards, e.g. via DMA_BUF_IOCTL_SYNC ->
xe_dma_buf_begin_cpu_access() -> xe_bo_migrate(bo, XE_PL_TT), which
re-establishes a DMA mapping for a device that is going away. Once the
pci device has been removed from its IOMMU group, unmapping that tt on
dma-buf release dereferences a NULL iommu group.

Refuse non-eviction moves to TT once the device is unplugged.
drm_dev_unplug() completes before xe_bo_pci_dev_remove_all() evicts bos
under their dma-resv lock and the move runs under the same lock, so a
mapping created before the unplug is evicted, and any later move to TT
sees the unplugged device. Evictions stay allowed:
xe_bo_pci_dev_remove_all() itself moves exported dma-bufs VRAM -> TT ->
SYSTEM, where the copy out of VRAM needs the TT mapping and the final
TT -> SYSTEM pass drops it. begin_cpu_access() already ignores
migration failures, leaving CPU access in the system placement.

v6:
 - Allow eviction moves to TT after unplug, xe_bo_pci_dev_remove_all()
   needs them to move exported dma-bufs out of VRAM (Sashiko)
v8:
 - Don't reject the temporary TT hop of a VRAM -> SYSTEM eviction
   (Sashiko)

Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 3602d33e24a8..892e995b0e54 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1865,6 +1865,25 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 		return 0;
 	}
 
+	/*
+	 * Once the device is unplugged, xe_bo_pci_dev_remove_all() has dropped
+	 * (or is about to drop, under each bo's lock) all DMA mappings. Don't
+	 * create new ones, e.g. when an exported dma-buf moved out to system
+	 * is migrated back to TT by begin_cpu_access(): such a mapping would
+	 * outlive the device's IOMMU group and crash on unmap. Evictions are
+	 * exempt: xe_bo_pci_dev_remove_all() itself evicts exported dma-bufs
+	 * VRAM -> TT -> SYSTEM, the copy out of VRAM needs the TT mapping and
+	 * the final TT -> SYSTEM pass drops it again. So is the temporary hop
+	 * through TT when such an eviction goes VRAM -> SYSTEM because TT is
+	 * over its limit, which TTM does not flag as an eviction.
+	 */
+	if (ttm_bo->type != ttm_bo_type_sg && new_mem->mem_type == XE_PL_TT &&
+	    !evict &&
+	    !(mem_type_is_vram(old_mem_type) &&
+	      (new_mem->placement & TTM_PL_FLAG_TEMPORARY)) &&
+	    drm_dev_is_unplugged(&xe->drm))
+		return -ENODEV;
+
 	/* Bo creation path, moving to system or TT. */
 	if ((!old_mem && ttm) && !handle_system_ccs) {
 		if (new_mem->mem_type == XE_PL_TT)
-- 
2.34.1

