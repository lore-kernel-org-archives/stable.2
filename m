Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343941;
	b=eyzhamq7HfNFzf4XnImF993xKpsYZ4h6sAECi81UhM4b9kKqrbt023mTlvxFOE6snLNT
	 x35SyC2G16cowv8WCWm9NmUknWLfWLAChSEqT1N0TioW4ZFqnpdeRmGly+irHh54gpW93
	 UpBR6RZERVBmAhNW1aHjUkSb7KSD/UsxRRV1vi28YVuJ7JwFv9K0cys4MqX6aWfv13Peb
	 zu2FtJYten8tsS/bzA6WcdcheqHURcvnCQJqD0UcxRIHgnW5SkDH9a3MW8I+z9ROdY3sk
	 kaGbzAbcto+fZgc1pKGxyZQ7VNKWf0ITDc0RG2sMpsXlDUGemi2qJQTlSOV3cL+qZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Hh//q00GnVI7M7vVCbCmHAPl3jP2A6ghF1NskamCMEQ=;
	b=L/gRxEvwSQP+DEAQXGGuY0ibIzlrCL/jkmE33s0O2+C/sNielXu4ZbF5/dbxjgSm3g+I
	 WPaR3C6axQZ11KGXmJo5fu8M6mWCFe1vn2tr2dgp8U06MmkroVpCU9nW+TtwXHM39LW3k
	 sZvMR9JYSq3zeB5hrpM1vcSsvkgoOKvvrwPUYRCkSypBTBhZ/rAbak720/sfT1tK6goEr
	 vnlGS7LIIwGF3YYx74Q3xTC7ppVFgyoO8Sw8PjNOvGBVSef9hqDXfn2pFqG3IqPQHfLFv
	 SYAW1fG0nSJzo4+/l6pX1iFgCLF2dsl3Dp3lHGS+NQC71OBRhIvyQF+uc4Y6H9ohBWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG0Um56L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C00606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG0Um56L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5171F000C2;
	Fri,  4 Dec 2026 00:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343940;
	bh=Hh//q00GnVI7M7vVCbCmHAPl3jP2A6ghF1NskamCMEQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AG0Um56LBaXCZONc+udutHderV5Eu0ooB/FFpRxP2Z7Ij0ELlFdklrUtFBoyracaa
	 Uko/RxOPlAsjQ+sRk2Hy3ivJfwmivO8VEsLwjwW/BmrntNlGxlr+GWC6Obe0T27RRD
	 N7pHvG+bzR4O6/YzAmNnQkEmHc7ndbW600Crv/Q5btGy3B4+JpFsDj38Sq7TahamiM
	 4Wik/pNu7fnhQnySDpnLALdu7k+issNO1feE+FaTuLbxP5CfV7RLDgGiKsBnpvFYuE
	 1fQ5Ltk6RcI7nzvbFgTxjldSWHep/FvAPm/LL89/b/HpeyzPGaGVFvox6xAITC5QTR
	 PcS6SlvdRJycg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] drm/i915/display: fbdev: Move custom restore code to new callback
Date: Thu,  3 Dec 2026 19:25:37 -0500
Message-ID: <20261204002525.1451413-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120217-encore-strangle-1e1f@gregkh>
References: <2026120217-encore-strangle-1e1f@gregkh>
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

From: Thomas Zimmermann <tzimmermann@suse.de>

[ Upstream commit 2ef5754c9649151ce438c9b30ec720840762d2a2 ]

i915's fbdev contains code for restoring the client's framebuffer. It
is specific to i195 and cannot be ported to the common fbdev client.

Introduce the callback struct drm_fb_helper.fb_restore and implement
it for i915. The fbdev helpers invoke the callback after restoring the
fbdev client.

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20241212170913.185939-6-tzimmermann@suse.de
Signed-off-by: Maarten Lankhorst <dev@lankhorst.se>
Stable-dep-of: f1f5942c3fda ("drm/i915/display: Flush the fbdev frontbuffer")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/drm_fb_helper.c            |  3 +++
 drivers/gpu/drm/i915/display/intel_fbdev.c | 10 ++++++++--
 include/drm/drm_fb_helper.h                | 13 +++++++++++++
 3 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_fb_helper.c b/drivers/gpu/drm/drm_fb_helper.c
index 2790c594744f8..889089a4b5248 100644
--- a/drivers/gpu/drm/drm_fb_helper.c
+++ b/drivers/gpu/drm/drm_fb_helper.c
@@ -243,6 +243,9 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 	if (do_delayed)
 		drm_fb_helper_hotplug_event(fb_helper);
 
+	if (fb_helper->funcs->fb_restore)
+		fb_helper->funcs->fb_restore(fb_helper);
+
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/i915/display/intel_fbdev.c b/drivers/gpu/drm/i915/display/intel_fbdev.c
index d0074bd597bf6..780d44a8228c0 100644
--- a/drivers/gpu/drm/i915/display/intel_fbdev.c
+++ b/drivers/gpu/drm/i915/display/intel_fbdev.c
@@ -286,9 +286,17 @@ static int intelfb_dirty(struct drm_fb_helper *helper, struct drm_clip_rect *cli
 	return 0;
 }
 
+static void intelfb_restore(struct drm_fb_helper *fb_helper)
+{
+	struct intel_fbdev *ifbdev = to_intel_fbdev(fb_helper);
+
+	intel_fbdev_invalidate(ifbdev);
+}
+
 static const struct drm_fb_helper_funcs intel_fb_helper_funcs = {
 	.fb_probe = intelfb_create,
 	.fb_dirty = intelfb_dirty,
+	.fb_restore = intelfb_restore,
 };
 
 /*
@@ -570,8 +578,6 @@ static int intel_fbdev_restore_mode(struct drm_i915_private *dev_priv, bool forc
 	if (ret)
 		return ret;
 
-	intel_fbdev_invalidate(ifbdev);
-
 	return 0;
 }
 
diff --git a/include/drm/drm_fb_helper.h b/include/drm/drm_fb_helper.h
index f80abb89bad16..470f6eea91846 100644
--- a/include/drm/drm_fb_helper.h
+++ b/include/drm/drm_fb_helper.h
@@ -99,6 +99,19 @@ struct drm_fb_helper_funcs {
 	 * 0 on success, or an error code otherwise.
 	 */
 	int (*fb_dirty)(struct drm_fb_helper *helper, struct drm_clip_rect *clip);
+
+	/**
+	 * @fb_restore:
+	 *
+	 * Driver callback to restore internal fbdev state. If set, fbdev
+	 * emulation will invoke this callback after restoring the display
+	 * mode.
+	 *
+	 * Only for i915. Do not use in new code.
+	 *
+	 * TODO: Fix i915 to not require this callback.
+	 */
+	void (*fb_restore)(struct drm_fb_helper *helper);
 };
 
 /**
-- 
2.53.0

