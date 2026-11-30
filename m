Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023046;
	b=QRg+pnMjGdFY9YJ6nhXuWHeOfsnGU6Q4ww81XfUJDveTQr96thtKhy9b1I2ZHEAnoVWe
	 CrYiSJ+d9e5Z3VYfqY59x7jhJLEZykq0W5dm9mD9QyvIJ20IvxTdYebEG82JDGKptMaHK
	 afOELJym6cGUkM0Etf1y34VV3B5AE6LcMsOhbj423HhlBCDvUm9RbM5IXZi8L1rZ7w2hu
	 FeiT0Az2UyDHJzlYxIXj+zW6S4Md0DLSYXK6OLwmQBmGaJvOFBhuw4POTP4K+ON55BIyM
	 zAf79RgCf0HVWK+utB0rSVZayJ/gQlI3aDiVoCZhJt96/Js9iLdg3YwD/nVNjtKqARA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ei3dcMU36wRdLKz2wmpuEdNRSEdJofJIuAR6QjUsSnc=;
	b=Mk5Aufc4tYSWfE3CcI3vTNCSI3v+Ev0DWi2CKBYy0JFpQ6EoavBA/McWCiLoMBwwkc7Z
	 5elDFQ6/l74yKUoE/VtFbU8mqFbhojCra9yMX/Ndg0n0RapotFrKkCR1qQxg6M6ripN6X
	 NfYlP1VCfBkSWB6K91h0jkO6PpLCi7FCUB5zmTBoBxWwB+YGmkZOLD7HWVdZApM9OmN7J
	 AyEtfoMOY1Iyx1Qgz0SkARafYli7i1TNzilthc5W/tHYOs6RCH56CwUfB0iP33wcaw1Jk
	 2Pe2Q7PAhC9gvpYSXZSTEpKCOSocWxtPW8vqtvDOYemjsiCcrAPSf05bj2fhTvAFp2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PvJDihzZ;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44394606A31C;
	Mon, 30 Nov 2026 07:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44394606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PvJDihzZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796023046; x=1827559046;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ei3dcMU36wRdLKz2wmpuEdNRSEdJofJIuAR6QjUsSnc=;
  b=PvJDihzZ15tvUYciLDjBchzEaeUlsPteQrR7WImRKZwm27F/QJIHQ3fO
   3UFFl3lpavy1Rwr4RoJ3WamYX1lqk7kg9zk5NVnyyCyyzsabd3/V29Pbd
   zCnpP/vJhnuJM6c5idJlT+tSDqlbIRkC6VpA1+BMzg9h0QIxeMDm+xHpo
   9lcbXPMYg3keW+hWxZFuaAhW+M815/c+wOeQbldI1wVOpPnG/xvSsrWK/
   8LvA+gm+Bmt1RifX5hypcHnl7u4ePFbEl2oSqF7x43o3cP21YMu7FpZL6
   1qK7NS+yFRfetM/aEtyGMoQmmEBINNR7op0kU4yS3yKRIs6R5OzOe1jAI
   Q==;
X-CSE-ConnectionGUID: ycuh6RYYSdGicGa1WNc+LQ==
X-CSE-MsgGUID: jHBT7i6FSW6Ln+cYcdU8dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4804111"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4804111"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:17:25 -0800
X-CSE-ConnectionGUID: lrC/jRCuQni+ougLBGGxsw==
X-CSE-MsgGUID: AodnPVq2Tj2xbAoZtwTCVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12726767"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO pujfalus-desk.intel.com) ([10.245.244.50])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:17:25 -0800
From: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
To: stable@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	kai.vehmanen@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	broonie@kernel.org
Subject: [PATCH stable 6.18.y backport v2] ASoC: SOF: Intel: lnl: Enable offload for UAOL link
Date: Mon, 30 Nov 2026 09:18:08 +0200
Message-ID: <20261130071808.405-1-peter.ujfalusi@linux.intel.com>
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

Cc: <stable@vger.kernel.org> # 6.18.x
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
index 2f3222040f98..270805854790 100644
--- a/sound/soc/sof/intel/lnl.c
+++ b/sound/soc/sof/intel/lnl.c
@@ -20,8 +20,8 @@
 #include "lnl.h"
 #include <sound/hda-mlink.h>
 
-/* this helps allows the DSP to setup DMIC/SSP */
-static int hdac_bus_offload_dmic_ssp(struct hdac_bus *bus, bool enable)
+/* Configure DSP offload for DMIC/SSP/UAOL */
+static int hdac_bus_set_dsp_offload(struct hdac_bus *bus, bool enable)
 {
 	int ret;
 
@@ -35,6 +35,9 @@ static int hdac_bus_offload_dmic_ssp(struct hdac_bus *bus, bool enable)
 	if (ret < 0)
 		return ret;
 
+	hdac_bus_eml_enable_offload(bus, true,
+				    AZX_REG_ML_LEPTR_ID_INTEL_UAOL, enable);
+
 	return 0;
 }
 
@@ -46,17 +49,17 @@ static int lnl_hda_dsp_probe(struct snd_sof_dev *sdev)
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
@@ -69,7 +72,7 @@ static int lnl_hda_dsp_resume(struct snd_sof_dev *sdev)
 	if (ret < 0)
 		return ret;
 
-	return hdac_bus_offload_dmic_ssp(sof_to_bus(sdev), true);
+	return hdac_bus_set_dsp_offload(sof_to_bus(sdev), true);
 }
 
 static int lnl_hda_dsp_runtime_resume(struct snd_sof_dev *sdev)
@@ -80,7 +83,7 @@ static int lnl_hda_dsp_runtime_resume(struct snd_sof_dev *sdev)
 	if (ret < 0)
 		return ret;
 
-	return hdac_bus_offload_dmic_ssp(sof_to_bus(sdev), true);
+	return hdac_bus_set_dsp_offload(sof_to_bus(sdev), true);
 }
 
 static int lnl_dsp_post_fw_run(struct snd_sof_dev *sdev)
-- 
2.56.1

