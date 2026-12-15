Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347052;
	b=5LomQQO8qpPq5VEeRWqpksEGtyzIPROwuOaeHyInukLyrdoIJNTVP7toaf+WJTpvUqns
	 fzuoJFg59TrBTdVCOcEFX+UFBRSPKpkGW9ZXF/1APxdAvvnIXgszgt9Ed1PG8/UlcDiM0
	 DID2dwVmGGhkxXvuHoEzFPvc3TmqV4UHOKCbA+zwdIAaMEzWVaC0VAChAyLXC2wUtUGN+
	 FgKrCPhYRlA6sVNNBi4bd900qBskD9xYKpbReF523sziAwvs9RGRU+FhEl4BNtsNk0ajN
	 36P1um/KABxnEbnamYts0N4gxymrERZeXds5c8sSUdBmFo/TfBfsBJrtw8qrI+AJ0bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347052;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qwkDfUXM9UiBOCAvZAzPWUE85Z9ve7VvlWTHsdUAfZ4=;
	b=XlkW/mPruy6kHdLoMZFXXODLRr7v6giDd71otwn3jx3JfVsBfipAvwHrP02vvfBMWUxZ
	 HHvOol4uq6cAPjPtpwRa7wkfKgXEonXFkdHvDgaRk7qyeHp3UDOwt41eQNZQGfw4gcbbJ
	 0n5X4LBlXEG95ih1i38tKM7v0sSIiyrbRogbDAFmBkmy6WMLBNhJZDFNROpUYzL7tvi6f
	 rGcyu0bZ9tOlZD18/LfCZiwUPWY0XDV7+ML6aMtyo/TLE0OjPvwDcfzBoi3dqF7T2vLSb
	 YkVokdnNGtt4Foz7dI8F5umqam4CGwpb2R+akiPLpfMsUVLYJayHZxOCbQrq8ZFncUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZNWvNJbh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C5E606A331
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZNWvNJbh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16AC1F00936;
	Tue, 15 Dec 2026 15:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347052;
	bh=qwkDfUXM9UiBOCAvZAzPWUE85Z9ve7VvlWTHsdUAfZ4=;
	h=Subject:To:Cc:From:Date;
	b=ZNWvNJbhvulDcOXDUyWozsAajIMiOODbqZj/Mj6WyS6/h+63juvCMKsMxSEWa1KV2
	 Xg9y2t+Lsf2SWbB1CSYs593UH3bb75/OSs5WJFSeoIkvzBPiqQbIZspMyhJ8uUOkJn
	 +bhkrlC/YekKmZNPm63mBymmCdlCh/ZcWlp3CF2E=
Subject: FAILED: patch "[PATCH] drm/i915/bios: Add quirk to allow eDP joiner on ASUS ROG" failed to apply to 7.3-stable tree
To: ankit.k.nautiyal@intel.com,jani.nikula@linux.intel.com,joonas.lahtinen@linux.intel.com,stable@vger.kernel.org,suraj.kandpal@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:55:14 +0100
Message-ID: <2026121514-protegee-luckiness-76b8@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 202103f76df364623ef3f64303f4ed070d41476b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121514-protegee-luckiness-76b8@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 202103f76df364623ef3f64303f4ed070d41476b Mon Sep 17 00:00:00 2001
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Date: Fri, 13 Nov 2026 17:41:06 +0530
Subject: [PATCH] drm/i915/bios: Add quirk to allow eDP joiner on ASUS ROG
 Strix SCAR 18

On Arrow Lake, VBT defaults the eDP pipe joiner enable bit to
disabled, and commit 650471948e49 ("drm/i915/dp: Avoid joiner for
eDP if not enabled in VBT") made the driver honor that default.

On the ASUS ROG Strix SCAR 18 (G835LXG), the bit in VBT is left to
the platform default instead of enabling it, even though the
3840x2400@240Hz panel requires the joiner to reach its native
mode. As a result the mode is pruned and the panel is limited to
120Hz.

Since the VBT bit cannot be relied upon globally for ARL (it is
needed to block the joiner on at least one other machine), add a
machine-specific quirk, to bypass the VBT restriction and allow the
joiner on this machine.

v2: set panel->vbt.edp.pipe_joiner_enable directly in intel_bios.c
(Jani)

Fixes: 650471948e49 ("drm/i915/dp: Avoid joiner for eDP if not enabled in VBT")
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: <stable@vger.kernel.org> # v7.1+
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/16854
Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Link: https://patch.msgid.link/20261113121106.3241899-1-ankit.k.nautiyal@intel.com
(cherry picked from commit 6d00cec4c9becea6540f75820bc0837d14ea7611)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>

diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
index 7b6a6f8c3cf1..b77d1599482a 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -41,6 +41,7 @@
 #include "intel_display_types.h"
 #include "intel_display_utils.h"
 #include "intel_gmbus.h"
+#include "intel_quirks.h"
 #include "intel_rom.h"
 #include "intel_vdsc.h"
 
@@ -1575,6 +1576,10 @@ parse_edp(struct intel_display *display,
 	if (display->vbt.version >= 261)
 		panel->vbt.edp.pipe_joiner_enable =
 			panel_bool(edp->pipe_joiner_enable, panel_type);
+
+	/* Some machines need the joiner regardless of what VBT says */
+	if (intel_has_quirk(display, QUIRK_ALLOW_EDP_JOINER))
+		panel->vbt.edp.pipe_joiner_enable = true;
 }
 
 static void
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
index e3303d5146e8..ec3a79c87e73 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -108,6 +108,16 @@ static void quirk_enable_dpcd_backlight(struct intel_dp *intel_dp)
 	drm_info(display->drm, "Applying Enable DPCD Backlight quirk\n");
 }
 
+/*
+ * VBT on some machines defaults the eDP pipe joiner to disabled even though
+ * the panel requires it to achieve its native mode, so allow it regardless.
+ */
+static void quirk_allow_edp_joiner(struct intel_display *display)
+{
+	intel_set_quirk(display, QUIRK_ALLOW_EDP_JOINER);
+	drm_info(display->drm, "Applying allow eDP joiner quirk\n");
+}
+
 struct intel_quirk {
 	int device;
 	int subsystem_vendor;
@@ -271,6 +281,9 @@ static struct intel_quirk intel_quirks[] = {
 	/* Xiaomi Book Pro 14 2026 */
 	{ 0xb081, 0x1d72, 0x2424, quirk_disable_psr2 },
 	{ 0xb080, 0x1d72, 0x2424, quirk_disable_psr2 },
+
+	/* ASUS ROG Strix SCAR 18 G835LXG */
+	{ 0x7d67, 0x1043, 0x3b29, quirk_allow_edp_joiner },
 };
 
 static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/drm/i915/display/intel_quirks.h
index 4996419ae76b..c64d0fc39905 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.h
+++ b/drivers/gpu/drm/i915/display/intel_quirks.h
@@ -24,6 +24,7 @@ enum intel_quirk_id {
 	QUIRK_DISABLE_EDP_PANEL_REPLAY,
 	QUIRK_DISABLE_PSR2,
 	QUIRK_ENABLE_DPCD_BACKLIGHT,
+	QUIRK_ALLOW_EDP_JOINER,
 };
 
 void intel_init_quirks(struct intel_display *display);

