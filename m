Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411008;
	b=xhfzPRDwzKuR7eWEIp7FpLL46fSJu+rbrAWU2C8D0aNeUthDtACkdXOP0cuFWJIybVgW
	 xizFQ6T3V7hFaoX6KveWxevW3NHUhTFt5uLXZn3RoXD2mOyI/2LJ2G+HbgNEEMdHFKrgM
	 y9oMMjx/IRJ2SgL1qojCvIEU101twGEdL5u12S8iwM8Nb7ZlO3/9WJPCOkTNXvKdzeImi
	 8qRCWrjVNNLN/3bgk+0FYWtQgiwXVPlmfUploLcNefpwPD83Q6poOExitgkw1xVyLsLFP
	 yEfHTFquoLicsQeWoZh37IKazt0/HV9kIIkfXSnSECIxnPP+YCfdXh3F5LQnDSq1n0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
	b=Ou7Q9D8tyia1BkOPO1z7JkaE5Z9loDFWttZ5a76IB5yPLYARMHSn8561JApNudWLAxwP
	 97p2vYaw3FK1k5y/SVN2a9NdIj+Yw4bwFmGp79Cpv7Pb4kxy12hhnL5YVxMO4YDhHgFG0
	 klM1ldk1rn+HTPgYgdtxPhi/qsmBqZX46pmzDtbEgC1lT2FMf++8yj6zTBICxIAkmf1+W
	 P3ORsk9O6gxaPXVbc4m/g/okqpixH+VI69g+XjdnD5UcGEEjkTsma5tL0DxPvBCqzjwld
	 p0cU0ybhqSoWvWsgu8jOT8t9lFO8jlgSscGT9BDnzgoHg3cCL/x0QmxH3jAgc2vXeAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3gwVzaH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9C7606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3gwVzaH
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55410acdb0so245513366b.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:50:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411006; cv=none;
        d=google.com; s=arc-20260327;
        b=RbpV/Jxom/TDklCHmrmHaYqxu/Kf6ytxPCUvKmfUGraPOb5FgZILKKf/5SC7QH0oUl
         8rG5fCA7RmYe+CdfQugQ/HEo8GEl/0GhVBBpnx1GZkylJ1dgnj2QOi89Lt1P+5te83Hq
         KmWXS+MIVbuJZlhsY4mA4rggi50UO0VZpKp6n0CeGVkbFKfSEtOVPFVA8COEtpFojWwf
         rWwBfK6aYuYnXaWSroRYw6gM6ljzSiu4+vfWC/QEYgjUtCP0ANXsDrfeC0AWdBfxTpZX
         XHFXv3NvRnqkE0ssRKXvcQEaNpOMnFwcYDVj+PqCTKOaNzJBoiq0Kg0Czx85FlQ+zF3H
         DU8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
        fh=HUpp6ZskOKdrycUWYGx8mvVW2wo4Oz5mAfbLibSsbTk=;
        b=UIgD3Pfl9EE1YnxSdR9PhFDwqnqLEyoqKZY1kemysUhP1z1NSyvAL4eBKPu3LV8Tav
         bIiKIPvXpekGaVJQAfalRd+czQW8STI5oWQngxkpEuuK0rkq1qLZDjQc7xh54Nc2V6Cn
         1xY3GyKuaLujjLol+uXU+eMoCXHqOKWd9UZUxL+HSno0quqe1zRVSAWWl2vLiihhxbTg
         AmHtcmw0mT3FzHmf/4SwjEGUzLzkue74Q9IHDjrbTNd/amcw/DRqtoesqTN6X5/nRh77
         7QWk0HkfHD7fXBaFX74VgkBQKyhHwn2x7mXx1ujsmVzabsX/WuBzoHlLSCULyviQ3Ya9
         Pm3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411006; x=1798015806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
        b=f3gwVzaH0m2RHuH1GRQoFb6yIQhd0AkYcmBvPlCDpQKnqnMatQpyFB6AKo0umQaplV
         csDiusExKRwdI24pAmzcxQzjYOJdhIC7prDnUOWRg+whZmgw5EHs4IizT84ggAcTJcN2
         n8ovH+KuyzVrz6kVyw+h0EjGTs25KzIPEsL1xvu0BjR9q0K3msTBrCP6S9I9ikectDdj
         mKKFl4Q9LRgDwPO746jQS+2x0miHUc4Sq3bks0pRXK+TijeW0K5GPFhP9kcOJJ0CPlTg
         p8E9Mk6/xpAbjyWSX6zHqLDPXtpXVmQpXqYuUUa0jNVBONRsRAT6sBuNraFJD8EHw8za
         yJcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411006; x=1798015806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
        b=pYATtH9halVTfRpnQUfe9PYWwN6TTS9Bp+cZzLjAUd76FAR5jeYlYWWJnc0hv4WwQ/
         JTlTPONUQTVcPfLgmSAV032DFSDSw7UnfcCIe0+E675xpTq7K0g8alqEuDyM52U+duJq
         Pn8X+bVbb3BxV5FihvhRiot8oYvKZN1Tt1MBd7AwzqBYo3WgE/pVCcLo5RfBhFDhjhfv
         CIE/gYQJeNtRFr4LxD9KywG4HZefC5Gkq9ts3EE0lBM8An/V0KWV8vfmfUCUhTiQymZK
         cq422B+84k7v+5xmbicyVn59dyp0WuS4TS1B/ux+qzdVS8xp4bdpThb/vzAhT4+6UPbH
         P1mw==
