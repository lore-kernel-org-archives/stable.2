Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.216.189.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350659;
	b=N4LOMzVmtF9o49RB25vdVASKzKa8KZLINS167tPGZ9snV0V8RWZdzsZUEcGZrlwSLXVp
	 fZO8+M/GWgJ5gDuWUqRwF8aF2m5WWHJrmt6xo1Gal7JYrxv7/RKLnHHMIUP9PFYmB3SJv
	 0WHfPXwEgpgqt2cX1a1yA4PW19hDtl6wyZmZa4NxvRO3AYP1f6YX0HJNSuEkGaO3yiL8a
	 kZ4ZMt35zUDd7Qt+aqBPTk/ZxU4q0Jn4ILVs97+9SB+R7k5zluxYzQsRe3GOa0NWiwmCM
	 +I4WHj7DmdmjCEvGWPpVMSlf11Z9mRdBAdMJ3BS5Ak8XPNXjFud8U8Nv4eGnpMTNDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350659;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:X-Mailer:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OSwSgDrXqbpyD7jCGEDzEUOIr8cmpsNW5k02vREnlK0=;
	b=4jtBA2jBdi+Azw3kUskVILfviqUnNErch03c9n8UWir8+fr4JNEDClmpQ4eHkW65jMEg
	 8DQ/hJC3mTO9K7r7LoJ7SngMpBnUY3wlsW+rx8wkL00f29OHK+vl4aMS3rPKykC2MV76r
	 Eyj3hGnoWfBXPw6Ffy2+UkyNubSdyHtQUaIo/ADJfimbp5P7nR1QWEQaeXQTbdO1UAYS9
	 Ge6X8f3C0Bkxs+rf7iEEMqCeJ2BTjqNbGLxwwq/2lISdICUT3lXtCJWrsliXnW2JNoKly
	 6JV0GN2NpFMiNLbWLptrOBxN6Me3QELxD1+B9HSMqPah11WRAd7TroMDdmaoP0uexlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=archlinux.org;
	spf=pass smtp.mailfrom=archlinux.org;
	dkim=pass header.d=archlinux.org header.i=@archlinux.org header.a=rsa-sha256 header.s=dkim-rsa header.b=W3mLL4OV;
	dkim=pass header.d=archlinux.org header.i=@archlinux.org header.a=ed25519-sha256 header.s=dkim-ed25519 header.b=uIRhKW0S;
	arc=none smtp.remote-ip=95.216.189.61
