Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003979;
	b=r8l/fM/DH//geh14Y2Vp1Lyda6OR24MdyvmF0Krhtg4wpPmcn2pvz/GmzEQyMSiSK8f0
	 N5pMQHHXYz9STdFQMG0jcUFKphTdhszjCxBCvECfKOPnIeEPKDvMpy3OiFv6jSP/2603B
	 Us7qqu+Ybf2CHTr8UohrrAKUdSg8X2fL6Or214aDKIrwrWvKl80KnuHUsyVd/hHhMRW15
	 +0NlHTvhJKOpH7n+7Fu1agwycQkL3VwFnlbwdInQf45kTYovnsi3/YhQAxmatufshK3sM
	 gu5Dd97Of6QZfs1uyJFu4szdQ/RPrYHHnJ+Mzw0MBz7ut/mvt4Lbd5vV0QZN38HhH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003979;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mVU45N6xSP32YhTU27acKuE5fN0kfK8RHnqgdZ0sCeE=;
	b=ctZiNcc9kkMLQQX7VskQ5KOh5uslJvNnAHFBXYMIcAshRs2WEhA5Me8o/kM7uu+w24f0
	 1I36DOr+Th2frVVXQX4yTG3nYfjUP5djVYkWRYS0A8RtNjAxU+lBwCLOioUh9yywdJ5qe
	 Kvccin1biB+GV97zpCxmiADVCp+DsY+m7JpUZ+v2OpntXl1UNnhE+FFo+lG0lxkz+BaJP
	 t5Y+Ce1408u+wn6qFiJAul9gTZMu8fv0ycHW4fsZiOPTupwbqc/Gdpvw6OFg8zMAAvf7l
	 oMeAZ/IERaw7bJwZLUYN+accvTDOq2i6VsIUMj4utrOMz7KUD6P97tOm+9Q7dLeg0WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OLPlrmr2;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E44E606A682;
	Fri, 11 Dec 2026 15:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E44E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OLPlrmr2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003979; x=1828539979;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mVU45N6xSP32YhTU27acKuE5fN0kfK8RHnqgdZ0sCeE=;
  b=OLPlrmr2dVGxZRiXRwYKqVIDfq5PGmD0HCuObNX6tsdkEf8VLT/VeLll
   qLSAGT7jGAIh+THcas93fNsoeE6IyVxJttT0scba7Txq/H0Ehz9bG2aSM
   7BQbWmY0wrj2BS5kXmtjEW6h8g6N2Bc+dm0us2OP6Yc9R9e5p7Cc5uRpD
   4kocL4YHkJyTjRZBK/DsqnO8TPCXW8PfSw8ZfOrUfOttBtA8c5H58ksjS
   gTJgIdHFAeXN0lG+w3CIum7a5ouoef0Sfo30n8Ki07zgOv/i/u8ZN7uVS
   e9mp2dUg6cjNwycwy5RsqgrC8HCLzv/gUyiyazleQaKheD6qiSReCics1
   w==;
X-CSE-ConnectionGUID: EnTm20atSo+MczSvtlosmA==
X-CSE-MsgGUID: P5Qw+p6jR0SshzmqlS5lrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005755"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005755"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:17 -0800
X-CSE-ConnectionGUID: fHro4BKXRYGifbRcEeN9dw==
X-CSE-MsgGUID: 9pDWAA4lQEWicWvOrjouqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009956"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa008.fm.intel.com with ESMTP; 11 Dec 2026 07:27:03 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v3 05/10] dmaengine: idxd: take an mm_users reference for the completion record copy
Date: Fri, 11 Dec 2026 07:21:08 -0800
Message-ID: <20261211152113.597556-6-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211152113.597556-1-daniel1.byrne@intel.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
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

The user context records the opener's mm without a users reference. On
exit, exit_mm() runs before the files are closed, so the context's
release, which removes it from the work queue's PASID xarray, runs after
the address space is torn down, and the drain the release issues
completes the context's in-flight descriptors. A completion record write
of one of them faults, and the event log fault work finds the context in
the xarray and calls kthread_use_mm() on an mm whose users count is zero
to copy the record into it. The mm_struct itself is kept by the SVA
binding, but an address space in that state must not be used. The copy
normally fails, and when it races with exit_mmap() it can install page
table entries that free_pgtables() abandons.

Take a users reference for the copy with mmget_not_zero(), and skip the
copy when the address space is gone, which counts as a failed copy.
Drop the reference with mmput_async(). The copy runs under the queue's
uc_lock and on its fault workqueue, and the last reference would tear
the whole address space down there.

Remove the context from the xarray before unbinding the SVA handle, so
that the mm_struct is alive whenever the fault work can find the
context.

Fixes: b022f59725f0 ("dmaengine: idxd: add idxd_copy_cr() to copy user completion record during page fault handling")
Cc: stable@vger.kernel.org # 6.4+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: the reference is dropped with mmput_async() and no longer with
mmput(), after a local sashiko review of v3. With mmput() the last
reference tore the address space down under uc_lock. Frank's Reviewed-by
is from v2, before this change, and is kept. Nothing else changed.

New in v2.

 drivers/dma/idxd/cdev.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/idxd/cdev.c b/drivers/dma/idxd/cdev.c
index 50cd2e3f342d..6c47dc2c6543 100644
--- a/drivers/dma/idxd/cdev.c
+++ b/drivers/dma/idxd/cdev.c
@@ -6,6 +6,7 @@
 #include <linux/pci.h>
 #include <linux/device.h>
 #include <linux/sched/task.h>
+#include <linux/sched/mm.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/cdev.h>
 #include <linux/fs.h>
@@ -140,8 +141,13 @@ static void idxd_file_dev_release(struct device *dev)
 
 	if (ctx->sva) {
 		idxd_cdev_evl_drain_pasid(wq, ctx->pasid);
-		iommu_sva_unbind_device(ctx->sva);
+		/*
+		 * Once the context is no longer in the xarray no fault work
+		 * can find it. The SVA binding keeps its mm_struct alive
+		 * until then.
+		 */
 		idxd_xa_pasid_remove(ctx);
+		iommu_sva_unbind_device(ctx->sva);
 	}
 	kfree(ctx);
 	mutex_lock(&wq->wq_lock);
@@ -774,7 +780,16 @@ int idxd_copy_cr(struct idxd_wq *wq, ioasid_t pasid, unsigned long addr,
 		goto out;
 	}
 
+	/*
+	 * The context records the opener's mm without a users reference of
+	 * its own. The file's release, which removes the context from the
+	 * xarray, runs after exit_mm() when the opener exits. Take one for
+	 * the copy, and skip it if the address space is already gone.
+	 */
 	mm = ctx->mm;
+	if (!mmget_not_zero(mm))
+		goto out;
+
 	/*
 	 * The completion record fault handling work is running in kernel
 	 * thread context. It temporarily switches to the mm to copy cr
@@ -805,6 +820,11 @@ int idxd_copy_cr(struct idxd_wq *wq, ioasid_t pasid, unsigned long addr,
 		left += status_size;
 	}
 	kthread_unuse_mm(mm);
+	/*
+	 * Not mmput(). The last reference would tear the address space
+	 * down here, under uc_lock and on the queue's fault workqueue.
+	 */
+	mmput_async(mm);
 
 out:
 	mutex_unlock(&wq->uc_lock);
-- 
2.43.0

