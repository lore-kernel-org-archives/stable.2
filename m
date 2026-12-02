Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211788;
	b=UM+PeIeWaHDrnIPeDD9vCMYy3lRCyJ33IgwOII6NkIuCFGw05Ne6pNLshFnDVVrnUeUQ
	 zo1Byo+IyT5zHgRKYkhuVhfnX4bQEHjfVcACgXpA8J/WFIJHOza8jBq1RP6EQTPX8m2Ur
	 4RUiA2w6+Ra9rD2ws/oOxgWTg76PX9rsGNf5J8GMbJ0OkGz3rWkf1uQbjwm5COcHgs9dk
	 4Vo510//9W9RhpKZYLcQGm4t6T4y8gYXf9XD3d8LlbexDJH+xe2x+xlXl2t6AVOl9OhKL
	 bhOzWPpxpdZPvK8XDSE464Fr/w+ggxiSIuI6zSADRzQSpwSlTWxTZ0O358QmWRkpb/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211788;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=oVy3PS1ZA6UMrWAj2jLFOGahO//cQPVR7CmEkIAIBL0=;
	b=Ex39+PpyeSWROOHMOuENqLFfxVwKp1RH35RKuil8i/VLf6AQbS0ZYQIvmmf5WtqWyO24
	 lx9oTyr9DnP9woPcx4nv000xTyiiSAa9BqvNxVna4dx+g9XvOWepXZ4YcTA5fm8s8441J
	 MU7VMujci7lylramLKrmwrmYGE8SOaHxuF7TB1Td4iOgvY9qQv/G3WGbsYDRraJ12TYOz
	 gzDeASGXmlC0xdBENQHu3i9a24Q6UOO0Ikfz6f6+7ha6ZxhMewIk/vlzj4mw0UI/GdGm6
	 od1wjrDvosYyWbWBW6pwsvf/K3P7Hes4OiFe8hjxb1rKaNOciQ4mXV15P50tJqaCsmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	dkim=pass header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=uWY7u9Pq;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E50D606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E50D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=uWY7u9Pq
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jfbVJ5mtMzMm0t;
	Wed, 02 Dec 2026 12:43:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1796211784;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oVy3PS1ZA6UMrWAj2jLFOGahO//cQPVR7CmEkIAIBL0=;
	b=uWY7u9Pqaz8+W8G3Xm/fKU4Q54RgPCmr1hD7jznasdAPZwFjAabtn2kCW/M0EOOQbI44mJ
	dZP9cNqpTIRL/ruCfmv6AsPBqGv3Kg1SSeFE+hLMKfPTSAjfP7KUMkUT+twy6uvbk6yfsw
	YR8j6eMM4EL5kGAyZd44aydet2Ygo+gT5lBYxMT5depbmFnr/Q4Z3OVtJxDPEf4NY+ISbl
	BoaP3Zq4/6aWjnQatjr+DIDnpbDVymIqfunLmt0khdgOjJa0oU1V+XKsVIRz6hkxYJTQaP
	0Kh81ZxR/XIBBtH5z+I32ZG6jon5zcnN8wWwGxYJCke8ynbtfGTbzBLGFBUD2A==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=hugo@hsal.es
From: Hugo Sales <hugo@hsal.es>
To: stable@vger.kernel.org
Cc: Ray Wu <ray.wu@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18.y] drm/amd/display: Add the AUX backlight minimum once on the custom curve
Date: Wed,  2 Dec 2026 11:43:03 +0000
Message-ID: <20261202114303.2379180-1-hugo@hsal.es>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026120219-edition-tuesday-cff4@gregkh>
References: <2026120219-edition-tuesday-cff4@gregkh>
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
X-Rspamd-Queue-Id: 4jfbVJ5mtMzMm0t

On an AUX backlight, convert_brightness_from_user() maps the user level
through the ATIF custom brightness curve with
convert_custom_brightness(), which rescales the result to
user_min..user_max. convert_brightness_from_user() then rescales it
again, from 0..user_max to user_min..user_max, so the minimum goes in
twice. On the 1..512 nits AUX fallback range, a request for 0 gives
1998 millinits instead of 1000

Rescale the curve's output to 0..user_max and leave the offset to the
caller

Fixes: 8dbd72cb7900 ("drm/amd/display: Export full brightness range to userspace")
Reviewed-by: Ray Wu <ray.wu@amd.com>
Signed-off-by: Hugo Sales <hugo@hsal.es>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 5f95ef2cfd208ca7efe446abfc9e3144dc5ce4fa)
Cc: stable@vger.kernel.org
(cherry picked from commit 988ab04d773ac089588ce17742f491e9ee8b1793)
[ In 6.18 the code is in amdgpu_dm.c and there are no KUnit tests, so
  drop the test hunks ]
Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index d3ec5c11abb1..8124d554431f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4981,10 +4981,10 @@ static inline u32 scale_input_to_fw(int max, u64 input)
 	return DIV_ROUND_CLOSEST_ULL(input * AMDGPU_MAX_BL_LEVEL, max);
 }
 
-/* Rescale from [0..AMDGPU_MAX_BL_LEVEL] to [min..max] */
-static inline u32 scale_fw_to_input(int min, int max, u64 input)
+/* Rescale from [0..AMDGPU_MAX_BL_LEVEL] to [0..max] */
+static inline u32 scale_fw_to_input(int max, u64 input)
 {
-	return min + DIV_ROUND_CLOSEST_ULL(input * (max - min), AMDGPU_MAX_BL_LEVEL);
+	return DIV_ROUND_CLOSEST_ULL(input * max, AMDGPU_MAX_BL_LEVEL);
 }
 
 static void convert_custom_brightness(const struct amdgpu_dm_backlight_caps *caps,
@@ -5047,8 +5047,7 @@ static void convert_custom_brightness(const struct amdgpu_dm_backlight_caps *cap
 						    (brightness - lower_signal),
 						    upper_signal - lower_signal);
 scale:
-	*user_brightness = scale_fw_to_input(min, max,
-					     DIV_ROUND_CLOSEST(lum * brightness, 101));
+	*user_brightness = scale_fw_to_input(max, DIV_ROUND_CLOSEST(lum * brightness, 101));
 }
 
 static u32 convert_brightness_from_user(const struct amdgpu_dm_backlight_caps *caps,
-- 
2.56.0

