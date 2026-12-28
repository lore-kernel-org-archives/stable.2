Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449554;
	b=dEz9e/SlthzzezwPI45/E9XVAs4wCVWaIS2oUiDKLdk355sntqJ2WG3cheqXBI1xAtTo
	 YvcMcJFeg85FQE0t7oQUm/t+mN1noT1tzP3+5Pd1kCm2MUfeAkSaisonL3dfi3/jOyLd+
	 bNI8xLGLOprd6kmbYRwjjuon/9AGdVIKqckFrF69hF2KgyJHBgDsrw7A1oOkJAb3LHCMI
	 RnFGpLZzDAP2eyvr1pYMIBC0gcjbHqbRM1Wlj4U/ELbNh59/Gm5Pg6a8+6UExX46KPaFo
	 0SOIOqyN5uZ5kWI9T4dT/X50akdHoZuCj5nGFYXU0byAo9kLRz7lxlf6gEzWUUydTpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449554;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zPYrXB4eRMpZHM34O1lkQ2qzOHJ60p+x3lkgLdHgpzo=;
	b=fRaIM3rU6hJ/RI4GcOBxJGz3irF6+BIMA6De7IoJiqbDyGlmQ/jYC5hkfyql064qH/HS
	 r5ISIjpyPw653mPMwhUBE/zF4fOHFA0wj6cogQqTNjXf/Si2YVdN7p/Ec+bAKGBw0vSoV
	 MxtSFWthc/emA1OctXzNbIlIreweCVupCoqQsZOxKLckw4ybUlZ8W2Xbfe01cwViw0tfi
	 dcts7dHGBq2nANozVgypmXeGcVI3pM1gEUaAThe+C0C9ofLA0n+kD+uMAIxDDoyJ9Ry4r
	 OThUDrrHiyeJ15LqrM1/DVnwx2Gg3QexLS6CkfFtZBbjdqALK5IW97Occ7SNGqShSsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KEigxbO6;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A7C606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KEigxbO6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798449555; x=1829985555;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=zPYrXB4eRMpZHM34O1lkQ2qzOHJ60p+x3lkgLdHgpzo=;
  b=KEigxbO686nDTgT2nn1lF6OdSucbz2IDhouwkJriVIvkAvCYEqWwFJZH
   D97OYw2dg88c1N1d+Se+W9HeDyTKZU7L+MUrocu+ckYh/SXpZpAoEgU3V
   nE+xEcjXJb3ufs79UDw6HMX/UpFZekBigxh2M2bHlofhfasc8qTUmsw6d
   lNcNKm8rZ7BUsoWrMGTJmKHlsIt87xxjR4oiZ6441qkv8KgyCSAj4bi3O
   IRXKMT1JsHWFF4bose6swJ7bcMvZGjDwNmdP2PbhxTKqD7V5ONOKzUVrm
   E+mwZIm5MlkZ/UKB78JXvsoRCbrqUBWjj+6AXt1XoToHHMaEYV1omrlbG
   w==;
X-CSE-ConnectionGUID: fzLryqWHT/aaRnwlef4ijA==
X-CSE-MsgGUID: vRSK1omHR4+M4Ljv/svuHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7412028"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7412028"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 01:12:35 -0800
X-CSE-ConnectionGUID: agqc5wf6Rh6XH4ca4aDahA==
X-CSE-MsgGUID: 1Mj9lbMvTIiUIsyt/eiQ9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20259724"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
  by fmviesa005.fm.intel.com with ESMTP; 28 Dec 2026 01:12:32 -0800
From: Raag Jadav <raag.jadav@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com,
	ravi.kishore.koppuravuri@intel.com,
	Raag Jadav <raag.jadav@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v1] drm/xe/debugfs: Prevent forcewake UAF on driver unbind
Date: Mon, 28 Dec 2026 14:42:12 +0530
Message-ID: <20261228091212.15091-1-raag.jadav@intel.com>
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

Userspace application holding an open file descriptor of forcewake debugfs
entry beyond device lifetime causes a kernel panic when trying to access
forcewake MMIO registers on file closure.

Maintain a device reference across open()/release() calls and fix this.

 BUG: kernel NULL pointer dereference, address: 0000000000000068
 #PF: supervisor read access in kernel mode
 #PF: error_code(0x0000) - not-present page
 Call Trace:
  <TASK>
  ? mmio_available+0x42/0xa0 [xe]
  xe_mmio_write32+0x3f/0x2c0 [xe]
  ? __lock_acquire+0x763/0x2920
  xe_force_wake_put+0x111/0x700 [xe]
  forcewake_release+0x4f/0x90 [xe]

Cc: stable@vger.kernel.org
Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Raag Jadav <raag.jadav@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 036f7ad20183..0fc602a54da9 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -12,6 +12,7 @@
 #include <linux/string_helpers.h>
 
 #include <drm/drm_debugfs.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_file.h>
 #include <drm/drm_print.h>
 
@@ -367,6 +368,10 @@ static int forcewake_open(struct inode *inode, struct file *file)
 	struct xe_gt *gt;
 	u8 id, last_gt;
 	unsigned int fw_ref;
+	int idx;
+
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
 
 	xe_pm_runtime_get(xe);
 	for_each_gt(gt, xe, id) {
@@ -377,6 +382,9 @@ static int forcewake_open(struct inode *inode, struct file *file)
 			goto err_fw_get;
 	}
 
+	drm_dev_get(&xe->drm);
+	drm_dev_exit(idx);
+
 	return 0;
 
 err_fw_get:
@@ -390,6 +398,7 @@ static int forcewake_open(struct inode *inode, struct file *file)
 	}
 
 	xe_pm_runtime_put(xe);
+	drm_dev_exit(idx);
 	return -ETIMEDOUT;
 }
 
@@ -398,10 +407,16 @@ static int forcewake_release(struct inode *inode, struct file *file)
 	struct xe_device *xe = inode->i_private;
 	struct xe_gt *gt;
 	u8 id;
+	int idx;
+
+	if (drm_dev_enter(&xe->drm, &idx)) {
+		for_each_gt(gt, xe, id)
+			xe_force_wake_put(gt_to_fw(gt), XE_FORCEWAKE_ALL);
+		drm_dev_exit(idx);
+	}
 
-	for_each_gt(gt, xe, id)
-		xe_force_wake_put(gt_to_fw(gt), XE_FORCEWAKE_ALL);
 	xe_pm_runtime_put(xe);
+	drm_dev_put(&xe->drm);
 
 	return 0;
 }
-- 
2.43.0

