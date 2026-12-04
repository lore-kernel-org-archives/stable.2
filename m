Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386886;
	b=AQEPMh7gsUJlatoDF8MW2UjfvE7OUH+HKfUsxrG2DtKNLTTMbo/73/wcZIqc9/swQYOp
	 Pz3MozlE4F6s+kewUqAVaIXEvL0UCEMQqsSP47zr2097cDNCrwC1dcsHG5WUHnBZ4BYEf
	 4ir5+ibcZFr3xvF53egRUfEk5uwugxXN0S4AHbksrJRmsd06Oy3jqyk1jw9kyc/BvKRY4
	 pBy6WOVJcmHRnDVL80wDlw1AB6ebSFT7hBUM4D+wcSzrS7VS+yhVlbkRXYgr4kgwFh96d
	 ZBJR+CUTtBEOt2x0uc0UIPwMWq2NP5+QqHo9WwgaaKyYGcKVanyuqoUiZncX/E+LuWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386886;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/2oUwYxXhsW7iAAfSgqDzb1KyFMmNPfsuXHADtQ/zhM=;
	b=TpOKTpWMZEJjZWTnAtheyV4R843mdF3kXiUIj0ng8+mSGoDA/X7GY0XYSVEsNEr6u/tU
	 53amH41Z9BaWERUFYaEawmB8LaFLCbWNpJ/cQ26p68Cnc1GWmrx3ULZdTTueGWfDO/kjm
	 cLaSwV4AGu5sur/72K28kweXgrKI2oSdD99UZz0rgRnxYuGNAwZy0jQxQmQMeXs8tEw9F
	 dq4c0GBtw3a7tb3QJILQLYj3pciWqrF6B8037FrbhQp/Dpub5Qhlxi7WkzSdKHYMTwdRg
	 17YhN9ZzRhpZiPapO/gZ5xAAkB3+D6Ta613DarLPCvjlLo/uQd8m1VnR3G1kwi2PqqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k5kL73ib;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0158D606A32D;
	Fri,  4 Dec 2026 12:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0158D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k5kL73ib
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796386886; x=1827922886;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=/2oUwYxXhsW7iAAfSgqDzb1KyFMmNPfsuXHADtQ/zhM=;
  b=k5kL73ibgaMyhgDTxSuWQNU7+8yLfaclmWoxiP12crrNFiONHKBKrXr1
   OnIceZRpMHfNdQoRZYiZvOFJx/h7Wauus5iEHjmWdChblPPadbuYnvNMm
   MjS1j2eADta2RwFQpHdv4ZsUgqJJUdFV9FSojpLVHKFzXNw++hWQ/ia6h
   WNyRyJMR6Z3CS7ZJbOdGTsCDCppFL5P45t0OPCis4VLNFAq2h6GFDlrFF
   JI2Raiv9pSw6HBen9qhBEhoRlh95GgtR9aZJq8l85bZqta/NBLS/Sagx0
   3dgH7b4gkas+f+oq66agmaHxzN+Ea/wPwaPK1TLbH4A7tgZTjZwupxZcR
   A==;
X-CSE-ConnectionGUID: qz1wohg+R9Oe5XITc2fOjg==
X-CSE-MsgGUID: uuDspC0STGa0gN8+k8DhEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5345971"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5345971"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:21:25 -0800
X-CSE-ConnectionGUID: mmjdR0I8QwCTplS2ijeEgw==
X-CSE-MsgGUID: 4u5Xpo1pQiG0DKR+2UQNgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13973686"
Received: from unknown (HELO pepper.iind.intel.com) ([10.223.20.54])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:21:22 -0800
From: manik.bajpai@intel.com
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>
Cc: Sarang Sapre <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Bingbu Cao <bingbu.cao@intel.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	manik.bajpai@intel.com,
	stable@vger.kernel.org
Subject: [PATCH v2] media: intel/ipu6: serialize vma_list accesses in the DMA ops
Date: Fri,  4 Dec 2026 17:51:09 +0530
Message-ID: <20261204122109.1778840-1-manik.bajpai@intel.com>
X-Mailer: git-send-email 2.53.0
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

From: Manik Bajpai <manik.bajpai@intel.com>

Serialise access to vma_list in struct ipu6_mmu.

Fixes: 9163d83573e4 ("media: intel/ipu6: add IPU6 DMA mapping API and MMU table")
Cc: stable@vger.kernel.org
Signed-off-by: Manik Bajpai <manik.bajpai@intel.com>
---
Changes since v1:
- Simplify the commit message.
- Drop the Assisted-by: tag and add Cc: stable.
- Unlock vma_lock before the cache flush in ipu6_dma_sync_single().
- Use guard() and scoped_guard() instead of explicit mutex_lock()/mutex_unlock().

 drivers/media/pci/intel/ipu6/ipu6-dma.c | 44 +++++++++++++++----------
 drivers/media/pci/intel/ipu6/ipu6-mmu.c |  1 +
 drivers/media/pci/intel/ipu6/ipu6-mmu.h |  2 ++
 3 files changed, 29 insertions(+), 18 deletions(-)

