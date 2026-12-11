Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959551;
	b=l36wizxX5Gju+Vj/+gBWi4SErkjYSPdQ179bFkghB9QMH1A9kyHaHeMHd1d3tHHzFlid
	 9R2CtdXBz2IW3cxYTBS2bgHuK+x6J2wHzuowq8uuMzlR/zwxyjuMY16ewyLHV2HBu3bB1
	 0cIMn/fJZVl3srbwd243m7qigxwVisZc6xZCCyKyse8JwhEYY9cm++em++oeM9tw2p60f
	 DJ7jioeT0UmFOgqkcI9hYFHlpBTMwloCO54yMqI9AvnjIY7RmLd1Drmsm6d5KkeBk5uiA
	 Dz4J0pW0VnroZzRsoOqotbNSu1j0vQbaAksho2LFWFQFl/fH2VQS5a695hCn7TnKumg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959551;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u9IaNAJAGOCZrtHYxcRH5VmTAVgoCO6SY324Yi1YYAQ=;
	b=VuNqQbhwT+oY8Mx8km6ab8qXhby8+M65bwS2oa+ulpyf+kT+WFh9aCvzxRAWy8TpVlqz
	 xvmluY73OFHUsEr5XkdaFbUzVx2o+NBHzTTRMtw7yf57TgoYODnOv5I1rPnb4iXaik+5U
	 My9XW19tin2AmObf/z4Azyi6Y0mtWjfRuP4mRqKFd3UFPJr+fcejVdUIJCBmHT7bRku4q
	 nUHvDiNw36SOS2GYMtmNqhf+Gfi4U2I2PpKWMqCynZKyeBVq+ZWyVreV7LSDlKY/mtjFH
	 wfwswJlHnNwTe6QxwWDkb/ZQb6JrAECzeatusd8ykh1blkHIddchJgnhUd89/jfgaCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DLSEAuSO;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAC3606A327;
	Fri, 11 Dec 2026 03:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAC3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DLSEAuSO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796959552; x=1828495552;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Id0FeiNF57UBAxzr57hox5nVVGHjUwrxwLvK08WWqaI=;
  b=DLSEAuSOnFHJsI0Es8BOqwBV3p/24p6Gr6lm4KS76ml9s1E5Nq/q3HWw
   YXUiSoyX8SqSoV+y/Ku7f1SSkT9+Dp0rCRZN5QblchZ3ClRgM9GOmlOAp
   LnpO1aCnnudBN+QrgxhiUdCGMCUlV7KTahu3pHerJhDHsiPDxj8CrkvSf
   O0PfTnEz/t1kRGY0tcK+gQ7ztzy9U4iazTg+QDZQbbcbnhPyJEqdfs0gb
   RtRDrLQkUspA3uAIzW+xiGjT8GAYTD93/+khk312Zc5rgvQTgYSWbkWOt
   2eUUFdv+3ntQPRkxjRb/1AX25qemYG3aPSSQzw9sexiW0ow8UvvnkN3Jz
   w==;
X-CSE-ConnectionGUID: py+YCLGFQZ2OQ/jkq6OCGA==
X-CSE-MsgGUID: 4BvbRQKDTf25kARxicm6dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="415152"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="415152"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:25:51 -0800
X-CSE-ConnectionGUID: Gdog+4WpRviqiNxDGu8pIg==
X-CSE-MsgGUID: kYHzcjiURVK6skswWIElHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15912968"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:25:47 -0800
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
	Baoli Zhang <baoli.zhang@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] drm/xe: Reject binding a VM-private BO into another VM
Date: Fri, 11 Dec 2026 11:25:33 +0800
Message-ID: <20261211032536.115470-2-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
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

Syzkaller hit a series of warnings when closing a DRM file:

  WARNING: drivers/gpu/drm/xe/xe_bo.h:210 at xe_vma_destroy+0x727/0xd10 drivers/gpu/drm/xe/xe_vm.c:1271 [xe], CPU#4: syz.0.9641/58278
  ...
   xe_vm_close_and_put+0x821/0x1640 drivers/gpu/drm/xe/xe_vm.c:1967 [xe]
   xe_file_close+0x249/0x350 [xe]
  ...
  WARNING: drivers/gpu/drm/drm_gpuvm.c:2143 at drm_gpuva_unlink+0x29b/0x390 drivers/gpu/drm/drm_gpuvm.c:2143 [drm_gpuvm], CPU#4: syz.0.9641/58278
  WARNING: drivers/gpu/drm/drm_gpuvm.c:1661 at drm_gpuvm_bo_destroy+0x241/0x4d0 drivers/gpu/drm/drm_gpuvm.c:1661 [drm_gpuvm], CPU#4: syz.0.9641/58278

A BO created with a vm_id shares the dma-resv of that VM, and the uAPI
says such a BO must only ever be bound to that VM. But xe_vm_bind_ioctl()
does not check this, so the BO can be bound into any other VM of the
same file. The driver treats a BO with bo->vm set as private to the VM
it is mapped in, and assumes the VM lock also covers the BO. For
example, xe_vm_close_and_put() destroys such VMAs holding only the lock
of the VM being closed. It then unlinks the VMA from the BO and updates
the BO's VMA counts without holding the BO's dma-resv, which belongs to
the other VM. Those updates can race with operations on the BO done
under its own dma-resv, such as binds in the BO's VM or eviction.

Fix this by rejecting the bind with -EINVAL when the BO is private to
another VM.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: stable@vger.kernel.org
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca5567..d23874a403e7c 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -4180,6 +4180,12 @@ int xe_vm_bind_ioctl(struct drm_device *dev, void *data, struct drm_file *file)
 		}
 		bos[i] = gem_to_xe_bo(gem_obj);
 
+		/* A BO created with a vm_id shares that VM's dma-resv */
+		if (XE_IOCTL_DBG(xe, bos[i]->vm && bos[i]->vm != vm)) {
+			err = -EINVAL;
+			goto put_obj;
+		}
+
 		err = xe_vm_bind_ioctl_validate_bo(xe, bos[i], addr, range,
 						   obj_offset, pat_index, op,
 						   bind_flags);
-- 
2.43.0

