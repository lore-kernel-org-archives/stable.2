Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410802;
	b=d8bmyc1TkBrgKROBh4TNxeHMz03crYacdtuDVcYrUrYZQxm1L6TtsL0qVPWjty4DWqTL
	 oXCMu611eJ6a+Xwpp/L6FtJYY1qKnEQFIYLysedouUSLK1e8VC54GfzKVPEXU9tH+DFBF
	 7DA2bkoMSCrbAjN8LElTlQ5KVe4fo5AS1TPPOlAI+C2/ff1P+VWbaQsLiVtPbRS7LctBt
	 q8hlXzLlcQ7OiM6e/xjTCGnreSdSDqbzUjlu48lS+ee9Uf1Bqf10IKuuue+lfD0xiXXMO
	 u3bHcGv6Ge7xMm/g9g1oNNnO1xrnl4kTcjIS02WOVJ7awTbpcBxdCplvwem0wH+Ltqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
	b=yhyiPN+DtMC4whUTQJiC2Max6BpHq8GFvsB+fXI1BzrFM0CAw2V68Q3WVm2GEh24rfjn
	 ARxIyd33fIVSfpbgvbfwql0WsAgYs0S54TnqxTCb5CCPsrrS2m0WFcTYkeAyk9Da3Wzuf
	 EoDIlil6hutBIhx42nJ8rPAddn9ehw/SJZkRCA0YGhA3Acyssm2xM40ubzLQyX8kRK0f9
	 Wgb6o2hEAQLcnhYk84EjGbdd1XLvWdYaHo7eN6/WYWnr7XxyGC9w2fTlqfeqHuqCQK36C
	 gV/H+x4omSPdC5f+fJBGm9e5lTaTqH/UgNEqUn7VpBZ6wNGLCkxYgCVplx1UoJ7iVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bv7ooR8c;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F191606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F191606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bv7ooR8c
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0621eec70so15431695ad.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410801; x=1798015601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
        b=bv7ooR8cSv7OHq9ynEyw4iqHGWHNdGhFeviyUZsvQjJ4P7Bogb5XVhHQ5LVZ3okdSG
         9Z2kAJuCUNJRpWxTH/+jUuRw9ex2/SUnzkZ9KnI0cpTmtHmPC6hjc+5DGH+Xkqe5TqPl
         eOTWF24YoYnawkzn/8vjUT7tmxh9pdRdPZ0Jg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410801; x=1798015601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
        b=I3hwTpI77NmKv7zNYKVkbLCBrIaHCih6OVCxiuKZ1ZUm1nGm77lK1WOFjQnbvWGCo2
         EQhftGCAoCQcndDdkJ86NlJTOA10jSdVfzsv76rg7Gik6+adaSRvsacAKFnSPZQ17oqk
         0uvEeFfRQoQSAqS67m+f8pi44+oqUJ5x3UlkaCad+RLrS5Izrp29viyCXR7Vf3mGb7R9
         IZkUT6DRFcgrrQOe7anxkLGaEZ8+ARyRNrg3c7gM7y/6ooCMAzE5hfBXIJ4/rNffgJI1
         qJP8EDmfgMhbsMkmYoFf7QTQReyLyY1pybIVUoDs8blO0tIIpsQR7xhmlhPqlEX8DthU
         t7CA==
X-Forwarded-Encrypted: i=1; AL+hErGwzU0WavuBiCsSk2uFeVQFayX1JF/Sce4fh5kwTgs4nRXs4cFaNi7wKqt6aCe5k+o6YRJWF7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/6kk5RNVj1KWaWpXUnx8yaYpbJCLuvIr7SwSH/9rkb5y9Gl51
	OZpyCGrEixAFJ7mvKumxSDY2t+qtB3htWNtzWn7TFyw+rU5ErDd0MT7njmoIeUE6+g==