diff --git a/drivers/media/pci/intel/ipu6/ipu6-dma.c b/drivers/media/pci/intel/ipu6/ipu6-dma.c
index 91c3c978387c..e45fd5e10f18 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-dma.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-dma.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/cacheflush.h>
+#include <linux/cleanup.h>
 #include <linux/dma-mapping.h>
 #include <linux/iova.h>
 #include <linux/list.h>
@@ -119,15 +120,18 @@ void ipu6_dma_sync_single(struct ipu6_bus_device *sys, dma_addr_t dma_handle,
 	struct vm_info *info;
 	struct ipu6_mmu *mmu = sys->mmu;
 
-	info = get_vm_info(mmu, dma_handle);
-	if (WARN_ON(!info))
-		return;
+	scoped_guard(mutex, &mmu->vma_lock) {
+		info = get_vm_info(mmu, dma_handle);
+		if (WARN_ON(!info))
+			return;
 
-	offset = dma_handle - info->ipu6_iova;
-	if (WARN_ON(size > (info->size - offset)))
-		return;
+		offset = dma_handle - info->ipu6_iova;
+		if (WARN_ON(size > (info->size - offset)))
+			return;
+
+		vaddr = info->vaddr + offset;
+	}
 
-	vaddr = info->vaddr + offset;
 	clflush_cache_range(vaddr, size);
 }
 EXPORT_SYMBOL_NS_GPL(ipu6_dma_sync_single, "INTEL_IPU6");
@@ -215,7 +219,8 @@ void *ipu6_dma_alloc(struct ipu6_bus_device *sys, size_t size,
 	info->pages = pages;
 	info->ipu6_iova = *dma_handle;
 	info->size = size;
-	list_add(&info->list, &mmu->vma_list);
+	scoped_guard(mutex, &mmu->vma_lock)
+		list_add(&info->list, &mmu->vma_list);
 
 	return info->vaddr;
 
@@ -255,22 +260,23 @@ void ipu6_dma_free(struct ipu6_bus_device *sys, size_t size, void *vaddr,
 	if (WARN_ON(!iova))
 		return;
 
-	info = get_vm_info(mmu, dma_handle);
-	if (WARN_ON(!info))
-		return;
+	scoped_guard(mutex, &mmu->vma_lock) {
+		info = get_vm_info(mmu, dma_handle);
+		if (WARN_ON(!info))
+			return;
 
-	if (WARN_ON(!info->vaddr))
-		return;
+		if (WARN_ON(!info->vaddr))
+			return;
 
-	if (WARN_ON(!info->pages))
-		return;
+		if (WARN_ON(!info->pages))
+			return;
 
-	list_del(&info->list);
+		list_del(&info->list);
+		pages = info->pages;
+	}
 
 	size = PAGE_ALIGN(size);
 
-	pages = info->pages;
-
 	vunmap(vaddr);
 
 	for (i = 0; i < PHYS_PFN(size); i++) {
@@ -304,6 +310,8 @@ int ipu6_dma_mmap(struct ipu6_bus_device *sys, struct vm_area_struct *vma,
 	size_t i;
 	int ret;
 
+	guard(mutex)(&mmu->vma_lock);
+
 	info = get_vm_info(mmu, iova);
 	if (!info)
 		return -EFAULT;
diff --git a/drivers/media/pci/intel/ipu6/ipu6-mmu.c b/drivers/media/pci/intel/ipu6/ipu6-mmu.c
index f21f3a1e5356..c1c1bd3079dd 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-mmu.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-mmu.c
@@ -689,6 +689,7 @@ struct ipu6_mmu *ipu6_mmu_init(struct device *dev,
 	mmu->mmid = mmid;
 	mmu->ready = false;
 	INIT_LIST_HEAD(&mmu->vma_list);
+	mutex_init(&mmu->vma_lock);
 	spin_lock_init(&mmu->ready_lock);
 
 	ret = mmu->ops->init_hw_data(mmu, dev, base);
diff --git a/drivers/media/pci/intel/ipu6/ipu6-mmu.h b/drivers/media/pci/intel/ipu6/ipu6-mmu.h
index ff113384c126..1db67f131fba 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-mmu.h
+++ b/drivers/media/pci/intel/ipu6/ipu6-mmu.h
@@ -5,6 +5,7 @@
 #define IPU6_MMU_H
 
 #include <linux/list.h>
+#include <linux/mutex.h>
 #include <linux/spinlock_types.h>
 #include <linux/types.h>
 
@@ -186,6 +187,7 @@ struct ipu6_mmu {
 
 	struct ipu6_dma_mapping *dmap;
 	struct list_head vma_list;
+	struct mutex vma_lock; /* Serialize vma_list add/del/lookup */
 
 	struct page *trash_page;
 	dma_addr_t pci_trash_page; /* IOVA from PCI DMA services (parent) */

base-commit: 04b69b3a8acc04460cebf03820e2ee1ec77b549b
-- 
2.53.0

