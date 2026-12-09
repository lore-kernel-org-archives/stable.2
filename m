Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794306;
	b=SmOJYgRz07kG3CcYBaL/CJeIL3x5gIdFI/seKSjUGR82gp1oWqLtbyPCmGrcsIZfWRc7
	 wy5trPN4+dVfuqKNMIzTUe/ivVJYvEpix2v3ca9zSs2ON9tUlcJ+38WkSM6UprbVI+L7q
	 mFOTvWkX2zHKG/zvDViCqYyWfh3hnoD3TfEcwZD5eQc1OUU/JVXdMYTakyXmaJ6HvYL5Z
	 nhrRSR8rMKLKNZvRTRMnTSHD4DZm9G5uCPK0NiW//HUfMwqP5Z1BYHCI4j95TFD4oiB0c
	 ZES0S5EEbHFs4bxVKdB5ej/T+BG4eJbBlStVX0RIZiiXFso4pMcRgNv5n1CkIVVzEMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794306;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rRNxPo01MqsP+1htk+AGZ/0e25m8fkbKPmipzG3Rp+0=;
	b=G3U3CpvE5C+IET/wYSu3xGRZJihP3ryELgJlD4lL9xx1T0203fftUsBeKn0Dc4Tn4Y+u
	 eeDjhl7OWsrbGSMov2kZxZ+m+XBpA+CwOuF2yiXJScdyqxGoDJnelDVxf/WNwkFcyIGhs
	 jKG6ZyqTvWV3QvUErX7qMxPaixLyfiqwBntLSjxXX+LgXxF93PjtXy+ANHA+TgPRQZVfN
	 WtKd3I65/0jJ4qRm7BmlAisMpsmeNFOyE8KsDTdmSBImKIVnIO7AjJwv/lM8hXdMNsodK
	 n+OTFNs1CPbTn2bZYY+j7CmtYR3JeYx/G2YhSjI6sxc6iSQOpF8UurXwDKX4hVyLNUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ik0OXOx/";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB781606A31D;
	Wed,  9 Dec 2026 05:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB781606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ik0OXOx/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796794306; x=1828330306;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=rRNxPo01MqsP+1htk+AGZ/0e25m8fkbKPmipzG3Rp+0=;
  b=Ik0OXOx/OrMx6YZww+hDlXvFmGP3V9o/xB6jl2R61MtSQNEuNuC/ic/6
   0X9aCKxn+Vtf/W2HH4FuTyLiCi9eOc9HAAvifSgDdJzHzzeyMGWzODZGF
   BYWrQDgKwdIlwcYBf8st7oFuFI+3cTQef1FwNq/tBSKuCacWmKgttwOqd
   trYUwJsPQdK8xxYEB7dGfMI7XSBpJPk6T3jhq9JK+6JX0SjfEWBIenVWZ
   PIKhrQTxXpyJTAOUv3SDFpJ5MC6z3jYBKry1HEDZGgepNqo/HuxOMEopu
   c5TfbnFEvcI3kqJipoS0elQllxtN0uvH3oapNRB5yCG1tJmqVckhXrmTa
   w==;
X-CSE-ConnectionGUID: bNqvvD11T6C3u3LVgYSt5w==
X-CSE-MsgGUID: 9SBFgzRAQWq2ccWmkH6Pzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5607923"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5607923"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:46 -0800
X-CSE-ConnectionGUID: UP+qe8mtQX+gd8nyVdfX6g==
X-CSE-MsgGUID: zJhnpNPCQEO7DhqY518UzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15277536"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:44 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/5] platform/x86/intel/pmc/nvl: Put the NPU in D3 during suspend
Date: Wed,  9 Dec 2026 11:01:08 +0530
Message-ID: <20261209053109.981058-5-yogesh.gaur@intel.com>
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

Fixes: 41354f4c8a79 ("platform/x86/intel/pmc: Add Nova Lake support to intel_pmc_core driver")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
 drivers/platform/x86/intel/pmc/nvl.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/intel/pmc/nvl.c b/drivers/platform/x86/intel/pmc/nvl.c
index 1ed02332dbfc..1a6c3f7b563c 100644
--- a/drivers/platform/x86/intel/pmc/nvl.c
+++ b/drivers/platform/x86/intel/pmc/nvl.c
@@ -1485,6 +1485,16 @@ static void nvl_d3_fixup(void)
 	pmc_core_set_device_d3(NVL_NPU_PCI_DEV);
 }
 
+static void nvl_suspend(struct pmc_dev *pmcdev)
+{
+	/*
+	 * A runtime resume of a driverless device leaves it in D0, so put
+	 * the devices back in D3 before entering s2idle.
+	 */
+	nvl_d3_fixup();
+	cnl_suspend(pmcdev);
+}
+
 static int nvl_resume(struct pmc_dev *pmcdev)
 {
 	nvl_d3_fixup();
@@ -1504,7 +1514,7 @@ struct pmc_dev_info nvl_s_pmc_dev = {
 	.regmap_list = nvl_pmc_info_list,
 	.map = &nvl_pcds_reg_map,
 	.sub_req_show = &pmc_core_substate_blk_req_fops,
-	.suspend = cnl_suspend,
+	.suspend = nvl_suspend,
 	.resume = nvl_resume,
 	.init = nvl_core_init,
 	.sub_req = pmc_core_pmt_get_blk_sub_req,
@@ -1524,7 +1534,7 @@ struct pmc_dev_info nvl_h_pmc_dev = {
 	.regmap_list = nvl_pmc_info_list,
 	.map = &nvl_pcdh_reg_map,
 	.sub_req_show = &pmc_core_substate_blk_req_fops,
-	.suspend = cnl_suspend,
+	.suspend = nvl_suspend,
 	.resume = nvl_resume,
 	.init = nvl_core_init,
 	.sub_req = pmc_core_pmt_get_blk_sub_req,
-- 
2.53.0

