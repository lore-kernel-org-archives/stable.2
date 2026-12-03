Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293132;
	b=Jw/urkTLrD8maDYgB5JV4Sdac5+qY1GUqpCl36UfyTURuqKjqJ1RxyWa6MwyXowFSOE1
	 j4SL170B06KDQbjZLVwHEvmvTIGhfSBmXkvYucHni7fOeZML0NT7HpvAkua1Tjuw/78B7
	 dEkV2boeFuJgKroiqKAcKIA7qspgVnq9G1V4I+MIXi+rpdax+qS/IU45Bh5Ev30D2oQc2
	 sDrgvmSDkmuiVvDD7/UEIGFDN1HpO8PPPzn1xkuq6HNMGZEwwLHV/NY6wAYqA9MtcSYTG
	 NRghdSJyWWAu7xI7ovbxUvTbgRgtD6bbDVY7w3DIt/7IV1hB06ulPvPb39MKbCgLuEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FZOF9P4Rwv6yU78CI3AEcI21pmdRGzsSKge2CH/Wby4=;
	b=KJz81jt553oahGsr6909a6z9n187tMqc3yDLcg5nUt97O44jJyjS1ZfPc3xBDorzxiZ8
	 qJ1o/sdus+/rZ7hSLhtvsgddub6pkLfjEyExjB+E6KILtepejhj/R2OGY1S9n2+Pm4szl
	 EMbe8vWpW7RXkrVqTR16GWZzsQW8oABKQcFkneq8IHJveaoR/9WWkF7fdIjsmzhCj6E0m
	 07TYIA6P6xnZyjWU+ri8jc9D9aiN27N1vlJ/tc0x+VuKOKz7NPp0LVB8+nw0Xp8I0w6IB
	 Bau/+zRvXlBoEwTrKaxue0Ok1E8TDFbWlRpM8x0hbblRcywahv8mvS5bl+dZ9+WjwCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XBeD38Z2;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73992606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73992606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XBeD38Z2
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so10247729f8f.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293130; x=1796897930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZOF9P4Rwv6yU78CI3AEcI21pmdRGzsSKge2CH/Wby4=;
        b=XBeD38Z22+nD2R6vTK1vdh3VqInGFKeYpjp+V/nYjtYOTK7LruNTEo4Nn3vtq8H3zk
         x/LrAbwG3Lvz70ESTX6EaxGrEzYeXZeT7eJK31VuHIJDgfGQdb7yaXBsebAF8sMpehx5
         Om54tkAnMCUhy+zXh1A5WKeE3dovoAKT7zZ2rxy7/Xsb8funjpxoN1I396EkA2zjuyCe
         S+VYg1WV6KFQko1J14bbsx9fVFfsSyuxJOrlrgMZXbHylIdid3AvmRDnNDmcLruA4yyi
         IVf+X/67YyEaTbaXyDHBbg1k42ZbmoC+UkZx3sjCyLKuJnp0kpFG1U+mwDcOyJaa8ShR
         8XUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293130; x=1796897930;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FZOF9P4Rwv6yU78CI3AEcI21pmdRGzsSKge2CH/Wby4=;
        b=rHShex9Oqpp4p33Cl+uG6ke6PhPfhE3w35GnKi85HJ/BNwcoQlVfK26+M9auvx9/sY
         8yTOyOJBRl2ZwOUccme8cw+1D/sMPHgbiYfjyCV3QAdX/85lCxywpNKboIld2RxaVSnp
         Mut1s448/DsZpmYpxdDQhNHTclaxNzRf1grXXRREkUzVZxPTg8pBm7lU+8q7Qgd1HRR6
         w0LTFriwoEY2fukVORkIRiY1Ey0U1Aqfma1hS2XJW/J8Kk2Ocp7FttUbaY/gx2WrYxs0
         /I4E8wzCKaAMtbZImw7PTgcSuWyJ1M0Gn65FVW3mR7lP+n/W/VmMk0OqjB4sos0TgrYk
         LYFQ==
X-Forwarded-Encrypted: i=1; AL+hErFDtbMLVKF9LYE7JHKZ0xIyYsTcj5YHbbdClP3UaE34Am2euQHUKGleAg/HqFTAYLWLjpoMGi0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9Xf9J77PvrFGOUz0v2e2r0hr7EEIsX48XKCUzgxzZglLXngYy
	W597dcJPY9xNO0OgKs1YDtR68buo92KankMh0gPIPtFt9NMDKiwZbPTBT/H5rKiYJvw=
