Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319468;
	b=i+FaYMiTutgTiikrPKR4tzFsam9SPS4nTjPfqHBw1H0qw03WHFSPekuejfpUwvS0T5Nz
	 3zNP1JQg7VRiNVJm4GbDemHujDHdZJQPMGVG4XXd0E77fgHyZ3xbLxyAtxNBenDDNqqCL
	 xGt5HCO71SkzJAOdyllJ+xdY5lW1ut9L1EJnVu/boIvYhz2nXb2r9t4UudO8L2Gqe42H/
	 rfv6u6aDo9E1ePE+xEYKBNZw2Xbgg+uHjGPOVIKO0NnxBKlFhaOUqOpvtiao34Du3EKLV
	 uwwDyadhTxFUO8T5R3fY9PurDK1UyeIxNKEkg/J5ihztMa/CNia2eBXsmKjKPiLd9FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
	b=PfLSy017iD/Ap3dQ4z7SI7bvkjXc+t/UhzPC6mWoC03TkvuGlmlfFefmHRGxJCOrpDxw
	 VLnp673Bfh8RirV1N0jMQokPTiBG5Dt1JV5DP49T4na8dI/Uuq8QaEyCjkpPekAkw/8a8
	 fMl9k1GPY8/Uatqs6TQA6//BZmvw/yR2wSyzzM78Fgx0l4JyA+MQq4YXaJ3HIPwzx/Zu7
	 YPBOA4r/vvU1DNxGwaFyXcpipJhLICQAV5yzHk58wqRxInOMLW0aZbNO/XJ7fOEkWsTQ1
	 EFatND4UEci1R+Rdj3V9UCF/sGdKISiHDqR2ZSmI/27p0a4dM2AKvXqtnTyS6q9rpCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=E9y8oklP;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7910606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7910606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=E9y8oklP
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso229270a12.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319467; x=1797924267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
        b=E9y8oklPYwmMKaPIBBMtXm6rpOftjGkh/gmvfYGoCBtGa8rwe9AYrMbH4Dq0aZHoM/
         ztkRYgJxVia7I/kG3Gegiq07F65wuDWpoHhAUp4nHfZwHseUeyysm4IqGkyWGO9C31uE
         MUcIJWjtP1BZc4bMMjqcpMf3OKwhF1CdG+yt0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319467; x=1797924267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
        b=1zeUiMtxzSkNEh5Tr4LAoCGCNQAXeX0eRoQLnjW3nwcDORzHUqxJ3dG3ez+hX7cIQK
         F04ccvqxKtq5NkLLWbNGc0++s5vWu1UHhZT6arDms3+rVdnEtTyJNUSLOB5y/ucPYmNO
         WKDZjH1D9vfP1BY9rSS0KKrJ5XL4DIWZNHb00HWMPpdN39FfKulmbSnvjtSoQY/65rew
         6SkR+srKBJ2W6nGW6+xiQe4dods9/ZXmiySxV9vKSd3EnsLKw4jLxKYkmurbUSpeOvfR
         G+KW7YwXotE00Fl505lCr9qLe74SYgaCIrePPUPj3hgcj4lK7mLujfzBIIje32d+BbcA
         XUpw==
X-Forwarded-Encrypted: i=1; AL+hErHgIO9ziqyA33gidtPVwCVsu60RRk1bNjGvUS/TJg8wOo4VoKF8p0stNMsFXasSitzmPJrHXeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SBawy6y8dZqIZhzxk6Lf7IOCXRBsrUmNYgfI106sdvtU4Aart
	Ug7jeknGKOyTjn+jKD3kjXRl3u8TSxXZ86IX2LdIdcU8nVzKbCWHY7+mHoE3bZ9LuA==
