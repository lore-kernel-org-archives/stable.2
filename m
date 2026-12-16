Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797412071;
	b=GkyKjFQOFdv9VFhKbgjmX8wPg7qx5EqVpLuM/vupAakWU1/MirO2bzkDACX88aydRrv1
	 G4Jrb4T/WR+/pvWU4WHo9Ecrq8fhnCKqyjPzxRJct5gCSZlnyvvW2nfZp/wDXDLPIjhVY
	 WkwcRMFYPa+Vv20RGtZxgzf4CssXNPif3mkOZ0EfKGHqS7jZWozaMcN/ssoypTJvgJKQw
	 Gh91MH9ajEsQA7aC41RZMiaRR504GPCEJUgB+PvgYGABkjvr5Em1nZBd7XqWJ++0wEV0h
	 IfGUcs5qU6ZYFQLHNaWErN9hE8a929OW9b4nxPxX2/VBEW0zr1ytLEcieYeeDwICwqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
	b=YpnpjtWoWV3B7LZEWj8G3iOiDAqm43n5pONR9Sli6+fqPZnagwPngnJzZ1WDQqgeF7VK
	 KmeMDDYrHblM70sEuzPRpKNv0i0LjVP8ZxVA8bwMlzS0zK/0/7hIjAxQlbAlyYUevYoB1
	 gw0vvwBppfEmyzjmUCj+cVt6Hbhz9ZpDirw99gTt6qWZpG8XZGnja3qPCAPlZBlIVL4A4
	 3l73qukGdt+D7ngEoW51CUytHmas4KxkMZPwdDjB8P0mIsDITWMyZA2tpmWDWbMvRKfZc
	 uhJZNRt9a7Hr/Oim0oYmzZW7woEB1GdEV0kGXCdgtlM5XYtxrLc1gKQREEZfmzfWIOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="TnadyX/Z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E25A606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E25A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TnadyX/Z
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db23d8892so1659600d50.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:07:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797412069; cv=none;
        d=google.com; s=arc-20260327;
        b=W2514DoG1WOjnjP9DwFamZBitLifj20xHhkgl/p0izPRSfvnyyPV8sqezqXRXrhn0Y
         wmEV3cdmuqSmE6bTxZVqFzBZbZTF8i/4tnu2NdzyqV7k54jC8avUuh+OV8eLFTozxbN7
         vrC4l1QYrON68kGekecMi2Ygw1CTw6+Qpsho1aGjGYW+tmO2la2LDkquw0vBH+YNPqof
         q3gPmxiAHYMxc5GQIm4Ax9Msen0oY/ruWAsIAw9CFBpV7mSl48LZoE9aFz/BfQLRfp3t
         FWWOBDWf5tilK5fWtCNxNCPsBzUaZJ27AFHhMyN03qWAlziooj8tIVPaLi3bOSEkJZPV
         EtnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
        fh=rqgQyugqRK4VTwk0wyWetOCLPDDFmn/hCjLuku8FIDc=;
        b=HV5z0JvWO44VdhbpLzcLZbi+eSx5xIjslZySZZ6/VsSlR2Vl5pu8tVyXwLz5uV/QR/
         l+XJKamZ1lYphg0p99dWk9h/ZPEcFui6b3rjh3YZHNaFlZ0k0gyhux4gy+Gx56xCVCph
         XeFHXatIBz4VGwwrfo4pTUP9HxQwH4mgC9g5xyyIqPrET/6RBHStDfGcHlhlijfHmnIw
         ZBkkK442f/ULHTf1wQGGpzFm+Ua1y3SPlPgDMv/dKC5HJHJ66XRYx982D0HRExfyRiJW
         KkZr7aXHgLSH7wlH1cvrkUP1b8btGKxH4tdqesqyrwpRFdRT+MZiRnsZb567FZgsl+2f
         5cWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797412069; x=1798016869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
        b=TnadyX/ZATmSPVNGdJkMZTR9/sfRdMp9E4O48xb7iiYQIVNL8b13I7hN+KDLjnBYCe
         2DURD5jM9g519lafAHakkRGHqdY9fUXst5FP6LO1BaZdsJyhv5z1DFjLQv4Ayk1yGrL3
         U3oRX9h64nzHn1hSFI8jYt/38y5DuGkUZYUZg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412069; x=1798016869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0q8l+HCXjxy2RnUHQF5qmaRxe04MLXeNSY6u8rU/e0Y=;
        b=wYgcoAZfr+pFlNF5ERbDAZZVrye++Eehz/+3Ffl3kWkHf0w7EJvsBCokVm1OIItOzs
         FnLMVB68DCrsUEItmkjT7SXxaM0kkoQ0ARciVEhKfO7FKAIoqrcbdoNgX2e6+Zhibix1
         E8iypP7WfLNpec07gFSBDMa4ZRjej/IUnXtcA3dGc3OYwY4iTts9w4ADDti05fQsm7QQ
         BBeofx0mRN0gowp9V7XZhC1DFy185LM/25U0RxPv9yLYEuSN0Ha33R23GLc4HCiDCRdq
         4QE2jQKxKACwkAK7nNleyDRn7/Tez+myZG79ndDNF17D2Ya1L4W2pxs/tNHEDue+F2tJ
         9KiA==
