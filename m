Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410793;
	b=aRyIor0fA1LI+I0LMT6XH3BYGXWIklCyxcnlJMwT9CunrD0TpDhaFrXB289iC3b2+Yp1
	 EFGsnatxRtrdbTantVWsYvTJKLyot19/2GcI+YAIr8abKsbfnWrm1/RFhR/RNgYNrwnuz
	 jmXs9roZvuYHRhxRlKJZvfkXoaTukkSREWvYyRAo8+4/A4tFWyhjUkDk++xe6VXn48+wB
	 103zkhALT9XI1tWlRgS5If1nM8rqBtOSXaqmA9c8zzq3Ba5zn5FHE7HavQWTdq2Vg6zkj
	 BFiAACby8lKTGaXP+vrWwrDkWFumeBLPumlkGlFqPZmS19Pr1SIR1a3HNOMYLrF3JLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GxhHF8Ao8d4RT7xV6EfYZgpeWaaj1dz0hUxYdKOtgP4=;
	b=juilp3UFOZut881P4U3VA2J9peCsHOoI+huP5EPS+FDC1FoiHsdShHuFMm38LlWo+6P3
	 3ITYycsVSPw4nn9UWryAmWHU9uaVHPXeZ/s05W/0iuFt7JvS1P+P1g951XuELjEouFK+O
	 mk0NqrMJz126fX6cO68aqAJqfd9lHCLCDdF4JFlnARpClvXgMDmytlmBx5KPg2//kmFV+
	 xKUude0udl1E3UrIxY3fgaZ4SdB6aUIY9q6N08aAM4S+pEmgqV8fvlDfG+X8uJHUjHa16
	 uGvGMo06BA/3uV0JdMzGa758adNUBmprWRkoKXlYGmJAg5eLVkMGtuegQ8tVvDUSG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WLg5xr+a;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D524606A684
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D524606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WLg5xr+a
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1015353b3a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410792; x=1798015592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxhHF8Ao8d4RT7xV6EfYZgpeWaaj1dz0hUxYdKOtgP4=;
        b=WLg5xr+a2Uhx02dWMqW2Mp7YnX1krn6I2t/o+WXIwQLzr8P8Wj/nayM6NdeNGLGQFz
         PCjk9d6t2mT5quCyvzJcq6Pl+pDvM080zXkDn/NcME/d5HQe2QWVFpGdV0bxYCYaqSYF
         C8MlgRScc1I6Ggu4aqv2hN6+Bw+hUxTbqvoX4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410792; x=1798015592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxhHF8Ao8d4RT7xV6EfYZgpeWaaj1dz0hUxYdKOtgP4=;
        b=ZB65Leexc4OQP793nZ8Cd9LYss/AbNWxo8ySghwPVmJ5DL2QDm8hH9xYY1kvgn2wjc
         ZdLus9ZUWQfCO90GDJG7KuN3eV+xghcfaZ/WWLcBD2DTT/tobnW9l063awIq2vs+Yt5B
         bFzpUxWEzL2o0dnGMj5z63wo7ahVGVO0FBN7+ZTQTXWXr9+h9Hn8O6LTL3O9MGow/YrB
         JWKM1bsINg1czLi5QrxM0yfKXS/IuxnPIkbnPqf34hR2iPXnPzbeT1q8Vsa8MwZQR/Kc
         oRhcuYRLFwU5QofVn2+IJvtFkKiLJwlHakN/XOOdUMag3HfAFJhC9KgWGQbmNghvD4sc
         olIg==
X-Forwarded-Encrypted: i=1; AL+hErEMvRelOFLVQj3baClihaUWr+AOclWFRGx4yeHropZOVK5Vuld3tanYxNnX1ABY89eR8GBwW8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFYC35pUlYoqJ0P7V2+9APDmGmv3ISiH+wvoogwDQ/Z9vQSozX
	0PZRmHtbVZPwWdnmTBygWggtfwAmk7KQ5gOEp7OXDOmGUHKWwhdUTWPMRiG2lLqPFA==
