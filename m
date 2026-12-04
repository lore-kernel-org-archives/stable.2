Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426246;
	b=U17V7gLzCATKiLhziovhqNi9wyzCuUAekNJCU2T0/5NH/yq4UR9ETMcptYpUxVCmZcN4
	 YgEKq8vSNIJFOGeN1EtJ+3p83YIIJmv+rgex9cEVXkr4+cwGpafNsi3kvpdGN0tnffY8a
	 y8jn8wMpNHHMzWdPrR19ds8JMqb7R7cdkRuUtossvDc4xVrR7aW4DwVrNT2vl28Q7PFM8
	 VgFNh74A1JwO5mORFY9mhtbi7v4+P+If69e4bZ1+dOcVk3ziN+NL6Mhc/KmP++zG8MyBO
	 OYLV5tU9EDaNvHJfAec74GFSjIcoowZIO3krA1BgLEaIxSiasWbsBmKZKo0FLDPXfww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426246;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:Organization:
	 Content-Transfer-Encoding;
	bh=PSyvqXsZlC6dsVZpL72tCSJ3P7Dyzun+MMcFxKTAXjY=;
	b=I/OmswwkIkOIjg2JgInWHtULuXB7qw6YgS7FGlE+nf5aRTG0rYDRs2lTOVYg8N1j5yLo
	 fkgyFs0l3UHm6kny2OnLBGKCLzBn5Vcs8+h+nrvCMI4EBcuphIKJPhqDiyPd/batadARg
	 JRgnlnRXl76hXwljIL0tWThtvwv/a2OiO4dqS0uOa009f3k19HY6rf/CHAttpjkhOwsin
	 pbFkL7PMMO5blPiEeKUVjLq0bL+4EzPMYdPvENRj6YEfxCM39LTB3AJrkK9GXXZk9JE61
	 JQyD75ehGqDuDICUkPJ2cH7iYlVxFl6R6bR2JgDsgmK+cw864hlPthlgaglJLdzGppA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FpJMH8Kp;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88692606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88692606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FpJMH8Kp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796426246; x=1827962246;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=PSyvqXsZlC6dsVZpL72tCSJ3P7Dyzun+MMcFxKTAXjY=;
  b=FpJMH8KpJ4TTj24vBgHsBIOngl7yicRiIiPwhK8WgwjjglmYJWicnEKA
   +Jj7soS0uswB/WOyt0h7GB6g+wxQI99aQ/DYYSEORJui0btgJg+u0JWhL
   XxUWHG7BBARLpAmq6gsEdl+pobmBvYlnJkMLFkalPu4QvX7ZEPWb3DiRo
   WMFlFCjRVro5CUiKUJWigRtWR6eycwjOyQK+nSuqTPfYbPzJ8yJtf6R/i
   po4tYNRkoRmbxDLD/lnfsuuEu5opYb8QDv70mESlD3rTI9w4zhOJoipQO
   dk0oMWsTWBvtwsDzXjRbBzyxOHlwk+DyPTb6BHWc6PnCWvamZwlz3lEY7
   Q==;
X-CSE-ConnectionGUID: UxxIY3m0Rm+NHu4Vxa72+A==
X-CSE-MsgGUID: Gu6KLbWJQN6bA8pFOYLRgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5462763"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5462763"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 15:17:25 -0800
X-CSE-ConnectionGUID: mV5i1AfdRA6CYMAIV63Z0A==
X-CSE-MsgGUID: rT4BEgHQQXe00rq+UJ8i5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14680072"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.245.100])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 15:17:24 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org,
	=?UTF-8?q?Mateusz=20Jo=C5=84czyk?= <mat.jonczyk@o2.pl>
Subject: [PATCH] drm/i915/cdclk: Ignore the DPLL0 override bit on SKL/derivatives
Date: Sat,  5 Dec 2026 01:17:20 +0200
Message-ID: <20261204231720.922-1-ville.syrjala@linux.intel.com>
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
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Apparently the GOP fails to set the DPLL0 override bit on
some systems (eg. HP 17-by0001nw). Based on additional local
testing that bit doesn't actually seem to do anything for DPLL0.

Ignore the override bit during readout. This avoids triggering
the WARN and CDCLK sanitization (with outputs still enabled)
on affected systems. Continue setting the override bit during
normal CDCLK programming just to keep the code otherwise fully
in line with the spec.

Cc: stable@vger.kernel.org
Tested-by: Mateusz Jończyk <mat.jonczyk@o2.pl>
Fixes: a6e9767ca2e3 ("drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17997
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_cdclk.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_cdclk.c b/drivers/gpu/drm/i915/display/intel_cdclk.c
index 0f2f693c78d4..525b37e68fd8 100644
--- a/drivers/gpu/drm/i915/display/intel_cdclk.c
+++ b/drivers/gpu/drm/i915/display/intel_cdclk.c
@@ -1019,11 +1019,14 @@ static void skl_dpll0_update(struct intel_display *display,
 
 	val = intel_de_read(display, DPLL_CTRL1);
 
+	/*
+	 * DPLL_CTRL1_OVERRIDE doesn't seem to do anything
+	 * for DPLL0, and the firmware fails to set it on
+	 * some systems (eg. HP 17-by0001nw). Ignore it.
+	 */
 	if (drm_WARN_ON(display->drm,
-			(val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
-				DPLL_CTRL1_SSC(SKL_DPLL0) |
-				DPLL_CTRL1_OVERRIDE(SKL_DPLL0))) !=
-			DPLL_CTRL1_OVERRIDE(SKL_DPLL0)))
+			val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
+			       DPLL_CTRL1_SSC(SKL_DPLL0))))
 		return;
 
 	switch (val & DPLL_CTRL1_LINK_RATE_MASK(SKL_DPLL0)) {
-- 
2.56.1