X-Forwarded-Encrypted: i=1; AL+hErEVGt2ywe7c6rCSsuA27cR+GkuVq0MQVA1RzACTdwfNsI/6IAvSK6P4gTFrbFgx5xnyw0hslW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFDNEZohbIn8H1LA6M7PETiZaG+ymsFzvrd+oWxjlRdeeDGu8W
	0i+0HkFfxAixUHJyZIegzlfCzjhKNyDJwABaTt4EFRBPx+1bQMxaEwQkf49zpJNXoTabBdkMyMV
	x3rH5Nnlpc8hXYoZ56nsGQc/MGhZqzV9zRjanvXOi
X-Gm-Gg: AZFdTZfATZ6TaJajzp5Af/flr0pFJP30UM0tKm1CHhX5ShrusXMau8f0t8tM42PYDMr
	qLXC+Gw8QpcXda4IHh7eNhEAK6U2b1FdpOvM54GLbbi+z5ruWoBSx9E6SYuBdqjZahzZ4dPwipt
	VEHIRhymL473oqHdCwcudgAbhW4ZwMEPMHTgLF3aqaan21vsdfU/qP7Amsoyj7DongC42lXa9S7
	yN3DIp1h5gZZzXQMT0vi6ryYxKG8zdP4aHAZ5xtoS0/L0KKnGKecv5pmPZBMYtzsEGI582FxlgM
	xyHwLbLPHnHyXHh09HimBY5ZmWe2kr/G+W/9EaPDpUOUXLaEScrnhXRTVr/ZeXjqJ4QgHo/BSGt
	vxCV7qHyZoJZVEVoNe1tIqXPEaoQynJc1WEVYUY7Yid2mjk3YC0SW1lMh9VpMzx0PEyg1BjDtct
	pO/t8bofvuHaEK
X-Received: by 2002:a05:690e:4193:b0:67d:c29e:944e with SMTP id
 956f58d0204a3-680a445da40mr591527d50.48.1797412069508; Wed, 16 Dec 2026
 01:07:49 -0800 (PST)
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
 <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
