Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319477;
	b=MecQ/kVTr8KvTXMzZn26Qzvr3x2u9IkvdI2M3pZ21ZSynf+MJnEy2mxIPm9/8uzEnmBF
	 qz8R8Ea/HrsqnbqoPrXjene7LhKxu7m5+jWVX1Vows1gEDKRVFW2MRHd0jDugH+/0tGnS
	 mIX4nab0PsaOvrWUb3/xK8cvH+Bl6zfKzwRxVfx4KoQvOhpOCxczKCp9y1x3bjSxxl4ak
	 HAW74k4DBdjdLgnBzuF6qFd6Uhx4SGxACqmmBsfE98phIXbEE6Bs3ulvqdX4jgB0dhCEh
	 CpYhwVO1FV16jfbtFd1oG5W8z3PudwyIR1vSGQEIosMP4IR5vbvEG57HEWm7553ZCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
	b=RHXUJv4iKvK8LIituYDLAY5xXJrsq6Rq9vr/UKDeZ65SaR5d8EdIOQg7Ui7ViYScYU9T
	 WFUd5SqJjxjFPxayVH1jj0/cPMYbYwduYgzhuHS4Na7MfUPpd3ggUTtZ3MrrHYSOJqkxS
	 G2yuHwbHMY/I/WHHVHpPILOSN3A3k7vFIMbbJHpg5Y9rjwVv1ntsmvKwttpr5zJV9z4tb
	 GMQZeuPTAT1or0vO2l9v12pFxR6lobxsbNZK1x+uVHYR9g4vaotLNyw881CO12Nnj4Jh1
	 CiOB+M4emUXq3x2Ukzr+C6Ffk4ZaBMS0O+Re6d5ncJ2OftY/uaJZucDawxkvQHhRc0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="BdcmKF/D";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9ED606A33B
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9ED606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BdcmKF/D
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso174267a12.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319476; x=1797924276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
        b=BdcmKF/DLWnJd1mZPWTZ54n61uXrZx/6/VB7FQMyp8f5QR3cn3A3jpvcaDEkiznpWv
         jFp3GYewD1C2UkRmD0VaFn1nwImeDqX8fgpUVj7zZy4EisGW3Q8O2JRxOfM06/yo+5zo
         wwJzK7clCYhBdOjNkhzQcOj+DKFOM7EEzYoxo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319476; x=1797924276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
        b=DcjaLZIdLcSUVeHBh2EnNa89Pjm5a+OW6npHaHiRf90/QznVE2/+E86yV17/3xi8+j
         aURwh9fEh/S3Ue1XAlpLUugx382acEJWEwIFFGDfSEeGKWY0NgyeOqyMbMjlfSb812fb
         ebAZ6JM4wU3x4ugXVNT5+QBbT92Ki0Xubfp8g4h1+ntWlZV37yu+vYL8bMxA2VEqMuLO
         14aqxCvQUKWorvWREyXZM/FtQ43HnARsqRZbjehziQmgR7rwOhXA4Nk4PXxCEInJf7Xh
         Uhe2byoJ3AbO79wtIe2MBEHIzJu7kXsF4BZHwIoLAhNvdUkVlwwpkyPVVeZ280lZ3iUL
         gxTQ==
X-Forwarded-Encrypted: i=1; AL+hErGJuUEloNeZK1JKeXCtpoZUTKpIcNvzY5zXVGqZ5Y3BboN0IYpZZkKPhdn1dOc7L96XjW9oj4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWlcsez+KG2q7tdkEX4K8di/20qXK3Ud9+OyzLdkBEttTPKtdQ
	ONNReblKXqRB4z0yi9L4RyPWya79YIu111aK3qwM7tC36LNpOkGHc6FiT5KQIQwKOA==
