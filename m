Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347044;
	b=xab++rL70NiPBWITsleN5Efh/OKA6TVMHkZ3/UFp9i5b+haNHUt6ZHCPtq/Kd11D84u8
	 GX/ouvKKOY4ZsZW/V0KOk7kCQTNbSgFfduvoD2WdqV8vdxjTUtJiO2M7jcAlFHbfsnto1
	 cH6JJS4XPdfj1cLR50o4gAo4JRngAFAn5uUGlag6ZX9KvQm3vlcFMFm9Hxq/CI5VICXLB
	 9qum6Ljha8REeW1BKTVTFvpCyu7q8ReoCObag+ART7sW6H/9u1F2EXmGXZx53TkPvGVdu
	 NjAwMwWzCeHT20tF1ykk3uU1dWGdBgSqOs/c7zX9cI6xkopgr9K2+ymWKPGNsJQJSuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347044;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bG842dd26/BtjZrq2EU4y+SQ17YgnsoGHT7mqlEsMac=;
	b=4GixVKtBR7dt/S3Z668OxMOUqZ5Wc0TqzDF+TvuD/CF+/CE2PyKiqH2aaQ/9A5PlboHG
	 sPehH1b+9+hlXNRNlHzDMdGI4d5yNrJ61VeAPRlP7Mh0hEH9uDY9YACo/JlJUU1nBQeWB
	 MPMyyzCoVo852QmYz4WVsYrPqgbxAG5cnAVDEWZ3Sm748WWn7/swIe466gYr41gzj7bxQ
	 do845sQfJyjiL/KwefwFxgZK9+ZobDRiGM6EvpFMwFuayEprAag9DlRqQaGN7yKTuXWG7
	 jNsaWRd8i6tIScGTu4BucCTOcGu8os3aFOii8GuAaURHyQyFegjdfwLlpkhImOzXfcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=023OWpRV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF06606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=023OWpRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480E11F00936;
	Tue, 15 Dec 2026 15:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347043;
	bh=bG842dd26/BtjZrq2EU4y+SQ17YgnsoGHT7mqlEsMac=;
	h=Subject:To:Cc:From:Date;
	b=023OWpRV0h1AX3ckzKV0Yk7LfMGYuff8QswsOffhSqDfQOWC8ibC4pmFMUMUdEuIF
	 0N9ckGMqJo9oTFEz3DAYMARL60503Aa3bajbmK4/OcNav93rII07jU5+hu3vzu+s/t
	 TPR2MAwa4A5D9HFCOfFtHmKysERuQjN4HWb22DzI=
Subject: FAILED: patch "[PATCH] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings" failed to apply to 6.1-stable tree
To: aiyengar1990@gmail.com,jani.nikula@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:54:07 +0100
Message-ID: <2026121507-unexposed-embellish-11fb@gregkh>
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
git cherry-pick -x 8de994c733c0674466056c8aa8530143ea0e5a96
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121507-unexposed-embellish-11fb@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8de994c733c0674466056c8aa8530143ea0e5a96 Mon Sep 17 00:00:00 2001
From: Arun Iyengar <aiyengar1990@gmail.com>
Date: Wed, 2 Dec 2026 10:15:05 +0000
Subject: [PATCH] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings
 preferred

In a DisplayID Type VII timing data block of revision 2 or later, bit 7
of the timing options means YCbCr 4:2:0 support, not preferred timing.
Only treat it as preferred in Type I and older Type VII blocks.

Fixes: 80ecb5d7c0f2 ("drm/edid: Support type 7 timings")
Cc: stable@vger.kernel.org # v5.18+
Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Link: https://patch.msgid.link/20261202-displayid-t7-y420-v2-1-de5f730655d2@gmail.com
Signed-off-by: Jani Nikula <jani.nikula@intel.com>

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b8f882a17c8f..93e7b1fb8e46 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -7053,7 +7053,7 @@ static void update_display_info(struct drm_connector *connector,
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
 							    const struct displayid_detailed_timings_1 *timings,
-							    bool type_7)
+							    bool type_7, int block_rev)
 {
 	struct drm_display_mode *mode;
 	unsigned int pixel_clock = (timings->pixel_clock[0] |
@@ -7091,7 +7091,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
 	mode->type = DRM_MODE_TYPE_DRIVER;
 
-	if (timings->flags & 0x80)
+	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
+	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))
 		mode->type |= DRM_MODE_TYPE_PREFERRED;
 	drm_mode_set_name(mode);
 
@@ -7115,7 +7116,8 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 	for (i = 0; i < num_timings; i++) {
 		struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
-		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
+		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
+						      block->rev & 0x7);
 		if (!newmode)
 			continue;
 

