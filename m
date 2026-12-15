Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378823;
	b=To7s/rKMN+GTpd5zIlw3mRHNWuvLLPOV2+WvA4lTuSzco1a8I9BEBkGwyBYQT2D/lzsM
	 TFfuGr6j5GK2SnWA/gKQlR5vG6rbKk5TFDkeSBm+mbIaK8m0LZ1/lazNr0uEPMjh4NOsd
	 iv4/r9wFS/LGqrE5aiDz/oSC8e7wtBbMjJQ/z6GfqOVMdOCWGhJUwmcFmaIGf4wzXebRU
	 gK452AUwmbnePyFBzfOXoQKm0NrxEz83bukWtxNSpSutXtgQ44bAnO70ndmru1dTTwnEz
	 nL1Hyoi7OfzIUYYiE1QAPlfvZm9BHEY298YLJIkMOmzSsVkNVST1s6zTdfVrCIkORGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V3oCetmbNYtcFgAgn0gBnc+ZoXENLfdKg5uFuEX6Xkg=;
	b=GBz3QB+6vRmy/F9IhkbfSxedCQ6nZVIgn2z/J64BhCrXnDYKIKQ+tqlXYuTg1H6iGYK2
	 DKx/QiMfGqNUOVHRhPTjKfxlvf6F4Mihpm/laxr9IaQQ9SIFzGbBY5EzUKEGV6wc1aftb
	 iNx8GWvwLbUtOGit0g3XQHKeCnbhd+UQKaDgXQDeS21tP+/eC8AI+l6l9VE/+jAum8VpD
	 m98sdBt5XxAEBknGB+jQsye2lvcCHzlGuiMYdXFlWQsTVvcUEZ6+70wdoTwn00W5+d36l
	 a9Gt3+mFuZ59Wa8ZfiLFTwvsOlWor6EhWWYGzt3Q1IkrSBayLqlSUGVdi6m8GQzq9CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSl08H5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E734606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSl08H5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0681F00936;
	Tue, 15 Dec 2026 23:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378823;
	bh=V3oCetmbNYtcFgAgn0gBnc+ZoXENLfdKg5uFuEX6Xkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RSl08H5h5u4vBS4vBrEWyTUhmPH8j+NTTbioLQ6Zqf7lZl2TkGc1107RPyimGxks5
	 yRKab7rBzG33LlE1nWCyvyT2ZcVUP8H856RZV8y1u2cf8mNNomNnybfjLjiQjowuxr
	 snx5x1MrQndjguPDYSqak0bYPlkG1y1Lx3h5QeHviyNQEUiFSCbb/lI6bvL53cutp/
	 YvwDYZ1v6xe1N1bQAoTQlbpVnqEWxrDDClNVSt1SMyOjaOEVmILM9J29dY2FY8jdW2
	 oi6NvYVe/HxsT1ApKkl9b0/989nE9wSJNTGSJROf3G31jUP33tmW9Ahoh5XUebAJLB
	 6ybCEAbkjj2MQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] drm/i915/bios: Add quirk to allow eDP joiner on ASUS ROG Strix SCAR 18
Date: Tue, 15 Dec 2026 18:53:41 -0500
Message-ID: <20261215235328.405412-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121514-protegee-luckiness-76b8@gregkh>
References: <2026121514-protegee-luckiness-76b8@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

[ Upstream commit 202103f76df364623ef3f64303f4ed070d41476b ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_bios.c   |  5 +++++
 drivers/gpu/drm/i915/display/intel_quirks.c | 13 +++++++++++++
 drivers/gpu/drm/i915/display/intel_quirks.h |  1 +
 3 files changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
index 97cbae2e547e2..3bfdcf5df6a03 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -40,6 +40,7 @@
 #include "intel_display_types.h"
 #include "intel_display_utils.h"
 #include "intel_gmbus.h"
+#include "intel_quirks.h"
 #include "intel_rom.h"
 #include "intel_vdsc.h"
 
@@ -1570,6 +1571,10 @@ parse_edp(struct intel_display *display,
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
index e3303d5146e89..ec3a79c87e73d 100644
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
index 4996419ae76bd..c64d0fc39905e 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.h
+++ b/drivers/gpu/drm/i915/display/intel_quirks.h
@@ -24,6 +24,7 @@ enum intel_quirk_id {
 	QUIRK_DISABLE_EDP_PANEL_REPLAY,
 	QUIRK_DISABLE_PSR2,
 	QUIRK_ENABLE_DPCD_BACKLIGHT,
+	QUIRK_ALLOW_EDP_JOINER,
 };
 
 void intel_init_quirks(struct intel_display *display);
-- 
2.53.0