In-Reply-To: <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Wed, 16 Dec 2026 17:07:37 +0800
X-Gm-Features: Aa3M54q0eIKBDOvUiU3Da--5W26GtUy7paIfuPiaUthegwYcBFZs8qWDulUsXe4
Message-ID: <CAGXv+5EfD8Cyze3Pzqx36NtgSHyf_3=FooCSVFhDYYg-89Ti4A@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
To: Inki Dae <daeinki@gmail.com>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:50=E2=80=AFPM Inki Dae <daeinki@gmail.com> wrote:
>
> Hi Chen-Yu Tsai,
>
> 2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 4:24=
, Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> >
> > hdmi_mode_fixup() currently scans all connectors looking for one whose
> > legacy connector->encoder matches the HDMI encoder, and runs on every
> > atomic commit that includes the connector.
> >
> > This causes two issues under atomic modesetting:
> > - On an initial enable from a disabled CRTC, legacy connector->encoder
> >   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
> >   adjustment on the first modeset.
> > - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
> >   ->mode_fixup() even when neither mode_changed nor connectors_changed
> >   is set. On a subsequent non-modeset commit that includes the
> >   connector, connector->encoder now matches and hdmi_mode_fixup() can
> >   silently replace crtc_state->adjusted_mode with a fallback mode from
> >   connector->modes without triggering a modeset, leaving hardware state
> >   (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode an=
d
> >   skipping drm_atomic_add_affected_planes().
> >
> > Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
> > directly instead of scanning legacy connector->encoder pointers, and
> > return early when neither mode_changed nor connectors_changed is set so
> > adjusted_mode is only modified during actual modesets. Also call
> > drm_mode_set_crtcinfo() after copying a fallback mode into
> > adjusted_mode.
> >
> > This bug was identified and the fix and commit message were drafted wit=
h
> > an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested fo=
r
> > arm64 with LLVM=3D1 W=3D1; not runtime-tested on Exynos hardware.
> >
> > Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_confi=
g helper")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> > ---
> >  drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
> >  1 file changed, 14 insertions(+), 26 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exy=
nos/exynos_hdmi.c
> > index ad36446c6bbb..a961bf3718e3 100644
> > --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> > +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> > @@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encod=
er *encoder)
> >         return ret;
> >  }
> >
> > -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> > -                           const struct drm_display_mode *mode,
> > -                           struct drm_display_mode *adjusted_mode)
> > +static int hdmi_atomic_check(struct drm_encoder *encoder,
> > +                            struct drm_crtc_state *crtc_state,
> > +                            struct drm_connector_state *conn_state)
> >  {
> > -       struct drm_device *dev =3D encoder->dev;
> > -       struct drm_connector *connector;
> > +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
> > +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjuste=
d_mode;
> > +       struct drm_connector *connector =3D &hdata->connector;
>
> Using the HDMI connector directly fixes the first enable, when the
> legacy connector->encoder pointer may still be NULL.
>
> >         struct drm_display_mode *m;
> > -       struct drm_connector_list_iter conn_iter;
> >         int mode_ok;
> >
> > -       drm_mode_set_crtcinfo(adjusted_mode, 0);
> > -
> > -       drm_connector_list_iter_begin(dev, &conn_iter);
> > -       drm_for_each_connector_iter(connector, &conn_iter) {
> > -               if (connector->encoder =3D=3D encoder)
> > -                       break;
> > -       }
> > -       if (connector)
> > -               drm_connector_get(connector);
> > -       drm_connector_list_iter_end(&conn_iter);
> > +       if (!crtc_state->mode_changed && !crtc_state->connectors_change=
d)
> > +               return 0;
>
> This early return preserves adjusted_mode on commits that leave the
> mode and connector configuration unchanged.
>
> >
> > -       if (!connector)
> > -               return true;
> > +       drm_mode_set_crtcinfo(adjusted_mode, 0);
> >
> >         mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> > -
> >         if (mode_ok =3D=3D MODE_OK)
> > -               goto cleanup;
> > +               return 0;
> >
> >         /*
> >          * Find the most suitable mode and copy it to adjusted_mode.
>
> The fallback below walks connector->modes. That list is protected by
> mode_config.mutex, which the encoder atomic check need not hold.
> Connector probing can sort the list after dropping the connection
> lock. If we keep the fallback, how do we protect this walk against
> reprobe?
>
> > @@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder =
*encoder,
> >                         DRM_INFO("desired mode doesn't exist so\n");
> >                         DRM_INFO("use the most suitable mode among mode=
s.\n");
> >
> > -                       DRM_DEV_DEBUG_KMS(dev->dev,
> > +                       DRM_DEV_DEBUG_KMS(hdata->dev,
> >                                           "Adjusted Mode: [%d]x[%d] [%d=
]Hz\n",
> >                                           m->hdisplay, m->vdisplay,
> >                                           drm_mode_vrefresh(m));
> >
> >                         drm_mode_copy(adjusted_mode, m);
> > +                       drm_mode_set_crtcinfo(adjusted_mode, 0);
>
> This updates adjusted_mode, but hdmiphy_conf_apply() still looks up
> state->mode.clock. The check can therefore pass with a fallback mode
> and fail to find a PHY configuration at enable time. Could v2 validate
> the clock the PHY will use and return -EINVAL if it is unsupported?
>
> That would also let us drop the fallback walk. If we keep it, the PHY
> and HDMI timings both need to use the selected mode.

Indeed this is what v2 (sent a few minutes before your reply) does.
The list is no longer walked, and invalid clocks are rejected in
hdmi_mode_valid(), which is now an encoder callback.

v2: https://lore.kernel.org/all/20261216084621.861491-1-wenst@chromium.org/


> >                         break;
> >                 }
> >         }
> >
> > -cleanup:
> > -       drm_connector_put(connector);
> > -
> > -       return true;
> > +       return 0;
>
> If the fallback stays, please return an error when the loop finds no
> usable mode. This return currently reports success in that case too.
>
> >  }
> >
> >  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> > @@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi=
_encoder_funcs =3D {
> >  };
> >
> >  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helpe=
r_funcs =3D {
> > -       .mode_fixup     =3D hdmi_mode_fixup,
> > +       .atomic_check   =3D hdmi_atomic_check,
> >         .enable         =3D hdmi_enable,
> >         .disable        =3D hdmi_disable,
> >  };
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
> >
