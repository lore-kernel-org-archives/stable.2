Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345723;
	b=N2hvcuHXxXIZcITwEwyyayBVC23yroaFrUpX4tk8+DNp4nKPwEBbBjY+uONMZK1Tn6w8
	 j9Ofw2wRXi4jFffrVdj7O2NgDonGBN/BayfLlYD5cBSSO//4jjMRtEdKloebToojQ//UX
	 RiPZbWLCCecMMICGNGbLUOs+jHXj5k7hfgD+vurJbDgk1nb8KTt+pFEKi1sKQOX7PgKGo
	 cmoPosaFw48inbgE0D+0xou6A4Vjgp9vB/xSdeMbZH7qEuacj5BajKHd9OAsQdllf+urt
	 j34ZYb8XwvdXu0frUmi6HoUQrhjvnaHd82uD+WVYG8gVQMkv9KVF8vbWk1LEBFx4VSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345723;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AATljU882hw+s0aIVafB/FfdSKjJ/Zu/sODf+ElnW6k=;
	b=eoUwvGecHEtLXbJpTlIawKVjCOan0PI/PmvUbcRXtwDti/3CznQkX0ZZj9Ri/+YhqJoq
	 oYL4v9eNixTE7ehbNjxqa5JprnW/QIhJzM7BdOFZeiQfZoML5SMcDTim8zqK/mpV3ZpIU
	 Tgf9qns3fXVrGf/twvvjd7K9upfCAMcpiuceGBk1yNZhK1h2vjA0h7TbiPXI9Xud0mt6o
	 00K+YZW6WDl//XnoCmEmpcgqW1jdICeUfCDsHz+pzz0CP0XteU8AwPIUxz+xuu2gBsjBq
	 YI6CgokJ0e4ecW29nFKXTB4MGY6cu6BdjtVkZ8Rp9o4wAevTflPZDYF3vFBt1/XBlcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YNvoV8GW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7565B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YNvoV8GW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9DB01F00936;
	Tue, 15 Dec 2026 14:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797345723;
	bh=AATljU882hw+s0aIVafB/FfdSKjJ/Zu/sODf+ElnW6k=;
	h=Subject:To:Cc:From:Date;
	b=YNvoV8GWkm7mwFb+wYNJKL6XmNS0PccCroy2oB9xheOvN9ix6sPP5P5UBeHPVZXWC
	 cavF4ePXShwSC8nA7Rxvm08ncTb2IibNJocnMxQzf+QjLpwLqDCuyYgtXMkrRnAroX
	 0rA0r3De1chp38l/Pp5lDIlkm80OxEh3+uTTL0oA=
Subject: FAILED: patch "[PATCH] drm/amd/display: Fix DCE crossbar for RGBA8888 surface format" failed to apply to 6.12-stable tree
To: harry.wentland@amd.com,Wayne.Lin@amd.com,alexander.deucher@amd.com,daniel.wheeler@amd.com,nicholas.kazlauskas@amd.com,pinglei.lin@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:40:15 +0100
Message-ID: <2026121515-macaw-sitter-25c4@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 3024a6cb596a5ee5303d8516af8a13260b4a412a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121515-macaw-sitter-25c4@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3024a6cb596a5ee5303d8516af8a13260b4a412a Mon Sep 17 00:00:00 2001
From: Harry Wentland <harry.wentland@amd.com>
Date: Fri, 13 Nov 2026 10:42:30 -0500
Subject: [PATCH] drm/amd/display: Fix DCE crossbar for RGBA8888 surface format

[why]
DCE unpacks all 32bpp graphics formats as ARGB and has no native
alpha-in-LSB encoding. Channel reordering is done only through the
GRPH_SWAP_CNTL crossbar, which programmed just the red and blue
selects. RGBA8888 was therefore scanned out with alpha in the MSB.

[how]
- Program all four GRPH_SWAP_CNTL crossbar selects (red, green, blue,
  alpha) in program_grph_pixel_format().
