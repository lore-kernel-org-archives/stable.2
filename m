Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875794;
	b=ncRjwNZUEGiCNuRysUkQcYzGkscFsKtH6d9+0M7YoJV4plZryNNYatnGuxrC+8ohcer8
	 MvSLpmnmLLdVBrM+qIEVq1llFBRguBmdaBXZ1W6O1iIQyaXS9Lqe0426XFBV1s4IuDusy
	 XMpevKo5VWBWowuLO3ixIA8ULlcZWtDnuAGFGJld1m3DyNObFNTfPLrBs3O7zausCG0lH
	 I42Xtpz56HvoOr69lmoRJVcuiM59OiGGE7marPXD+34TU1J6RqYrX4qR8+FBjrcgcggj3
	 8i7fUuOywZ6tVSA61KPK+wQaIwkoqc0C5An6NzUG5u0FMeMwseo8YKexwxKKL+eQSIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875794;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7IZxTqkW3MM0Q3TEtVkzV4O2onAf5ba7dZ1O+hwHtMU=;
	b=IPZthzB3bYunirv3gCyqPWK6L+AI1qr55wp/yL3HIAPhPxiSo8lmDKccOX4kPwOthZ89
	 A+rH0SE40bV9SZ3lVTNpsFh1+ewNxUs9f1nZFD4e1qRTPr0wrVdGk/S47GM4Imk8+kwf3
	 SiEio4JGIqDv8K9apPATgvVmBNE9/Rd4XeFWxyl+0WvK9jg9LujERuCVqd/oJL2yHfTZK
	 /foGi3SeiC4TWHkJSWVHlQaoOCIi3z8H3PA9upYhfJdAp/9Fzfm4uTwtYuD5uEQMXvsqy
	 kY4GiIteFsT6kkZdqc1X2x4TwC3jb5QnRoJe7l23eomeVUnfT8BiPCWBuYRXSFATnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=glIaqpfq;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53185606A331;
	Thu, 10 Dec 2026 04:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53185606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=glIaqpfq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796875793; x=1828411793;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7IZxTqkW3MM0Q3TEtVkzV4O2onAf5ba7dZ1O+hwHtMU=;
  b=glIaqpfqztBaF5X0MI7asioeFLAMs1UUhBBBjRSr+StsTAgnSqGVCZCJ
   gmTQsHXsI0Iur/6uxV9cSt0mztieo80IBD1b1nGI89kTtuuxcQ2WNLdfx
   swRGGADANGKfw2GuTOu0eKoaj436mcBjRt8zfwjuGsBWVrNJ8saK0RJ8w
   5haLWCR3LD1aWPgLkLDK7smvPudvw1g01OW/qxO/DyhF4pn2MgG/40gqy
   8zcY3pUK5Lut8MAr/IDStS/wI+Dk0cLz4gKYKLjuwwI2TYy2sBUMIghxk
   +S1uJZIJ49eq2Vd+fI1cod9DAMsTWRdq2g97DvQAlbfN0IxrvbT6X2aWc
   w==;
X-CSE-ConnectionGUID: wabSedxJRZic99BXEWOz0g==
X-CSE-MsgGUID: 7EA+LSjqToaEWsCd8/GIuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5769576"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5769576"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:52 -0800
X-CSE-ConnectionGUID: tXbhzasxRgWFKO3VBpijCQ==
X-CSE-MsgGUID: E/GwMiV7SvaZFyuZpQQiHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15657431"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:50 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/5] platform/x86/intel/pmc/arl: Put devices in D3 during suspend
Date: Thu, 10 Dec 2026 09:39:26 +0530
Message-ID: <20261210040929.1016763-3-yogesh.gaur@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210040929.1016763-1-yogesh.gaur@intel.com>
References: <20261209053109.981058-1-yogesh.gaur@intel.com>
 <20261210040929.1016763-1-yogesh.gaur@intel.com>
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

The driverless NPU and GNA devices are put in D3hot only at init and on
resume. A runtime resume brings them back to D0, and the PCI core does
not lower the power state of unbound devices on suspend, so the next
s2idle cycle misses PC10 and S0ix.

Put them in D3hot from the suspend callback as well, on both ARL-S and
ARL-H.

Fixes: 83f168a1a437 ("platform/x86/intel/pmc: Add Arrow Lake S support to intel_pmc_core driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
v2: Assisted-by in the documented format.

 drivers/platform/x86/intel/pmc/arl.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/intel/pmc/arl.c b/drivers/platform/x86/intel/pmc/arl.c
index 11609d593383..4ecaf95f07cd 100644
--- a/drivers/platform/x86/intel/pmc/arl.c
+++ b/drivers/platform/x86/intel/pmc/arl.c
@@ -695,6 +695,16 @@ static void arl_h_d3_fixup(void)
 	pmc_core_set_device_d3(ARL_H_GNA_PCI_DEV);
 }
 
+static void arl_suspend(struct pmc_dev *pmcdev)
+{
+	/*
+	 * A runtime resume of a driverless device leaves it in D0, so put
+	 * the devices back in D3 before entering s2idle.
+	 */
+	arl_d3_fixup();
+	cnl_suspend(pmcdev);
+}
+
 static int arl_resume(struct pmc_dev *pmcdev)
 {
 	arl_d3_fixup();
@@ -702,6 +712,16 @@ static int arl_resume(struct pmc_dev *pmcdev)
 	return cnl_resume(pmcdev);
 }
 
+static void arl_h_suspend(struct pmc_dev *pmcdev)
+{
+	/*
+	 * A runtime resume of a driverless device leaves it in D0, so put
+	 * the devices back in D3 before entering s2idle.
+	 */
+	arl_h_d3_fixup();
+	cnl_suspend(pmcdev);
+}
+
 static int arl_h_resume(struct pmc_dev *pmcdev)
 {
 	arl_h_d3_fixup();
@@ -729,7 +749,7 @@ struct pmc_dev_info arl_pmc_dev = {
 	.regmap_list = arl_pmc_info_list,
 	.map = &arl_socs_reg_map,
 	.sub_req_show = &pmc_core_substate_req_regs_fops,
-	.suspend = cnl_suspend,
+	.suspend = arl_suspend,
 	.resume = arl_resume,
 	.init = arl_core_init,
 	.sub_req = pmc_core_pmt_get_lpm_req,
@@ -745,7 +765,7 @@ struct pmc_dev_info arl_h_pmc_dev = {
 	.regmap_list = arl_pmc_info_list,
 	.map = &mtl_socm_reg_map,
 	.sub_req_show = &pmc_core_substate_req_regs_fops,
-	.suspend = cnl_suspend,
+	.suspend = arl_h_suspend,
 	.resume = arl_h_resume,
 	.init = arl_h_core_init,
 	.sub_req = pmc_core_pmt_get_lpm_req,
-- 
2.53.0

