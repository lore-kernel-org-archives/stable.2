Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347077;
	b=D2Zf/7cNMMdihXJOBaU76JVyk0zxfsiQEbL5le0Mu2q0CrPiTd3pdSW0Zh1x9MoPXccP
	 x9k3i/2kUW2Nsgybfza1gJAhwTv2UIQ5s6s+8fdV78k24/AGv9tLZnsA7SRGhH3PVjxnZ
	 ZuPN4fK65AQX9Z3cYJML7J5E8m+twcubX/dLHaDvPEK9Hr3hWwDqIiM6h+BmNEOno+L+E
	 sp4P2iswCm1fgAWFC3D5b4U6ZCcghQdiJ0T9DA2sB+v6leHgFnX4IqImuYdfp/2p5rne1
	 KoYc3ng7qHtIwMK7EflaWeYkUhSQCFNgyicx6gqfruw09qGqTK16Azsm770BaNv1UMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347077;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4cPcu7Yez6dwMU4zs4j9N+uajdMjZ8U0XozeUu0H0y4=;
	b=lxgPDHXIe9alLyt5AsEruNQdFOtXqt8FL93i9QXjaH3G9ayazdWWSoLsAhhVMwmu7KN+
	 Y1tFZI7LDm/yyfCaiAAMsWkskAQClmuueXTns8XdipOOddWlkF5a6n9is7RNz5Tipk0yo
	 eKpPMXybcpwDkHC/++DhTaxgLsdXZn3faRkgi11vN/y8NVpFHV2b6hFpbnffU5r03RhWo
	 vrtJw755fBwx4MEhKaIpSqYeT4WnsChSxCccdWtSMIGVMPO56HAgzVbKeRz9xDumb3K81
	 1xWPh79mX0En2zFqxN4OTJ2inY9V4rU1jdeFn6XG4TY4UC/yRjZs3gMvZfFrXrlTSMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XmCQJCdM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB19606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XmCQJCdM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08CFE1F00936;
	Tue, 15 Dec 2026 15:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347077;
	bh=4cPcu7Yez6dwMU4zs4j9N+uajdMjZ8U0XozeUu0H0y4=;
	h=Subject:To:Cc:From:Date;
	b=XmCQJCdMXfDzpw+Xs4wHSZyMCttjw1NdhZpeKJ2d2s57i62UzIfp6o9cvU8EoCA75
	 jZp+1OcaM0onU4pQz9L8PW/SMRrzbrrs2BPu1Jtkt4BIz6GRKBblDjT4gD7qWwh6NS
	 h4xMEdXkjsKdGJKQksJgi3gLYLaWB8r6zgORmvHk=
Subject: FAILED: patch "[PATCH] drm/i915/pps: Reject eDP ports whose PPS is already in use" failed to apply to 6.18-stable tree
To: suraj.kandpal@intel.com,joonas.lahtinen@linux.intel.com,mika.kahola@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:56:28 +0100
Message-ID: <2026121528-carbon-attempt-0b04@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x d42a18aece311f80ce8395e6fcff33c3a7c03216
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121528-carbon-attempt-0b04@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d42a18aece311f80ce8395e6fcff33c3a7c03216 Mon Sep 17 00:00:00 2001
From: Suraj Kandpal <suraj.kandpal@intel.com>
Date: Wed, 25 Nov 2026 09:54:28 +0530
Subject: [PATCH] drm/i915/pps: Reject eDP ports whose PPS is already in use

Some VBTs declare an unpopulated eDP port next to the real panel and
assign both the same PPS. The ghost port adopts the VDD bit the real
port turned on, and when its DPCD read fails it clears EDP_FORCE_VDD
underneath the real port. The real port's VDD reference is then never
released, leaking an AUX power domain reference and a runtime PM
wakelock:

  drm_WARN_ON(intel_dp->pps.vdd_wakeref)
  i915 raw-wakerefs=1 wakelocks=1 on cleanup

