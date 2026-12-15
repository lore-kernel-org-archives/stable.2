Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378712;
	b=VWru0hWUk5ewefQcauahcbra2+6C+9flwMOcbE+fXKmXSvnzylCBnY491ryrlmtjThY6
	 Zp6V3yHUBrIYj4mFdCrPyvYLeH9Gbp+0/b03A/Hq7nW/0bDCNayXp6dBKy1D3DL6QPCQa
	 PCxXEaeL25g9ZMTOxJN/VyMlm7PQ6TROOfUBi/SYZx/Jlqxs3Fp+xco+pIA0iV7Qn3NHm
	 I6KC8ok7bFiB/ubLmifewiDMvOKrreWMzFLFKBuHuBgXcUllN8tHOixO6s4wyUxJ4qX9F
	 01jQeZCsLAl2+3wpym/MoEN17pufcxNQnq1UEOBzlEvW6eQO0VSRD1feGgd5n/4pb3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kVRBVJ7WElj8qxRuVnsww3px4zKTmW/Sxb51i1r3Nd8=;
	b=tR9qKMm89TKJvF3uPjvLovYLT8xrjvElowBk/o+7RtyYWrJsFLQ5ENx/P0Oj2AyVCLxx
	 Pivaeb0AFROq8NmnoZkoZaulbnI8S7QjBoNfEp87Xosyj+WbXv/5aGjUdCKX/sESdIRR3
	 UScqrKWbw8wGXT8YbqMsZKiv+IZltHLHNqIerN3Wn6cgqu+mz+Xl+rVQ8DruumikOqPia
	 8aVK1PwAK+neP5vMphWOE0cJEnSgD6/ZXH19o0KM29YmgeLzFYXluPUpw7vz4ghGNomiT
	 WjexpRQCRfB9Kmd7iMVk1gsfP+V4v3Q5CEGcDM0FtXAXObmsxN/LKlpb4CARYLEdFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfM7j61j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C050F606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfM7j61j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B959D1F01564;
	Tue, 15 Dec 2026 23:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378712;
	bh=kVRBVJ7WElj8qxRuVnsww3px4zKTmW/Sxb51i1r3Nd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mfM7j61jdtmEDvYYvu0M145uPmIRBeAY//a9ji9i+W/Zf1ugrXnUHeReVVQGtOXem
	 SN50v8kFmZg2cHZl/vOPxAL8V+msPBfnOr+0cRs1NOQ2h3mYuGoMj2ivlGPV3WJEPv
	 YTlHcRKi3dLk3EQ1FQvS0Tb83oUbAPy/mVaCZA9hNApCwjcKMLbATvX7ca7iMqA/yG
	 MkyKdOgWd6qf6r7a/AU6zeSc9ZlhNH09+2jKMoCrxX7jWDIiDGYVgQjEXB1I9K4Lj+
	 ej9lx0yCgyNNS/xtRuoXqSV6WpzfRuXtFvj6+okQZoubn/qUQ3oniWjH4+Qa5n2NHl
	 5nGhwTYtRnXPw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Suraj Kandpal <suraj.kandpal@intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Arun R Murthy <arun.r.murthy@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance
Date: Tue, 15 Dec 2026 18:51:49 -0500
Message-ID: <20261215235058.324245-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215235058.324245-1-sashal@kernel.org>
References: <2026121507-luxury-amiable-5cd6@gregkh>
 <20261215235058.324245-1-sashal@kernel.org>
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

From: Suraj Kandpal <suraj.kandpal@intel.com>

[ Upstream commit 876c9f9097e94af6d85b102d4b3487240c8aae5c ]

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
Reviewed-by: Arun R Murthy <arun.r.murthy@intel.com>
Link: https://patch.msgid.link/20261207064102.1508207-1-suraj.kandpal@intel.com
(cherry picked from commit 996fd57f7904b1031a337eb37c09de2ba58e87a3)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../drm/i915/display/intel_dp_aux_backlight.c | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
index 923564dc1df7f..fe103ad30df8f 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -525,6 +525,20 @@ static void intel_dp_aux_vesa_disable_backlight(const struct drm_connector_state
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
@@ -574,8 +588,13 @@ static int intel_dp_aux_vesa_setup_backlight(struct intel_connector *connector,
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
2.53.0

