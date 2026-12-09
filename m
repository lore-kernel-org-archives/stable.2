Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794289;
	b=tU+JHxAOSV/YKt6kNfaSsCykkbM1w0nFXPGLmRBmlWRqBY7cYBsk3FGQU//8RMrZvzVd
	 MCdGc0tPHTf4Yu7D+f/mPup2d8HMfY0t7EZ5sklXhri7GQxuD6NZPwXZRDe2Wwaq4BApa
	 B1vRr4pGE/zLJHslFv3nXdnnOotyxBOAktuhED1EcRcXi3csRsaTqTHuoX1SHoKQY62cQ
	 5qt6zWysRx27H9qhwiPWRNzYarLv3WAe6kzw0+n5ngc8U8cTJUCFnPQjpiehjTWr7cGjd
	 l8uJ4LnHN5HiNtx4uw1oL2KdgIGr5aV3WnNQ54t7yAYTcrFrcDSVgG2LmPmDJixRMZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794289;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GiFQuthW5Zk3Rn+oVpVfxzXNSUKTzVa5sWLX0Fhzs2k=;
	b=twBpkB+m06/GMnFUvOB2ih9LizBjYyD6JvAkXDQn3V3dhGoS1y7qmr5cGWkx825NA4g1
	 h9QQDUPvcZ7muxDXoc7/lWRnY3bftJgUCj0VXEgLjQS3P1DwKViIpRzgxAdrHdt3ApHWp
	 yHg/NIwD7lKZRy9dtGv8o9FQZDoES+7rO3RlLrml0W+V4prNnKLk7lFYlxGxRU1dFiLxT
	 ZUAc/nmjk5MugnEGztHAk2mCwbAEAO+D4XQK3xBv9YrKgAzWluacKzOL9KSnjosGijVJS
	 7i2ZrbKq/bxa3jLmZOIREJjgvbk1eI2EqXq2jYoU6ktdUJJV8snIe3kF3NLnJwc75mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M9ytk7Ky;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFCE606A31D;
	Wed,  9 Dec 2026 05:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DFCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M9ytk7Ky
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796794290; x=1828330290;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=GiFQuthW5Zk3Rn+oVpVfxzXNSUKTzVa5sWLX0Fhzs2k=;
  b=M9ytk7KysQo1ENOTwfwKpOsivYtOF6iLPfXUjQqIScrmbNF6W5jvjunQ
   38tTrDq4xd3DCcWFqjBnDvf5vpWYwlxYjF/1sGOv8hgR3u403yYJj/wc5
   1DEdCvesxNwOitrobFF6vppyZ2Lp7yhrdm77IQHysx1QfRLwsYBDG0d/7
   WZ+OxOqwAULVjwJOF4gQt3BfvtmYl45Fh11YEHYchYaWl7vybREcBAWRO
   CCkzaIX7MmTF1uGl3XTube0LIprceG0CSATKkScGpSx9HCh7fY0atdSTn
   /yiz9sLHKRj1aBoHCgAQuCUrC4zk+1MCwbjvuqdGiQfEpAR25Mv0XmTH6
   Q==;
X-CSE-ConnectionGUID: zpau2kNHQt+87P3Ksnwm0g==
X-CSE-MsgGUID: 4qWZFo4lSIG8tZ4Fk6g7sg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5607906"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5607906"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:29 -0800
X-CSE-ConnectionGUID: UVDfmPBLT3aC5N5ttVGIcQ==
X-CSE-MsgGUID: Y4GJ6TI1QLG9s4DCsMq3mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15277494"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:26 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/5] platform/x86/intel/pmc/mtl: Put devices in D3 during suspend
Date: Wed,  9 Dec 2026 11:01:05 +0530
Message-ID: <20261209053109.981058-2-yogesh.gaur@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209053109.981058-1-yogesh.gaur@intel.com>
References: <20261209053109.981058-1-yogesh.gaur@intel.com>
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

The driverless GNA, IPU and VPU devices are put in D3hot only at init
and on resume. A runtime resume, for example writing "on" to
power/control as TLP does on AC power, brings them back to D0. The PCI
core does not lower the power state of unbound devices on runtime or
system suspend, so they stay in D0, and the next s2idle cycle misses
PC10 and S0ix.

Put them in D3hot from the suspend callback as well.

Fixes: 336ba968d3e3 ("platform/x86/intel/pmc/mtl: Put GNA/IPU/VPU devices in D3")
Cc: stable@vger.kernel.org
Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2173730
Reviewed-by: Xi Pardee <xi.pardee@linux.intel.com>
Assisted-by: LLM
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
 drivers/platform/x86/intel/pmc/mtl.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/pmc/mtl.c b/drivers/platform/x86/intel/pmc/mtl.c
index 9abeabd3dbe2..41019d6f9345 100644
--- a/drivers/platform/x86/intel/pmc/mtl.c
+++ b/drivers/platform/x86/intel/pmc/mtl.c
@@ -981,6 +981,16 @@ static void mtl_d3_fixup(void)
 	pmc_core_set_device_d3(MTL_VPU_PCI_DEV);
 }
 
+static void mtl_suspend(struct pmc_dev *pmcdev)
+{
+	/*
+	 * A runtime resume of a driverless device leaves it in D0, so put
+	 * the devices back in D3 before entering s2idle.
+	 */
+	mtl_d3_fixup();
+	cnl_suspend(pmcdev);
+}
+
 static int mtl_resume(struct pmc_dev *pmcdev)
 {
 	mtl_d3_fixup();
@@ -1002,7 +1012,7 @@ struct pmc_dev_info mtl_pmc_dev = {
 	.regmap_list = mtl_pmc_info_list,
 	.map = &mtl_socm_reg_map,
 	.sub_req_show = &pmc_core_substate_req_regs_fops,
-	.suspend = cnl_suspend,
+	.suspend = mtl_suspend,
 	.resume = mtl_resume,
 	.init = mtl_core_init,
 	.sub_req = pmc_core_pmt_get_lpm_req,
-- 
2.53.0