X-Gm-Gg: AZFdTZecPljmzKwtG6cfGbB4CvEn3fNaksVnYZxbFNiPV8SW1WYEFNzkaSQufJACry0
	N5EOcmRAx9xy+AbNGDBhDowJ6DVWsscSANVlQJPq+z2Nq2vmfxQRjO/tiPXWKwxMryZ4+q1txhe
	YSAB3u+oHzTQ6MkDICf6eMWS8tVD6EJW3rlw/kOINIZfhrc3evEPTT3wXjlRcZLO287cvRK9jHm
	JpXwZyrr7ZdXoD3sweYFtZ0WBsfbwxxkCyodv2ONqV1LdvnM18wJbof2gdklhkw4JsSS2Ya3orL
	a0JJ2vLOghcYDC/4Ck5Gc7FUwCCgfslIS/8mLzplaiKLjU/4Si0YQBblvsdYGUE1CfoXOX6TODN
	gQyUELcIrQbuOFCol0AGXm/v/NV+RClFvwWlHVJTGZSqB7BdN33/+AFnKpVLG3K16f5ofWiHsNW
	l9TI04gkFjXb+bGqJTkK+aBfGomU/gaBD0LRYO70hKNlNVHAnvF9EdstwdHEtwdopdGzjO7NBQA
	VRF++HrmLYJ3DdK540XoHAP6sK3kntwNyLC9GIwYm5Yb1fahh01wiqdH/isHrcFoPkxeSwVwcCq
	6oOeDbtkcvrawWGUE/WmTP75LUTSfiMqXGYW0PVR/NNWqvwKJbSrp90R90U39DSsPBlU44ZxAgh
	7jipA+pYoeGSXzuami1iEsIYgDuhB
X-Received: by 2002:adf:e013:0:20b0:4aa:812f:4cc6 with SMTP id ffacd0b85a97d-4abb27274cfmr58442576f8f.22.1796293129626;
        Thu, 03 Dec 2026 02:18:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm4512814f8f.41.2026.12.03.02.18.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:18:49 -0800 (PST)
Message-ID: <f3aebc5a-9834-4097-b87e-dc7cd16b0321@linaro.org>
Date: Thu, 3 Dec 2026 11:18:48 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 2/4] drm/panel: novatek-nt36536: finish setup before
 attaching DSI devices
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090911.3987891-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261202090911.3987891-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 10:09, Qianhui Xu wrote:
> Attaching a DSI device can bind the DRM bridge and immediately prepare
> the panel. Two things must be ready by then: the backlight device, which
> prepare() enables, and the MIPI DSI format/mode flags of every DSI
> device of a dual-DSI panel. Resolve the backlight before
> drm_panel_add()/attach, and configure all DSI devices in a separate loop
> before attaching any of them.
> 
> Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt36536.c | 26 +++++++++++--------
>   1 file changed, 15 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> index 003e8561dc45b..7aa26796e2a90 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> @@ -439,6 +439,18 @@ static int novatek_probe(struct mipi_dsi_device *dsi)
>   	ctx->dsi[0] = dsi;
>   	mipi_dsi_set_drvdata(dsi, ctx);
>   
> +	/* Resolve suppliers before attachment can bind DRM and prepare the panel. */
> +	if (desc->has_dcs_backlight) {
> +		ctx->backlight = novatek_create_backlight(ctx);
> +		if (IS_ERR(ctx->backlight))
> +			return dev_err_probe(dev, PTR_ERR(ctx->backlight),
> +					     "Failed to create backlight\n");
> +	} else {
> +		ret = drm_panel_of_backlight(&ctx->panel);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "Failed to get backlight\n");
> +	}
> +
>   	ctx->panel.prepare_prev_first = true;
>   
>   	ret = devm_drm_panel_add(dev, &ctx->panel);
> @@ -450,23 +462,15 @@ static int novatek_probe(struct mipi_dsi_device *dsi)
>   		ctx->dsi[i]->format = desc->format;
>   		ctx->dsi[i]->mode_flags = desc->mode_flags;
>   		ctx->dsi[i]->dsc = &ctx->dsc;
> +	}
> +
> +	for (i = 0; i < num_dsi; i++) {
>   		ret = devm_mipi_dsi_attach(dev, ctx->dsi[i]);
>   		if (ret < 0)
>   			return dev_err_probe(dev, ret,
>   					     "Failed to attach to DSI host\n");
>   	}
>   
> -	if (desc->has_dcs_backlight) {
> -		ctx->backlight = novatek_create_backlight(ctx);
> -		if (IS_ERR(ctx->backlight))
> -			return dev_err_probe(dev, PTR_ERR(ctx->backlight),
> -					     "Failed to create backlight\n");
> -	} else {
> -		ret = drm_panel_of_backlight(&ctx->panel);
> -		if (ret)
> -			return dev_err_probe(dev, ret, "Failed to get backlight\n");
> -	}
> -
>   	return 0;
>   }
>   

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
