Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797886578;
	b=vlYZPIAU6yezqFct9GxWJmOqOgED085bLU7wqmgBn+WFJ540C3VcZbEJYl7FpLdnk0mV
	 OdFyfkF5heHnjP+kiUs6pg2S/OH3ZrGm4ItgU+OxOGq58W2XvWzzOR69jlX2VOWEKz5Kx
	 eRJgiLNSItgfJCKvDMpPLXa1If1TroBx9e5+bXCChGC4PYaYFem43X9J3Jn3eex2BNVF+
	 r8i8dhu1R8dkLJRULcvGzaeWypQ4+t4ebS8Fek6eMVxNfrb7MS0ydKSsYpW/+1V9mVBGC
	 Bp6Bsi8Hg2OpUH4R/SLBBIlNNLP4DBFJbw8rFigmnDuAvtJgvyOI6K45YFcUgo8S7oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886578;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o3ys6dvnM+I4IOaeoYOZiPGh3iCcY3jv3NJed4Hgtns=;
	b=E0pvTcZPRMJHXx+M5AU390WZ8Gm6cFCZf6T3xKObz0HryoxpdHKjEXy+MT4uENplSYMX
	 CZAA7ueRuP/BlnmTFDO5wG6zQ3Nw2o4XQv0mrLLyokasv1toFNlkUdUlx62vkxCgnV3iX
	 ZyvSQoEuS7PAfPymTNG2DABG72VYANQgC5Ok7adwr4W9vJl80BpzhBMAeWMW3OWVhjFBv
	 pQkir2nK3pE+787OpavBzHqzqnvTNILsQkg656HJ3y2sGdpB2eetbculHXGAe53SumZZ9
	 i/RAax5OPUkqwPtwg4PZWYZkr58QQ0pLDU6Ln/DQ1h4eVAeCl4p0+tIRMjp9mv7Mqzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScR8Qt4R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A603F606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 20:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScR8Qt4R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797886578;
	b=YE3Xa8/QG6WvufZFKrX5Kp4Kzpugvj4oNnlj1OpMBYPLQKgjRlGRNE4sQqxzPMroARK4
	 eKP9XWRRAvBJmSduJZWBkW0m0ghAjwkWDuNu4kS5CLm7Sxe2NwMRIaENvKvKncc8kTYfV
	 l4FHBwvltECCsJmx9Ygq2W99mmQLLCg34UxH+s4qqnBE5Zj1DWJ/LaGPfaTk/mcTCwU+K
	 JaM2MOtLFDB5qWEhSqCwWokF3qrZ0R9OyIy9Kkmx+m/lqWZYFKQFizr5ivd6fRRl4EIAU
	 hZXLPK0XFjCpDu/AtHNM8rmVkP8blpSKqV7sK0oYotMGAPKvG4ArJD3Q8wZ9qU4B+xg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797886578;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o3ys6dvnM+I4IOaeoYOZiPGh3iCcY3jv3NJed4Hgtns=;
	b=tZGuy6U6jrNBDOI13SyfNFHhZfbsbDRv2Hlc0pzvsthJcYf229btHtncJ35ncS+I5IQJ
	 w7lrHucDPdbJX1xPtd2XePImRYxeoCCRV9VDytwbjckdL9QyBJId0ToJwLxHy/S58Lrho
	 OPWjqGUFE5w+Qq144WKljUEuHCFJMlxhOJBNvXYGONHiXhKuNr4DS11MiduL0CYj04wxF
	 ua0LvgtFINwb38rIJNkLp7T32HMcOQ/fyjQbTw3ycblTUeznHFmoFegx7HL2Rjb1gGCOC
	 bv7snDYKtPkjaarKrV2JmYZ1771E7N/Fw98DQxi/X4tG01F51hw1eOyKfHt1Vgpnp/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAAAF1F000D9;
	Mon, 21 Dec 2026 20:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797886578;
	bh=o3ys6dvnM+I4IOaeoYOZiPGh3iCcY3jv3NJed4Hgtns=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ScR8Qt4RbSnUNtiujbiKQBKmnEArlzPDbPyFB22Qv+iozVjzearEFgp3xc4TFLc89
	 8GmLsURV7Abq0Nu2Ys4/Z/VoJ3KayZna3aEgPC8UC8h/JHgH88scsqekSy9XevsLKL
	 2tgFrRRb8rlB+J+voaSffPIzU9vehuFZKS/xOUq9jMyVOLResx1GlEK/iIXTGh5rFV
	 ZaAHLWreDA3kUZnSSOBivtFOBmXK5GcJcZ9/9WP6i/i189I+uatuycMoxeU43XC+Vp
	 pT2mbshSMivQ/RjTk1nOUuQAsM5IcBquehNJ21m4pJLWzJPPLxS5MSi6znCDYItUUK
	 UOaCb47FoXyhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CDF456460;
	Mon, 21 Dec 2026 20:56:17 +0000 (UTC)
