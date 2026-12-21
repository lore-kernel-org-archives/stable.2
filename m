Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839046;
	b=4ewBnxLcD2EAZS7AgPEi5EH8T+as2Hlgj4RDplc9+4O7L3+knN5WQPU1+0ubnQZf2j63
	 npX6n8Umsj3ohJQpHsg38VNvA6wfY5CL7cdTjDIHGPm03nEWbrdLyjHwPx3s0I2ShAiI0
	 tUvYuaf8mfqMKwuOKw/Fgh2DUwNHGTHhJMKDwRaCzXR43eu3XmVLWQsntzCdpkKcYBqAi
	 59rga7L5LcAEiLHdeClopCT41xYNyjJ4ZO7H8jg6RToWTNx+HbLe+3oKHyEN0A51wSADX
	 7h84hzxTfdjIXpjWOhX8zAsM3hrW4HyWL+I4IAyV2XTjqmoWw0Kwak5MibJPUx88oxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839046;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CD80sf64M2MzfWNXCrVveGOI7uoAxMRECQAv8Hqxahw=;
	b=MnnsK7xWU0klKie4BKZDQI+t/0gQUc/7fX40JUOs3/sGa5eWbJC5kvrXr8NO1PY+zM8M
	 E0503QkywRD0FSG1P0NZscdWWqo/bR5fJ0tqmvPmypCFuKlu8ks1dQJJ56ibd5Wd3KBlr
	 MmyJ3L08L/XGKTqDrVydvdDF8w0McjrTjhFTD+dMYk0nBwuJRPSLCQaOExjxFJeCCZ0YI
	 h8/NdHT+OnxAsgEYXJuHBHr5Q2qYqEnTqad2GJ5S97tUN9avWWVbaJdxSdotZ/A93Bvq0
	 NorNvbV3r44LHgCIo4XYy3751AcsP+DK4Zk6/3LERM/e9WcYK0BYhC7UX8HOiSTUvMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5sQyV0o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329B9606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5sQyV0o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839046;
	b=pjo74744ChGKYaQotcfWQzB9d01luUyw6BbxBmwaSGZSoc0Axc/IUH9Pq0526pndr1yM
	 ABLlpYbo60ZvUd0DYCI18uz3IBsFyhIkUr28NzywqY1wp5fMkR60JQ9XInzB13c8xQIeV
	 DLFLQAc+xbiDG+bjIKVAShXDoTKsDqZ/yR42ZSxA10Xd6Nurspfxry9xxwOWnYbUiKtGS
	 wY8l58ey1heUxbSeAuvIp8vFU/Y6kpGGpuDFDiyolS8Ol+wm7bw8XC31M6WAhBOfycGGS
	 njoqzGAnztuOOCh400LdDh2/UhD1uA/6zEH7lVxx2Z0jzLEcBvM8PYvw2ZCtvbPO+GA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839046;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CD80sf64M2MzfWNXCrVveGOI7uoAxMRECQAv8Hqxahw=;
	b=ycVCjsl6MBuJR03DF/bVHWzR1dqb9Hcl+CHox5E7uCtVMkUMUzCAHXR040VVdoY8cZ6l
	 q0gnb1KG8Ji/d/rvcqgFsUUCBsLgS44bvPjs+BxRGWW7+kDuFjgPiPfLj2DtZNWv2923X
	 wxypTC78ZfThkGHApyBUwmH6LrDAkrYdVRuQu/5j0RVjlXPNidFWSR6SYciJF/lQ+4fB7
	 UxFI3GtC6VQPnfZiqjj2iy+UFigUjgJxtx4eKj5Bx27yxBXjsgk+jGWwzXXpu1CVKxTVJ
	 eLTziFCfa/hFfAfRs52WUtc1EHalMrDeonEsKBltol5bdOo4cCP0Ipi5Nw5nirN2WkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 771D81F000D9;
	Mon, 21 Dec 2026 07:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839046;
	bh=CD80sf64M2MzfWNXCrVveGOI7uoAxMRECQAv8Hqxahw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=X5sQyV0ohIpjwmX/RemAHecsm0p9d4lMPjJ3kg0XrYi0Mm0Yo6hf2fO4a3uSLtNNy
	 hp7notu1uW5FRnhR0/sZWhkYhXvud+GiWWT2XLGGqnDJUjcW09n6tkGnHQbCxpG0e4
	 5nAZF79f6jmwYi0NvmCp8tBcRiJwWmXiFMOchU1bVTRD9JUecxcqQ/D3Mgi/hN2FSd
	 N1blu1gB8GEk2fOrBxjhsMKZbgwJMZTFHufGvNjQJBuwevidPIChnqMCiP9YsqyrLs
	 Q/LC+jopY//+YM38mHRKb7R08jscX0sgqTU4kyeLMxOn0NGzRGxGGlh5eEmu0GBjoQ
	 SmZ8W79L7kutQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 03E1655FFC;
	Mon, 21 Dec 2026 07:44:05 +0000 (UTC)
From: Ani Aggarwal via B4 Relay <devnull+antiani100.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 23:43:35 -0800
Subject: [PATCH v2] drm/i915/psr: Add quirk to ignore PSR setup time on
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
Message-Id: <20261220-xps9520-psr-setup-time-v2-1-096a6da87027@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOQQ6CQAxFr2JmbZUpoOLKexgWMFSokYFMB4Ih3
 F0G49Lla35f3qyEHJOo625WjkYW7uwKuN8p0xS2JuBqZYURnrTGBKZeshQj6MWBkB968NwSGEy
 qONVoHliq9bl39OBpE9/zL8tQPsn4YAuLshCC0hXWNOHUOa7ZHivXAltPL7A0+bBrWHzn3lvhq
 IPvF3P+FzNq0HDK0OjzJc3iSN/qtuDXwXStypdl+QDQSTDC9gAAAA==
X-Change-ID: 20261124-xps9520-psr-setup-time-c24d3512cf2b
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>, 
 =?utf-8?q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, stable@vger.kernel.org, 
 Ani Aggarwal <antiani100@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839044; l=5399;
 i=antiani100@gmail.com; s=20261125; h=from:subject:message-id;
 bh=QxrvuSgXHKlu1jhj/GLYn6TwIHZj0KhwVlDQRi3fS7Y=;
 b=9cETPxvjccAzXxKXkyK652obUjclEMfnaqV15AnoGs/Cu86A9HRVyTYw1jeEDUv1F7AC5skRj
 qZUC5V2uNmMB+zs25tE62XfenSbDVmQ6PgUPkw4xcHg0D9ech7px9ML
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
therefore rejects PSR on this display version 13 (ADL-P) platform:

  PSR condition failed: PSR setup time (330 us) too long

so the panel never gets PSR, DC5/DC6 are never entered and the package
does not go below PC3 with the panel on.

Forcing the check to pass (a 220 us setup time, which fits the vblank)
lets PSR1 enable. The sink enters self refresh on a static screen, no
PSR aux or sink errors were seen, and idle package C-state residency
moves from PC2/PC3 to PC6 and PC8.

Intel's Windows driver also overrides the PSR1 setup time for this
panel. Its registry key on this machine (driver 32.0.101.6881, INF
section iADLPD_w11_DS, matched on PCI\VEN_8086&DEV_46A6&SUBSYS_0B191028)
contains

  "Psr1SetupTime_4C834D41000000000000"=dword:00000002

where 4C834D41 is the panel's EDID manufacturer and product ID (SDC
0x414d). The other panel choice for the XPS 15 9520 (SHP 0x1516) did
not have this entry.

