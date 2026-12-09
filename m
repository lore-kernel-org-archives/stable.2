Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794302;
	b=nCvUCqqZFfUhHhNynasT0FAVXW6Fes890ixO6geNPL7VOoKQaqmJDyRXe4BRs2i4cg7u
	 0SADyCsAAH8rxIGuHDJAvaj9Xl2TfA/Yb7SZdCZYaNbGTwWEg0uhN0JcClkQAvwSVCQyw
	 802/xR3BVFRjO/gOGSHRzY5aO/FUS46ILHeJp8zZLdQeAyAfktNonNeJKKPcRcTvvm+mJ
	 t5h1qJERlYj2vA5YtcUEL3D74BXT2Y21av4/jICEnQdj9KtToFW28GACo5J1q3SpoS6/P
	 dnxy234Ej6kslv8HN+TpU/uzPNtHeMh+iVlHhY5QtLB5oYilMjAf4NpkAcvMSGnUWaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794302;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=34Y4ZUwkFgJWhRd9C4uUqk/s49nSIznb7DgMYld84TU=;
	b=fIZwsAgXuJwn7w+oSXf+FAkXMNjtFeKsZSatcB4W2kexxlo5xqGZ1YBgoY4lcg0tzXsz
	 FQL9/6TE+iV8cSi/QVpkcRTZ5rhexuHUZ86qXQTV0lrM71YjfdKQ+b7C2NG9WPo2dRV+e
	 3aSR9GfBUdWq1rjupV4zHkpttpWU4xox9wSdaM47SmXQShzlGKjtDF72tFvANFirAB6V4
	 mK+Bb/cMFhSkPFGzDgSObLPaMXbV3TM7+ZU/F4b7GhqPBBYr+TYLJIn8MnR83MmTsCRiK
	 F8dJsKMgr92SL8sGbyyoJP9yXwHGXyAOMzJPbcZ5luG61ReuFp4JpbeQbMjiEVdJvBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3tDnDvb;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D125606A31D;
	Wed,  9 Dec 2026 05:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D125606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3tDnDvb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796794302; x=1828330302;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=34Y4ZUwkFgJWhRd9C4uUqk/s49nSIznb7DgMYld84TU=;
  b=c3tDnDvb2XIDwgpZhC9Ia7GQ09JOD/8smuLEKqW0QP+kWzHeHpWsKOwT
   xOIG2IzjaLnRDu+OwDwQ5XNAqNRaSp3K7zrjYlx3dHZfKcL3QgFWjqJA+
   pC04Nu1LHofljUJUOmkP79bw8ys8yZKC7Ojc1588jX39Pe7dP3skPS4q1
   tG4dn9F0lKogO6m/zrZeiWwX0oIooQQw/rQsAddbE+BPvo7vulur/cAC4
   IJwMzBZN0GdK+rOfGjBRQuUJuMdRrRP/K5fzUIwj3P5+jdQts8xUMgqzA
   Kqohf/GNjQODosVabIicaEK5Yb0ykAAY3PjJxnLm7LP6S/ddK3N0C/xWB
   g==;
X-CSE-ConnectionGUID: j6ZKjfvAR/WHSZANyhDAFQ==
X-CSE-MsgGUID: JQKLOJo5RdqrXW2XgqeUxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5607918"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5607918"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:42 -0800
X-CSE-ConnectionGUID: TfwGh0sPT/+koJ5Pk5onww==
X-CSE-MsgGUID: /580JDTcS3ufeCtpI8AP+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15277528"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:39 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/5] platform/x86/intel/pmc/lnl: Put devices in D3 during suspend
Date: Wed,  9 Dec 2026 11:01:07 +0530
Message-ID: <20261209053109.981058-4-yogesh.gaur@intel.com>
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

The driverless IPU and NPU devices are put in D3hot only at init and on
resume. A runtime resume brings them back to D0, and the PCI core does
not lower the power state of unbound devices on suspend, so the next
s2idle cycle misses PC10 and S0ix.

Put them in D3hot from the suspend callback as well.

Fixes: 3748dfdae2a6 ("platform/x86/intel/pmc: Add Lunar Lake M support to intel_pmc_core driver")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
 drivers/platform/x86/intel/pmc/lnl.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/pmc/lnl.c b/drivers/platform/x86/intel/pmc/lnl.c
index 5ff4922825d9..c679f3e3faf6 100644
--- a/drivers/platform/x86/intel/pmc/lnl.c
+++ b/drivers/platform/x86/intel/pmc/lnl.c
@@ -559,6 +559,16 @@ static void lnl_d3_fixup(void)
 	pmc_core_set_device_d3(LNL_NPU_PCI_DEV);
 }
 
+static void lnl_suspend(struct pmc_dev *pmcdev)
+{
+	/*
+	 * A runtime resume of a driverless device leaves it in D0, so put
+	 * the devices back in D3 before entering s2idle.
+	 */
+	lnl_d3_fixup();
+	cnl_suspend(pmcdev);
+}
+
 static int lnl_resume(struct pmc_dev *pmcdev)
 {
 	lnl_d3_fixup();
@@ -578,7 +588,7 @@ struct pmc_dev_info lnl_pmc_dev = {
 	.regmap_list = lnl_pmc_info_list,
 	.map = &lnl_socm_reg_map,
 	.sub_req_show = &pmc_core_substate_req_regs_fops,
-	.suspend = cnl_suspend,
+	.suspend = lnl_suspend,
 	.resume = lnl_resume,
 	.init = lnl_core_init,
 	.sub_req = pmc_core_pmt_get_lpm_req,
-- 
2.53.0