Reject an eDP port in pps_initial_setup() if another eDP port already
uses its PPS, before touching the PPS, and don't pick a PPS that is in
use when the VBT doesn't say which one to use.

Fixes: ba21bb24810f ("drm/i915: Reject unusable power sequencers")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17232
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Link: https://patch.msgid.link/20261125042428.13167-1-suraj.kandpal@intel.com
(cherry picked from commit 894167fd82a910d2cf189f7ae656d6ee9e3aa35a)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 47741957935a..8a7b0ec5eddf 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -7061,6 +7061,7 @@ static bool intel_edp_init_connector(struct intel_dp *intel_dp,
 	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
 	bool has_dpcd;
 	const struct drm_edid *drm_edid;
+	int ret;
 
 	if (!intel_dp_is_edp(intel_dp))
 		return true;
@@ -7083,7 +7084,15 @@ static bool intel_edp_init_connector(struct intel_dp *intel_dp,
 	intel_bios_init_panel_early(display, &connector->panel,
 				    encoder->devdata);
 
-	if (!intel_pps_init(intel_dp)) {
+	ret = intel_pps_init(intel_dp);
+	if (ret == -EBUSY) {
+		drm_info(display->drm,
+			 "[ENCODER:%d:%s] PPS already in use, disabling eDP\n",
+			 encoder->base.base.id, encoder->base.name);
+		goto out_fini_panel;
+	}
+
+	if (ret) {
 		drm_info(display->drm,
 			 "[ENCODER:%d:%s] unusable PPS, disabling eDP\n",
 			 encoder->base.base.id, encoder->base.name);
@@ -7214,6 +7223,7 @@ static bool intel_edp_init_connector(struct intel_dp *intel_dp,
 
 out_vdd_off:
 	intel_pps_vdd_off_sync(intel_dp);
+out_fini_panel:
 	intel_bios_fini_panel(&connector->panel);
 
 	return false;
diff --git a/drivers/gpu/drm/i915/display/intel_pps.c b/drivers/gpu/drm/i915/display/intel_pps.c
index 8f1bfe434097..2c808f71f2e5 100644
--- a/drivers/gpu/drm/i915/display/intel_pps.c
+++ b/drivers/gpu/drm/i915/display/intel_pps.c
@@ -384,12 +384,34 @@ static bool intel_pps_is_valid(struct intel_dp *intel_dp)
 	return true;
 }
 
-static int
-bxt_initial_pps_idx(struct intel_display *display, pps_check check)
+static bool pps_in_use(struct intel_dp *intel_dp, int pps_idx)
 {
+	struct intel_display *display = to_intel_display(intel_dp);
+	struct intel_encoder *encoder;
+
+	for_each_intel_dp(display->drm, encoder) {
+		struct intel_dp *dp = enc_to_intel_dp(encoder);
+
+		if (dp == intel_dp || encoder->type != INTEL_OUTPUT_EDP)
+			continue;
+
+		if (dp->pps.pps_idx == pps_idx)
+			return true;
+	}
+
+	return false;
+}
+
+static int
+bxt_initial_pps_idx(struct intel_dp *intel_dp, pps_check check)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
 	int pps_idx, pps_num = intel_num_pps(display);
 
 	for (pps_idx = 0; pps_idx < pps_num; pps_idx++) {
+		if (pps_in_use(intel_dp, pps_idx))
+			continue;
+
 		if (check(display, pps_idx))
 			return pps_idx;
 	}
@@ -397,7 +419,7 @@ bxt_initial_pps_idx(struct intel_display *display, pps_check check)
 	return -1;
 }
 
-static bool
+static int
 pps_initial_setup(struct intel_dp *intel_dp)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
@@ -408,7 +430,7 @@ pps_initial_setup(struct intel_dp *intel_dp)
 
 	if (display->platform.valleyview || display->platform.cherryview) {
 		vlv_initial_power_sequencer_setup(intel_dp);
-		return true;
+		return 0;
 	}
 
 	/* first ask the VBT */
@@ -422,13 +444,15 @@ pps_initial_setup(struct intel_dp *intel_dp)
 
 	/* VBT wasn't parsed yet? pick one where the panel is on */
 	if (intel_dp->pps.pps_idx < 0)
-		intel_dp->pps.pps_idx = bxt_initial_pps_idx(display, pps_has_pp_on);
+		intel_dp->pps.pps_idx = bxt_initial_pps_idx(intel_dp, pps_has_pp_on);
 	/* didn't find one? pick one where vdd is on */
 	if (intel_dp->pps.pps_idx < 0)
-		intel_dp->pps.pps_idx = bxt_initial_pps_idx(display, pps_has_vdd_on);
+		intel_dp->pps.pps_idx = bxt_initial_pps_idx(intel_dp, pps_has_vdd_on);
 	/* didn't find one? pick any */
 	if (intel_dp->pps.pps_idx < 0) {
-		intel_dp->pps.pps_idx = bxt_initial_pps_idx(display, pps_any);
+		intel_dp->pps.pps_idx = bxt_initial_pps_idx(intel_dp, pps_any);
+		if (intel_dp->pps.pps_idx < 0)
+			return -EBUSY;
 
 		drm_dbg_kms(display->drm,
 			    "[ENCODER:%d:%s] no initial power sequencer, assuming %s\n",
@@ -441,7 +465,13 @@ pps_initial_setup(struct intel_dp *intel_dp)
 			    pps_name(intel_dp));
 	}
 
-	return intel_pps_is_valid(intel_dp);
+	if (pps_in_use(intel_dp, intel_dp->pps.pps_idx))
+		return -EBUSY;
+
+	if (!intel_pps_is_valid(intel_dp))
+		return -ENODEV;
+
+	return 0;
 }
 
 void vlv_pps_reset_all(struct intel_display *display)
@@ -1705,9 +1735,9 @@ void intel_pps_encoder_reset(struct intel_dp *intel_dp)
 	}
 }
 
