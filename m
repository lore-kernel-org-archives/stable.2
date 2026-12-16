Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411861;
	b=oWWpNUUbOrG09dfUyzfmcQuUgk7dxpJ/3XdbSWnc+EaO6kkLTXm8Wr+n0/VBycrPKxOu
	 ZNokgP1sHUMa6Rs9juf+XfjZaluJ0z3tIMm+STkEPXcdDVsTMvmNpySRXltLGdxWrS2Y1
	 k8p8nLR8jd8N3EG4r2QKmy/Pfk9bddpglkesfwuU2WUIhQNjKe1rAO9R9T/Zy5kjPx11v
	 luPO1C5bO9kkR46bt43qnLJLZS20uy0YYQDK7jDGZDmVfzTi2SnHujgtLbv7cLJGaDhEe
	 iVb2v74IGgEiL9TLQasGe8U7grNSln5mRrW4XLcCEClHF6SXEwx9/3pI3lMifSYPgAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
	b=LMO+PIsyM2tnk36b52PhZGpEC57okNYrvFt8JBxzmQgURo1+zDiI1+Vy6VIZsQl5Ijzy
	 Fclby/zgAzsTalEGzQZdt2f+WDRMlEgivvzsisvtEtcWfbLUgroBAuL8t147vvSRBMGhX
	 d++vCHU4/2ehCOjAzN+O05leudMzowIRMAz2+MY0kneRj3tsOBDdF7dEbOMoPl2pKQJFG
	 LtXfGSs6fxnVJrYDfyJlZqJrOzwVsxBC+aN3sBapY4mALwyE8vuE17lv9qojlrX9l7Dys
	 8hMTBtB772M2d2VlOGg2EQseI/ZLQwZRTEoU+DnU8kfYU1tTpyZY8BlEluFZkblAIMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQnrs2AS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F9E606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F9E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQnrs2AS
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c567956a12fso57656066b.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:04:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411859; cv=none;
        d=google.com; s=arc-20260327;
        b=Mitx7YCFvYyF6qD/XVvFlbXAoh0G6LjTm4Sc6eYFTG6z8xpWw8Hu2FhYDMJz2QQKuo
         6NCD5GGcbxkJbEXt/6M+0EyxN9hfOLu5jCLRFo2aEbk3H23+GfZHjgV/lCz7qQ2qaqwB
         sFAS1tjYU4nIcKxMVUX+tJxuHtK3OFgoO2TvV/wznd5MlVP2ztLsXQ7DBGxX6Mw3QhsH
         3gnKmlTA9li8Y4rDtleRcCQNHRfa+SKSxPaiynH5PoFWflRVtu/3ZaE95gqzzCAQI0qh
         aX7Bfs+FpGq8avl7YXeUGpTZNitUZ8/T2KY/HxnKIWEq5HR/RTllcG4aAa3HRys1QWNS
         jx6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
        fh=d0JJiNxUde9qpFpRAT0UYvLyHVea5YL5An7gsPaznSY=;
        b=JAu9c/aIMB8pJEF+giz/w5O9C3vQ9mJmjKrmfesMrCpaB171w2XcCkcAdXw9ym9cDE
         A7sYd4kjjwswNs6ufbGM1IrKwASb9CVpALnTz3qjzq0Lgk9EOR5tbvt0O1cjZhG4ZcUh
         tPVDem47lqbNitNDaJ/bBXr2Uqjpn8UkFyTRrOrui77/qpA0IbKyjil70Avjw07uHiNv
         Wr6XiDt/49m/ce6mtnbm2wDUu+sPJ9BQfBAdrQn48ewZzXJmI9Pvv6KfOOsCjtPGS6Qu
         YNRTFa/iTTlcMLBQnN/FEKYcjdVSNh7hE5rJ93tyjKwDhpu84uLyFNlin5+MKnCjtjOE
         snxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411859; x=1798016659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
        b=TQnrs2ASdMvZCmTQBINAgFrXzmiA6d348bjUy1IxOwV3c4NsVqn8qblqwEQ7BT5CDU
         SaPGg+OZn9n4a1nFDf7N3xqJMIj2xkodVH6Yma4bJS+enVeXlCFOJV07LtiGMFrcjTMb
         bjnnS0dswZ0Bahk0u6pqHARACgm1+S3ppEw2yldsd2Jpn7XJUPDpwWK+KltdwBXDMQfL
         +uxikFpVLjapW8Tswad2ytRmo4xOTnIl4O3xsq01Km3oTRWENlPNEtAPvBkOsbwysjoa
         L1vMrb5JLu/FAsIhFsr/s6hwOg7fO1N57HYGs7gE07sdpZA3KhPNKM8nGDBcyqHrLQDY
         lsmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411859; x=1798016659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hR91UODAx/Wq46Oqvker2+0oOGfN/938YgVkttuCpCs=;
        b=L7NZnYhX7KKtuvDYYBIDG2GOxBnY/jQbA3WJHZ4TWQULlQ+bcqxrI2PCyAELq6dSVA
         jOV+gf59ztdDaVpVLcxSQqSS7CfzEDqAPk8qtNlPX/2R2t8kt0cs3+pn0lzz4qSjTJKC
         kt290Pyt9Xdx4Kl5RlrluuJJ/LdVauLfCVTb9C88kSMbTVSkW75Ruqb3LX3ZvS2iLE5I
         DHTWHVUjcubg1UxeLVmaRNql9MSCNvbLQvNHeT/DpKbH/vmmB8WmAONfwAaIldzYiNOM
         DDa6CSVG2vu/NDB+1/cw+cquh/LCGQYcwki12iJYrESOeIXwdQD3XwDjlB2mBev7FfKC
         ObmQ==
