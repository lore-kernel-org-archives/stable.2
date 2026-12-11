Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010861;
	b=wK765FWLsSeRtHNs3zAwpTLbGkEWcGaTY6apqG3s3mdi2vn1d7iFXZ2ygQ/4tRVhw0kE
	 ao8CCgwAy1QbnndVVhqZIEZQU99HHNTUHxFqfXOc3HyBPOv0gG/WsjnAvCukWxuxVHGOt
	 Q47SVb2Xf35MY+YvzRUnS2njqQfV1WBMfZn/erJ9oOoLi1KxNhjMxVeegaM6/XCIQgDUt
	 jr0wciWtSEiWEP2FfQEit39t6zWWCGtuAKjGYow9wSzRZEXKUyl2PcB7gnqRSxJqFM8+q
	 MjNl7/U60rnz3aVucAi7LiWLzeC4kl417IaqV7lE4Az51OZZE7Y5rTLHpTeHu8c34QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=5bNPDeOMO7uOvrflg4OC2vrl86vVgguG2NBVrVORGkI=;
	b=q2c4Y8KKW7R+VAHpqhIbqqqoRpnJQTDdz8znLTBeHbsqnMNsR22xbqCZdFwO4iWoRATH
	 uTmR+q+1g89IwkhLZPAxv93S9HVF0ja4MOYAdiJveRDiFH7kgLI4xpGKcEk+LRXYlDM5t
	 iiToviRziT9c0tIUj74EllvJG9wVj/Tl9traf56Uy95nKIbcZ9tyznpMIOssBOBYGoQfr
	 S/YRhvOgXXHfWFysrEURlrTYIxItWM4Tl2G9TeItPUwEX+zp/6wkPVs4C51ebJwKH+bfk
	 7F6P3iTPPsEJ4qWcEHkvCPTrO5mle2VB6UTNi2luPw1KKfNJUMvFjBAxK/4T5+v61wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rF/XK3Az";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942D3606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942D3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF/XK3Az
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a32576da88so674547f8f.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010859; x=1797615659; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5bNPDeOMO7uOvrflg4OC2vrl86vVgguG2NBVrVORGkI=;
        b=rF/XK3AzoPXn+wGRew5/tnT8gu8+mOqrlwcJAzhHB9Cjh7XtB0rXeqpQ38U5Nz23XH
         YRtUHy27coGoyFzQ7cV2l8qYG375m2i7Is+BxO+Sct8xEF3L1tAFR5FeBosWRyWPqRC0
         DITXLwAbVqt5Aff3mKFy2UCNBr0Sxwq/NenNr0R0sStvokl2mZvrnPgzeOm5oUrMCZal
         Ki8nZDJf4rQVJ+tS308+RESQkM7z9smMlNJRPA4/IdGJ9xa7rR1cOQogt3g0ivTYvTnX
         q7JOHCI+/nkeuXcHwy4REfUaKzgzYgNYwdjbej3v7LG4GZulYHTTQFTARKNMdtQ/R4JD
         nDyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010859; x=1797615659;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bNPDeOMO7uOvrflg4OC2vrl86vVgguG2NBVrVORGkI=;
        b=ESWPWGFX1Gv7TBgFGn/0zI+eWlw2REtV/HgePai8F5AlNxbIW8xdhzqdRxdkUza+ox
         t4OZhgwaauN3NTTx5L+HUc1A5BOGzfVfhgAq2xS4Uy0/CZFTvlb1ChgfUl+lWV9+xAem
         5MGUaROtOx9stoEY/iV8PsdxlP9Vs9C8D9EvNHP10nAXRjSK7HAQJSKzOfrYmAU2EYSK
         CERRDsTsEFeCRBZXBw9GpHrlteWw4oY0iaqgcqtFYsGblHI2l0AiIw0DvylaOXOQdw88
         O67AL9oGuqepJOVGimwOxC2Y8wn3Guy4h8U2KxO6F9btX/7+k/Emn9khIN2ra0U1bgdN
         6fFA==
X-Forwarded-Encrypted: i=1; AL+hErEAGYs5AWPuzEJJ7w46/Kk8Ahju1KSsYlFkWlM7TXb1xt8o5hKlB1OvUB6+4VwemTrOucpaitE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EKWKm9miqKy5GC4DUz1thL2B7BcAHtmEpf/ny7oCTFOs+J8DC
	Onq1hcqM6qVK7VFk/gWGGNSKmPpCfL3kUxy+/IkwHC8UyUZ/zNTNyywlMsFMc8Igc1U=
X-Gm-Gg: AZFdTZepAtuQosxxG5gfgY6s1tqOc8eeDT34zMk/LS44O+Zno7DdhjEJsam7bycRUBN
	ZX//ZIE/7Yh4t8g47hSzS/KKI7keT9slQl44DTH/0GuZaLND4Bgy5QJcWJKqHVtCJum/dX+w/0H
	1gnON0IHr/H+Jza0Gn64B6MXRrcZuz7WUpSDBLPzf+FBVG9fqic1hZ/Viykv1AsyBGdVI1KzINd
	h2JLpRdLKqbG+/FTCAaZpw7CYHsh3lgs2P6Y3AGOk7OKILWT6tdqEaXmt4vq1HPNNcl3gahSO0X
	LxCSH3Z375UZfSXuvrYAELlHm1k24iKYkQ5ciIxjfnutfH+8lZ5k3O/Ke1P+ON2rPOtv/TkxHP1
	8VAfTU6O+Yy1HB/7oif7STs3dfH5AmHL78XHdD3O5KJy6HETfJlqI5XzckRnSyPjt8mZZbkU8lY
	s7sJNZaoaJzW3o6/3B3HLZ++QVcMjFwuEqvNH8GtOAkA0Fa4jgTTlN5gZzYg/YJniV/VwHMpXDx
	VGVLFgjiQzqS2InJwdkoBCq3cwg+/5NX7w1Y4s8fmnbHN8pBM+tH0ieYyQNpo+uGxpGq0dI2weF
	KNSmXq7a+Tq7BxLkbSqAybfU4UYk+PlkY7UNaQqVCRf6PSuHZRbo2kkXRvz0QNYbKs02+e9OySp
	d16VJJBOZbm0HsXNzgGNtxxbekTeWYNjUX4lMqhvAz0JFZNfaZz8oNNFHEsZcRgHRYlU+M+ht4F
	0ac8pq8drH0hpzFfjzJkqFDMxvQ310dN1eDz9TVRe04anCAThr+CRvInXLEU99wSsmhnSZxBZdn
	PJ30toivyaG6fKU46P50yOg4MLjfX/wCRdBm8Q7h80V8r99RM5q4Fp0tt2QX3UzgYzCSOmKw891
	LYtjEgsotuhV
X-Received: by 2002:a05:600c:3ba0:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc279f8cfdmr80308685e9.7.1797010858790;
        Fri, 11 Dec 2026 09:40:58 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3fa317sm62367965e9.1.2026.12.11.09.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:40:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev
Cc: Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>,
 Shirong Zhao <shxzhaosr@163.com>
Subject: Re: [PATCH v3] drm/sun4i: reject zero-sized layer
Date: Fri, 11 Dec 2026 18:40:57 +0100
Message-ID: <-2ZO5ZBmQ7qa7OyovqcHjQ@gmail.com>
In-Reply-To: <20261206053023.18-1-shxzhaosr@163.com>
References:
 <20261205023430.19-1-shxzhaosr@163.com>
 <20261206053023.18-1-shxzhaosr@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne nedelja, 6. december 2026 ob 06:30:23 Srednjeevropski standardni =C4=8D=
as je Shirong Zhao napisal(a):
> sun4i_frontend_update_coord(), reached through the frontend path, computes
> the scaler factors as
>=20
> 	(luma_width << 16) / state->crtc_w
> 	(luma_height << 16) / state->crtc_h
>=20
> state->crtc_w/crtc_h are the userspace atomic plane destination size.  The
> DRM core only bounds them from above, and nothing in the sun4i backend
> rejects zero, so a commit with a zero destination size divides by zero.
>=20
> Reject zero-sized layers in sun4i_backend_plane_is_supported().
>=20
> Fixes: 96180dde23b7 ("drm/sun4i: backend: Add a custom atomic_check for t=
he frontend")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
> v3:
>  - Point the Fixes tag at 96180dde23b7, which wired the frontend into the
>    atomic check path and made sun4i_frontend_update_coord() reachable from
>    an atomic commit, instead of dd0421f47505, which only added the
>    frontend driver.  Suggested by Sashiko.
>=20
>  drivers/gpu/drm/sun4i/sun4i_backend.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_backend.c b/drivers/gpu/drm/sun4=
i/sun4i_backend.c
> index f01ab79..0b6505d 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_backend.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_backend.c
> @@ -442,6 +442,13 @@ static bool sun4i_backend_plane_uses_frontend(struct=
 drm_plane_state *state)
>  static bool sun4i_backend_plane_is_supported(struct drm_plane_state *sta=
te,
>  					     bool *uses_frontend)
>  {
> +	/*
> +	 * sun4i_frontend_update_coord() divides by crtc_w/crtc_h, and the DRM
> +	 * core does not reject a zero destination size.
> +	 */
> +	if (!state->crtc_w || !state->crtc_h)
> +		return false;
> +
>  	if (sun4i_backend_plane_uses_frontend(state)) {
>  		*uses_frontend =3D true;
>  		return true;
>=20