X-Forwarded-Encrypted: i=1; AL+hErF+oQGWAsEdmh6A6fRXToGZ764zDxQlPLWYC99uDwFX6EFyZg2rbNoZTEqYxOTzgkhlmgSSSBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2HOAxnFRSBcYgRHn6lfHkHO3eSEzTP6kGlZWGRt2AU9uPSu/I
	G0R9CZ6XhJEfRD/AiKmMBfLEhFRvl4ZVlEpKQMncMH0q9cohCABnzIcwMbTURJ+i5Q+1lXKmW9f
	YuiNQDXdMRQvMtFIrRZx3nj9fCVz2oO0=
X-Gm-Gg: AZFdTZdAtN7OQZLLfsg8KrEfHOcdkeLavunSfAoPVbYdq8j7cgJ7YPmOtrJ4/jdoSuQ
	KgZTHqfbvN0f7chB1sfXY+nxwRUI8TP/6SmkqdONaUwHSQv9qctpN+o7OnmXYevZlJUH+e7HjLP
	nJpEbD1xIeATpuHb7H3MVSv5qqg0NP/Nn/cbdG7i8FORG5aKZtRZktd8dVXdvRZbwNa/O6RkhxJ
	W9GmmISCk3IZTkk8RJA4cHS6tFQe1qQpO4pph0tvA9nbCJfrZaXujkgTr/ZVmXMhvdzCHMO+MYC
	qfcvCyQvm9f4l3P82yKOZzazBurI7yWcZ2dt4vpGRliMCzS4rvp2X8KO9A22NZ1usX4SC4iRQLp
	oLX23bwRw0qvwnZ8vhv0xorqygjcK58LxqEhpOw+7A3r0z5QnuuzoyLzaWpFmTIXPPVk4ozyEnq
	xzmmREltvPNM4TsQ==
X-Received: by 2002:a17:907:e98b:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c5674ff9e4cmr97096466b.13.1797411006317; Wed, 16 Dec 2026
 00:50:06 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215072415.2975393-1-wenst@chromium.org> <20261215072415.2975393-2-wenst@chromium.org>
In-Reply-To: <20261215072415.2975393-2-wenst@chromium.org>
From: Inki Dae <daeinki@gmail.com>
Date: Wed, 16 Dec 2026 17:49:26 +0900
X-Gm-Features: Aa3M54ouXAvwPUDbZECSchlSMxyoj1B7N_CCXT3R-EJiNJ9CXpT-8Hy5cCSBXfo
Message-ID: <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen-Yu Tsai,

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 4:24, =
Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> hdmi_mode_fixup() currently scans all connectors looking for one whose
> legacy connector->encoder matches the HDMI encoder, and runs on every
> atomic commit that includes the connector.
>
> This causes two issues under atomic modesetting:
> - On an initial enable from a disabled CRTC, legacy connector->encoder
>   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
>   adjustment on the first modeset.
> - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
>   ->mode_fixup() even when neither mode_changed nor connectors_changed
>   is set. On a subsequent non-modeset commit that includes the
>   connector, connector->encoder now matches and hdmi_mode_fixup() can
>   silently replace crtc_state->adjusted_mode with a fallback mode from
>   connector->modes without triggering a modeset, leaving hardware state
>   (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode and
>   skipping drm_atomic_add_affected_planes().
>
> Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
> directly instead of scanning legacy connector->encoder pointers, and
> return early when neither mode_changed nor connectors_changed is set so
> adjusted_mode is only modified during actual modesets. Also call
> drm_mode_set_crtcinfo() after copying a fallback mode into
> adjusted_mode.
>
> This bug was identified and the fix and commit message were drafted with
> an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
> arm64 with LLVM=3D1 W=3D1; not runtime-tested on Exynos hardware.
>
> Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config =
helper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
>  1 file changed, 14 insertions(+), 26 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exyno=
s/exynos_hdmi.c
> index ad36446c6bbb..a961bf3718e3 100644
> --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> @@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encoder=
 *encoder)
