Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794297;
	b=vz9ZR0hNqmRh4UEeXuc0Y1cVwWsehISHBuZrxZTj9H65PgknryoYZFZtKYi3k2XBbLx9
	 Ef7W4sRk582Y0U89MBPaPHne4y1Lkv73o/dNfDlnbfl1ki1KqSX1+wQXyzagObxDAmkug
	 wl0TqnJBlI/mX/Ccdy67qRUc9XFNe1ld2NUxs7t1zIv2JvsUPL32h8c7G6UkESaTXTv7J
	 bx4uL34V3Ti1YJl1yxV+gkjDx1EzfcV2MBHvs2jBaGhZvulT6vc+yPedbKIHjexG2ID2B
	 bApfy/HeuTuHBAe/Kt9acw3SJrJZhJ0OPYYvA/Qauh1xBsd5v0jzPQMSPY+9RREwN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794297;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ba3f6UuTcJjFc0katuwIqirw97AA+8zSTyvf5zGOnXQ=;
	b=QRyIIOvG7Sou8lu4Yp2I5bdW92NMwiPJrKPNPo3A2F6X244qaDhs0wQBDshckZ08l6xB
	 D6Z6sO4QB/WfFf9wkpJwl8QmOTtllbpf8z4HZAujDt8o0huZJlmlrc5wEgK4w8zXKUxH3
	 k/7AmKXQMmKLP6G4u1gIQ8OQnvDvjDDR/f13iXj09oVUrYHnVyD3yXFDbd0jJaZdT0+rz
	 HTri2o7qHYaVI+FNnd58AS6w8y324wtE8XSLAcu7Faaanc4o+Dii7Rmzoys+k507twNfO
	 wiwMUUVs6gU9KE8Fl9uYeIJDFcc99xKBNm1557zguk7ABZIrakUtblZ8xmUanxSLTPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mnmI7U55;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60477606A31D;
	Wed,  9 Dec 2026 05:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60477606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mnmI7U55
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796794298; x=1828330298;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ba3f6UuTcJjFc0katuwIqirw97AA+8zSTyvf5zGOnXQ=;
  b=mnmI7U55nox5otrz/ck9wto6r27ZurL/uR365sxPYIfW6c1ye3YI/+Iz
   iAcWV6eNpvsWzLf3TUXhVJ4mCGlkMUvL4RUuHf7vzm2QIp/OfoYA8cilb
   LAjLWvupvq8k3mV8LLvrlCmz3bZgLHGLqo/ZSIFppyCnJSGYaEoTactO7
   7H7/K7gq1uFUXOpbXc7u1Z7eWLqlbDqf6342sYQTGmM1Vkt290kBmkqSK
   O89Z8kIMn5btl+Ppgh4gh2JFXQ3Pp8saK7HFX+eN4CnYTbcaTiQ+KTULo
   DQySLF6BpGjVulWgr4+iwrg1C32yRCwxe9q2KvFsxtvJqTsvUx7bZynDP
   g==;
X-CSE-ConnectionGUID: BHoDkgxCQLSvPab+6iXYYA==
X-CSE-MsgGUID: KVmpVJ0GT8KGIPbaejiDsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5607916"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5607916"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:37 -0800
X-CSE-ConnectionGUID: 9xugcX8mTu6mgksAuUc2mA==
X-CSE-MsgGUID: zsN8N/DRSdWLEImFPlJPmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15277515"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:34 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/5] platform/x86/intel/pmc/arl: Put devices in D3 during suspend
Date: Wed,  9 Dec 2026 11:01:06 +0530
Message-ID: <20261209053109.981058-3-yogesh.gaur@intel.com>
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

The driverless NPU and GNA devices are put in D3hot only at init and on
resume. A runtime resume brings them back to D0, and the PCI core does
not lower the power state of unbound devices on suspend, so the next
s2idle cycle misses PC10 and S0ix.

Put them in D3hot from the suspend callback as well, on both ARL-S and
ARL-H.

Fixes: 83f168a1a437 ("platform/x86/intel/pmc: Add Arrow Lake S support to intel_pmc_core driver")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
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