Received: from mail.archlinux.org (mail.archlinux.org [95.216.189.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E991A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E991A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=archlinux.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=archlinux.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=archlinux.org header.i=@archlinux.org header.a=rsa-sha256 header.s=dkim-rsa header.b=W3mLL4OV;
	dkim=pass header.d=archlinux.org header.i=@archlinux.org header.a=ed25519-sha256 header.s=dkim-ed25519 header.b=uIRhKW0S
Date: Tue, 15 Dec 2026 17:04:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
	s=dkim-rsa; t=1797350653;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OSwSgDrXqbpyD7jCGEDzEUOIr8cmpsNW5k02vREnlK0=;
	b=W3mLL4OVkRokAv/j6EMvooXCX+Iby6GcSXR64KgjZ7K+xR8LtEwCzD+MR91AQoFa7NXR71
	X/SClXI1BM4KF5L/MyN7j00VXzwbKCmBjcsuj+VrGQ450q8/4FDrEWaLzeNVrIwCjwZ7kG
	2inqCOiaIpf5tBoUjSDFyXmCWdjV+59m3UGmMZLCfZmzM6LWqewll2TSYJyKuZ9Y+JlOir
	Tr1BWFOrVWG5kyI9B6XuSj7vtUt9W8SBKbm3ESyCP08bnQwaxnjizBIgvxaUjCGEQtCFQW
	3+EQza7bwAAcOG1KiXP9T49NQVLoUkQm9KZMzOLPe0aU2lzQ7pEwpZ/Kq00+7nlqo/xo3G
	7YeNhSiIIAEdSwmepjUOyMznxWv3PSukw8kxhmbDleFW3L2nYL5URm1wzjuYfG8wv8mh1X
	/6VQ77fyAAV7VWaHdUHdQd6nk32fDK/Fh4PE9cO9p4FcYuYynqRgpMx3+2GLO/5ZMJXw07
	59AIuA7VqBcdtwYzmT9txX7PoEMUXJLm1qBesGa5w6PX3c0/dQYfyOSVjCAMSjDATDblTF
	7WuSiBat6kpr3FilGMMl27nZLvPVVDY42FsMAYyNl0hXuK48Rkgm5u3OtN3w7TijUd3xIH
	IZNIotsh0t2BEJUIa/Z3MrrzOYEUqkY6cPpd3EgFTxGjUTXBhheS8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
	s=dkim-ed25519; t=1797350653;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OSwSgDrXqbpyD7jCGEDzEUOIr8cmpsNW5k02vREnlK0=;
	b=uIRhKW0SGeJvJXlYOtygD05984IUtiNOCJ3oKFsZb/TrV+yz83jaL6fuSKy4oa9IYB5v/Z
	O/A6CMybH0ipJtCQ==
Authentication-Results: mail.archlinux.org;
	auth=pass smtp.auth=freswa smtp.mailfrom=freswa@archlinux.org
From: Frederik Schwan <freswa@archlinux.org>
To: stable@vger.kernel.org
Cc: Frederik Schwan <freswa@archlinux.org>, 
	Ronald Rechenmacher <ron@fnal.gov>, Imre Deak <imre.deak@intel.com>, 
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.6.y] drm/i915/dp: Fix source PHY updates for UHBR links
 with LTTPRs
Message-ID: <20261215160406.201478-1-freswa@archlinux.org>
Mail-Followup-To: stable@vger.kernel.org, 
	Ronald Rechenmacher <ron@fnal.gov>, Imre Deak <imre.deak@intel.com>, 
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
X-Mailer: git-send-email 2.56.1
References: <2026121528-strongly-lapped-28e1@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2026121528-strongly-lapped-28e1@gregkh>

commit c68fd850e226fc93a41d92cdf8dcc397766cc079 upstream.

128b/132b links use LTTPR-transparent training even when LTTPRs are
present. The DPRX is trained directly in a single phase, without first
training each LTTPR PHY separately. The source must therefore program
its FFE parameters during this DPRX training phase.

The source signal-level update is currently guarded by
intel_dp_phy_is_downstream_of_source(). With LTTPRs present, this only
accepts the source-adjacent LTTPR PHY and rejects DP_PHY_DPRX. That is
appropriate for non-transparent 8b/10b training, but skips the source
FFE update during 128b/132b training. This affects legacy and DP-alt
port modes; in TBT-alt mode the Thunderbolt subsystem owns and programs
the source PHY.

Program the source signal levels for UHBR regardless of the detected
LTTPRs. Also make the per-lane capability check used by
intel_dp_get_lane_adjust_tx_ffe_preset() use the source PHY's capability
for UHBR, rather than treating the DPRX as a separately trained
receiver behind an LTTPR. Preserve the existing 8b/10b behavior.

Enabling UHBR tunneling exposed this older bug on a ThinkPad P1 Gen 8
with a ThinkPad Thunderbolt 5 Smart Dock 7500. Updating the source FFE
presets restores four-lane UHBR20 training and both DP displays.

[Backport to 6.6: Keep the existing i915-based display version check (>=
11); do not backport the unrelated BXT/GLK per-lane drive settings
enablement. Adapted and validated with Codex assistance.]

Fixes: a421d8a99216 ("drm/i915/dp: rewrite DP 2.0 128b/132b link training based on errata")
Cc: stable@vger.kernel.org # v5.18+
Link: https://lore.kernel.org/regressions/40e2af4139b94eaeecd41fcdccb4ec1ef3dc098a@intel.com/
Assisted-by: Codex:gpt-6
Signed-off-by: Frederik Schwan <freswa@archlinux.org>
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17848
Reported-and-tested-by: Ronald Rechenmacher <ron@fnal.gov>
Link: https://lore.kernel.org/all/DS5PR09MB1353241C0DFC9781B60E696C2DC442@DS5PR09MB13532.namprd09.prod.outlook.com
Acked-by: Imre Deak <imre.deak@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261123120954.1115838-1-imre.deak@intel.com
(cherry picked from commit 2ce1acf5ecdb445fa3bc9b4ccb96f349d08216e6)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
---
 .../drm/i915/display/intel_dp_link_training.c    | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index f79809a48672..bd89751520f1 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -350,11 +350,14 @@ static u8 intel_dp_phy_preemph_max(struct intel_dp *intel_dp,
 }
 
 static bool has_per_lane_signal_levels(struct intel_dp *intel_dp,
+				       const struct intel_crtc_state *crtc_state,
 				       enum drm_dp_phy dp_phy)
 {
 	struct drm_i915_private *i915 = dp_to_i915(intel_dp);
 
-	return !intel_dp_phy_is_downstream_of_source(intel_dp, dp_phy) ||
+	/* UHBR training always adjusts the source PHY, even with LTTPRs. */
+	return (!intel_dp_is_uhbr(crtc_state) &&
+		!intel_dp_phy_is_downstream_of_source(intel_dp, dp_phy)) ||
 		DISPLAY_VER(i915) >= 11;
 }
 
@@ -367,7 +370,7 @@ static u8 intel_dp_get_lane_adjust_tx_ffe_preset(struct intel_dp *intel_dp,
 {
 	u8 tx_ffe = 0;
 
-	if (has_per_lane_signal_levels(intel_dp, dp_phy)) {
+	if (has_per_lane_signal_levels(intel_dp, crtc_state, dp_phy)) {
 		lane = min(lane, crtc_state->lane_count - 1);
 		tx_ffe = drm_dp_get_adjust_tx_ffe_preset(link_status, lane);
 	} else {
@@ -390,7 +393,7 @@ static u8 intel_dp_get_lane_adjust_vswing_preemph(struct intel_dp *intel_dp,
 	u8 voltage_max;
 	u8 preemph_max;
 
-	if (has_per_lane_signal_levels(intel_dp, dp_phy)) {
+	if (has_per_lane_signal_levels(intel_dp, crtc_state, dp_phy)) {
 		lane = min(lane, crtc_state->lane_count - 1);
 
 		v = drm_dp_get_adjust_request_voltage(link_status, lane);
@@ -588,7 +591,12 @@ void intel_dp_set_signal_levels(struct intel_dp *intel_dp,
 		       TRAIN_SET_PREEMPH_ARGS(intel_dp->train_set));
 	}
 
-	if (intel_dp_phy_is_downstream_of_source(intel_dp, dp_phy))
+	/*
+	 * UHBR links use transparent training, so the source PHY must be
+	 * programmed during the DPRX training phase even with LTTPRs present.
+	 */
+	if (intel_dp_is_uhbr(crtc_state) ||
+	    intel_dp_phy_is_downstream_of_source(intel_dp, dp_phy))
 		encoder->set_signal_levels(encoder, crtc_state);
 }
 
-- 
2.56.1

