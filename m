Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347061;
	b=yen+eDccLFQsI0Kc3g/o34P8kHmJRmwpoVxpYWbUldjjLwNNYpoOjAUM232aEppqsHWp
	 Lj0rCarSSIv23y3E7JcO7gNFfA0e+9T0TyB8xtdJAgMnPyc3CtpZRiGzqfCEJ0ooP6PEg
	 gdgLG3KD8Xc9cCbX0jkjuADs+TjvcgzUR++anqrmdWwU59VWDIyZ/fvE5RZNBtjnX8b6W
	 2+QvhknVLUUhtWe4mz2sDswyszI4sGVbnTR9RhwSafUL2N6WO1yetpKeVyyl1JCuN0Zuk
	 xyUrH1eG3IXkKL7dRG6NFV1/QzDuq2T+NjkFKzw+SdQ3q0nbOA6GUe7QoKileWej5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347061;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lJQO9+gadRK0xqPKzK+OUzdtLQalsiuXsNVBmp6Frt0=;
	b=QMBOUkmXEDNhU49NDB1MovsYKQZdsTLelnjlEVRp+yhor69ttqwViMeiF9UGnDHLXMzq
	 3k8+0VKhZ9ciZpOFQwdLvcpSPGcKcy6HCJEfzsj/7FnCCBEj3ipsMexybpz2aF+7w9aQc
	 CpepV5x3d5KfBX4F44T5BHnU9LUjcCFk+E7QTULS1uGoMzbHMF+ncWxvJUo8dFyOeudJm
	 58qLW2K86Sp39uZ3iccHz4W/ZoKGE1tnQiHS0XFlCZ9pylTAAJihZ8SWzs3Y0SshehtGK
	 zKzFrE01uTg/WH0XtCKv8XcS87rTqndIiPjzKuf//kr2ipMzD0X3hy4/kRjNcaUafgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bK1io4WJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBB5606A33B
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bK1io4WJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4107F1F00936;
	Tue, 15 Dec 2026 15:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347060;
	bh=lJQO9+gadRK0xqPKzK+OUzdtLQalsiuXsNVBmp6Frt0=;
	h=Subject:To:Cc:From:Date;
	b=bK1io4WJZPgGYNx8f6B218+9cysX2peGLs6mVMCcIPgVOqZo6x0Dv2hHvIW8azycp
	 tEQhQcyeH3VwLsvwNRaLDB/ZE7wqeZolxT0MPUO5zVsDMUuPnblW9MMHSNWqFr2BSL
	 JSS65Drv94cp5FSdDGosByQlz1vxyZDjK8MzU190=
Subject: FAILED: patch "[PATCH] drm/i915/dp: Fix source PHY updates for UHBR links with" failed to apply to 6.1-stable tree
To: freswa@archlinux.org,imre.deak@intel.com,joonas.lahtinen@linux.intel.com,ron@fnal.gov
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:55:29 +0100
Message-ID: <2026121529-mushiness-antarctic-fb51@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x c68fd850e226fc93a41d92cdf8dcc397766cc079
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121529-mushiness-antarctic-fb51@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c68fd850e226fc93a41d92cdf8dcc397766cc079 Mon Sep 17 00:00:00 2001
From: Frederik Schwan <freswa@archlinux.org>
Date: Mon, 23 Nov 2026 14:09:54 +0200
Subject: [PATCH] drm/i915/dp: Fix source PHY updates for UHBR links with
 LTTPRs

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

diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index ac1aff6edf05..1efc78b329a6 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -773,11 +773,14 @@ static u8 intel_dp_phy_preemph_max(struct intel_dp *intel_dp,
 }
 
 static bool has_per_lane_signal_levels(struct intel_dp *intel_dp,
+				       const struct intel_crtc_state *crtc_state,
 				       enum drm_dp_phy dp_phy)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 
-	return !intel_dp_phy_is_downstream_of_source(intel_dp, dp_phy) ||
+	/* UHBR training always adjusts the source PHY, even with LTTPRs. */
+	return (!intel_dp_is_uhbr(crtc_state) &&
+		!intel_dp_phy_is_downstream_of_source(intel_dp, dp_phy)) ||
 		DISPLAY_VER(display) >= 10 || display->platform.broxton;
 }
 
@@ -790,7 +793,7 @@ static u8 intel_dp_get_lane_adjust_tx_ffe_preset(struct intel_dp *intel_dp,
 {
 	u8 tx_ffe = 0;
 
-	if (has_per_lane_signal_levels(intel_dp, dp_phy)) {
+	if (has_per_lane_signal_levels(intel_dp, crtc_state, dp_phy)) {
 		lane = min(lane, crtc_state->lane_count - 1);
 		tx_ffe = drm_dp_get_adjust_tx_ffe_preset(link_status, lane);
 	} else {
@@ -813,7 +816,7 @@ static u8 intel_dp_get_lane_adjust_vswing_preemph(struct intel_dp *intel_dp,
 	u8 voltage_max;
 	u8 preemph_max;
 
-	if (has_per_lane_signal_levels(intel_dp, dp_phy)) {
+	if (has_per_lane_signal_levels(intel_dp, crtc_state, dp_phy)) {
 		lane = min(lane, crtc_state->lane_count - 1);
 
 		v = drm_dp_get_adjust_request_voltage(link_status, lane);
@@ -1021,7 +1024,12 @@ void intel_dp_set_signal_levels(struct intel_dp *intel_dp,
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
 