X-Gm-Gg: AZFdTZfbtS5R6Ov0CEdXiRZnqSaeaC5hqYnW09xNHhHgLdeEY9n19jPJGU0yx9xBMhk
	Mz9CncvOFw+D/d7YuVO9RrcBeBkgwZ+w2eGfJpunod0QY3kpB0faixNIiSMjaKekOw64Mw4PJKY
	gNBwsRPUo5rAYv/yvcxq68qBmuH0jFtTnhwn/9BOOk5FkPq7vXCryHNsBaBhTnWukc7vX312uI2
	guBvK2Fzki90DgizSqg07JuIFXmCSfpEEeN39n4kJRn7AXJA3zwFfRkA0syEYrsEay9Fd097tyx
	L/RKY/y8/x0U07PMEbZ3n/VS+kjlsWtuYN1wi4GJVzBKOBDLbVoQGhXoUhTkVfsrHgpG7Rld9nE
	Vs1De65I8y2On4gFEpOD0erIwyrcRo81+LRifErjjUyYvEoe1X/nh5YPTyuAa20Dc80Ntv6e9Nb
	+rrcPreFoRsrIoGnk3HONQ95ndTDFHBHuBOjl8A2YX2N1kOU8zkg1Y+l7h6Bumayss9FBlM9QH7
	LLN5BHu8sAURtnPepmytSE5X3TlHiw0KND6/H5hgx98B3sLZcGH96eQSvQqxmBOPQfkwaO9DtS3
	NiAitdl27Mrckg+F8hf81OdHFnvcGPp4yshNeMXX6dwaqbVNQ+7Ok3HuSRwx+8h4rwyJH5DDZrk
	CV7bHIA==
X-Received: by 2002:a05:6a00:909a:b0:8e2:273d:5762 with SMTP id d2e1a72fcca58-8f09c431c56mr1370843b3a.0.1797410791908;
        Wed, 16 Dec 2026 00:46:31 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef79aed4dfsm4296609b3a.26.2026.12.16.00.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:31 -0800 (PST)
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
Subject: [PATCH v2 1/3] drm/exynos: hdmi: Move mode_valid to encoder and replace mode_fixup
Date: Wed, 16 Dec 2026 16:46:18 +0800
Message-ID: <20261216084621.861491-2-wenst@chromium.org>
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

hdmi_mode_fixup() currently scans all connectors looking for one whose
legacy connector->encoder matches the HDMI encoder, and falls back to
copying the first valid mode from connector->modes into adjusted_mode
whenever the requested pixel clock is unsupported.

This causes several issues under atomic modesetting:
- On an initial enable from a disabled CRTC, legacy connector->encoder
  is still NULL during atomic check, so hdmi_mode_fixup() skips mode
  validation on the first modeset.
- drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
  ->mode_fixup() even when neither mode_changed nor connectors_changed
  is set. On a subsequent non-modeset commit that includes the
  connector, connector->encoder now matches and hdmi_mode_fixup() can
  silently replace crtc_state->adjusted_mode without triggering a
  modeset, leaving hardware state (such as Mixer's MXR_BIT_INTERLACE)
  out of sync with adjusted_mode and skipping
  drm_atomic_add_affected_planes().
- Even on a real modeset, substituting a fallback mode into
  adjusted_mode leaves the HDMI PHY and timing generator programmed for
  the unadjusted crtc->state->mode (failing the PHY configuration
  lookup) while Mixer uses the fallback adjusted_mode, and traverses
  connector->modes without holding dev->mode_config.mutex.

Move hdmi_mode_valid() from hdmi_connector_helper_funcs to
exynos_hdmi_encoder_helper_funcs so both mode probing (via
drm_mode_validate_pipeline()) and atomic modesets (via
drm_atomic_helper_check_modeset()) validate the HDMI PHY pixel clock and
reject unsupported modes cleanly. Replace hdmi_mode_fixup() with a
minimal hdmi_atomic_check() that drops the broken fallback loop and only
calls drm_mode_set_crtcinfo() when mode_changed or connectors_changed is
set.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config helper")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 65 +++++-----------------------
 1 file changed, 11 insertions(+), 54 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index ad36446c6bbb..149dcd9492df 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -930,10 +930,10 @@ static int hdmi_find_phy_conf(struct hdmi_context *hdata, u32 pixel_clock)
 	return -EINVAL;
 }
 
