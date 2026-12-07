Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608136;
	b=xktemm7XDt13kMTc5EyaUEFH6Ds954p8+C/zPtZIxf/L1I+FGYCKuzSPxh8a0GnW/S6k
	 X6na4Bx+hi19yK/UpNQ54YmnWJ2vaaz7/z2UIzazi/Y3q9yEZ7zvFbAD20sXvwwC1ZoGy
	 29PFKDRTXtxz4te1IQ2OXALCas6UCLTCLk1Aa9/ercoIn0fwOiLL5U3d4Mc2uPHqReLsS
	 gqAkNwpHigtJYXm7w5vSqJ3HwNIssroZGtoqf4nzgGb2pMGThp1B8SN7cC1Ol9v9ydaOI
	 +75foTqhRcNENX21GCfM6TiZ4UUVsq645pKgqX9B8N/l4LRZXuy4NJfmLFStP7IdT3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608136;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2O8/aoxXvSj93YJp8grBdvq5jA69Vs6ED/iuNRtzmhY=;
	b=ai1+GNdnMEUmJdTiFt+mGNKOzNmaPgVC87Oh44sP4/LYGFgPr2ziDPrabR6Fiq4XOhxW
	 M0Su5PduZfDJlhobYk74wcshJ2XTmCsIP1a0PswGA1XKsJxQmqkH80UkIIhCKaWyx34Vf
	 4CCrta1G09WRxRXoRVplE9Kv6EdiCoZjqIW+85n5D1vMHyuciu1LXV3gOY21KCARnwy/v
	 ZoACYPYJ+u8Pit5dDdVF9Wcb1hddN8QgP7vTrw7MaWLoEuNR6lkkhQ/O77TYGZlYvvSVN
	 cxKzThnlSinuVW+muSUyxoD4uiOtWm107W4M26b1+Dd3ROFHFm7eoM45V3mXTvM9Gnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n783LxoX;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6B1606A326
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 01:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6B1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n783LxoX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796608136; x=1828144136;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=2O8/aoxXvSj93YJp8grBdvq5jA69Vs6ED/iuNRtzmhY=;
  b=n783LxoX6NWZavhKQRX5A67RAQtFp+Vj+hoRmNjUXsdvMXLSJEVm6CuZ
   mp1Gr43Tf6FF0fDlRJ5OloQohy57sxeQaRCKbG2snEHwygBr1k8MitV8N
   cty4je2rIneCGOa7LzFSOOOywP4NKxuORGD/TMa+FUS4GH3qA5y7pOjdq
   42Jxh5+Npu+OLe5cZqeMkW/IRRGrMb9gzekNlPfv/2iGDhcEDzcqqnq19
   1y1e7UTu7W8yh7K1PDYO4pk7DwXEf1jgkw/DvoQU/5J+/L1P0M/wzvCL0
   n7Ps7VaUN2UpYcHx5hlGI2STEZX/oVSz7uI7P+W11PLmsKpJp7YAXS4TO
   Q==;
X-CSE-ConnectionGUID: Wlg/R1vNRhiTqzITxo/vWQ==
X-CSE-MsgGUID: PllGuy8VRRmhJ4h2m+hTiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5413378"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5413378"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:48:55 -0800
X-CSE-ConnectionGUID: coaNSDrQQ0qJoNn/QZrFnQ==
X-CSE-MsgGUID: 6UITj/dDRbqZnmzlwtRGig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14870971"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
  by fmviesa007.fm.intel.com with ESMTP; 06 Dec 2026 17:48:52 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx-trybot@lists.freedesktop.org
Cc: arun.r.murthy@intel.com,
	ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	stable@vger.kernel.org,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Subject: [PATCH] drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance
Date: Mon,  7 Dec 2026 07:18:40 +0530
Message-Id: <20261207014839.1433207-1-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The panel target luminance is only meaningful when the panel is in
DPCD backlight control mode. When GOP leaves the panel in PWM mode we
read it as 0 and enable the backlight at 0 nits, leaving the screen
black until userspace restores the brightness.

Read the luminance from DPCD only in DPCD mode. Otherwise convert the
current PWM level to nits, falling back to max if the PWM is off.

Fixes: 8d502933ac20 ("drm/i915/backlight: Setup nits based luminance via VESA")
Cc: stable@vger.kernel.org # v6.18+
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/15671
Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 .../drm/i915/display/intel_dp_aux_backlight.c | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
index dc2f0f3088a9..2dc30cc96e58 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -534,6 +534,20 @@ static void intel_dp_aux_vesa_disable_backlight(const struct drm_connector_state
 						    intel_backlight_invert_pwm_level(connector, 0));
 }
 
+static u32 intel_dp_aux_vesa_level_from_pwm(struct intel_connector *connector, enum pipe pipe)
+{
+	struct intel_panel *panel = &connector->panel;
+	u32 level;
+
+	if (!panel->backlight.pwm_enabled)
+		return panel->backlight.max;
+
+	level = intel_backlight_level_from_pwm(connector,
+					       panel->backlight.pwm_funcs->get(connector, pipe));
+
+	return level > panel->backlight.min ? level : panel->backlight.max;
+}
+
 static int intel_dp_aux_vesa_setup_backlight(struct intel_connector *connector, enum pipe pipe)
 {
 	struct intel_display *display = to_intel_display(connector);
@@ -584,8 +598,13 @@ static int intel_dp_aux_vesa_setup_backlight(struct intel_connector *connector,
 			panel->backlight.max = 512;
 			panel->backlight.min = 0;
 		}
-		panel->backlight.level = intel_dp_aux_vesa_get_backlight(connector, 0);
-		panel->backlight.enabled = panel->backlight.level != 0;
+		if (current_mode == DP_EDP_BACKLIGHT_CONTROL_MODE_DPCD) {
+			panel->backlight.level = intel_dp_aux_vesa_get_backlight(connector, 0);
+			panel->backlight.enabled = panel->backlight.level != 0;
+		} else {
+			panel->backlight.level = intel_dp_aux_vesa_level_from_pwm(connector, pipe);
+			panel->backlight.enabled = false;
+		}
 	} else if (panel->backlight.edp.vesa.info.aux_set) {
 		panel->backlight.max = panel->backlight.edp.vesa.info.max;
 		panel->backlight.min = 0;
-- 
2.34.1