From: Ani Aggarwal via B4 Relay <devnull+antiani100.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 12:56:16 -0800
Subject: [PATCH v3] drm/i915/psr: Add quirk to override PSR setup time on
 Dell XPS 15 9520
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-xps9520-psr-setup-time-v3-1-7e9a47e21eb1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwW6DMBBEfyXyuZvYS4DQU/+j6sGYDWwVDPI6i
 Cri32snqppLjjOaeXo3JRSYRL3vbirQwsKTT6F42yk3WN8TcJeyQo2VMXiEdZamRA2zBBCK1xk
 ijwQOj11RGnRnbFU6z4HOvN7Bn1+PLNf2m1zMtLxorRC0wXo35GoK3LM/dGEE9pEu4GmNeTewx
 Cn83A0Xk3l/MvUrmcWAgapBZ+pT2RTafPSj5cveTaPKMgv+YzDdX2EwYXRT2aqzp1pj/YzZtu0
 XAr+s8z0BAAA=
X-Change-ID: 20261124-xps9520-psr-setup-time-c24d3512cf2b
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>, 
 =?utf-8?q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, stable@vger.kernel.org, 
 Ani Aggarwal <antiani100@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797886576; l=5645;
 i=antiani100@gmail.com; s=20261125; h=from:subject:message-id;
 bh=afwQqjIT1t+vcYvjH7YMNo8/ADCjs5LYPklYwn1TIWE=;
 b=tOOG1h6/jDmlNjM3Dx6FO2nLVQhHFw6QcYdsG8tA/6so3hq+lvvfe7ieDzo3H7x2G8OaDrYsW
 yON4LcXcDo2D+R4K80FbYy8Vt0xr9Wgf7yLoJ81M34wS6dyTmJKKmo/
X-Developer-Key: i=antiani100@gmail.com; a=ed25519;
 pk=lKco5sHiv9Mkqd7wU58OKQWw9dm6Hv4Pe7jGlp3eSsw=
X-Endpoint-Received: by B4 Relay for antiani100@gmail.com/20261125 with
 auth_id=1668
X-Original-From: Ani Aggarwal <antiani100@gmail.com>
Reply-To: antiani100@gmail.com
Content-Transfer-Encoding: 7bit

From: Ani Aggarwal <antiani100@gmail.com>

The Samsung OLED panel (EDID SDC 0x414d, sink OUI ba:41:59) in the
Dell XPS 15 9520 reports a PSR setup time of 330 us: DPCD 0x071 bits
3:1 are 000b, the default encoding. Its only mode, 3456x2160@60 with a
528.19 MHz pixel clock, htotal 4016 and vtotal 2192, has a 32 line
vertical blank of about 243 us. intel_psr_entry_setup_frames()
therefore rejects PSR on this ADL-P machine:

  PSR condition failed: PSR setup time (330 us) too long

so the panel never gets PSR, DC5/DC6 are never entered and the package
does not go below PC3 with the panel on.

Intel's Windows driver overrides the PSR1 setup time for this panel to
220 us. Its registry key on this machine (driver 32.0.101.6881, INF
section iADLPD_w11_DS, matched on PCI\VEN_8086&DEV_46A6&SUBSYS_0B191028)
contains

  "Psr1SetupTime_4C834D41000000000000"=dword:00000002

where 4C834D41 is the panel's EDID manufacturer and product ID (SDC
0x414d) and the value 2 means 220 us. The other panel choice for the
XPS 15 9520 (SHP 0x1516) did not have this entry.