-static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connector,
+static enum drm_mode_status hdmi_mode_valid(struct drm_encoder *encoder,
 					    const struct drm_display_mode *mode)
 {
-	struct hdmi_context *hdata = connector_to_hdmi(connector);
+	struct hdmi_context *hdata = encoder_to_hdmi(encoder);
 	int ret;
 
 	DRM_DEV_DEBUG_KMS(hdata->dev,
@@ -952,7 +952,6 @@ static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connector,
 
 static const struct drm_connector_helper_funcs hdmi_connector_helper_funcs = {
 	.get_modes = hdmi_get_modes,
-	.mode_valid = hdmi_mode_valid,
 };
 
 static int hdmi_create_connector(struct drm_encoder *encoder)
@@ -993,59 +992,16 @@ static int hdmi_create_connector(struct drm_encoder *encoder)
 	return ret;
 }
 
-static bool hdmi_mode_fixup(struct drm_encoder *encoder,
-			    const struct drm_display_mode *mode,
-			    struct drm_display_mode *adjusted_mode)
+static int hdmi_atomic_check(struct drm_encoder *encoder,
+			     struct drm_crtc_state *crtc_state,
+			     struct drm_connector_state *conn_state)
 {
-	struct drm_device *dev = encoder->dev;
-	struct drm_connector *connector;
-	struct drm_display_mode *m;
-	struct drm_connector_list_iter conn_iter;
-	int mode_ok;
-
-	drm_mode_set_crtcinfo(adjusted_mode, 0);
-
-	drm_connector_list_iter_begin(dev, &conn_iter);
-	drm_for_each_connector_iter(connector, &conn_iter) {
-		if (connector->encoder == encoder)
-			break;
-	}
-	if (connector)
-		drm_connector_get(connector);
-	drm_connector_list_iter_end(&conn_iter);
-
-	if (!connector)
-		return true;
-
-	mode_ok = hdmi_mode_valid(connector, adjusted_mode);
-
-	if (mode_ok == MODE_OK)
-		goto cleanup;
-
-	/*
-	 * Find the most suitable mode and copy it to adjusted_mode.
-	 */
-	list_for_each_entry(m, &connector->modes, head) {
-		mode_ok = hdmi_mode_valid(connector, m);
-
-		if (mode_ok == MODE_OK) {
-			DRM_INFO("desired mode doesn't exist so\n");
-			DRM_INFO("use the most suitable mode among modes.\n");
-
-			DRM_DEV_DEBUG_KMS(dev->dev,
-					  "Adjusted Mode: [%d]x[%d] [%d]Hz\n",
-					  m->hdisplay, m->vdisplay,
-					  drm_mode_vrefresh(m));
-
-			drm_mode_copy(adjusted_mode, m);
-			break;
-		}
-	}
+	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
+		return 0;
 
-cleanup:
-	drm_connector_put(connector);
+	drm_mode_set_crtcinfo(&crtc_state->adjusted_mode, 0);
 
-	return true;
+	return 0;
 }
 
 static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
@@ -1580,7 +1536,8 @@ static const struct drm_encoder_funcs exynos_hdmi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_funcs = {
-	.mode_fixup	= hdmi_mode_fixup,
+	.mode_valid	= hdmi_mode_valid,
+	.atomic_check	= hdmi_atomic_check,
 	.enable		= hdmi_enable,
 	.disable	= hdmi_disable,
 };
-- 
2.56.1.987.g2ec0ab4260-goog

