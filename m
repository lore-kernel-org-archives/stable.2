Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410797;
	b=eKuEG2RxScWF9rCuOXWYozou6SS4IhXuvYteTn1s8dKzishd9z2VOTcas84Yy4srBWkq
	 nMEO33fT5FOEhZEKzCVqg9q7P79T2HnISk7UP8vf/+WYllqgbdYN5ztA4pOzadYhaWqxd
	 K63qTL79ZLYg/N6lTXHrnDFkEnzVUD6Q4Zgu5xNRDfvcU+Q3pl5LYLFpTdSYlY2WFdEX5
	 H3I7VIyL/kDpwdIFJtD8RlLoyUduE/tNE3v5vKX6POrb6tDVGoBG+mHG6tMIvoJtCXUHX
	 0ZRC8+xu7C8H2aafXqqA2YLeujnfogwieI/ExN0ZLwdVLSFNKXB9cEiaHBurX2V4NzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
	b=qjxFxbfYwgYTe/fFKdLmJVFTja9StAFFJ7KZ/pZmFOssQaeqKn5Rz3UNKZ+HK/V72Tqk
	 SK5lfG13YGFI+ET0PSJISDlTgf7ad9fg4qKvNljJduqWL60VP/7XcbUGUBezBX4gTSOjb
	 prFJnFzUTudQ+mps/xuOpl3LZJ1DCW6N4e7S6JtA374cXzuogWZoxwMTQgBgmtqd1G6W7
	 ypgbfEp3IF+7BwGnhjWqESkMw09bNbJJY/zRBfwSFzE/afQaYPczo7FYwHdpJjraYJAU8
	 Wb0EJoHfQEI/pMcB8EIkkvNs/98RF8gPqOVM/AkaEyiY3T3mjvMDytBIUELQFAKp67A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Z3php5u1;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7639F606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7639F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Z3php5u1
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1a4443407so9177565ad.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410797; x=1798015597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
        b=Z3php5u17LKQ0X7BH85wzJojVTWVaXposdsV8ORy3iHiNcpNFKTCnD69N+G50e29RP
         Rm0+vj7oXV/yJ77HpmfVgKotbjff40gMh1oNuraz7GSoCDCbA9SZIKYfMvBVG6tO7+Gz
         Vk0psKTH+HzgbUaDwqSgAN+7FDA2vO/Pi5LP4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410797; x=1798015597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
        b=p53+iWnESG1HZcuu3qP+7tvZ+rzosegwOrsX2bPR2WrYIbHR8IX/XkbSwSj7N3z7nB
         RbGbH0aAvmJalv8nUv54LmW+ZGBv4DaNHjnMII3CZ8F2UprGKC3OZ9kj8ggtNWo1Ro9c
         W5H/M7ZFgT0zy/MBDS5845dPHgEEsHX92hpGz/eT+BqB5ZzCuzI9jKJ4zknHKbk8YrWt
         dsVzDBTg5yoPFQNCd61nKKemzzFikOC6+Fkz5DttB4fRaYPha1tcYYB3PrPcybTTgJGu
         geT/I/0OlclNbow6+FLzeV69PVKdLBGuUNhD9ONO97t1x6OfkMgkGckg0pc66h/rfsRF
         xMEw==
X-Forwarded-Encrypted: i=1; AL+hErG/Le8F8DZNsqpCCyRX/KNfTlIZSBKc1gDxbYMUnAi8UWPyO9YrQF5+kArVd3l/Ioxw5ne44J4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCwSeFnYhF9ludAVqGl5918ncrmh9C+SOx+UpCSdaePo/QqjW3
	rs956SeehPF5lH8gKxWU8h4LjBSGqUtg0yTeGYEQvG6yoTtWq0M8r3LKilQTsLu3FA==
X-Gm-Gg: AZFdTZeJd+1lxSttze+8QMdl+mazKWtTlEEKndvca3BnWIPz9c1VWrKo4Tupdulxmdx
	zI7i+NAcALVmUzIiLo2HbqtFHMnJ7x8/ggzjFjZKbLOEyLnRc0MRtv9UwwBvTdERgb+NngfZH5o
	5aH4jHawbhmPRTA3VnKsjeN1AUsQG27IInqDH2zSOukgfTANYied1Q+LlRE011Jeda1gA08wQ5s
	z8ku8JvxHcdeWhSK5Lij2j+iB//ywAjK/2fK5o7n9gOd6tzNBkCaUalHp4qVAK8t8aFTANmLW0r
	ifp5qo+jYIDliB7pk4C22sGbkYSaG/IN1pcGlSwaBHl0LSQh5BnYpYyeTKMGiAQXXfE4H/ynnza
	cbOVQmWWUY4CC8XeoojFQLeO2K9r0qBOdlnqEEd3vUFAyplCXqi8M1CxSC1Roq/ELdrirVZ04F+
	4YzindyBzSK82mM+mqX+G+VQf1TINH0CdOtMpDan4LtjCZzKyRDr5fWzH7ZZVHQ0ASBYzURHYh9
	ZyUablVisMDVXDN1Nk00ofpDZnlnFfPcvplrmPQRL17cY/qLmkuZKHqQmnA7Pb8lcrxDQPpkd5a
	LX1DF0OJtP6d9QCvzR/T1JRPgyHgHZYkaekAL53X1mLElg2UFtXLO1oV506C4cuAZAN36aLcsal
	zQLSjY/U=
X-Received: by 2002:a17:90b:1dcb:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b94c9896a4mr1157502a91.24.1797410796646;
        Wed, 16 Dec 2026 00:46:36 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b94aefd74asm1710125a91.4.2026.12.16.00.46.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:36 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
Date: Wed, 16 Dec 2026 16:46:19 +0800
Message-ID: <20261216084621.861491-3-wenst@chromium.org>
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

mixer_mode_fixup() currently updates ctx->flags (MXR_BIT_INTERLACE)
using non-atomic __set_bit()/__clear_bit() based on the unadjusted
mode->flags.

This violates atomic check semantics and causes several issues:
- Atomic check callbacks must not mutate live device state. A failed
  modeset or DRM_MODE_ATOMIC_TEST_ONLY check requesting an interlaced
  mode leaves MXR_BIT_INTERLACE set on an active progressive CRTC (and
  vice versa), corrupting subsequent vp_video_buffer() programming and
  mixer_irq_handler() VSYNC handling.
- Inspecting the unadjusted mode->flags instead of adjusted_mode->flags
  leaves MXR_BIT_INTERLACE out of sync with adjusted_mode whenever an
  encoder or bridge modifies the mode.
- Non-atomic __set_bit()/__clear_bit() on ctx->flags in
  mixer_mode_fixup(), mixer_enable_vblank(), and mixer_disable_vblank()
  can race with each other on an active CRTC, since atomic check and
  vblank enable/disable do not share a lock.

Move the MXR_BIT_INTERLACE update back to mixer_commit(), deriving it
from adjusted_mode->flags with atomic set_bit()/clear_bit(), and switch
mixer_enable_vblank()/mixer_disable_vblank() to atomic
set_bit()/clear_bit() as well so all runtime updates to ctx->flags are
atomic.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 0df5e4acf584 ("drm/exynos/mixer: replace MXR_INT_EN register cache with flag")
Fixes: acc8bf040c39 ("drm/exynos/mixer: pass actual mode on MIXER to encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 5da871e5ac9c..840d6911043c 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -512,6 +512,11 @@ static void mixer_commit(struct mixer_context *ctx)
 {
 	struct drm_display_mode *mode = &ctx->crtc->base.state->adjusted_mode;
 
+	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
+		set_bit(MXR_BIT_INTERLACE, &ctx->flags);
+	else
+		clear_bit(MXR_BIT_INTERLACE, &ctx->flags);
+
 	mixer_cfg_scan(ctx, mode->hdisplay, mode->vdisplay);
 	mixer_cfg_rgb_fmt(ctx, mode);
 	mixer_run(ctx);
@@ -916,7 +921,7 @@ static int mixer_enable_vblank(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *mixer_ctx = crtc->ctx;
 
-	__set_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
+	set_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
 	if (!test_bit(MXR_BIT_POWERED, &mixer_ctx->flags))
 		return 0;
 
@@ -931,7 +936,7 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *mixer_ctx = crtc->ctx;
 
-	__clear_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
+	clear_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
 
 	if (!test_bit(MXR_BIT_POWERED, &mixer_ctx->flags))
 		return;
@@ -1094,11 +1099,6 @@ static bool mixer_mode_fixup(struct exynos_drm_crtc *crtc,
 						MXR_CFG_SCAN_HD }
 	};
 
-	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
-		__set_bit(MXR_BIT_INTERLACE, &ctx->flags);
-	else
-		__clear_bit(MXR_BIT_INTERLACE, &ctx->flags);
-
 	if (ctx->mxr_ver == MXR_VER_128_0_0_184)
 		return true;
 
-- 
2.56.1.987.g2ec0ab4260-goog

