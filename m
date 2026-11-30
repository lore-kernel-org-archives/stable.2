Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022984;
	b=gOGtw8BuCapy1q+E4sX9OsswIaSQeoO5FRDPLs6mph76dht+3dN0jchmbY5jdhQU06rh
	 0i4CoeVkLCixXfgfYGYNER676UtETcf0DofRlvk9tN3hZ1Mqm8valJc5ZE/PYeS5tx7KZ
	 CyLZxcr92lB/wsGlpjfGBuJaBev/89rxfVweQ1aWsKbuNfXlZ5u+ybEk3koGqxZMjfIEP
	 GNUQS3SmgFNCbZgiXnK6Ly5kuVXEoIrk7JlUs7tvVHqg73fq1Vi/wzqMouFBhF58KDpmY
	 Qeu7a/mwdVa1aQOWy1yetC1OqjwMAiiCYxyCrZPPGrdrV1Zb179154eCcnYqgiM+cWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022984;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L+3wQbeWHEh3UTLF4GueXlnof1z9H7kpCFCg3SRJ9vc=;
	b=lVyTc6Q53K0l2Yfuop3esqXE6IsFeSnDBQfnzZVWtPNS0zjWLenXf5FrrrzjRv22Ghze
	 2+3CoRO/0VccUiBBNddXRMLHyg/ATo6wKsSVkJnKWdtcrz7Iy3lGExuxOe0mzoWAAG76b
	 Vf/LIanRxdCD/IdZ8A1WEOa92scE2LUaWwIPFg71rhnu49BkfGPtH+3TpSiduqZlxgJWT
	 ids4zdae7PJMaRZvGQdes3OmmwhlK47rlbwvDeYOkof2kVk0wsoiQXDHCjN3TBY4H5RBG
	 o7R4zho6tqk9n8OxuEF9/WJ6+iA33Ek2pRlCI2gDzp/HiIKxk+qFYSy85FuBx3HcLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sk0oyyGy;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45787606A31C;
	Mon, 30 Nov 2026 07:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45787606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sk0oyyGy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796022984; x=1827558984;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=L+3wQbeWHEh3UTLF4GueXlnof1z9H7kpCFCg3SRJ9vc=;
  b=Sk0oyyGytvGO2QVWSKmsWmWLzUDU7xlax0WiCfyMOdOiV4dmJrFM8EH6
   klC/LLdFJ5CKXVrRud1dAp/CiA/ZAncXB5KKv7eIZ9TAZpkbfSEDjFdig
   oyYfu6TS50hXmoi7eMvs/sUML4iigW7zqKpZNfVZbUxGdDkMeqS9CbKDh
   Md0mCZMOIDy7bhHYoVEXsjxiihYAHoVW0bBxAPzLbPPVPT8jP6eUUbvxQ
   BWgie2O3qDBRF6YbaZk+8o/PtL/kPp9PVuiHDnx7U9P8I4qF0O9mZiyow
   8Yl7B/4+sFF1su7S8yCbyLdeipNVvCiQdP9TmGs9eXxaKvTxuB6xJTeCM
   g==;
X-CSE-ConnectionGUID: E6VG4stHTxuln05C5zgDhA==
X-CSE-MsgGUID: ENYz/jACQ1eY8gFxJAAPHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4804057"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4804057"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:16:23 -0800
X-CSE-ConnectionGUID: hYMrDkM5QkqxJNm9WTM1jQ==
X-CSE-MsgGUID: U752jiHgSgqALh8ZM+kfUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13033612"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO pujfalus-desk.intel.com) ([10.245.244.50])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:16:22 -0800
From: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
To: stable@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	kai.vehmanen@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	broonie@kernel.org
Subject: [PATCH stable 6.12.y backport v2] ASoC: SOF: Intel: lnl: Enable offload for UAOL link
Date: Mon, 30 Nov 2026 09:17:05 +0200
Message-ID: <20261130071705.32639-1-peter.ujfalusi@linux.intel.com>
X-Mailer: git-send-email 2.56.1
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

commit fdfbd9ff86a145f09978ab49305ed7acfad66a1d upstream.

The handling of UAOL (USB Audio Offload Link) is similar to SSP and DMIC,
it is handled by the DSP firmware.
Set the offload enable for it similar to SSP and DMIC.

