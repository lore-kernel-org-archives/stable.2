Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.216.189.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350617;
	b=xjd79gCJHctpfHTjaMfyNIO/zZ91Hj+GPGa9UIecAORlhqPoswOWWMaWYYTHJJ0EINfk
	 64HVKGOEiPIZ4woydoZkfezO0n6mhQCU/X9CSWBNxb+MrU6PkP1iUu+RGZWuw75q7C983
	 y6snOM76DMb7kG1w09EYwmooiODPIki9BCN2v4NMNk95MTrZw39PcfMvimYI2AsAQn9Ml
	 RMWohWv4Bg/+3S0dNyHc32t0pL2ORV5sl2bWrVb13exectMsBYT+wP5RMGa1asS3P0FBg
	 R81aD4wTBILlOxZ9OdiYaboajI0lY4Ftk1ICItft2ikkXS2bhihVrQCUeyznpiEoOdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350617;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:X-Mailer:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=D6s+3khv6A/C0eLiXgdTsjXbkxCltOcu7UHezfSzvfk=;
	b=U9IPYuX4j/SL8+/DwEZWmipdiE3t9FTVSj53Y6AlmO3tZkea17+JM7RcDj2VRUkVr9BG
	 J2aamcMgSS4VbesO72QWpTeYdCI9Ov1ylDFDcRQnI2c8Uw6EKEFdRaDRk9WA8S0pXjM8C
	 FXS7eYqKIujE7vTBrmTR2K2nhVC2s90WklAIWGatjgBYt/Hxy9WSY+jny3EGsEXrwRFtB
	 dkvZURG3ZIDZdPkBFIdtg7uKU3zR1Bw4nQ+px13WjfeFUk5NfgEgcLrdoKlwoeC9W3bBQ
	 urqvO0kplN/amAGweW2iLZEXYSaHrgDLaWI5DWQwHHbP5a1XY5/7WIQQELxJgsYv9qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=archlinux.org;
	spf=pass smtp.mailfrom=archlinux.org;
	dkim=pass header.d=archlinux.org header.i=@archlinux.org header.a=rsa-sha256 header.s=dkim-rsa header.b="s/bexP/8";
	dkim=pass header.d=archlinux.org header.i=@archlinux.org header.a=ed25519-sha256 header.s=dkim-ed25519 header.b=cQtG7ZOF;
	arc=none smtp.remote-ip=95.216.189.61
Received: from mail.archlinux.org (mail.archlinux.org [95.216.189.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795B6606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=archlinux.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=archlinux.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=archlinux.org header.i=@archlinux.org header.a=rsa-sha256 header.s=dkim-rsa header.b=s/bexP/8;
	dkim=pass header.d=archlinux.org header.i=@archlinux.org header.a=ed25519-sha256 header.s=dkim-ed25519 header.b=cQtG7ZOF
Date: Tue, 15 Dec 2026 17:03:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
	s=dkim-rsa; t=1797350610;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D6s+3khv6A/C0eLiXgdTsjXbkxCltOcu7UHezfSzvfk=;
	b=s/bexP/8VgAxWWJW4Ue/Udi4oxFssMMYAzXgrpsD0KhT6y95XhOC7cLZochsy6YrkajSnn
	as4DjvimGv2MG59DBqOen0YGSqdbR+zlo8DtbdDV2Ghzf3VgirFTZxoIbjsA8bheBCHQ8I
	Th6aphuHri3sKJZS2VsqwGsGjArwV1EPbPnHCEBWQ9WUsLyJeS/i/htUW2g6k9aQi1KJzG
	gxw+ruHO7brwAZIgBzQQ4MyleYGBqWYIubZZ9tNuz3Y07DoWpg2P2g6/o1Lt4+hS9FNli4
	brXt5fdvwhWo8e3VP89Jpb54HXfYIQNMHXbOs5R+rtmDpTCaRsQvFWo/eW6W8s8WYAuyjc
	sjJNHrX8AtYh8Uc6ljA6g88mAlCICAm3gr2T6V/qVw1wRYYEw+Mgu0nD5qiDq9iGdjcOCE
	BiuS565tY0TXT5OA8phACGnmu+eilQ1f+ZPwUcTnrrslAdHr9WsPQAAu4DHEUT06Kv4I98
	SY3kbctXpGdOtZf3XWBGyYu1CYH0Ae0o2N8vS0UQ0dy/JzYoESoL8WxmpfaJdsHldkZSL2
	xVa6Ks0H4VVr2c3EzBPyhUNv9gzYSKB0s/rYZRuUi+wumKU5QO8CkKxyAki2uCDZfR2BCI
	xaEFycg/e8N+ThHn8xb1OKI3WKoHCZqMa4hu+JdRxZdI/I6M+PlQo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
	s=dkim-ed25519; t=1797350610;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D6s+3khv6A/C0eLiXgdTsjXbkxCltOcu7UHezfSzvfk=;
	b=cQtG7ZOFR/iIVkKvYvsSqlckKmHEKbzWgz7XYFIvcGz4Y/uzaY/iFnvMMJRIqA27kqrkHB
	JSJSvIRC823nbxAg==
Authentication-Results: mail.archlinux.org;
	auth=pass smtp.auth=freswa smtp.mailfrom=freswa@archlinux.org
From: Frederik Schwan <freswa@archlinux.org>
To: stable@vger.kernel.org
Cc: Frederik Schwan <freswa@archlinux.org>, 
	Ronald Rechenmacher <ron@fnal.gov>, Imre Deak <imre.deak@intel.com>, 
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.1.y] drm/i915/dp: Fix source PHY updates for UHBR links
 with LTTPRs
Message-ID: <20261215160306.201098-1-freswa@archlinux.org>
Mail-Followup-To: stable@vger.kernel.org, 
	Ronald Rechenmacher <ron@fnal.gov>, Imre Deak <imre.deak@intel.com>, 
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
X-Mailer: git-send-email 2.56.1
References: <2026121529-mushiness-antarctic-fb51@gregkh>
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
In-Reply-To: <2026121529-mushiness-antarctic-fb51@gregkh>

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

[Backport to 6.1: Keep the existing i915-based display version check (>=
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
index 1d9e4534287b..77c92c2534b1 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -342,11 +342,14 @@ static u8 intel_dp_phy_preemph_max(struct intel_dp *intel_dp,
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
 
@@ -359,7 +362,7 @@ static u8 intel_dp_get_lane_adjust_tx_ffe_preset(struct intel_dp *intel_dp,
 {
 	u8 tx_ffe = 0;
 
-	if (has_per_lane_signal_levels(intel_dp, dp_phy)) {
+	if (has_per_lane_signal_levels(intel_dp, crtc_state, dp_phy)) {
 		lane = min(lane, crtc_state->lane_count - 1);
 		tx_ffe = drm_dp_get_adjust_tx_ffe_preset(link_status, lane);
 	} else {
@@ -382,7 +385,7 @@ static u8 intel_dp_get_lane_adjust_vswing_preemph(struct intel_dp *intel_dp,
 	u8 voltage_max;
 	u8 preemph_max;
 
-	if (has_per_lane_signal_levels(intel_dp, dp_phy)) {
+	if (has_per_lane_signal_levels(intel_dp, crtc_state, dp_phy)) {
 		lane = min(lane, crtc_state->lane_count - 1);
 
 		v = drm_dp_get_adjust_request_voltage(link_status, lane);
@@ -592,7 +595,12 @@ void intel_dp_set_signal_levels(struct intel_dp *intel_dp,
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

