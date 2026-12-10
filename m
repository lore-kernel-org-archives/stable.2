Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875789;
	b=kv72ACPh8eJlgaYPo2dyZ9wjvCqlNFv6gUNagXZ3IKVaXzcl+sugYDzGeovuAiSBqJBd
	 yS6cQruPL52Fd3UNFHQuBsJNZqgH6V6z+sxJ/PM8QqYDxWoVZl30R/l34dUDoquOm9wI8
	 7kewtzzPHF66gpJwHWags0bu0tiQegTFgPkE5xGxQI8iKiqXj+JRWVGMMmK8ksnXzbGAB
	 btCbWrms4AwUkUjH5EAp5TnM1cOGQz7oN4JowTFamNT6/hJX1qKNTUbxQ9g83hGK62UcX
	 FSCv/7nt33gY4w5Jt77CgXm9mQVQVE+uyvWQPsKrDnOrZh6gqkgkUXvQ1tToF1iOBww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875789;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a0KeomAoaXz03uNT7N0J1rW//jhgLSBdexpLoRXX0kI=;
	b=HI85VTziIk5oIv5afF5wG3EsxRZ6QGAOW8DYPiUl6M0MVTVFEJdbu2cpH4OWOEH/qBz6
	 waHdTuqW4sjsULGFcdDpuJmxe3Ov2z4Lp9KXJkAMXNh/1ZbEorad7TjUEgYUL9mZeco6b
	 amXlb7K2LrwKPLeqXlb4j8YtP8qgXSpuGJZ9b2dP0ebL1LSiAjiukJG3cNdqZ9UYWUu50
	 NVBc5sKZhBAPzYO9NgVDftVplSITRKxaIw4AJUbKjXZLv6VWU6hBavOF6apUkwep93Jj8
	 MXlnmnl8p8U/SxToNMf1uC9ig3VF7D5iX1CXisLf4QWIjYzHD7SHQg9zkUehFzGhxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FT0c9WXx;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A21606A323;
	Thu, 10 Dec 2026 04:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A21606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FT0c9WXx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796875788; x=1828411788;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=a0KeomAoaXz03uNT7N0J1rW//jhgLSBdexpLoRXX0kI=;
  b=FT0c9WXxi/FTguKEkgFF96wO/HWqb4mh6a4c5daEcw5gDtkGivOberoY
   ZrVXtORkHiwHn2JVWGvIj+A5x5Io4wS/QDsSaNeNyJDVkhDlAPcd4ywSw
   50CAN2IHMN9RBL3TG20OnVKlZXjXlcQTbqqvmuHWs+N/CCYZv0EkDYx7E
   5lkNJGdb5+ldDL3qdY8vcallz2M65wFxRMe9oIYMW563b7oTR6bYy5eJi
   eoTOg1v8nMeazPjKJJKHLPAuXcx8sBCApvfetJv0l8E6gKjS3+uccp8KM
   PvhUs8Sn7WnW9ZyI353KfL7rpOWChjrsoG9p55+D8Gc6upipVbldROUUm
   A==;
X-CSE-ConnectionGUID: ES9PUaOlRlWMnhNVKC1WUQ==
X-CSE-MsgGUID: Ht1WYw6DSeG0GaaGzfoYFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5769567"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5769567"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:48 -0800
X-CSE-ConnectionGUID: WIaF0S6fRcC2cHLfuHXkXw==
X-CSE-MsgGUID: 4K550eirQ7GiTQTEgHfGOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15657412"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:46 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/5] platform/x86/intel/pmc/mtl: Put devices in D3 during suspend
Date: Thu, 10 Dec 2026 09:39:25 +0530
Message-ID: <20261210040929.1016763-2-yogesh.gaur@intel.com>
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
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
v2: Assisted-by in the documented format.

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

