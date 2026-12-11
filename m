Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971857;
	b=iSrwWhHvfmA3u3fpv+Uu1oR5TIU9MC9l7Gm3auPxITHs2IgWgYLo1XUWd8piWMPFTXEr
	 8gbLgevYwxVEoroM1qIzOrMW8ieSRzzjGHV6FKpGWoBYey0ZWiK9bv/rysqnby2iTaDEG
	 SS1+qDv7BDCMe+6aNIw1nsLEme9eCrgyMUV4iOVWM7Shp4QeSUJu+ln+VLuMkBy3k3voI
	 ZbEvN8Sv7Db5tosV6MhLmW/Tvql6xSyzB5reX5yKDLQ6LaTh3qaOr01+PhZSWuSvzvGP/
	 TY0aCf0CpmG9JGM4kfnbLDwaCbADaBLdkMsWkgbIdJM2bGKArDEovZJ2J7/iDVROu3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971857;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ad4zbhMM/v+aW9PTCMjboHs2EQw9CgTB03mLLvYFOrQ=;
	b=aqFiyAFWGYuA17LxnpSE19w0KEHpi+wm8nRnpV8IizhnVv6a0VwleeVbbE1CWoyLm4Jh
	 2CgkNP9C3CRvnrRX46Ndrlxqvgq6+az00wslTpR066WdkMK/ZREVUVZ4yOr9pNaNRuNPV
	 DE1TSLnD4uoX8F/j7b5Esr9XuB+GBQ55Kmd1H41kf67TE3XEmeycWfl72ZvDTmvRU2Dxu
	 +0mk7qOyQpqG5W3P8w2S+4PdtlTneskM73VuFZHrjKBJhR33AlvjLzRGEmnf9x2L+lzBg
	 4XodsuTgSc6QGyVQEWAnWUZ9qnnqTYj5AfbgcoVHgbQ4HXl48Q5Fl8yAdC2iN/+R+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XSB16RpN;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D746606A6B5
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D746606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XSB16RpN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796971858; x=1828507858;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ad4zbhMM/v+aW9PTCMjboHs2EQw9CgTB03mLLvYFOrQ=;
  b=XSB16RpNGCIoG22oWFnffAMbIPUH05r78q5hj54BNJSidf727UlbEaqd
   OmG4+0XS2e6FRg1O/Kj0yxIRgemzUzY6aARR2bw0DfDmPoA/oPKx27KiG
   jM6ssMRJtb/kfF1KpOSyHoeIzc5QbD/+NsBebenvKOWlBPNh0ux/AhqMM
   FCHGK6V3/Exvq6cXt3juDJRFFH05ORaBQrKAtwuchTX51DswG2D7GzNfw
   hi2AWdxFh2lF1WFKfOveEHA96P1THBJRq1Hahh5oxQayoFE2zbunmEjDi
   C3ygq6MwlCHxzQHNmwQsB7KvvKY/U0jac9EsxltpCqFoxIguCUp+hPreg
   A==;
X-CSE-ConnectionGUID: g3lmToziSfypT1KKXuzmcQ==
X-CSE-MsgGUID: NRO5FzqoTFuQAIZfE25EFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912824"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912824"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:53 -0800
X-CSE-ConnectionGUID: o1jBgvhfS2qtW4VrBb1HWw==
X-CSE-MsgGUID: acgzQwnuTSqQPEwAjVQdVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347264"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:50:53 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v8 20/29] drm/xe: Don't DMA map tt pages after device unplug
Date: Thu, 10 Dec 2026 22:50:33 -0800
Message-Id: <20261211065042.961733-21-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211065042.961733-1-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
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
index 0a8352eb098a..2505d40cdd4c 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1840,6 +1840,25 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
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

