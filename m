Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378831;
	b=nvJO5L6PEJ++NNQyoPasf/XwiSQ4X92BLdMBDihRVIMuf/Pg6AGcJBLw5aQFifFadfdh
	 9QDA8YjeR3JWqwoWHc23nHwxgrm+ti2kCafqUkcabws64t+eV5QJ7k8r3rwDTNVaNsnll
	 M+pBuHreDBDebrdcHZZlmnMOPGNuOu3jZXKLQb0iQqPljgVgo+ZtHUzAZGOzBVWH3HqmA
	 z/QzNqmbXzUSLgnaozEijyUZZ/DnpJEai0Bg0dJPjGepAtsqdnM6Q3XQIS49BNADfd+1J
	 7wP8Mrb2rwB3SMVCDoQ4qnox+euAhf/FHyAfsgSvd0sx8jp3FIZr1kDS2YhaUA0H4hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=buw2NNAWztYO2z7QwAuCWtr8IdOG1u8UIDicw7KpahA=;
	b=icrSq1SdWxv7TGabDRdnHBEqytXWx+2UQs5KI3YE5uuQ11awRFHJo0SFONSZ22sgi819
	 JZylHSeHQJBzT0hhees4B9+7ny78xcBH8P5HMN2NBNzRMRu2W7ofnXLc6kfp+FeF+rquA
	 s/qj+cIIwuFxbnFZZsA5E/CHFMTfCARrAJB12PtFeBKnX0z07BD3Pk7IfkiUAfDahvjN4
	 BvR82gXejY/06EbL2rmCXv9WAaoBJOg0B55cTC6UZz7lYxPsECkEM4fgH3uM60j86INjC
	 zYq6E5lPdNnK0cp8S5EO6KECuhq/WwYRrDnmvs4gkC+2HGdeJFlXijwwXJxEMxzJX6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhersH9k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99302606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhersH9k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDCAD1F00936;
	Tue, 15 Dec 2026 23:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378831;
	bh=buw2NNAWztYO2z7QwAuCWtr8IdOG1u8UIDicw7KpahA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dhersH9kUfxKa2IutvAHxlSbLj2Cm4hKGRPwkmmPsH42ucTdEC7lt0uEgI//pjtbq
	 P6WYAkO87EjR/55WEAN400ahcQMAp7sA1dZx/qSbjFNLGu3p+fyGA5WAlVzyW+4U7p
	 x46rlQ2aJsFizCZReaKzn3vf30ZqtkTZToJ6toWV+XiBNCKNnV2YUsybIbt76etHgc
	 XPeEPQMP/+p2tS5DmIBX0thviPFOAHzxwYMgFOFqc1ao0ruLGiKtR3hLJ1Le8puepb
	 Jzx9d4eTpL86QkXThiUwzF2zb0exMepjntypG8nEbiCpl/1OkFD2pnNklAExsaENmZ
	 mzzJ11+rryhcA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Egor Vorontsov <sdoregor@sdore.me>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] drm/edid: Refactor DisplayID timing block structs
Date: Tue, 15 Dec 2026 18:53:48 -0500
Message-ID: <20261215235331.370501-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121506-purify-enticing-10d7@gregkh>
References: <2026121506-purify-enticing-10d7@gregkh>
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
 drivers/gpu/drm/drm_edid.c  | 28 ++++++++++++++--------------
 include/drm/drm_displayid.h | 18 +++++++++---------
 2 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index dbeae02c76d6a..0d5d69c0a15e2 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6629,23 +6629,23 @@ static void update_display_info(struct drm_connector *connector,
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
diff --git a/include/drm/drm_displayid.h b/include/drm/drm_displayid.h
index bc1f6b378195f..ddfd669095455 100644
--- a/include/drm/drm_displayid.h
+++ b/include/drm/drm_displayid.h
@@ -113,20 +113,20 @@ struct displayid_tiled_block {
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
-- 
2.53.0

