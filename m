Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347080;
	b=PSL9xcrbQYJNYek4SQy7wCwRwlRIBHyTx/NQDDb1nBLSF72ntOamFAvY9XDID7pbs0MJ
	 C805upiixCYqWysXVL9DMO7dPRzFMveGj7ntg//oBrGvrdNYxIBg3G1/Qjo5eveTTC1CV
	 hK80GAYSzCPXugPc2PLyaep6WcEasipwdV2zPXJzYsXve16wLt2Lwv2Ou6Ycxv94ZF6Re
	 2UAq/XSvEHOf4yZEf5k3i4udCnU5CNoTcpufnjcYEj/zAHqQjCLlgvOrO9nRRy8UrgTR3
	 9uOxMR9A3TI3tVebeC5V3cu74QfAQx+yK86MNrFdMjaQyJPMByuwDxf93tvDCY9pK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347080;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BRD5mc9ep4Vro8uUp1fij/9tvL7qmRaZYG2OQLi/hYo=;
	b=yhyWQzsUoiSQThHXrMkor7S9cZhg5Ste5lfjyTHpACCrju/K2G+HzL1b8kFkOKZoCna1
	 vYtg8BjjS75BqUbLBJQxeT5mg0DC5mx1Ccg5d57pt3/NOB5Kw6TyVTLx3GcWF5aJEw5ih
	 mQGgtc9o5VbqwOYHBMoO/BgtijUKxvUMrH3JzPcNteEkVKTUihdzWRcAFi/l5SO6aQojb
	 SLXr+/gfKuOscdwAyJQVEAPhbRBcqw1h0WaZVl/0Z4cIw6syfyLopE0TZW6DhliVk/TUK
	 b/VxwS2OSxxq9+4jeIB2vn98B0aWzm1eMnOtWgO3iexNeifrvXV5mIWyj3hfWvl+ZNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eFOg4qJV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A9F606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eFOg4qJV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCACF1F00936;
	Tue, 15 Dec 2026 15:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347080;
	bh=BRD5mc9ep4Vro8uUp1fij/9tvL7qmRaZYG2OQLi/hYo=;
	h=Subject:To:Cc:From:Date;
	b=eFOg4qJVu0oQsZUIYJnm13OP5WcjuxfbUJdnx98ZPX52qTW1XczDm+lZ0VqdLsBSw
	 p96U5KpuR/OWi1Di5gES9VuEoee+2V8qi6bKVqHJxNkj6j/pS6m0KHiAD/6vSlrw8h
	 /ijlN37l63H1V8KOHxp6PDRyKnWf8PF/mD652cMs=
Subject: FAILED: patch "[PATCH] drm/i915/pps: Reject eDP ports whose PPS is already in use" failed to apply to 6.6-stable tree
To: suraj.kandpal@intel.com,joonas.lahtinen@linux.intel.com,mika.kahola@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:56:29 +0100
Message-ID: <2026121529-wavy-unstuck-8a6a@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x d42a18aece311f80ce8395e6fcff33c3a7c03216
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121529-wavy-unstuck-8a6a@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