X-Forwarded-Encrypted: i=1; AL+hErFavqmAZxb1KVe3pJfUQkGmFEcDTmF9tYaAFaHwySZhrXD+rZtqvgj3QiT3MO+Ck2AzwEtpuKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXph9+5Btp9POq9ODBPQzjdLOME1ZuzTrbgGCzD1JGgs7RN0Dj
	QcCvH+RoKmcsgnoOHTzkQxyU7tgStRJm5dQoDPUOs94AIC9S2rflgc/q01VLhRh2nRKX7LKt+8F
	owv40jdLBUwbZIMlQT6En77lBFuNEYkA=
X-Gm-Gg: AZFdTZczppT0dc3uql2EsprEsxA6iU6TF6ygKtihIa2yGF/OR+jz43us5+sYbIhl4I0
	XcvEzl8R4RWBjdb4DW5vN6YxR2emzfxbDqcLmLVVQ0a/CAuxtPuXrzL/98R2tLnvAApQsJ71miq
	0AhoUn/NFCQU1H4AJLPcyGd75F7de/B7GrmY88TNvfuKHt9ZYzQX27z0EY0rZh+MSnRRNw+ie4l
	FYRdqKTzM799CVlG++669A9N7K+OWd5xLVkKwh3PZmsNWwGBnRi0/nRTF1vaGWZF7BML/QjuQgi
	oquHaBHt+X1YZ19HLcN5cLOJvg4ZmZln4yri+w/KZv4+XHTOg3uolPeX0acYdsIWKGn5omDYRcJ
	Dn0Ay7lKLRqoBlMd+GF4aqA94YVqQZk+oI2WCT6ZHp+F37r0EbeKxrzgPrf+GsKlOQzvZ7+rCgL
	iyqyb+0wGzv3OV
X-Received: by 2002:a17:906:d554:b0:c55:a2bc:f868 with SMTP id
 a640c23a62f3a-c56751cf158mr106730466b.48.1797411858872; Wed, 16 Dec 2026
 01:04:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216084621.861491-1-wenst@chromium.org> <20261216084621.861491-2-wenst@chromium.org>
In-Reply-To: <20261216084621.861491-2-wenst@chromium.org>
From: Inki Dae <daeinki@gmail.com>
Date: Wed, 16 Dec 2026 18:03:40 +0900
X-Gm-Features: Aa3M54o00qqeQ4fB5-VA6OoZ2CwUjPQbXCUJRfD_zwR4ezisUcy927loAdlItQk
Message-ID: <CAAQKjZM5ESUQ_BcxA1dox4i8mYNp=n=ywoMiV6fYiD0=iK2D9w@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/exynos: hdmi: Move mode_valid to encoder and
 replace mode_fixup
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Moving mode_valid to the encoder and dropping the fallback logic
resolves the issues I raised in v1. This looks good to me.
You can ignore my review comment on v1.

Thanks,
Inki Dae