Add a DPCD quirk for this machine and panel that does the same. 220 us
is 29 lines in this mode, which fits the vblank, so PSR1 gets enabled.
The sink enters self refresh on a static screen, no PSR aux or sink
errors were seen, and idle package C-state residency moves from PC2/PC3
to PC6 and PC8.

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17943
Cc: stable@vger.kernel.org
Signed-off-by: Ani Aggarwal <antiani100@gmail.com>
---
Tested with v3 backported to 6.18.64 on the XPS 15 9520: the quirk
applies, PSR1 is enabled and the sink stays in SRDENT on a still
screen. Two 60 s idle runs on battery spent about 20 % in PC6 and
52-55 % in PC8, with no PSR, aux or underrun errors in the log. v1,
which skipped the setup time check instead, was my daily kernel from
Nov 24 with no display problems. Build-tested with W=1 on
drm-intel-next for i915 and xe.
---
Changes in v3:
- Override the setup time to 220 us, as the Windows driver does,
  instead of skipping the setup time check (Jouni)
- Drop the display version check (Jouni)
- Rename the quirk to QUIRK_PSR_SETUP_TIME_220US and reword the
  commit message to match the code
- Link to v2: https://patch.msgid.link/20261220-xps9520-psr-setup-time-v2-1-096a6da87027@gmail.com

Changes in v2:
- Keep only the quirk check in intel_psr.c; move the display version
  check and its comment into quirk_ignore_psr_setup_time() (Jani)
- Note in the commit message and a code comment that Intel's Windows
  driver also overrides the PSR1 setup time for this panel (Jouni)
- Rebase on drm-intel-next
- Link to v1: https://patch.msgid.link/20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com
---
 drivers/gpu/drm/i915/display/intel_psr.c    |  3 +++
 drivers/gpu/drm/i915/display/intel_quirks.c | 20 ++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_quirks.h |  1 +
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 6c68d63a2..f42baad13 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -1340,6 +1340,9 @@ static int intel_psr_entry_setup_frames(struct intel_dp *intel_dp,
 	int psr_setup_time = drm_dp_psr_setup_time(connector->dp.psr_caps.dpcd);
 	int entry_setup_frames = 0;
 
+	if (intel_has_dpcd_quirk(intel_dp, QUIRK_PSR_SETUP_TIME_220US))
+		psr_setup_time = 220;
+
 	if (psr_setup_time < 0) {
 		drm_dbg_kms(display->drm,
 			    "PSR condition failed: Invalid PSR setup time (0x%02x)\n",
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
index ec3a79c87..039268a4f 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -94,6 +94,14 @@ static void quirk_disable_edp_panel_replay(struct intel_dp *intel_dp)
 	drm_info(display->drm, "Applying disable Panel Replay quirk\n");
 }
 
+static void quirk_psr_setup_time_220us(struct intel_dp *intel_dp)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	intel_set_dpcd_quirk(intel_dp, QUIRK_PSR_SETUP_TIME_220US);
+	drm_info(display->drm, "Applying 220 us PSR setup time quirk\n");
+}
+
 static void quirk_disable_psr2(struct intel_display *display)
 {
 	intel_set_quirk(display, QUIRK_DISABLE_PSR2);
@@ -303,6 +311,18 @@ static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {
 		.sink_oui = SINK_OUI(0x00, 0x22, 0xb9),
 		.hook = quirk_disable_edp_panel_replay,
 	},
+	/*
+	 * Dell XPS 15 9520 with the 3.5K OLED panel. The panel reports a PSR
+	 * setup time of 330 us. Intel's Windows driver also overrides it to
+	 * 220 us.
+	 */
+	{
+		.device = 0x46a6,
+		.subsystem_vendor = 0x1028,
+		.subsystem_device = 0x0b19,
+		.sink_oui = SINK_OUI(0xba, 0x41, 0x59),
+		.hook = quirk_psr_setup_time_220us,
+	},
 	/* Dell XPS 16 DA16260 */
 	{
 		.device = DEVICE_ID_ANY,
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/drm/i915/display/intel_quirks.h
index c64d0fc39..85576e218 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.h
+++ b/drivers/gpu/drm/i915/display/intel_quirks.h
@@ -25,6 +25,7 @@ enum intel_quirk_id {
 	QUIRK_DISABLE_PSR2,
 	QUIRK_ENABLE_DPCD_BACKLIGHT,
 	QUIRK_ALLOW_EDP_JOINER,
+	QUIRK_PSR_SETUP_TIME_220US,
 };
 
 void intel_init_quirks(struct intel_display *display);

---
base-commit: cc523b0b9a50a29cdefb23b51a53850df4def4e9
change-id: 20261124-xps9520-psr-setup-time-c24d3512cf2b

Best regards,
--  
Ani Aggarwal <antiani100@gmail.com>


