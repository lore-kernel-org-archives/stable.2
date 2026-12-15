Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378407;
	b=xuuUlydoWriqNKkz21/I5iWxSj3cs7733gzGT3OWfsbdzQn5tdlkNopaj7TaBt71TTyn
	 Zicl35Xl7oRHZxY2+SPZk8rZpqGmKvgClTqYdvrlGE+kU51nHvJFfFhmqRublrHOAT10I
	 0zIJS8Tozo8R2B3eixjJPpP9hCWPWYrC8mL5Nh5XGDpdlycJ6SoOY4nMqZ+2XTW+Ygzda
	 qVRq3W0SWjxs0KkKCVAHDp9u58typESLu/DjqB8HaFQZw9oumxs5iyGqeewTdy678YbUN
	 5DVu2o0hwJyki9aMonwttu01xmBR14ZthN+SGOxRToHX7jNa7KgMNuWvL38UBC/oZ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UNNY5VrmxQgzt7iCc6D0Lyg7l6v3yxPQIbUMa6K2/Ng=;
	b=dFAP+hZeyf0N291+vaFwLFOJpMu9ehZo/CLWpAaGoquyF04Qb8d7GS1029/U2fI+kBAL
	 K1gVilhlGNXEo3fv6tHRBHdQH6fWumbGayccL1RmyBQNlylYcqKbgXfqDWdJiJBpPYNc3
	 rLDvpz6Q6EdhCzUmoN7EtbhTnzEpu42HUe7lNhHqLU/uSqpEoLwi2MNW8/ObkKohOyjiS
	 OQLz5Ld5KiH4vM2to+fqx02/6WN4O/hzM7xtdzSSgA/yNSiBGNQoqH3ClLNopxXg89QZk
	 2E3UWWRguznzzqlhiuUFvZqpBUV5QOB7gKINjLSRh5wVLUMkqwz0ShhbsEe1Nl+5uAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0KqfjWB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB30606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0KqfjWB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B26FC1F01564;
	Tue, 15 Dec 2026 23:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378407;
	bh=UNNY5VrmxQgzt7iCc6D0Lyg7l6v3yxPQIbUMa6K2/Ng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h0KqfjWBGNN7f6rgG5SzABWIpYgGjGLgNiPt/sH+pB6wXhx+yFIBVXLFl9jzHUihR
	 RVqv438u769/CSxf3VFwO3cP9flk1kD/my+tTmYsFRstS94Yi8CmqXm+jQ6QAnfdOY
	 jGYxfVhfOAmr2AscH2wPdx8sQbfkCQipqocUajf+ZVM+Z3npVe5jy7MtBBP68T4DEc
	 DjbxkRMpzEI0+cZkkSljdYmSMo4tNV6klyCxxIWVGgVoYRwysRuOiJVPM6lrtZnaYu
	 SMW/VcGAT9urDIixOgl0eaxJwC9eTfc4TchP1yP/AbNIIJG64+HD8X7BNmCjGXDe/t
	 uDCMAGe434lbA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Arun Iyengar <aiyengar1990@gmail.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred
Date: Tue, 15 Dec 2026 18:46:44 -0500
Message-ID: <20261215234558.304369-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215234558.304369-1-sashal@kernel.org>
References: <2026121505-dreamland-passcode-83cc@gregkh>
 <20261215234558.304369-1-sashal@kernel.org>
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
index 95bcf8268c5ba..d757036c78dfe 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -6762,7 +6762,7 @@ static void update_display_info(struct drm_connector *connector,
 
 static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
 							    const struct displayid_detailed_timings_1 *timings,
-							    bool type_7)
+							    bool type_7, int block_rev)
 {
 	struct drm_display_mode *mode;
 	unsigned int pixel_clock = (timings->pixel_clock[0] |
@@ -6800,7 +6800,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
 	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
 	mode->type = DRM_MODE_TYPE_DRIVER;
 
-	if (timings->flags & 0x80)
+	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
+	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))
 		mode->type |= DRM_MODE_TYPE_PREFERRED;
 	drm_mode_set_name(mode);
 
@@ -6824,7 +6825,8 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
 	for (i = 0; i < num_timings; i++) {
 		struct displayid_detailed_timings_1 *timings = &det->timings[i];
 
-		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
+		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
+						      block->rev & 0x7);
 		if (!newmode)
 			continue;
 
-- 
2.53.0