2026=EB=85=84 12=EC=9B=94 16=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 5:46, =
Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> hdmi_mode_fixup() currently scans all connectors looking for one whose
> legacy connector->encoder matches the HDMI encoder, and falls back to
> copying the first valid mode from connector->modes into adjusted_mode
> whenever the requested pixel clock is unsupported.
>
> This causes several issues under atomic modesetting:
> - On an initial enable from a disabled CRTC, legacy connector->encoder
>   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
>   validation on the first modeset.
> - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
>   ->mode_fixup() even when neither mode_changed nor connectors_changed
>   is set. On a subsequent non-modeset commit that includes the
>   connector, connector->encoder now matches and hdmi_mode_fixup() can
>   silently replace crtc_state->adjusted_mode without triggering a
>   modeset, leaving hardware state (such as Mixer's MXR_BIT_INTERLACE)
>   out of sync with adjusted_mode and skipping
>   drm_atomic_add_affected_planes().
> - Even on a real modeset, substituting a fallback mode into
>   adjusted_mode leaves the HDMI PHY and timing generator programmed for
>   the unadjusted crtc->state->mode (failing the PHY configuration
>   lookup) while Mixer uses the fallback adjusted_mode, and traverses
>   connector->modes without holding dev->mode_config.mutex.
>
> Move hdmi_mode_valid() from hdmi_connector_helper_funcs to
> exynos_hdmi_encoder_helper_funcs so both mode probing (via
> drm_mode_validate_pipeline()) and atomic modesets (via
> drm_atomic_helper_check_modeset()) validate the HDMI PHY pixel clock and
> reject unsupported modes cleanly. Replace hdmi_mode_fixup() with a
> minimal hdmi_atomic_check() that drops the broken fallback loop and only
> calls drm_mode_set_crtcinfo() when mode_changed or connectors_changed is
> set.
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
>  drivers/gpu/drm/exynos/exynos_hdmi.c | 65 +++++-----------------------
>  1 file changed, 11 insertions(+), 54 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exyno=
s/exynos_hdmi.c
> index ad36446c6bbb..149dcd9492df 100644
> --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> @@ -930,10 +930,10 @@ static int hdmi_find_phy_conf(struct hdmi_context *=
hdata, u32 pixel_clock)
>         return -EINVAL;
>  }
>
> -static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connec=
tor,
> +static enum drm_mode_status hdmi_mode_valid(struct drm_encoder *encoder,
>                                             const struct drm_display_mode=
 *mode)
>  {
> -       struct hdmi_context *hdata =3D connector_to_hdmi(connector);
> +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
>         int ret;
>
>         DRM_DEV_DEBUG_KMS(hdata->dev,
> @@ -952,7 +952,6 @@ static enum drm_mode_status hdmi_mode_valid(struct dr=
m_connector *connector,
>
>  static const struct drm_connector_helper_funcs hdmi_connector_helper_fun=
cs =3D {
>         .get_modes =3D hdmi_get_modes,
> -       .mode_valid =3D hdmi_mode_valid,
>  };
>
>  static int hdmi_create_connector(struct drm_encoder *encoder)
> @@ -993,59 +992,16 @@ static int hdmi_create_connector(struct drm_encoder=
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
> -       struct drm_display_mode *m;
> -       struct drm_connector_list_iter conn_iter;
> -       int mode_ok;
> -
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
> -
> -       if (!connector)
> -               return true;
> -
> -       mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> -
> -       if (mode_ok =3D=3D MODE_OK)
> -               goto cleanup;
> -
> -       /*
> -        * Find the most suitable mode and copy it to adjusted_mode.
> -        */
> -       list_for_each_entry(m, &connector->modes, head) {
> -               mode_ok =3D hdmi_mode_valid(connector, m);
> -
> -               if (mode_ok =3D=3D MODE_OK) {
> -                       DRM_INFO("desired mode doesn't exist so\n");
> -                       DRM_INFO("use the most suitable mode among modes.=
\n");
> -
> -                       DRM_DEV_DEBUG_KMS(dev->dev,
> -                                         "Adjusted Mode: [%d]x[%d] [%d]H=
z\n",
> -                                         m->hdisplay, m->vdisplay,
> -                                         drm_mode_vrefresh(m));
> -
> -                       drm_mode_copy(adjusted_mode, m);
> -                       break;
> -               }
> -       }
> +       if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
> +               return 0;
>
> -cleanup:
> -       drm_connector_put(connector);
> +       drm_mode_set_crtcinfo(&crtc_state->adjusted_mode, 0);
>
> -       return true;
> +       return 0;
>  }
>
>  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> @@ -1580,7 +1536,8 @@ static const struct drm_encoder_funcs exynos_hdmi_e=
ncoder_funcs =3D {
>  };
>
>  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_=
funcs =3D {
> -       .mode_fixup     =3D hdmi_mode_fixup,
> +       .mode_valid     =3D hdmi_mode_valid,
> +       .atomic_check   =3D hdmi_atomic_check,
>         .enable         =3D hdmi_enable,
>         .disable        =3D hdmi_disable,
>  };
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>
