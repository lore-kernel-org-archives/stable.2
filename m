Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378406;
	b=Umg1RvfvVrhhd9aDR5LBsk+OVrSakiLCrWbMbv4hHVYItoDOlf97d0JTW561uQhufFEX
	 /lPnjlOKx68r4GXli5IpXFbcwQ4tsLYCoGBqPJn9uWJcsY9jJUUIoa0r/miVR+EBEnpW3
	 BV/SYgqAM4M6oSXjTQIcVeflbA9p6qkcO6swyXZkWuypBQ4OIIpLZfclsz1CIB85oL9Ma
	 MSt9jtk9hCYlIJ/ja9V6dcT8GdEi/eughunscLD+ZaIyfCN7XwAxDmACLXIbyIJl9xQX/
	 2vv2U+Ndb4zLa50p148+193p63q/JRyq5VyYXZzSyqcY2QFTMw1oOgODgLU6tXg7Jzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m0K+MihpjTPRik7t7QsoUplT5unlpM7baMIAIO7Le1w=;
	b=WFp48cIGck4uhDfntOz/fiowtOK5vsXXVgEWZqn0d/NI6uvyDKRwb31Ra+Q0cse0aoVC
	 Q1Xda3gEaiWfpyMmir4YhiaMLWBX8r+hZv3apaZvIuk1xBLrSiPsdNYWqg4Wt3Bc/mLuN
	 dunBqjggjwKjb5yG7tsX5IspKp5RlgJ4MwuT0XpIl7tQsLlE70MWZaqUFHgGW1Gp8NBKm
	 tj8glcOPkn+5Nyl0wRRpxVGgOHSC3047Zb2SW6qy5ApHUWbhhMNuPYi9Jl3ukt7vTJ4lO
	 2GtmlB8vw9kmzUaNTE/CRPbAW2sMNlckSg67465X5mtpW+Xxanj/pdOPEgybBF/nmqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFARoEhC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5163606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFARoEhC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6431F00936;
	Tue, 15 Dec 2026 23:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378406;
	bh=m0K+MihpjTPRik7t7QsoUplT5unlpM7baMIAIO7Le1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iFARoEhCe/qUjmYTw86fom04BrNmNWUv/eowoDN2nHBUYu9aL89j6x/d7839FiV03
	 TvGL8RKpbPBTerZkVcVSZyEv4VYY0hLRhCCvR/v3uS8d7y3dP0NPaliBA4P1JqwLA+
	 esTSmZZGk3jxegqNjY2tXbhYLYBNi8+fcJ1pjovIX0wrmH2s7xJ2TNuJ6e0ZxLeftk
	 yg6SGZUbmS50Gb8mosl8nMjkXmPNl9wVMZvJWKSU/cVpm6+2YZJvevSfiI04oz9/99
	 OUJDdWE9/VSUWD4i0QzkwVuhU/kwX7fhlMrqwOcOdG9jv7Q9EKnuyR2PgEgbrS4NRe
	 WExwpnhp7/Idg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Egor Vorontsov <sdoregor@sdore.me>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] drm/edid: Refactor DisplayID timing block structs
Date: Tue, 15 Dec 2026 18:46:43 -0500
Message-ID: <20261215234558.304369-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121505-dreamland-passcode-83cc@gregkh>
References: <2026121505-dreamland-passcode-83cc@gregkh>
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

From: Egor Vorontsov <sdoregor@sdore.me>

[ Upstream commit d2310f047d70fcf7f7602dbb49d2eca345d31932 ]

Using le16 instead of u8[2].

