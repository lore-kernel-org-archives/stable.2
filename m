Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379228;
	b=GiO6dSegVQPop9lPy7SHnXMTSfqrCeyD4k9uL42nYHwwxvdiFpzBh6qQ60Y0Str/8GEF
	 3oJknJVrNAYHDXXAx+EPSFvs7Gxww2tIRUSthGrAF+EU4oe8ff1DyYU2hzqYh5pw43OK8
	 4hpSbuKh8It1cBwaJh97BRBoQR+yFeK4DnK2H9Qk8Cgl/SwEcQeB7jhnkV4pSaO8Q2VC3
	 bxkusbh67+sAJw6l5gEfWOq1kfz0cPxFwoJ2kP7jFdH/pEiC1GM8QNf6Fpe0neTQcQ5Fy
	 hRzp4Epi0/XlusJyaOxK9B1SnYwCok6i4of+i6CyseJqFF7Zi7eff6ShQ0hEroLlINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uILlr6CJHThvqtpp4lE7MIQq52XEr+xi4vFiUo9DGX8=;
	b=4TGI8lZ8UNcccccMgeOtyOvDXkzXrSENbOjlCfrYAQehuDMtR8iWda4KbjY4OwGJ3Uat
	 cdS3gR6LNrdI7lBODG1hCH6dX5ucYC5M5Z9TE3qjyxfwSqPeLBulT8S/lg8mAlvmSdH4B
	 Q1miJZNZ/8mrMXvBbMLd08gA3M74MoRYES7TfQeuhL4VczvKB1Js74340v9TY+FYtrlYd
	 XzAUaQRm/xvw8rzG6aDJlmieXEevn0Co6gZjC11ibMjgrMCyx2M5dxK1TzqfrBQ8XU06g
	 Mi07gLwwbzQmwkfjYmsUVaiurn4XjIoFzqtCDooBvQJ8FZNccF2HI8s1k1ZcvTOMYLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmLPYQ6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D076B606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmLPYQ6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29991F01562;
	Wed, 16 Dec 2026 00:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379228;
	bh=uILlr6CJHThvqtpp4lE7MIQq52XEr+xi4vFiUo9DGX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AmLPYQ6ixV6eR7pCnZHmnyiIRg+fkOdGcfD2tJlyUFS5ip78dNmnjwDxfm8zzon4F
	 83oPI+l/Wg8iCNCvSZ7jFef8i/o1hVcPHu8Ir5D+1dcrSZXJKO1ZNfeCYcw0kzQ00a
	 1o11TGyHwFgx91kTRiiWwZb042eWhm8vNxGTz04yOFCHQcbt/CSC3sRiqSnB/IJRWk
	 0+Lzz4iwJoMNeic8lex3oHX4WC//dprSF7KVf88MlPEIeccnatMLagwIT+W0LkiUbx
	 XD7ONNl7XKFN9K2aT6JDoVKqXl++RI/HiKHJxq18+sq9ZwLINmMwmTlWQNq3wbzR+S
	 N32cBMmaxQyXQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Arun Iyengar <aiyengar1990@gmail.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred
Date: Tue, 15 Dec 2026 19:00:25 -0500
Message-ID: <20261216000003.464109-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216000003.464109-1-sashal@kernel.org>
References: <2026121507-unexposed-embellish-11fb@gregkh>
 <20261216000003.464109-1-sashal@kernel.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

[ Upstream commit 8de994c733c0674466056c8aa8530143ea0e5a96 ]

In a DisplayID Type VII timing data block of revision 2 or later, bit 7
of the timing options means YCbCr 4:2:0 support, not preferred timing.
Only treat it as preferred in Type I and older Type VII blocks.

Fixes: 80ecb5d7c0f2 ("drm/edid: Support type 7 timings")
Cc: stable@vger.kernel.org # v5.18+
Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Link: https://patch.msgid.link/20261202-displayid-t7-y420-v2-1-de5f730655d2@gmail.com
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/drm_edid.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index 8240de5a0889b..9bb75492e2850 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6312,7 +6312,7 @@ static u32 update_display_info(struct drm_connector *connector,
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
 							    const struct displayid_detailed_timings_1 *timings,
-							    bool type_7)
+							    bool type_7, int block_rev)
 {
 	struct drm_display_mode *mode;
 	unsigned int pixel_clock = (timings->pixel_clock[0] |
@@ -6350,7 +6350,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
 	mode->type = DRM_MODE_TYPE_DRIVER;
 
-	if (timings->flags & 0x80)
+	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
+	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))
 		mode->type |= DRM_MODE_TYPE_PREFERRED;
 	drm_mode_set_name(mode);
 
@@ -6374,7 +6375,8 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 	for (i = 0; i < num_timings; i++) {
 		struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
-		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
+		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
+						      block->rev & 0x7);
 		if (!newmode)
 			continue;
 
-- 
2.53.0