X-Gm-Gg: AZFdTZdiTOg/KkAaoZChZqMejkGRLiTjqwc4aOK5HqSMwuEhSqktkxxGnFRJrZ/c+a2
	CIJZIsW/yb32pVPfaOcW81rF3ViQcqLROweuMEfrME7ldK6Z/PxR6SoLfw5VCuWf92WsycQYbut
	Ydp7ic4lk6z9AIYEdpA8biTsAjKzl/lXTih0zfROfQkZTkloGoK1JwbTdoBlX4+a8tezVLUpQf1
	7Ess2EQGMTpoMvzml07dgCHd4Ijy36iDYMIYYOdpPMt2pte/lKJShgtddKKIdkcnm/KWyRi5bDe
	QIScRDuVZI4IgGvgAB0t38ggCTLNsQcJnF57sF0sT4TrxoSEIvVMYNaaWe+DgNdtPPQpzA5Meyr
	0jpkLLB7XwbXKw46F+FrVVwppEwkwtweBDHqZagwDIJT5FcmzqEn1bKjoIfiElmWgXQb03EWkoZ
	roU0lthpY1P+P9HSED6hvBnWGguOE0XXBk8xidWRB609hfRkVtxxq9PTGqPGZGn4OqvMD0yc3Vd
	VkGk22reouUn20fmLlBOIUJ/VO5zTDfvOwDljpr363SPS6Gz9u68Ui7FDS4jaPy2JKqjkEdZ+IO
	m3EKAjD5zXChsyUuxPtoBcDB8mX3NGeBOo/222V+TUkjbEwY6vo6HQpoJzjKqzB8L2T/RYDIvvk
	FeFrdwA==
X-Received: by 2002:a17:90b:2704:b0:3ad:aa1a:312e with SMTP id 98e67ed59e1d1-3b945e67672mr1963705a91.3.1797410801335;
        Wed, 16 Dec 2026 00:46:41 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b94580ca11sm2192807a91.0.2026.12.16.00.46.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:40 -0800 (PST)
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
Subject: [PATCH v2 3/3] drm/exynos: mixer: Validate VP framebuffer height in interlaced mode
Date: Wed, 16 Dec 2026 16:46:20 +0800
Message-ID: <20261216084621.861491-4-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216084621.861491-1-wenst@chromium.org>
References: <20261216084621.861491-1-wenst@chromium.org>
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

In interlaced mode, vp_video_buffer() enables VP_MODE_LINE_SKIP (a
stride of two scanlines per field row) and programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing validates that the framebuffer height is a non-zero
multiple of 2 * fb->format->vsub (4 lines for 4:2:0 formats NV12/NV21).
When fb->height <= 2, the chroma plane has only one scanline so
VP_BOT_C_PTR points past the chroma buffer (and fb->height < 4 leaves
VP_IMG_SIZE_C with fb->height / 2 < 2). Similarly, when fb->height is
4k + 2 (such as 6 or 10), the chroma plane has an odd number of lines
(2k + 1, rows 0..2k), and with VP_BOT_C_PTR at row 1 and line-skip
stride 2 the bottom field reads chroma row 2k + 1 past the end of the
chroma buffer, causing out-of-bounds DMA reads or SysMMU page faults.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than, or not a
multiple of, 2 * fb->format->vsub. Requiring an even number of scanlines
per plane ensures both fields read an equal number of lines and stay
within the validated GEM buffer bounds.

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
 drivers/gpu/drm/exynos/exynos_mixer.c | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..4086bf0bec0d 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,46 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
+	unsigned int v_align;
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
+	v_align = 2 * fb->format->vsub;
+
+	/*
+	 * Interlaced VP scanout sets VP_MODE_LINE_SKIP and programs
+	 * VP_BOT_Y_PTR and VP_BOT_C_PTR one pitch past the top field.
+	 * Require the framebuffer height to be a non-zero multiple of
+	 * 2 * vsub so both fields read an equal number of scanlines and
+	 * never read past the luma or chroma buffers.
+	 */
+	if (fb->height < v_align || fb->height % v_align) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u not aligned to %u for interlaced VP\n",
+				  fb->height, v_align);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1169,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog

