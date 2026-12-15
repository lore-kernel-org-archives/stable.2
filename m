Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319472;
	b=ivqDAfXO+uUMUrgYzifLTwCWwvaO1Ek20x45Ad/qn47pSvD3HEt53nT5E709/PKSM4oF
	 Xz+SFkmwDfNL/zsFz/np9toX5khsBQ53V1nkcutM1V4OuTM+mcd3CZ8wjQZ4r+MyUPJB2
	 ej+4mKXHB3hQsaaFX0v6b1LPPe3oU3pcO3Yk/vDAKr+pDQsXDWCnyRg37P3Ijsx7d1MV7
	 ZHqFF8vhEr1RKOBky90T7eh9XztgDt8QKXXxdMDQoj01h8xRhPG5DBGvJgtAfLl9ZCwTe
	 CozjqWwuiPlFQiRcKmzLGLC9ETDRfNWNwFKF2sKj86E9tE/nQ2GFLR4dCYy0qyYYWSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
	b=4MJVF8fcv9I3NEBs7DudCwDdr12Dc9To4BW/msQvDqnh5LMFjBdSkETApjMKuy30RrXF
	 nNimRSXlaxaT3XLkfcnTvjh5l6vjbKexk8YVDbf/abAT5/JvirQwMX2KodjRKNKrPOm3U
	 IV3Oh28rAT1KizY9OWIdWCN0ZsXjqG90hCQSNijFwWPOvhQ9LWvKolGen8PySHqcIkerA
	 0Lhp+lmvBQqOwglhjxAuOEujNMIFWUGFim5fAAIIH6TFulxaSSfod/EIHPdvR0kunnp3Z
	 NFK7saVyHhOELUZ12+y5EygMpiN4rk2nKxeUP4SpOcpOSOLj67vwgnMhI52xX5gOsDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=C8uzOgoZ;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE9C606A336
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE9C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=C8uzOgoZ
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b439e37813so256077a91.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319472; x=1797924272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
        b=C8uzOgoZQFzbL1yGBzH7tWuf//cEOGUzYPoL6LiDVFZbN4x/Cdei4eVZq/v7yLJIOJ
         KVCRtejHjTqC7G8gPCztDg+w/nnLXCv+8RujBb6/WH9A43ob6ZISgl1YPz5BBHuIWlV5
         Oty/Q9LVzUSJA4gColo/VlQ3LAlZh0nBZdvjQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319472; x=1797924272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
        b=YkRDZ+x446hLptnZVfTuqAuHng8mo5pNEPF/jZmGvd7lNOlrGuYwQF7lOpYJ5LCL7i
         B2yjyGZZuGqcqgKsn9cMI5u9mEOnrZf53TuN2QkaN2dwwGENKqpln0I/z8E5Qjdiedoj
         yTM3Xg2YR029rfZQssfpk8FudS9S/eO5zpYf9CwMgFqeH2VaTr2AWXfLiWPEpQAL+Q4+
         btMkFUTAeoQSWmSEKnSVBewKbp+nkz6AO+ehOxS7YLSXlHezuHdHxBn9iFfzZjO7Nci3
         1Zj3HHdrjMHvKfYvq2oy2cN+2su8ng2dHcnnkdVKd+CB1tlMn+2DsGZbcEBNPZ0X2QYt
         9FcA==
X-Forwarded-Encrypted: i=1; AL+hErGAWdPaR2vWoXSiMurtmo6YtiG6UKnUjoeWKeFwmh8z3Wgtp8UfgLcQ79bi3qlW/yHgJT9sm1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeiRaO8MND2qHs40iLo5UUKn82kQkswK+TKcBu2oY7i8mUdtgH
	Jtt+d+BS3UmWyiQMEfEFDeYRIpUSWfAG9ryls5tm2CY/AdtVYZi82UZTKp9BaujA8Q==
X-Gm-Gg: AZFdTZfOpFluBIBcAP/nyCT9n/0eFKueNfSV3zdN0/d9fP8P7ngvkyW/8VQpKHVetAi
	gptTNppp49CCYm1AH1ETOW3Iw/mBtO8ex5GLhip/un8Funh83Sb7a6uHqLOBiIS1DrrkCsqf5vn
	bYjf0FgXCJ+KzrFrA1NWU48a7QmhmJH30POqivR4knrkShpHKPvupRdT8Ie5/bN/jiCtp5Yy9/W
	cdwYQ2Ftmp/NUk5U+uj85XgOlzNVzLrLVYhEyGj63PGsTpF1N9hnz/ZMqkKgU+WR+VwJNVZqPN6
	GvAlL5jQpC7KLenCOYeG35ziURhoRmJ6XB8P5JHP27g33J/1Rtbhz5rRSL41ckN1zSGb46GYg43
	TDlTh2Pec5FwJLr6tHFfWTBnE74AGzlh8UF1/gfWwln3j/FM7JFsqoB/+e7ANNazL1e1x7lTm7a
	VAZutz6cR2dPIwGCRIFJlGod7H/bCEPq0IqAZwOURl6XgMADvNDPpzmIuHAbHlKWIMXoD8YnAP7
	E8J2+R1mC+FeS2buf+YC8eYIhLKPFtrPBpcKp/w4srEuSZOAaCCL+gsI4hO3SxFf6xYFFNIdk7Z
	rIrHTCSWzcSrMSr3P0r00HVvfzCSkIoLEQ3OTMFoo9Sme5re52fbDvKrsNp+JT+nwASrWAx9iu9
	Z9ja0UA==
X-Received: by 2002:a17:90b:1dc7:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b9314ac83fmr1118012a91.35.1797319471751;
        Mon, 14 Dec 2026 23:24:31 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b934bbbedfsm2355789a91.12.2026.12.14.23.24.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:31 -0800 (PST)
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
Subject: [PATCH 2/3] drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
Date: Tue, 15 Dec 2026 15:24:13 +0800
Message-ID: <20261215072415.2975393-3-wenst@chromium.org>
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

mixer_mode_fixup() currently updates ctx->flags (MXR_BIT_INTERLACE)
using non-atomic __set_bit()/__clear_bit() based on the unadjusted
mode->flags.

This violates atomic check semantics and causes several issues:
- Atomic check callbacks must not mutate live device state. A failed
  modeset or DRM_MODE_ATOMIC_TEST_ONLY check requesting an interlaced
  mode leaves MXR_BIT_INTERLACE set on an active progressive CRTC (and
  vice versa), corrupting subsequent vp_video_buffer() programming and
  mixer_irq_handler() VSYNC handling.
- hdmi_atomic_check() can replace adjusted_mode with a fallback mode
  from connector->modes whose interlace flag differs from mode->flags,
  leaving MXR_BIT_INTERLACE out of sync with adjusted_mode.
- Non-atomic __set_bit()/__clear_bit() on ctx->flags in
  mixer_mode_fixup(), mixer_enable_vblank(), and mixer_disable_vblank()
  can race with concurrent updates to other bits on ctx->flags
  (including during the initial enable after boot, since exynos_drm
  does not call drm_crtc_vblank_reset()).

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

