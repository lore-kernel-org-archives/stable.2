Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954261;
	b=wohPzvyHcfotEUNl5aFhr8ngzpWXNt/0lZxTZjMLexsIjrhRMQK2Q9ZYHKg8DMzqsqE6
	 6yTWZlPW+M9nipTzjfPIk9skbY4HKtA+UK5QCkU7JbO6ZM7rcrwCjZHWsKFqdqwMnsRsA
	 ZZraa1BVI3xcABHzOn+MgT8eX6/f9HG6ahY++aNo9FlPwx6YRRuihcWwIJ+ZqHOlrgBo6
	 xBhmSj/WJQqnbkCWo28klo0kMOW9qc/dLBFR3Ax+WtF2fg2sWbOgn3mIJqj3NEf/QvlTe
	 wnB1x+H2IwnGOPwaBAOKXlZe1BVxvdPJKi9FaCM9DBdHInc3kfPSRjNbpIWxY7Oet3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+H4eRItwmA+mu/FGEp7M1oNrlIq3OUW5rvd9XsM0l/8=;
	b=C10PIL8z5MhGsoTr6qIkaHXCqMvMPWCHW8FtFb5uRQvnYD6rzFt+HHItSYEhd8sGyXYb
	 rQfz6yl+KUOgMzs4qMEazaKdefPHmNkfI2u3eT+dBnB27dv+CqMy2vw5MpzWActomHbS/
	 z2tjTPypx62dg/cHBPq2Zosl2pu10L368LL8Q9vXXqBqnCfzjC7GGnzB9K24qBaGnSw+F
	 CMdFt9GB47z+ZZ8RGBh8d9Q0jk9r62Vw4DkWDiL3jlbKubvml8q1GugsX0vXkXNlhx6Kx
	 F9NNv4/FBBttX8s3F8FkV78WgAGWi6SIGqcE2TrS0z4FvQ0L7/EvzfdT0m0XdAOQ6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CbVOG2SN;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F9B606A695
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F9B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CbVOG2SN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796954261; x=1828490261;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+H4eRItwmA+mu/FGEp7M1oNrlIq3OUW5rvd9XsM0l/8=;
  b=CbVOG2SNeX+lSr3giyqUPr0NNh03eFkoJNgXw6FdPudiS431m9uT5nT4
   tPcENrkGYeV4w4R9FiC1j4DtlZiV76imtDzx+Grh8/KqhzC1SL5L7yC1n
   qj5PzJ5NkyVzqktr2j7B78BS/X8SHp1/ZoCfzzDf/pv9QUX4Gu1+uUnrz
   VknWgA6k93AgHWr2/BRKn6/pOYBcHyc/S9m08W7P6MTyIDg6Wen+CPE9C
   ZoHepkIhB3uNcXya4M8LGmxYwiqgDr7ijO0XZk99yR1zWRg+z5ruj8S4O
   WngsSpSJUOe83RF/ySPmS8RLezNvjTEaMrqROtB9dZp7zMjyldjfQg0Aw
   w==;
X-CSE-ConnectionGUID: JvYuEUSFS6mHSp96Ji/bPQ==
X-CSE-MsgGUID: nT+zwVNSTc6FupK/BlLIRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958262"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958262"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:57:37 -0800
X-CSE-ConnectionGUID: ms7bBT3dQCyD+K0PAeuH1w==
X-CSE-MsgGUID: 4FErxtVeQbCacrvajWhcCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7228855"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:57:35 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v7 21/30] drm/xe: Don't DMA map tt pages after device unplug
Date: Thu, 10 Dec 2026 17:57:19 -0800
Message-Id: <20261211015728.724000-22-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211015728.724000-1-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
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

Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 216d6c8fad1f..5b7bb9f2c3fe 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1815,6 +1815,20 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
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
+	 * the final TT -> SYSTEM pass drops it again.
+	 */
+	if (ttm_bo->type != ttm_bo_type_sg && new_mem->mem_type == XE_PL_TT &&
+	    !evict && drm_dev_is_unplugged(&xe->drm))
+		return -ENODEV;
+
 	/* Bo creation path, moving to system or TT. */
 	if ((!old_mem && ttm) && !handle_system_ccs) {
 		if (new_mem->mem_type == XE_PL_TT)
-- 
2.34.1

