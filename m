Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379227;
	b=x7rm9yLA/sEULtuIemDAMTq5FpvZc1HafNXbehcbRw37JPAfZ4P7Hw4NuDsK917u8xLc
	 B0Mb5eBdnEgFTdS5A7JunOw4IHi3kr5FBJ9Ypj4LjnbDcIXsjN9myPpNVIy8qPh8FAFQ7
	 m7zeDc892ixIYp7pvONMD9eOIiy3rxmIWlUhfu++LKAtUGpBzOjrKMLSD0GqqBresrTiN
	 CW4YbjoD6Mv5KU20Dbxi/KttdBGKhBkUAh9a6oZ2AFSm0Oj4Q1Zd2vuQGed+WAykyvUjj
	 35fqNPm4p+25gRCyb9YIOfcj9W6w9hEc3yXG7I9ZYJuCxtRaIUeBEZAWHOEdqhW/JFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D60dgGwEQ+oVKpQpLzYN2wygrESKMg/fuaud3bysY2k=;
	b=Yum/x8ReCNiHbYbldSwm/23PUnJzsO2O5R92J9gt5iwsziq34GZB43/mfzgWyx0jF8Ed
	 zj89NKATU+PLsQSqJKuNRz78qotXUW4HyfQ/PqKJh55gBDmoBmoi2ekXvEIbj5vJnGE4h
	 dI4qcLdA4jz4+aGZqHd7dUgID7tEYA6lmt6puJrwqs/L/x3azaJRcFXLeoBkd8QF9KdFH
	 JYQiNt5+YMa3FnYRXp+HYiaC5yy5a3tFJrklrjbEkmwYxjj70aGlsGnNdi6v9d93EDX0L
	 nIi1d2ZcgqvF9+dMYMO24AgiUM3v9b1wmssDjB4FIie7cmkrGuapSH1JNbVf3qx65wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp1AchiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D51606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp1AchiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133681F00936;
	Wed, 16 Dec 2026 00:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379227;
	bh=D60dgGwEQ+oVKpQpLzYN2wygrESKMg/fuaud3bysY2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tp1AchiZ9DicGpuYdz+mPTGPkUgs2Vq8W2JV5DpzPPUp6zdYuQEhoVVWU8T+9YUbh
	 /WDI58MADAc31Lv7jHRPPv6pm+SiEbXbu66e3YvVxFnN4xnfUeApzRauIDAPngtgjv
	 Km2tXGEGhRYgyw+LJrvDOZDXvyz/sE0hWc83sRBJNFYXXwCpwOwmGkIPox4BMMdwfi
	 sFS75nMji91MzMQF1ezpQgUqVISyDu33avQXoIe1/CF5hbUfPi2OiqgSPY08QcWBwz
	 offoMi1S5SCfLKFieidEPoeUmlKjSVyAMsCoS11VzObyUOlJclHyl8Q/TU0OxxieTM
	 trR7nlkWbQCGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Egor Vorontsov <sdoregor@sdore.me>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] drm/edid: Refactor DisplayID timing block structs
Date: Tue, 15 Dec 2026 19:00:24 -0500
Message-ID: <20261216000003.464109-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121507-unexposed-embellish-11fb@gregkh>
References: <2026121507-unexposed-embellish-11fb@gregkh>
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
index 52bf6755f36ea..8240de5a0889b 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6311,23 +6311,23 @@ static u32 update_display_info(struct drm_connector *connector,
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
index 8f4d4da3b246f..b4f13be302556 100644
--- a/include/drm/drm_displayid.h
+++ b/include/drm/drm_displayid.h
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
-- 
2.53.0