Cc: <stable@vger.kernel.org> # 6.12.x
Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Kai Vehmanen <kai.vehmanen@linux.intel.com>
Link: https://patch.msgid.link/20260520150639.25301-3-peter.ujfalusi@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ Peter: Adjusted to the int returning hdac_bus_eml_enable_offload() as
  commit 978152b2cab5 ("ASoC: SOF: Intel: hda-mlink/lnl: Convert offload
  enable functions to void") is not backported. The helper is renamed from
  hdac_bus_offload_dmic_ssp() to hdac_bus_set_dsp_offload() to match
  upstream, since it now also handles UAOL.
  Firmware built with UAOL support reads the UAOL registers and crashes if
  the host has not granted the DSP access to them. ]
---
Hi,

changes since v1:
- ignore the return value of hdac_bus_eml_enable_offload() for UAOL

Regards,
Peter

 sound/soc/sof/intel/lnl.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/sound/soc/sof/intel/lnl.c b/sound/soc/sof/intel/lnl.c
index 3d5a1f8b17e5..0d5ab01d7555 100644
--- a/sound/soc/sof/intel/lnl.c
+++ b/sound/soc/sof/intel/lnl.c
@@ -31,8 +31,8 @@ static const struct snd_sof_debugfs_map lnl_dsp_debugfs[] = {
 	{"fw_regs", HDA_DSP_BAR,  MTL_SRAM_WINDOW_OFFSET(0), 0x1000, SOF_DEBUGFS_ACCESS_D0_ONLY},
 };
 
-/* this helps allows the DSP to setup DMIC/SSP */
-static int hdac_bus_offload_dmic_ssp(struct hdac_bus *bus, bool enable)
+/* Configure DSP offload for DMIC/SSP/UAOL */
+static int hdac_bus_set_dsp_offload(struct hdac_bus *bus, bool enable)
 {
 	int ret;
 
@@ -46,6 +46,9 @@ static int hdac_bus_offload_dmic_ssp(struct hdac_bus *bus, bool enable)
 	if (ret < 0)
 		return ret;
 
+	hdac_bus_eml_enable_offload(bus, true,
+				    AZX_REG_ML_LEPTR_ID_INTEL_UAOL, enable);
+
 	return 0;
 }
 
@@ -57,17 +60,17 @@ static int lnl_hda_dsp_probe(struct snd_sof_dev *sdev)
 	if (ret < 0)
 		return ret;
 
-	return hdac_bus_offload_dmic_ssp(sof_to_bus(sdev), true);
+	return hdac_bus_set_dsp_offload(sof_to_bus(sdev), true);
 }
 
 static void lnl_hda_dsp_remove(struct snd_sof_dev *sdev)
 {
 	int ret;
 
-	ret = hdac_bus_offload_dmic_ssp(sof_to_bus(sdev), false);
+	ret = hdac_bus_set_dsp_offload(sof_to_bus(sdev), false);
 	if (ret < 0)
 		dev_warn(sdev->dev,
-			 "Failed to disable offload for DMIC/SSP: %d\n", ret);
+			 "Failed to disable offload for DMIC/SSP/UAOL: %d\n", ret);
 
 	hda_dsp_remove(sdev);
 }
@@ -80,7 +83,7 @@ static int lnl_hda_dsp_resume(struct snd_sof_dev *sdev)
 	if (ret < 0)
 		return ret;
 
-	return hdac_bus_offload_dmic_ssp(sof_to_bus(sdev), true);
+	return hdac_bus_set_dsp_offload(sof_to_bus(sdev), true);
 }
 
 static int lnl_hda_dsp_runtime_resume(struct snd_sof_dev *sdev)
@@ -91,7 +94,7 @@ static int lnl_hda_dsp_runtime_resume(struct snd_sof_dev *sdev)
 	if (ret < 0)
 		return ret;
 
-	return hdac_bus_offload_dmic_ssp(sof_to_bus(sdev), true);
+	return hdac_bus_set_dsp_offload(sof_to_bus(sdev), true);
 }
 
 static int lnl_dsp_post_fw_run(struct snd_sof_dev *sdev)
-- 
2.56.1

