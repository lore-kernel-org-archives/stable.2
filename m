Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.216.189.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350703;
	b=ujJkGkOWRfgHRVjlpxAQVPTRd6rldqpWEGZxqxQ7bA3nGysE4RKgofqbpaYZoUfUR0t8
	 3Do4nbHtjlXejmheX0KqnpbDViwem3tcRuCtBZKYQHnrYshBa1/TeqYw05CgiS4LuRPuW
	 8/USmQP5CiuyswXhBPOyl+gMx8DF+J4/cgPZLAaoitYSEGLTez1NHZxSoLdiUGDIBc4C0
	 54uQvNXO31kAdlC2YdaqhnGja5MbY2I7CfwJUueOCrA2lQ4Zft2gE5p91SqDsGvUxrStT
	 7/qbCJc2kBo2/2QAk6RfBf+gC5TR76XmCoWSAuO6U21NdyaAJBdg7pRSuPLVfvB2uaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350703;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:X-Mailer:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UFgc+SV3jxECdMyU3uOcwFh7Ab2moztjFqlk4coV628=;
	b=CZnOkus5pK7I7GxD7htXrr4HvqB2nMcbjGFe8EKM55K0aX7kdRhJWEXxpwoByu7mSLkp
	 5Zga4Zt7zvshxACXi8qsi6yhHV0RhBBA9Ppu7b9kc1Pvk9hAvHS0XDMAoC/LD7Jhfwtx0
	 fKxib840+VLUtCzpLte1wzt6hJ+Bflx0rCxsRZc7Hf67wtDt6HzAbS2zZmKt2EURR+8so
	 MTPomr1WCX16MfeetKQ94Mr4HF4prOggl89wZ2D7PT4YerWt1vkK40M9KnMyEo2E8twbd
	 7ukOj2MI1wAkS9z1+nfIoVyq99sNLm5H1C/ZQbaEfeyeEcvdrxHm4bugxcHQ87msBJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=archlinux.org;
	spf=pass smtp.mailfrom=archlinux.org;
	dkim=pass header.d=archlinux.org header.i=@archlinux.org header.a=rsa-sha256 header.s=dkim-rsa header.b=PKYthS3N;
	dkim=pass header.d=archlinux.org header.i=@archlinux.org header.a=ed25519-sha256 header.s=dkim-ed25519 header.b=vt0gO0KE;
	arc=none smtp.remote-ip=95.216.189.61