- Keep the existing R/B swap for ABGR formats.
- Add RGBA8888 with the mapping R<-A, G<-R, B<-G, A<-B.
- Add the GRPH_GREEN_CROSSBAR and GRPH_ALPHA_CROSSBAR fields to the
  DCP register mask and field lists.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5339
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Wayne Lin <Wayne.Lin@amd.com>
Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Signed-off-by: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit e7ea5fde5017045794a3c91ccc7514605adb2a4a)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
index 08cde29a4a7a..4f1b8b2750d9 100644
--- a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
+++ b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
@@ -558,25 +558,40 @@ static void program_grph_pixel_format(
 	struct dce_mem_input *dce_mi,
 	enum surface_pixel_format format)
 {
-	uint32_t red_xbar = 0, blue_xbar = 0; /* no swap */
+	/* Crossbar per output channel: 0 R, 1 G, 2 B, 3 A source (see
+	 * DCP_GRPH_*_CROSSBAR in the enum headers). DCE unpacks all 32bpp
+	 * as ARGB, so alpha-in-LSB layouts are reordered via the crossbar.
+	 */
+	uint32_t red_xbar = 0, green_xbar = 0, blue_xbar = 0, alpha_xbar = 0;
 	uint32_t grph_depth = 0, grph_format = 0;
 	uint32_t sign = 0, floating = 0;
 
-	if (format == SURFACE_PIXEL_FORMAT_GRPH_ABGR8888 ||
-			/*todo: doesn't look like we handle BGRA here,
-			 *  should problem swap endian*/
-		format == SURFACE_PIXEL_FORMAT_GRPH_ABGR2101010 ||
-		format == SURFACE_PIXEL_FORMAT_GRPH_ABGR2101010_XR_BIAS ||
-		format == SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616 ||
-		format == SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F) {
-		/* ABGR formats */
-		red_xbar = 2;
-		blue_xbar = 2;
+	switch (format) {
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR8888:
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR2101010:
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR2101010_XR_BIAS:
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
+	case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
+		/* ABGR: swap R and B */
+		red_xbar = 2;  /* R from B */
+		blue_xbar = 2; /* B from R */
+		break;
+	case SURFACE_PIXEL_FORMAT_GRPH_RGBA8888:
+		/* rotate ARGB -> RGBA */
+		red_xbar = 3;   /* R from A */
+		green_xbar = 3; /* G from R */
+		blue_xbar = 3;  /* B from G */
+		alpha_xbar = 3; /* A from B */
+		break;
+	default:
+		break;
 	}
 
-	REG_SET_2(GRPH_SWAP_CNTL, 0,
+	REG_SET_4(GRPH_SWAP_CNTL, 0,
 			GRPH_RED_CROSSBAR, red_xbar,
-			GRPH_BLUE_CROSSBAR, blue_xbar);
+			GRPH_GREEN_CROSSBAR, green_xbar,
+			GRPH_BLUE_CROSSBAR, blue_xbar,
+			GRPH_ALPHA_CROSSBAR, alpha_xbar);
 
 	switch (format) {
 	case SURFACE_PIXEL_FORMAT_GRPH_PALETA_256_COLORS:
diff --git a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.h b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.h
index e34e445a4013..a593842ee879 100644
--- a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.h
+++ b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.h
@@ -189,7 +189,9 @@ struct dce_mem_input_registers {
 	SFB(blk, GRPH_PITCH, GRPH_PITCH, mask_sh),\
 	SFB(blk, HW_ROTATION, GRPH_ROTATION_ANGLE, mask_sh),\
 	SFB(blk, GRPH_SWAP_CNTL, GRPH_RED_CROSSBAR, mask_sh),\
+	SFB(blk, GRPH_SWAP_CNTL, GRPH_GREEN_CROSSBAR, mask_sh),\
 	SFB(blk, GRPH_SWAP_CNTL, GRPH_BLUE_CROSSBAR, mask_sh),\
+	SFB(blk, GRPH_SWAP_CNTL, GRPH_ALPHA_CROSSBAR, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_SELECT, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_R_SIGN, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_G_SIGN, mask_sh),\
@@ -213,7 +215,9 @@ struct dce_mem_input_registers {
 	SFB(blk, GRPH_Y_END, GRPH_Y_END, mask_sh),\
 	SFB(blk, GRPH_PITCH, GRPH_PITCH, mask_sh),\
 	SFB(blk, GRPH_SWAP_CNTL, GRPH_RED_CROSSBAR, mask_sh),\
+	SFB(blk, GRPH_SWAP_CNTL, GRPH_GREEN_CROSSBAR, mask_sh),\
 	SFB(blk, GRPH_SWAP_CNTL, GRPH_BLUE_CROSSBAR, mask_sh),\
+	SFB(blk, GRPH_SWAP_CNTL, GRPH_ALPHA_CROSSBAR, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_SELECT, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_R_SIGN, mask_sh),\
 	SFB(blk, PRESCALE_GRPH_CONTROL, GRPH_PRESCALE_G_SIGN, mask_sh),\
@@ -344,7 +348,9 @@ struct dce_mem_input_registers {
 	type GRPH_PITCH; \
 	type GRPH_ROTATION_ANGLE; \
 	type GRPH_RED_CROSSBAR; \
+	type GRPH_GREEN_CROSSBAR; \
 	type GRPH_BLUE_CROSSBAR; \
+	type GRPH_ALPHA_CROSSBAR; \
 	type GRPH_PRESCALE_SELECT; \
 	type GRPH_PRESCALE_R_SIGN; \
 	type GRPH_PRESCALE_G_SIGN; \

