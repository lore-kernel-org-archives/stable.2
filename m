Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347049;
	b=zbRRjr4I5OXqZMqajOxQTA28X9g+XV1ABIsfTHYS5hNyFCBR1M6mk9m+JF0VypteW5Zg
	 8A0APuix1UURvoCV2/64UzfSXK9FJT/+ojSY8rLeqN9mKkMD3bqEVR3yjHIwslxV/0pXv
	 p5oSSvPi5o523HO1qg6NzSBIoUjbqfznDbyup2ko2rwHBg5DvCTOHn6sXkV9U/aQjVfr9
	 hEkKESey/9+8FRB7Dt5661bm24DCj2j5+AJ50tRfy8QCwcOGazIgOHiPcxQHxJAkvHPyO
	 P0NQoeoCU2LdaHSc/Bd7/Dr/UqC9U72WhPHusCaJcdVi2MyJ8/vU1shq4W/SkqNXBwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347049;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SraGjwxn+MeQrQ8fSNj0ilOApu1azKbwXteB37i13CU=;
	b=pxzqRJ3zVskSoDmgwqtc/39+C0NMU3ybffd1ij5F0uyLEhDdNF4sNYwnItQyAz4CtAz0
	 wE3esNXh0jVB9ZCOfRi/nXgnHxSrkJq1uR4wpWLH5cSi7azarzcaSoP6JWJ2xA1X17Ufm
	 lL+yXpllkAS3eYsxBRGeDvOwa3ySKDg2GrQeGFcI1TVnH3b86uf9PKGVy2S6aKG+ujrTM
	 +jf8XgGi/cbbzzgemlYmcyjLBbflNhJLo0oOLvQ00zeAZ05WMEYHcjHITn7Bi94G1t0yq
	 t2ySR1YvdEtP1OlhWrXRqKLHmnLQJTMGSFQXQ4dqmownlRSAK6E7LCn+x/X98h8hy6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eVsXvTJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64118606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eVsXvTJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA05E1F00936;
	Tue, 15 Dec 2026 15:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347049;
	bh=SraGjwxn+MeQrQ8fSNj0ilOApu1azKbwXteB37i13CU=;
	h=Subject:To:Cc:From:Date;
	b=eVsXvTJy3fWmsmz7VSnH7fxEvVOzcXPry9ErS4w7Rlj+s4hCNAPUOcunw1JQeVZg7
	 BFWye9wd6+mixp+kRyQiSzird692kro89jfE1pnLfNiAug5QTxAWQGUDeLrd+TuWiT
	 UzVTZXv2RK+Ml60WpuMTDtlL+f0N0n3JH7WqXbe0=
Subject: FAILED: patch "[PATCH] drm/i915/backlight: Convert GOP PWM level to nits for VESA" failed to apply to 6.18-stable tree
To: suraj.kandpal@intel.com,arun.r.murthy@intel.com,joonas.lahtinen@linux.intel.com,ville.syrjala@linux.intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:55:07 +0100
Message-ID: <2026121507-luxury-amiable-5cd6@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 876c9f9097e94af6d85b102d4b3487240c8aae5c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121507-luxury-amiable-5cd6@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 876c9f9097e94af6d85b102d4b3487240c8aae5c Mon Sep 17 00:00:00 2001
From: Suraj Kandpal <suraj.kandpal@intel.com>
Date: Mon, 7 Dec 2026 12:11:02 +0530
Subject: [PATCH] drm/i915/backlight: Convert GOP PWM level to nits for VESA
 luminance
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
Reviewed-by: Arun R Murthy <arun.r.murthy@intel.com>
Link: https://patch.msgid.link/20261207064102.1508207-1-suraj.kandpal@intel.com
(cherry picked from commit 996fd57f7904b1031a337eb37c09de2ba58e87a3)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>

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

