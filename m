Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794310;
	b=g0K9GaEiYbnCoC+sJRYKXxrQWLY5XQejN77tThkW8YDUgwB5eVAil75MRhU/tXr+Ne2T
	 R66uknLQuZrOPIYnSRgluUo6fiqjeuRYuIfgu0q6ioaaGXyYthUO4KW92FlwqElvfFet0
	 f6+mhbct61OCHzPwh+HwgzCMg4rAtaq2gzq+XB3N9HvS/mr1gWvEE+NzuevoKpG5A4tXt
	 6h8X40ToNbj9zTcD0iGqR/+eLgk7feygI1n+4/Bs6DKfNMokVxsOSPMcZxxlCGP+9tJie
	 EUFkrjGLj4jxFQV0Aksnfzv8Q9CMfiuhg0i2gvaoOroMvyLcSrUxT7jybip52dBrCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794310;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A/UxXam+6wAlwYcScxR4NGrPeqCLIC1sTmycDEnikHw=;
	b=nHE0K0oH4QcrLRt4rQij3PgXgvAXQ3ObcjF0hackVywmbBuGsLi7HExgQ2sN0Gn3V/G9
	 ISsB0sqPDuq+VPlKH/an0KdWBeKAGinC0r6QWhrK8dfkNaT8gf65e4R7e08EUBFaR0Qxv
	 m8Zr/GueyO0jlOYvCMFOvlV+/X9T3t8mdSG7LUxV/kxuMQIaU+iHOxhWm/iraETRkb0p0
	 8l/VlvmuDyYEPgahytbeFJAfXCMoDHLmIIa75Pg6FCHARZx2rpQBbRRhdv3CV1ZPi+cjX
	 ZfOc/Z+ef3aqKcepZ6h0iRN4mHXoL7YFfwzIdzyyZWII15ePIDs2/Qb4ElJpoMUlJzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iynDkMfT;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6C8606A31D;
	Wed,  9 Dec 2026 05:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iynDkMfT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796794310; x=1828330310;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=A/UxXam+6wAlwYcScxR4NGrPeqCLIC1sTmycDEnikHw=;
  b=iynDkMfTX8Bg6u5CDbCvy/iyKt4CONrDSFqjcpDv0hiaUeJ/65NUBpui
   LTlHQFhWiWBRlLIHa3QGZqLamnANNXlmxfOm2FRv19AUxSAMjezqFo9Kk
   HHvT/CoMdwuRTJQ38+kCkm1hNdRHrTnpTTAlBf+hFsNeHc3o3IM6vwsgO
   bI64Qmw3HdPBjvncD2aPlbh3l6LvAC279EfSUkV1rBWPr+GoxxNFFbSVf
   TXH4K3jeexbUkwwaZEwhkFkhQFGS1qlUfGgYvMGpOjiUYsxp6Ynrytav0
   CiRfLe1nKdVsoTW2e6+r+PS8vf4s1F1Mgh1/qxIqJ50GOn8X3i4zjl0+S
   A==;
X-CSE-ConnectionGUID: 4oM1zBq+TL6c4z0dClIc2w==
X-CSE-MsgGUID: MMu8h6ERTLy+gCTbtIwwpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5607927"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5607927"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:50 -0800
X-CSE-ConnectionGUID: PTjlD0LITJubmlNJcXoa7A==
X-CSE-MsgGUID: tbtp8jYoRZa13ZQ+BEWCfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15277539"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:48 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 5/5] platform/x86/intel/pmc/wcl: Put the NPU in D3 during suspend
Date: Wed,  9 Dec 2026 11:01:09 +0530
Message-ID: <20261209053109.981058-6-yogesh.gaur@intel.com>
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

The driverless NPU device is put in D3hot only at init and on
resume. A runtime resume brings them back to D0, and the PCI core does
not lower the power state of unbound devices on suspend, so the next
s2idle cycle misses PC10 and S0ix.

Put it in D3hot from the suspend callback as well.

Fixes: 1866c3b93989 ("platform/x86/intel/pmc: Add Wildcat Lake support to intel_pmc_core")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
 drivers/platform/x86/intel/pmc/wcl.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/pmc/wcl.c b/drivers/platform/x86/intel/pmc/wcl.c
index d34ac916907d..9954d058d359 100644
--- a/drivers/platform/x86/intel/pmc/wcl.c
+++ b/drivers/platform/x86/intel/pmc/wcl.c
@@ -482,6 +482,16 @@ static void wcl_d3_fixup(void)
 	pmc_core_set_device_d3(WCL_NPU_PCI_DEV);
 }
 
+static void wcl_suspend(struct pmc_dev *pmcdev)
+{
+	/*
+	 * A runtime resume of a driverless device leaves it in D0, so put
+	 * the devices back in D3 before entering s2idle.
+	 */
+	wcl_d3_fixup();
+	cnl_suspend(pmcdev);
+}
+
 static int wcl_resume(struct pmc_dev *pmcdev)
 {
 	wcl_d3_fixup();
@@ -500,7 +510,7 @@ struct pmc_dev_info wcl_pmc_dev = {
 	.pmc_list = wcl_pmc_list,
 	.map = &wcl_pcdn_reg_map,
 	.sub_req_show = &pmc_core_substate_blk_req_fops,
-	.suspend = cnl_suspend,
+	.suspend = wcl_suspend,
 	.resume = wcl_resume,
 	.init = wcl_core_init,
 	.sub_req = pmc_core_pmt_get_blk_sub_req,
-- 
2.53.0

