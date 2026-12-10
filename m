Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910665;
	b=q2os7hE5Zi1dPIMZdhbHO5KH2WqMzgbePEgaDOcbcdL++3nVrYbujsDCgEV7hy/AlUra
	 FBQjbyeuE+eNzcfAFdWtS5ew9EabZaOhgojC36oPiGEE+DA5yplvCFuuFhrfOp3AHTD52
	 BtG8YyX71900zWU+qdayxBS/Iv1v/Pxhf/myS8sjREMz21hA871gIjWZSjFacwRLHuR59
	 2XNpdowbCpb432KyYwvg7F09DtP2FY9x9pkhmmZPgRPqb/ZnCOD1SxxSKYPzXkNuS7hRt
	 UusNZ8NVxpmc4i+UhDpjrb3oJTIGGfXwHMuOVD+jwrVIbsr0IJzPwdXJDN2ZNAz8MCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910665;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8dGEkl206ttl/PRcha6aPiTgomQvY9S9de75MYdmseI=;
	b=wp7S5po3EzQtAbReKlmKp6UEmGm/m4wHQBygvBr+D3RCzpUkIi8j2sIcZSpenH8XIjdc
	 EgzyG1eAd89xtO/4J0PEH/ggGaHJrmYvUCOZ3hxamMDhswioE2olMLAJAEpFR+yWBLdbW
	 k0QJu7QqTTSOg8LVkGCC0uFMiADdZ2yYBbjMMsoUve3RbP21GJH7jY0xZzc1JzLwtRwPJ
	 EwIgOZ/ihzm4Qhc791E+G9+aTsYAuuGOxqxaQ0BlpMdA6IFlpVDUOzaZKCwBhI2DgQ9gr
	 qCLor1A0s9YjHKtKg28iChfFlvAueOW51JX2KbrpAy2DJBO2FFss/dudp5ZtMtzmYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNpFnSaS;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915D1606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNpFnSaS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796910664; x=1828446664;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8dGEkl206ttl/PRcha6aPiTgomQvY9S9de75MYdmseI=;
  b=cNpFnSaS2erTat+RW/DAqdvykVbaTleRd8Hd1PXqrs9GDOzUg9HijU90
   BcKIeWn/WXeFwXvK9DtUzHMkJw7omuC4eUqyRJLvHRUxga01gr32Nt3m1
   5RdanpOgg9+vm/Q3aUpMimZPdL++wP8Wd5LlCoi5w3dsfGWWyvFhAJGuZ
   qQbxTk5l9QX8DZhSYg7yeyRwTO4TEetg5ktRnLkf4Hodn10sB4Pw2/v/n
   39fiBDBc8n/YCwpwxZR+rCBGlNrmxoRZk76wRwzxU7a0pnjMDfj6cdsSO
   Z2tERyN2E3/zv0OQj7nqp37tNmZYCskrM0ktNF5xWo+0hHGc4o1a/PQI9
   Q==;
X-CSE-ConnectionGUID: YPc7/08jTeunITYq2BIfow==
X-CSE-MsgGUID: ryruDQHJSiiH90S6yeuWAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5781300"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5781300"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:51:04 -0800
X-CSE-ConnectionGUID: QiGwZa6uSl+QJdTUQV0fhg==
X-CSE-MsgGUID: KsAmE3xyQHOY82FzAfrWpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16115052"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa009.jf.intel.com with ESMTP; 10 Dec 2026 05:51:02 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>,
	Ramesh Babu B <ramesh.babu.b@intel.com>,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	anshuman.gupta@intel.com,
	badal.nilawar@intel.com,
	stable@vger.kernel.org
Subject: [PATCH v1 1/2] drm/xe: Add xe_irq_synchronize_irq() helper
Date: Thu, 10 Dec 2026 14:50:57 +0100
Message-ID: <20261210135058.977642-2-heikki.krogerus@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
References: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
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

Extract the MSI/MSI-X interrupt synchronization logic from
xe_irq_suspend() into a dedicated public helper function.

This allows other driver components to cleanly flush outstanding
interrupts (for example, during GPU resets or runtime PM transitions)
without forcing a full IRQ subsystem suspension.

Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_irq.c | 12 ++++++++----
 drivers/gpu/drm/xe/xe_irq.h |  1 +
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index 187140965e93f..a6ff7defbe13c 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -848,15 +848,19 @@ static void xe_irq_msi_synchronize_irq(struct xe_device *xe)
 	synchronize_irq(to_pci_dev(xe->drm.dev)->irq);
 }
 
-void xe_irq_suspend(struct xe_device *xe)
+void xe_irq_synchronize_irq(struct xe_device *xe)
 {
-	atomic_set(&xe->irq.enabled, 0); /* no new irqs */
-
-	/* flush irqs */
 	if (xe_device_has_msix(xe))
 		xe_irq_msix_synchronize_irq(xe);
 	else
 		xe_irq_msi_synchronize_irq(xe);
+}
+
+void xe_irq_suspend(struct xe_device *xe)
+{
+	atomic_set(&xe->irq.enabled, 0); /* no new irqs */
+
+	xe_irq_synchronize_irq(xe); /* flush irqs */
 	xe_irq_reset(xe); /* turn irqs off */
 }
 
diff --git a/drivers/gpu/drm/xe/xe_irq.h b/drivers/gpu/drm/xe/xe_irq.h
index a28bd577ba52a..367bd07cd8b2e 100644
--- a/drivers/gpu/drm/xe/xe_irq.h
+++ b/drivers/gpu/drm/xe/xe_irq.h
@@ -22,5 +22,6 @@ void xe_irq_enable_hwe(struct xe_gt *gt);
 int xe_irq_msix_request_irq(struct xe_device *xe, irq_handler_t handler, void *irq_buf,
 			    const char *name, bool dynamic_msix, u16 *msix);
 void xe_irq_msix_free_irq(struct xe_device *xe, u16 msix);
+void xe_irq_synchronize_irq(struct xe_device *xe);
 
 #endif
-- 
2.50.1

