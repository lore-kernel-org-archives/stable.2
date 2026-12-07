Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625679;
	b=18lRdl+v6cwKfOb4WvgVVwm7eVqt+eSAjRTcq+DKGdbtwPX3212DIQPIIjR7ZkMvrUJI
	 LA0G2IM4TX26IRR/N2VolfTzJEyIc0LYzKOAv7EXSc+mpQ2/f3sdtRRbFeHCZ5nz9yNJy
	 MhO0WGNx9ZAxJf0Vuosnb3XJeUqLyycrcAgDVRsS5z54lDjpOTrYuh1Nj8y4G8rjQ2JSk
	 ngm4PUJMi0ZueK4vP+JVMG6eeOtyRFvxvq76/16D0tjs9ifMqTcSJZCOW8xIiWJ2itg3+
	 GQBtR3IECQ0JQ8gaTa+6iBD6Nh3ojdtYd+lHPrZOXPoBzdAosgw9oYgiyE1frjw5KTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625679;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2O8/aoxXvSj93YJp8grBdvq5jA69Vs6ED/iuNRtzmhY=;
	b=LrG0PiT6rjKEXs3aMmbNncVj8Np06pp+crvGJEbL7tY+tFHiUmo/f2ksiLiyw2vqNkkr
	 XJzpukZse0AKQfP5APyYzfd5URf3cOEpHafJSFHwOjvVzfwGUtSdY0kylHzxtYWRUhLfy
	 tgtOBBVURM+S3Zm42Ecl1O47/LcNURn1U9WBVW4uhy9ocBfuVdC9ZbRBSadhWo65dhyFp
	 EVgHqYWNmj9VbmNM+TDrUy4TLv0cmeS1/hl/46eH+IMnzSzaF0b9C9b0PSzOZGA1RTJcU
	 E1zXRokrWmDamGKgzhk3K4Hi6crjJbH78qV4MzDEcgLN5ayXwSPn0AeVHF/DEqYOVyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h9zUQQgS;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63EF606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 06:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h9zUQQgS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796625679; x=1828161679;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=2O8/aoxXvSj93YJp8grBdvq5jA69Vs6ED/iuNRtzmhY=;
  b=h9zUQQgSvmuBD/MpdwKEsk3QEyo0TzcXpcFIAdp9/pHaQcgfS7eqzrt+
   pPOJ8LonvFAlzc77x9g0ecVcp6ZRkxYwVyWJ/Muxbel9jca+ms+woov5G
   +bdeoWVFxlZvPfrIeRO6llwXnkUWxYZG3IvN9VQvmH9jL4bEhB9tRTNkP
   Idw+CFVYuTAA97FwknY7S7Ys1PM/Imi79Lquz3TS3Fj/q6IuCHcq78Klz
   nLezzuxx8q1i9VtsFKKhOp60Se7xewhP2NgWMv6A5qAyIL0+OTaB/RW39
   J/aaWpo/NLJuguER1VA4w/Uk+QdsvTa21YMk+WXDU/X54TFZPCQ6Cl47f
   A==;
X-CSE-ConnectionGUID: 7H0DpX/mQf2eNXGBvlaWTA==
X-CSE-MsgGUID: s9aI8Ex5TKekj8tJTugWTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5437405"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5437405"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:41:18 -0800
X-CSE-ConnectionGUID: zPlV6MW0SW+UddTYrNP1pw==
X-CSE-MsgGUID: RlTZOuLeT52ImdfM1KBFdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14954770"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 22:41:16 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: arun.r.murthy@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	stable@vger.kernel.org,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Subject: [PATCH] drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance
Date: Mon,  7 Dec 2026 12:11:02 +0530
Message-Id: <20261207064102.1508207-1-suraj.kandpal@intel.com>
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

