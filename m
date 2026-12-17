Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518544;
	b=fXvu676UC/+CSGZlkabsiysNRaQrw93USDgQ2EXHqY0INV5OQV9hxYLgaITOGeC7x0+H
	 DtKZnOwT49rNGFmsX1zrBGtnqt7c+zeyfWytjnFgIUawyKRnuLY1bAbe63609DaibWeUq
	 oaesjJX1/E9Nvnrom9JdBpo88LEX06VrNt63/eTaqWEzkt6pWEMK1zbcxBvVcz6WtTamW
	 8TVsYX2K7FYyv99L+0/VwvZL3ibMffffst8kxw0VAFlrEyyh4jCAzqSVgTL9Ka1dE8+ND
	 dlK59TAlWTXFGj8y5bhjTTvfdN4iXgob/X/z1mabkOlKJXpNByWHp0+vfFKOmZzJeKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518544;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvdRVAswcKXfPzIA21Hs00mijQHlSC2/P5c94Hd7AGA=;
	b=LmScl6FeQD2oWKJfVEnDLegcpmPgcp6Ilr12ZNnly4bUD9T+dKMT3DZ+4oW19JM75nos
	 lTukypGzSV/e/IBAGLNal+Hd0UXOLuuvs5yoKT2kSfgtBjUJ3IZM0i0ooWllDxBPkOaLh
	 ZzEc/GBXgq0S0iHMurYmoXgDx6ARCNES0P96f6blUlJp8LIpDQmIwMLSidYvKTQGz8KvO
	 xDPzoJD7w+0m3DByIZ7qPsLXHWqASXOMxu+lmuEsjTdLCeG49ON1oIyrZjE3ZSN3u+jNH
	 udES4pp8lYi8H+ZFf2sZ1X6e5n7SFl8bdRSN3v/65Xjkl5yLckZaOYAc/qAWFEq4YAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="UoYL/q0E";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5B7606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5B7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UoYL/q0E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797518544; x=1829054544;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hvdRVAswcKXfPzIA21Hs00mijQHlSC2/P5c94Hd7AGA=;
  b=UoYL/q0EuPiQm7R/K9XbhNvc7yPQKVDr1g7Gqc5JgbjIsFNnTuRegFQW
   wsHI/sR50eJO1wXif8CPJ73sDKFTpHFe7c8vmWDoguFHTe6tJhyUNQTkG
   dSdIRXfHXqnO/cLUI38eZGJbkSXDthxBED19Bo7mvGkOpmUWGoQrVI/Ge
   QWtSnlhKt2ehpJUqp9BVhoDIajx0RJgNkU3VyFwiat7aD/P9RJmCF9sRp
   +IdwlPI9gzVaG6bUJM7RbBzBxJ3twJ7U/L1Ypcm9ClR8qi7uVYS/fsb8S
   mv1Sp6eG6DClZ9/8oPriY93hy8dxJXNMdA6kjjVl5axrNg/VFskB1CxMW
   A==;
X-CSE-ConnectionGUID: SKi1Bt3iTzyTjTmysNnc7A==
X-CSE-MsgGUID: 5xF8+ZROR1iI/pZkC8yEGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6639760"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6639760"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 06:42:24 -0800
X-CSE-ConnectionGUID: VPlvjeoRR7CSqFhBTPaCyg==
X-CSE-MsgGUID: 88sxeFMCS0mD+M/5lUO9yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17795221"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 06:42:21 -0800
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
Subject: [PATCH v2 1/2] drm/xe: Add xe_irq_synchronize_irq() helper
Date: Thu, 17 Dec 2026 15:42:17 +0100
Message-ID: <20261217144218.428160-2-heikki.krogerus@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217144218.428160-1-heikki.krogerus@linux.intel.com>
References: <20261217144218.428160-1-heikki.krogerus@linux.intel.com>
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

Move the MSI/MSI-X interrupt synchronization out of xe_irq_suspend()
into a new exported helper, xe_irq_synchronize_irq().

The I2C code needs it to wait for running interrupt handlers when it
is removed, without suspending the device's interrupts. This patch
does not change how xe_irq_suspend() behaves.

Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_irq.c | 20 ++++++++++++++++----
 drivers/gpu/drm/xe/xe_irq.h |  1 +
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index 187140965e93f..9ad93d4b53a4d 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -848,15 +848,27 @@ static void xe_irq_msi_synchronize_irq(struct xe_device *xe)
 	synchronize_irq(to_pci_dev(xe->drm.dev)->irq);
 }
 
-void xe_irq_suspend(struct xe_device *xe)
+/**
+ * xe_irq_synchronize_irq - Wait for in-flight interrupt handlers
+ * @xe: xe device instance
+ *
+ * Wait for any interrupt handler of @xe that is currently running to finish.
+ * This does not prevent new interrupts from being delivered. Must only be
+ * called after xe_irq_install() has succeeded.
+ */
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