-bool intel_pps_init(struct intel_dp *intel_dp)
+int intel_pps_init(struct intel_dp *intel_dp)
 {
-	bool ret;
+	int ret;
 
 	intel_dp->pps.initializing = true;
 	INIT_DELAYED_WORK(&intel_dp->pps.panel_vdd_work, edp_panel_vdd_work);
@@ -1716,10 +1746,11 @@ bool intel_pps_init(struct intel_dp *intel_dp)
 
 	with_intel_pps_lock(intel_dp) {
 		ret = pps_initial_setup(intel_dp);
-
-		pps_init_delays(intel_dp);
-		pps_init_registers(intel_dp, false);
-		pps_vdd_init(intel_dp);
+		if (ret != -EBUSY) {
+			pps_init_delays(intel_dp);
+			pps_init_registers(intel_dp, false);
+			pps_vdd_init(intel_dp);
+		}
 	}
 
 	return ret;
diff --git a/drivers/gpu/drm/i915/display/intel_pps.h b/drivers/gpu/drm/i915/display/intel_pps.h
index f7c96d75be45..b1e04fc744bb 100644
--- a/drivers/gpu/drm/i915/display/intel_pps.h
+++ b/drivers/gpu/drm/i915/display/intel_pps.h
@@ -43,7 +43,7 @@ void intel_pps_vdd_off_sync(struct intel_dp *intel_dp);
 bool intel_pps_have_panel_power_or_vdd(struct intel_dp *intel_dp);
 void intel_pps_wait_power_cycle(struct intel_dp *intel_dp);
 
-bool intel_pps_init(struct intel_dp *intel_dp);
+int intel_pps_init(struct intel_dp *intel_dp);
 void intel_pps_init_late(struct intel_dp *intel_dp);
 void intel_pps_encoder_reset(struct intel_dp *intel_dp);
 