>         return ret;
>  }
>
> -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> -                           const struct drm_display_mode *mode,
> -                           struct drm_display_mode *adjusted_mode)
> +static int hdmi_atomic_check(struct drm_encoder *encoder,
> +                            struct drm_crtc_state *crtc_state,
> +                            struct drm_connector_state *conn_state)
>  {
> -       struct drm_device *dev =3D encoder->dev;
> -       struct drm_connector *connector;
> +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct drm_connector *connector =3D &hdata->connector;

Using the HDMI connector directly fixes the first enable, when the
legacy connector->encoder pointer may still be NULL.

>         struct drm_display_mode *m;
> -       struct drm_connector_list_iter conn_iter;
>         int mode_ok;
>
> -       drm_mode_set_crtcinfo(adjusted_mode, 0);
> -
> -       drm_connector_list_iter_begin(dev, &conn_iter);
> -       drm_for_each_connector_iter(connector, &conn_iter) {
> -               if (connector->encoder =3D=3D encoder)
> -                       break;
> -       }
> -       if (connector)
> -               drm_connector_get(connector);
> -       drm_connector_list_iter_end(&conn_iter);
> +       if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
> +               return 0;

This early return preserves adjusted_mode on commits that leave the
mode and connector configuration unchanged.

>
> -       if (!connector)
> -               return true;
> +       drm_mode_set_crtcinfo(adjusted_mode, 0);
>
>         mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> -
>         if (mode_ok =3D=3D MODE_OK)
> -               goto cleanup;
> +               return 0;
>
>         /*
>          * Find the most suitable mode and copy it to adjusted_mode.

The fallback below walks connector->modes. That list is protected by
mode_config.mutex, which the encoder atomic check need not hold.
Connector probing can sort the list after dropping the connection
lock. If we keep the fallback, how do we protect this walk against
reprobe?

> @@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder *e=
ncoder,
>                         DRM_INFO("desired mode doesn't exist so\n");
>                         DRM_INFO("use the most suitable mode among modes.=
\n");
>
> -                       DRM_DEV_DEBUG_KMS(dev->dev,
> +                       DRM_DEV_DEBUG_KMS(hdata->dev,
>                                           "Adjusted Mode: [%d]x[%d] [%d]H=
z\n",
>                                           m->hdisplay, m->vdisplay,
>                                           drm_mode_vrefresh(m));
>
>                         drm_mode_copy(adjusted_mode, m);
> +                       drm_mode_set_crtcinfo(adjusted_mode, 0);

This updates adjusted_mode, but hdmiphy_conf_apply() still looks up
state->mode.clock. The check can therefore pass with a fallback mode
and fail to find a PHY configuration at enable time. Could v2 validate
the clock the PHY will use and return -EINVAL if it is unsupported?

That would also let us drop the fallback walk. If we keep it, the PHY
and HDMI timings both need to use the selected mode.

>                         break;
>                 }
>         }
>
> -cleanup:
> -       drm_connector_put(connector);
> -
> -       return true;
> +       return 0;

If the fallback stays, please return an error when the loop finds no
usable mode. This return currently reports success in that case too.

>  }
>
>  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> @@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi_e=
ncoder_funcs =3D {
>  };
>
>  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_=
funcs =3D {
> -       .mode_fixup     =3D hdmi_mode_fixup,
> +       .atomic_check   =3D hdmi_atomic_check,
>         .enable         =3D hdmi_enable,
>         .disable        =3D hdmi_disable,
>  };
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>