Suggested-by: Jani Nikula <jani.nikula@linux.intel.com>
Signed-off-by: Egor Vorontsov <sdoregor@sdore.me>
Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Link: https://lore.kernel.org/r/a7967d7884d48b15ca08ae78d687e73124f0ba04.1744708239.git.jani.nikula@intel.com
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
Stable-dep-of: 8de994c733c0 ("drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/drm_displayid_internal.h | 18 +++++++--------
 drivers/gpu/drm/drm_edid.c               | 28 ++++++++++++------------
 2 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/drm_displayid_internal.h
index 49a1cea625018..ddef2214cd2e0 100644
--- a/drivers/gpu/drm/drm_displayid_internal.h
+++ b/drivers/gpu/drm/drm_displayid_internal.h
@@ -114,20 +114,20 @@ struct displayid_tiled_block {
 struct displayid_detailed_timings_1 {
 	u8 pixel_clock[3];
 	u8 flags;
-	u8 hactive[2];
-	u8 hblank[2];
-	u8 hsync[2];
-	u8 hsw[2];
-	u8 vactive[2];
-	u8 vblank[2];
-	u8 vsync[2];
-	u8 vsw[2];
+	__le16 hactive;
+	__le16 hblank;
+	__le16 hsync;
+	__le16 hsw;
+	__le16 vactive;
+	__le16 vblank;
+	__le16 vsync;
+	__le16 vsw;
 } __packed;
 
 struct displayid_detailed_timing_block {
 	struct displayid_block base;
 	struct displayid_detailed_timings_1 timings[];
-};
+} __packed;
 
 #define DISPLAYID_VESA_MSO_OVERLAP	GENMASK(3, 0)
 #define DISPLAYID_VESA_MSO_MODE		GENMASK(6, 5)
diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index b6f597af0d0a6..95bcf8268c5ba 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6761,23 +6761,23 @@ static void update_display_info(struct drm_connector *connector,
 }
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
-							    struct displayid_detailed_timings_1 *timings,
+							    const struct displayid_detailed_timings_1 *timings,
 							    bool type_7)
 {
 	struct drm_display_mode *mode;
-	unsigned pixel_clock = (timings->pixel_clock[0] |
-				(timings->pixel_clock[1] << 8) |
-				(timings->pixel_clock[2] << 16)) + 1;
-	unsigned hactive = (timings->hactive[0] | timings->hactive[1] << 8) + 1;
-	unsigned hblank = (timings->hblank[0] | timings->hblank[1] << 8) + 1;
-	unsigned hsync = (timings->hsync[0] | (timings->hsync[1] & 0x7f) << 8) + 1;
-	unsigned hsync_width = (timings->hsw[0] | timings->hsw[1] << 8) + 1;
-	unsigned vactive = (timings->vactive[0] | timings->vactive[1] << 8) + 1;
-	unsigned vblank = (timings->vblank[0] | timings->vblank[1] << 8) + 1;
-	unsigned vsync = (timings->vsync[0] | (timings->vsync[1] & 0x7f) << 8) + 1;
-	unsigned vsync_width = (timings->vsw[0] | timings->vsw[1] << 8) + 1;
-	bool hsync_positive = (timings->hsync[1] >> 7) & 0x1;
-	bool vsync_positive = (timings->vsync[1] >> 7) & 0x1;
+	unsigned int pixel_clock = (timings->pixel_clock[0] |
+				    (timings->pixel_clock[1] << 8) |
+				    (timings->pixel_clock[2] << 16)) + 1;
+	unsigned int hactive = le16_to_cpu(timings->hactive) + 1;
+	unsigned int hblank = le16_to_cpu(timings->hblank) + 1;
+	unsigned int hsync = (le16_to_cpu(timings->hsync) & 0x7fff) + 1;
+	unsigned int hsync_width = le16_to_cpu(timings->hsw) + 1;
+	unsigned int vactive = le16_to_cpu(timings->vactive) + 1;
+	unsigned int vblank = le16_to_cpu(timings->vblank) + 1;
+	unsigned int vsync = (le16_to_cpu(timings->vsync) & 0x7fff) + 1;
+	unsigned int vsync_width = le16_to_cpu(timings->vsw) + 1;
+	bool hsync_positive = le16_to_cpu(timings->hsync) & (1 << 15);
+	bool vsync_positive = le16_to_cpu(timings->vsync) & (1 << 15);
 
 	mode = drm_mode_create(dev);
 	if (!mode)
-- 
2.53.0