X-Gm-Gg: AZFdTZe2vUBoaPYsNu3vFC5mLMgiZnat96PYJf5Ct9spwg8dNyi9JTAPvejHSBL5GvV
	+9S18s7Ng/G/f2/kDy80GGYgPDsIEA4z2FIyCmXEU8ue9P5DcbqES78vQck2DGzpJINTONdbPNG
	5d7TnK4IsFxwIPs496vGkkUbWV1bxyUVh/Vu79mA5fklr6tZ4AgpLYapFtWr0sBlZczcW8Njsqp
	0oiqXgOkVxhfeqx9yK8OKe5hwyoCQo6ZI8ntEKhL0cHq4BgIVqDZxxUlcbaowOMYwVVDzakmAOK
	0PxzGUHYhmXfhSj/jV5bhWFfwjqUYIYWwBLd8kwJfPCLo+Jzju9yxy8+XWdtbqOWpj4AGRIY7kp
	DUteq72rrzpmzwD73nElB0TwjOkmTuP2V6GAIcEWwsrcyR9EjEd38F7qtrv1pROx7PyjFa7qjvx
	WVzBqG+1nCXCcrBSKIvL0S1TPcDPPyX2AZE7XVJJhOuoXoxTLybJi57Sb5kVuai3rrHJPsx0qmg
	iIs3QxCeuiTjwAlBwOBKEtMkhtwtzW/giDP5sYsq2uqJ7luouDTx4WwhofSsRax45kprFbOKk4U
	6aOP+zx1Q2R/LnHM2wKEWg1IaCK2DImVod7Jva3UzZUOIgZv8Ckdin/8H85FZgpcVsgQu0dCPTE
	8KeTOig==
X-Received: by 2002:a05:6a20:258b:b0:3e8:b7fd:628f with SMTP id adf61e73a8af0-42340c29fe3mr9077797637.22.1797319467332;
        Mon, 14 Dec 2026 23:24:27 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3c8487effsm778196a12.29.2026.12.14.23.24.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:26 -0800 (PST)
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
Subject: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
Date: Tue, 15 Dec 2026 15:24:12 +0800
Message-ID: <20261215072415.2975393-2-wenst@chromium.org>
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

hdmi_mode_fixup() currently scans all connectors looking for one whose
legacy connector->encoder matches the HDMI encoder, and runs on every
atomic commit that includes the connector.

This causes two issues under atomic modesetting:
- On an initial enable from a disabled CRTC, legacy connector->encoder
  is still NULL during atomic check, so hdmi_mode_fixup() skips mode
  adjustment on the first modeset.
- drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
  ->mode_fixup() even when neither mode_changed nor connectors_changed
  is set. On a subsequent non-modeset commit that includes the
  connector, connector->encoder now matches and hdmi_mode_fixup() can
  silently replace crtc_state->adjusted_mode with a fallback mode from
  connector->modes without triggering a modeset, leaving hardware state
  (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode and
  skipping drm_atomic_add_affected_planes().

Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
directly instead of scanning legacy connector->encoder pointers, and
return early when neither mode_changed nor connectors_changed is set so
adjusted_mode is only modified during actual modesets. Also call
drm_mode_set_crtcinfo() after copying a fallback mode into
adjusted_mode.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config helper")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
 1 file changed, 14 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index ad36446c6bbb..a961bf3718e3 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encoder *encoder)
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
+	struct hdmi_context *hdata = encoder_to_hdmi(encoder);
+	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+	struct drm_connector *connector = &hdata->connector;
 	struct drm_display_mode *m;
-	struct drm_connector_list_iter conn_iter;
 	int mode_ok;
 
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
+	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
+		return 0;
 
-	if (!connector)
-		return true;
+	drm_mode_set_crtcinfo(adjusted_mode, 0);
 
 	mode_ok = hdmi_mode_valid(connector, adjusted_mode);
-
 	if (mode_ok == MODE_OK)
-		goto cleanup;
+		return 0;
 
 	/*
 	 * Find the most suitable mode and copy it to adjusted_mode.
@@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder *encoder,
 			DRM_INFO("desired mode doesn't exist so\n");
 			DRM_INFO("use the most suitable mode among modes.\n");
 
-			DRM_DEV_DEBUG_KMS(dev->dev,
+			DRM_DEV_DEBUG_KMS(hdata->dev,
 					  "Adjusted Mode: [%d]x[%d] [%d]Hz\n",
 					  m->hdisplay, m->vdisplay,
 					  drm_mode_vrefresh(m));
 
 			drm_mode_copy(adjusted_mode, m);
+			drm_mode_set_crtcinfo(adjusted_mode, 0);
 			break;
 		}
 	}
 
-cleanup:
-	drm_connector_put(connector);
-
-	return true;
+	return 0;
 }
 
 static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
@@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_funcs = {
-	.mode_fixup	= hdmi_mode_fixup,
+	.atomic_check	= hdmi_atomic_check,
 	.enable		= hdmi_enable,
 	.disable	= hdmi_disable,
 };
-- 
2.56.1.987.g2ec0ab4260-goog