Received: from mail.archlinux.org (mail.archlinux.org [95.216.189.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DC0606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=archlinux.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=archlinux.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=archlinux.org header.i=@archlinux.org header.a=rsa-sha256 header.s=dkim-rsa header.b=PKYthS3N;
	dkim=pass header.d=archlinux.org header.i=@archlinux.org header.a=ed25519-sha256 header.s=dkim-ed25519 header.b=vt0gO0KE
Date: Tue, 15 Dec 2026 17:04:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
	s=dkim-rsa; t=1797350697;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UFgc+SV3jxECdMyU3uOcwFh7Ab2moztjFqlk4coV628=;
	b=PKYthS3Nq3PEqx7wCdOPT/Xm4NM7GgeNPSX5iwgddajVmcaoeDTuPzyn7NXncZY7owM9am
	8zx9R+PHV8rdP+/DqKftyoiEc7FrkFR0WrH8keOdf/vzlvVEDftNoApJjQ/yT1kL0HRm0K
	G1dLt1Z2uTdypF0YF9oGTZ9MIjRj/hUCCh14fhFPttjIssdcjW7H6uePSg7mX/Th+L/3yG
	yM47RrqwYZ+olXCnOmU9Wgx4V3vS0h6ayp0drNukegoYwSNmF8rh2pDHHlrzoEjVEDZZZo
	X8nwKE5dv5rulhFo7O/X4V8LANGWqTts6Jn1lkJZMylCVi9P7oWyQFfi8vQHAX8vo2C666
	PpZauOt+Xkq5vl/q/AzvYMPt2KLC/R2APvwXgAKuRZqi42HqqT5jTpQuSBMzoH+U/4McUu
	lSToYh3wa864c3Icz/DXvyUN1+CpR6qrA+tLgP9tSlYauA8cb3AutkPXarsTxZBmNvoxbz
	ILx6yOQB39mGgRM3R4P7g2+qmhmmlnh4aRdj19Ngse+8Ma50o+3MweD/YCotQpichtwhGf
	umJDWm8JKY1o8wX3SUmLCz2nEIJF3OCn+qG/PEOwilegnt6eEIaVB8AA5oFYds9BOn9fqT
	5eV3gRyy4naRudweo5J/9NEJVQgqFkIztRH//DGMInHaH3RznCumw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
	s=dkim-ed25519; t=1797350697;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UFgc+SV3jxECdMyU3uOcwFh7Ab2moztjFqlk4coV628=;
	b=vt0gO0KE3TW3m93ihTkNaJ9/4wEuBsbAclxbLtFWO5CLSqXFCaKmC8Kx47LR0Bp+0XK8uz
	utr7tyBbRgu/NVAg==
Authentication-Results: mail.archlinux.org;
	auth=pass smtp.auth=freswa smtp.mailfrom=freswa@archlinux.org
From: Frederik Schwan <freswa@archlinux.org>
To: stable@vger.kernel.org
Cc: Frederik Schwan <freswa@archlinux.org>, 
	Ronald Rechenmacher <ron@fnal.gov>, Imre Deak <imre.deak@intel.com>, 
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.12.y] drm/i915/dp: Fix source PHY updates for UHBR links
 with LTTPRs
Message-ID: <20261215160441.201746-1-freswa@archlinux.org>
Mail-Followup-To: stable@vger.kernel.org, 
	Ronald Rechenmacher <ron@fnal.gov>, Imre Deak <imre.deak@intel.com>, 
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
X-Mailer: git-send-email 2.56.1
References: <2026121527-sweep-chivalry-6835@gregkh>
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
In-Reply-To: <2026121527-sweep-chivalry-6835@gregkh>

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

[Backport to 6.12: Keep the existing intel_display/i915 split and
IS_BROXTON() check. Adapted and validated with Codex assistance.]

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
index e112f9b4a89e..19403a27f361 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -384,12 +384,15 @@ static u8 intel_dp_phy_preemph_max(struct intel_dp *intel_dp,
 }
 
 static bool has_per_lane_signal_levels(struct intel_dp *intel_dp,
+				       const struct intel_crtc_state *crtc_state,
 				       enum drm_dp_phy dp_phy)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 	struct drm_i915_private *i915 = to_i915(display->drm);
 
-	return !intel_dp_phy_is_downstream_of_source(intel_dp, dp_phy) ||
+	/* UHBR training always adjusts the source PHY, even with LTTPRs. */
+	return (!intel_dp_is_uhbr(crtc_state) &&
+		!intel_dp_phy_is_downstream_of_source(intel_dp, dp_phy)) ||
 		DISPLAY_VER(display) >= 10 || IS_BROXTON(i915);
 }
 
@@ -402,7 +405,7 @@ static u8 intel_dp_get_lane_adjust_tx_ffe_preset(struct intel_dp *intel_dp,
 {
 	u8 tx_ffe = 0;
 
-	if (has_per_lane_signal_levels(intel_dp, dp_phy)) {
+	if (has_per_lane_signal_levels(intel_dp, crtc_state, dp_phy)) {
 		lane = min(lane, crtc_state->lane_count - 1);
 		tx_ffe = drm_dp_get_adjust_tx_ffe_preset(link_status, lane);
 	} else {
@@ -425,7 +428,7 @@ static u8 intel_dp_get_lane_adjust_vswing_preemph(struct intel_dp *intel_dp,
 	u8 voltage_max;
 	u8 preemph_max;
 
-	if (has_per_lane_signal_levels(intel_dp, dp_phy)) {
+	if (has_per_lane_signal_levels(intel_dp, crtc_state, dp_phy)) {
 		lane = min(lane, crtc_state->lane_count - 1);
 
 		v = drm_dp_get_adjust_request_voltage(link_status, lane);
@@ -623,7 +626,12 @@ void intel_dp_set_signal_levels(struct intel_dp *intel_dp,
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

