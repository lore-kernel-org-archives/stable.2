Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159626;
	b=0kK/Dyh5UqTsK7avUOIXaWguofGTk03+RZpf/47nY3GhSxlVuQ0HRZB9NQ2R1e+0sx08
	 gnYnfquxxllyI+u9roXkXC8iJ+b5fo6ToZnNiEBueXEVPCkrivOoKrAvzzO5sJhyOJt5x
	 UfXQG3SW8DgudCRmoo4kXdCo9tyNwBEW54u5FWa+CMIQL4b+/0fA6+ueVHA4ASOTNCLEL
	 /5+jjMOxLU4Yq2wBhuLEvP1VZq+wH3VTE2U3e8E6GK6iXG9JsLY2RzNFQnM0o+6cKBUmn
	 upLNLePNZiz8lgSjxMkgG+1WL0EVAISA1Jbs4PEQsRB22hMIDD8TA0rsWPdAGjR0fAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159626;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GHvdu3ESV7K+1Nfu/mkv+1Viu5aJ00IaudOtWJ9iNyc=;
	b=hNr6uOYfKZh9u9a3FUydjbDNO8E7ZbtcbUyQ9WFIaP8o8EYdrXCGgiJixkTKgWgsbA62
	 SmCgvAL1vGvjUESYpkX1cyNFWiWERkdlmBmc7BL+aoYdLQdzi7OlXLLxYIsnm+jg7IcUq
	 zShKwIvFjodoICrJhBZTjm6sKj7wKLTb1nmmwdqom1ET7QbyZ/OSvXMzJRYIJ7oq/VldL
	 FOVaT04wc3JhUoNzU7BApSclPcM91yMMrhfqQUON9pi3aCE28eQVP7CSV/Xr9N6PEpqSs
	 UPro/Evh0y0ee+LSXpq7kJmLDQW6IYn/XAan1QdmJKO2Rgq4qU6QxDgVFS5jUzk4SEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="KtYz/ZRo";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C761F606A327;
	Sun, 13 Dec 2026 11:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C761F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KtYz/ZRo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797159626; x=1828695626;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=GHvdu3ESV7K+1Nfu/mkv+1Viu5aJ00IaudOtWJ9iNyc=;
  b=KtYz/ZRoUcx3kZ/gP+QsRhrQrNvRdiRbom/CmFM0YyYct+OH8CE2hkTM
   vPNJ+tAOylpLwKgrTs2clRxWg2i9GVxrPtgvcxULhUym2SK5JKYYWiXhH
   m8ke49AlW/jMbJrmbZpzpOyPuQ3n5B6Qg+5hxRgLx5I4MOrK0oguNqSj2
   0/zg2xWMvLAE0TmJkqDbBX56+0Y7qffyR3FuBEy17qw4LSsGoy5AxtUZR
   0jGTT8NMzxAqkOaQOt8CQf6ixQblt/9uIbhUNnix+PFtAa/CM8hy1LaHT
   hKhyA7dhfUJVo1RGIsWIMIUKEDYIqnmCKwSa9SPp1rjihH2QWHhWDOmVR
   Q==;
X-CSE-ConnectionGUID: 5nj0wR58QY+Oc9/lbIa/6Q==
X-CSE-MsgGUID: 8Zz4nmCJTruPz6Kvw2BZtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6208188"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6208188"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:00:25 -0800
X-CSE-ConnectionGUID: bw7w0qHnQ4yo/gvG53XGnw==
X-CSE-MsgGUID: T/h+iN2XRN61lNJ0unv8bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16497772"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:00:24 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Sun, 13 Dec 2026 13:00:00 +0200
Subject: [PATCH RESEND char-misc v2] mei: me: Revert "mei: me: add adler
 lake point LP DID"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-remove_adl_lp-v2-1-2f7f9e137b3f@intel.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, Menachem Adin <menachem.adin@intel.com>, 
 stable@vger.kernel.org, Joe Finzel <joe@sudmix.de>, 
 Alexander Usyskin <alexander.usyskin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797159623; l=2018;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=cWdqPRQBdkfG4TSFZFmnSdgEmJk0Ks+sECMOuffNi6U=;
 b=ZqexF+bwSXKEgiB/+cEaU9VYMAKG16g7Uhz7YG/vDSAwx9LsnivQRIp7I0Zx9rS2NwZnfT6Dm
 +4S5//nz5h2Da4Zu1xh7vKLkoGwmjoSqFWbSw37y+S3EoNYhRBKcIlM
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

This reverts commit 930c922a987a02936000f15ea62988b7a39c27f5.

This device ID does not belong to HECI and was added by mistake.

Cc: stable@vger.kernel.org
Fixes: 930c922a987a ("mei: me: add adler lake point LP DID")
Reported-by: Joe Finzel <joe@sudmix.de>
Link: https://lore.kernel.org/lkml/20261011-mei-xhci-v1-1-38c28b5f3f99@sudmix.de/
Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
Changes in v2:
- fix commit wording (Greg KH)
- Link to v1: https://lore.kernel.org/r/20261011-remove_adl_lp-v1-1-177758bd617a@intel.com
---
 drivers/misc/mei/hw-me-regs.h | 1 -
 drivers/misc/mei/pci-me.c     | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/misc/mei/hw-me-regs.h b/drivers/misc/mei/hw-me-regs.h
index b9a67629496b..35af82ad1713 100644
--- a/drivers/misc/mei/hw-me-regs.h
+++ b/drivers/misc/mei/hw-me-regs.h
@@ -107,7 +107,6 @@
 #define PCI_DEVICE_ID_INTEL_MEI_EBG        0x1BE0  /* Emmitsburg WS */
 
 #define PCI_DEVICE_ID_INTEL_MEI_ADP_S      0x7AE8  /* Alder Lake Point S */
-#define PCI_DEVICE_ID_INTEL_MEI_ADP_LP     0x7A60  /* Alder Lake Point LP */
 #define PCI_DEVICE_ID_INTEL_MEI_ADP_P      0x51E0  /* Alder Lake Point P */
 #define PCI_DEVICE_ID_INTEL_MEI_ADP_N      0x54E0  /* Alder Lake Point N */
 
diff --git a/drivers/misc/mei/pci-me.c b/drivers/misc/mei/pci-me.c
index 790a4647811b..a25f2ed5db0c 100644
--- a/drivers/misc/mei/pci-me.c
+++ b/drivers/misc/mei/pci-me.c
@@ -113,7 +113,6 @@ static const struct pci_device_id mei_me_pci_tbl[] = {
 	{ PCI_DEVICE_DATA(INTEL, MEI_EBG, MEI_ME_PCH15_SPS_CFG) },
 
 	{ PCI_DEVICE_DATA(INTEL, MEI_ADP_S, MEI_ME_PCH15_CFG) },
-	{ PCI_DEVICE_DATA(INTEL, MEI_ADP_LP, MEI_ME_PCH15_CFG) },
 	{ PCI_DEVICE_DATA(INTEL, MEI_ADP_P, MEI_ME_PCH15_CFG) },
 	{ PCI_DEVICE_DATA(INTEL, MEI_ADP_N, MEI_ME_PCH15_CFG) },
 

---
base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
change-id: 20261011-remove_adl_lp-4c80a4a93b52

Best regards,
-- 
Alexander Usyskin <alexander.usyskin@intel.com>