Before display version 20 the setup time is only compared with the
vblank length and is not programmed into the hardware, so add a DPCD
quirk for this machine and panel that skips the check.

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17943
Cc: stable@vger.kernel.org
Signed-off-by: Ani Aggarwal <antiani100@gmail.com>
---
I've been running v1 backported to 6.18.64 as my daily kernel since
Nov 24 (about four weeks) with no PSR errors or display problems. v2
only moves the display version check and adds comments; build-tested
with W=1 on drm-intel-next.
---
Changes in v2:
- Keep only the quirk check in intel_psr.c; move the display version
  check and its comment into quirk_ignore_psr_setup_time() (Jani)
- Note in the commit message and a code comment that Intel's Windows
  driver also overrides the PSR1 setup time for this panel (Jouni)
- Rebase on drm-intel-next
- Link to v1: https://patch.msgid.link/20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com
---
 drivers/gpu/drm/i915/display/intel_psr.c    |  3 +++
 drivers/gpu/drm/i915/display/intel_quirks.c | 27 +++++++++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_quirks.h |  1 +
 3 files changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 6c68d63a2..e50b95a5c 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -1347,6 +1347,9 @@ static int intel_psr_entry_setup_frames(struct intel_dp *intel_dp,
 		return -ETIME;
 	}
 
+	if (intel_has_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME))
+		return 0;
+
 	if (intel_usecs_to_scanlines(adjusted_mode, psr_setup_time) >
 	    adjusted_mode->crtc_vtotal - adjusted_mode->crtc_vdisplay - 1) {
 		if (DISPLAY_VER(display) >= 20) {
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
index ec3a79c87..ab02aa2fc 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -94,6 +94,22 @@ static void quirk_disable_edp_panel_replay(struct intel_dp *intel_dp)
 	drm_info(display->drm, "Applying disable Panel Replay quirk\n");
 }
 
+static void quirk_ignore_psr_setup_time(struct intel_dp *intel_dp)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	/*
+	 * Before display version 20 the setup time is only checked against
+	 * the vblank length, not programmed, so the check can be skipped
+	 * for panels that report a setup time they don't need.
+	 */
+	if (DISPLAY_VER(display) >= 20)
+		return;
+
+	intel_set_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME);
+	drm_info(display->drm, "Applying ignore PSR setup time quirk\n");
+}
+
 static void quirk_disable_psr2(struct intel_display *display)
 {
 	intel_set_quirk(display, QUIRK_DISABLE_PSR2);
@@ -303,6 +319,17 @@ static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {
 		.sink_oui = SINK_OUI(0x00, 0x22, 0xb9),
 		.hook = quirk_disable_edp_panel_replay,
 	},
+	/*
+	 * Dell XPS 15 9520 with the 3.5K OLED panel. Intel's Windows driver
+	 * also overrides the PSR1 setup time for this panel.
+	 */
+	{
+		.device = 0x46a6,
+		.subsystem_vendor = 0x1028,
+		.subsystem_device = 0x0b19,
+		.sink_oui = SINK_OUI(0xba, 0x41, 0x59),
+		.hook = quirk_ignore_psr_setup_time,
+	},
 	/* Dell XPS 16 DA16260 */
 	{
 		.device = DEVICE_ID_ANY,
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/drm/i915/display/intel_quirks.h
index c64d0fc39..1d05fd439 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.h
+++ b/drivers/gpu/drm/i915/display/intel_quirks.h
@@ -25,6 +25,7 @@ enum intel_quirk_id {
 	QUIRK_DISABLE_PSR2,
 	QUIRK_ENABLE_DPCD_BACKLIGHT,
 	QUIRK_ALLOW_EDP_JOINER,
+	QUIRK_IGNORE_PSR_SETUP_TIME,
 };
 
 void intel_init_quirks(struct intel_display *display);

---
base-commit: cc523b0b9a50a29cdefb23b51a53850df4def4e9
change-id: 20261124-xps9520-psr-setup-time-c24d3512cf2b

Best regards,
--  
Ani Aggarwal <antiani100@gmail.com>


