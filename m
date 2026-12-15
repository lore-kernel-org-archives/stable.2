Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378832;
	b=FLu4Y+qy6PvIegEa+fJVCclPjXNZ8PDCqtEK0svGfg7VREeu96RqlbpSvYIePlG27RI8
	 Gt8syV5h0DhPZK/31+qnUz/EhHuyK/nq7z0GyuangIKxrIglnJLuA14AHwqhXVtplRzJ0
	 5vD8BnXK5XmH33TKQtAbychC1qEy5Gmlgr7968my6cW9YRiwLGqKl1DGHJtN7obnNwyKp
	 Jm9tjKKmkJ8uzGgImCJT3sgHWKLCSqF50SatIkXnZHI2zt5Hp3c7iFznrkGijNQK3LjxR
	 1srXdFniu+2WMNsx9iUGE9TXMeKKO7NcZbKbxZSsDcAIq9S1yZueZkTyfSaaP3Snz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AMSyA63H4e0SFYk8cPcX4zge3KV/oUttTR2Yt7H+v7I=;
	b=t2WWZUHKX7mB4IRquV6b0noJnSwfctWt8+T43qheK88BADX7UfOol2L7lk7jPYq65x52
	 z/G/j01iq8WxQiEf/y99xGUElHghtylb0bMwq7y+bg8NRK8up537+eGWtugQ+u+xf77iZ
	 DdEOMvCnPiIaJRLGf3tvTHVv6cPwN+PvM8y+8mZzI2gxLR8Mt0OIsfFTGtwCNOsmUufb/
	 LcABQ6IM7GFXMoqTYeFwLDdN9DS854XotpNh4glsG31mujF6DFHyZVg1ed1vlMR6U1DVj
	 6znCo6tSKnZ2kdBqKElxElUc6/hXmk6BAjhxDabZeNgSIMkUpQf7TtyHcSzjDrYdQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHH9MEFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD640606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHH9MEFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAA2A1F01564;
	Tue, 15 Dec 2026 23:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378832;
	bh=AMSyA63H4e0SFYk8cPcX4zge3KV/oUttTR2Yt7H+v7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UHH9MEFctH82Hw9Q/FMe0jy1kY4ohbuxTLg89DjY/uvsYyU8BZ7aqHL6MHtIyyx5c
	 Nx2nzgigkqIydfcSG0nN6xTHSpgwShsmjI+iWRrDlHGoAXNbdjR9FtmU+dWXqWRMRe
	 PKhoKK8dO7Fqcra+VIIOHWNUHuG1E5fBcQjuyf5nzqKO3AYFt0Cyizp3rIRNAUEAgR
	 eU/5eOsJrRFgvgasnHEo+mzngQr71a02F0iJDhcmqKoD+h5jlRs5eYZwWHEpVY2diU
	 u2posGjBT884l8DZhSTk/L98uqgc+AySUfw2LdiFHk/65SbIa8VL4I4uymQBWeRMYD
	 yKJaT9SzKTdtg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Arun Iyengar <aiyengar1990@gmail.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred
Date: Tue, 15 Dec 2026 18:53:49 -0500
Message-ID: <20261215235331.370501-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215235331.370501-1-sashal@kernel.org>
References: <2026121506-purify-enticing-10d7@gregkh>
 <20261215235331.370501-1-sashal@kernel.org>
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
index 0d5d69c0a15e2..473a746aac079 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6630,7 +6630,7 @@ static void update_display_info(struct drm_connector *connector,
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
 							    const struct displayid_detailed_timings_1 *timings,
-							    bool type_7)
+							    bool type_7, int block_rev)
 {
 	struct drm_display_mode *mode;
 	unsigned int pixel_clock = (timings->pixel_clock[0] |
@@ -6668,7 +6668,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
 	mode->type = DRM_MODE_TYPE_DRIVER;
 
-	if (timings->flags & 0x80)
+	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
+	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))
 		mode->type |= DRM_MODE_TYPE_PREFERRED;
 	drm_mode_set_name(mode);
 
@@ -6692,7 +6693,8 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 	for (i = 0; i < num_timings; i++) {
 		struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
-		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
+		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
+						      block->rev & 0x7);
 		if (!newmode)
 			continue;
 
-- 
2.53.0