X-Gm-Gg: AZFdTZcCWaQIW+JAuSaRryxRk/G8Onarrev+vLEKdBErv81wYfXb8XK3fEF2+EUcd6D
	XoecF2hvLZapr3R2MMQXmsDLI9FXvutpkRiW2RHvm3305GYC5k7Fn9kmtNGzQAsHmgVQYeAaFZ0
	lfPQGsya5kywjxsZ2CySyWncBTlN7D1+CHx6b7vVlZIbB22xx5WLDbC5caLp31TpEL1R+X93voS
	sCooarFgsvc2Nngz4V0M/8SsvzzoKKFmAyuvD1rGNPgrPnECXWLlO7IvKvTScbdNGS+I853QlDo
	/fl4dkDmObgfnfA+5+9+38s3O1usrW9Tz7CKRQP71f1pg/gj1EDcARF1s0nt6DMNPlbzlMtYTwv
	GffQsnoVgK0bAyULMEyaA+HknCNSgdS2HMRU4lLzTihVnNU07I7KE92jc1Cix6oXsH/vYHXpK12
	fMyzaBFDMB/EQRUzGfvKOPWwfZmiZJfhVnqchzpGolE39KbXZ/tLL+/LiIEJC+5mHeTC/IHZYWH
	XsyJxaT5iOAdUwIMEkP0q0AFL3zlt287V4tkNpI2nWN7FGBXgUPnPxSoocL7eTMWurf6rIFAOru
	kL6CqSPmE7RAZgZJbiSeFHrfVf7VCoc4/logL8KAjI6CnRfPLOPs/ZjvMQ7gy5YQzVcY3NaQdiH
	1rGk6AQ==
X-Received: by 2002:a17:90b:314c:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b8e9fee66dmr7058522a91.30.1797319476029;
        Mon, 14 Dec 2026 23:24:36 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b934b95e13sm2057261a91.5.2026.12.14.23.24.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:35 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] drm/exynos: mixer: Validate VP framebuffer height in interlaced mode
Date: Tue, 15 Dec 2026 15:24:14 +0800
Message-ID: <20261215072415.2975393-4-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215072415.2975393-1-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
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

In interlaced mode, vp_video_buffer() programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing checks that the framebuffer contains at least two
complete scanlines in both the luma and chroma planes (fb->height >=
2 * vsub, i.e. 4 lines for 4:2:0 formats). A linear NV12/NV21
framebuffer with height <= 2 has only one chroma scanline, so
VP_BOT_C_PTR points past the chroma buffer and causes out-of-bounds DMA
reads or SysMMU page faults (and height < 4 leaves VP_IMG_SIZE_C with
fb->height / 2 < 2). When using drm_gem_fb_create(), a 1-line plane also
drops pitches[i] from the (height - 1) * pitches[i] + min_pitch +
offsets[i] GEM size check, leaving fb->pitches[i] bounded only by
UINT_MAX - offsets[i] and widening the out-of-bounds read to an
arbitrary 32-bit offset.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than
2 * fb->format->vsub. Requiring at least two scanlines per plane keeps
both top- and bottom-field pointers within the validated GEM buffer
bounds.

This fix and commit message were drafted with an AI coding assistant
(Antigravity / Gemini 4 Neon) in response to the Sashiko AI review
report. Compile-tested for arm64 with LLVM=1 W=1; not runtime-tested on
Exynos hardware.

Fixes: d84083268bd7 ("drm/exynos: added hdmi display support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-258431@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..c10463389d90 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,42 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
+
+	if (!test_bit(MXR_BIT_VP_ENABLED, &ctx->flags))
+		return 0;
+
+	if (!(state->adjusted_mode.flags & DRM_MODE_FLAG_INTERLACE))
+		return 0;
+
+	vp_plane = &ctx->planes[VP_DEFAULT_WIN].base;
+	plane_state = drm_atomic_get_new_plane_state(state->state, vp_plane);
+	if (!plane_state || !plane_state->fb)
+		return 0;
+
+	fb = plane_state->fb;
+
+	/*
+	 * Interlaced VP scanout programs VP_BOT_Y_PTR and VP_BOT_C_PTR one
+	 * pitch past the top field. Ensure both luma and chroma planes have
+	 * at least two scanlines so the bottom-field pointers stay in bounds.
+	 */
+	if (fb->height < 2 * fb->format->vsub) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u too small for interlaced VP\n",
+				  fb->height);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1165,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog

