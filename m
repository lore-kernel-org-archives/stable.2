Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293145;
	b=Dc0GV5zxlpNYLNYbs54VcyNarZKtlCe/3LI7138LIuOlh3cq9IZiOwfd8MZYM4xM8kR4
	 T8VZ1lnuURZeX265LvEH2l5OsuDgtrMH/r/KYfD4XOjIHN8KqIDgUhMWay9wDwAmdiPLh
	 Zy2KVqFf50r5rYcOav9T062Vg55A5WLJFu+6SyHMBcOKapuDweQmYD3SOddoTzANz6qDy
	 XRmERn2uM7o5VFZ00/re5KZ6VNTdgNMv2lam9xriLqd7yL5xgu07RVpcKf9krlROszYlj
	 PAuWAUfOKSDMOraNk1/bsOiKlTwbp+jbdrN/8T7aCDejs9VLCf8uaNVyUqO+MtpKcVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=r4zuR14JLMhW/qV9AVaWwvdtBXyx6XX/HuG5h/u1ba4=;
	b=RnqXbs7Oci+Dz3vsWKZr8iUES4fKe5Ks1jpR0X0wpzEtDSGU638qax7vnbUym+sSgEVj
	 ypwG3DxFSaCcigUb7kC0Ps+0TOw35EsKSfyOff5MWvsKHqYLtAic7DnM2CPk8Nk6bcXB2
	 tAes+zZyMQs8SooSFEq3/zO6U0X5cT+ldKiO4Zb0PW1BsCcAyTR0/miEbs+O9K29TFy9z
	 bKz9ouQYISSoXIeTldFyItTonYmpVnVneNVyuHfRw9ZQMLO79zB7YF+rb4qACXf6tEBnA
	 sEG7155M6DCxPLTQP0RK0nnWKzmhEl2HzpsW28BebqeVzbDYvdHaDluyYY2vt2VfuIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aOstV0ZA;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3207E606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3207E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aOstV0ZA
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so127933825e9.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293143; x=1796897943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r4zuR14JLMhW/qV9AVaWwvdtBXyx6XX/HuG5h/u1ba4=;
        b=aOstV0ZA+evHKMbotI2MybTOBL8hUb93R+iNC0JGVN0GRIAm8DWJ0vtU0sW7slMCb4
         ragtBATx1hrSURZdux7ziWHczaxBXx7Nk6tcepTcVwN985DYy4loD6tndH+VzFPvNAo/
         cqWt9Sw1GfQI0KLskTch/nWBkdjAg/UDbijkQtqVnRwi2RBDoNNjC7qdRbYP40TPtaGs
         U+AY1sfrrSP6KWXHWqzyLR1YK+orHVHe3TYVaSSBvBZrLUHIUupDNWDPpqkLcjVHOCLR
         xMJtx7YJmVeG3NveCrRuF34f8m2ZJdkUZCHVgjfN2cqs6ZHE6FebPZ7UY7MiALEUCHdV
         SSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293143; x=1796897943;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r4zuR14JLMhW/qV9AVaWwvdtBXyx6XX/HuG5h/u1ba4=;
        b=gUG6Ifqw5fWzK5bIvWbrPmYa/eHuwdDSJkkFRRZowGBUFYR8M61GRCY4MWgbHox42W
         jUzCXg+vOx9KJxAWOYJWBitc5cv2MVSjwQKjaDZNaYfOicxAsI2RTnx5BTJmCa9VrMIL
         3hkjl6zQmOuAqMaE28j2EtGOaWDhkZxLdMPQ2BVI1pupQ18CsEid0ai9MNNjKgi5EEss
         3GhzQYYIvhBbZ6eHeeYVeJmX2jyw7VH5b4SkKMZdOzbVhHkTWuztJBWl6/hr6DzjJK2n
         L2eJvMvGhCytF3rClAKi0eHVFwgZAxU3kwhJBoDhoIE4OnP/VWr3yC3iA9fysfjNjL7v
         qw+Q==
X-Forwarded-Encrypted: i=1; AL+hErGaOOUZv0s6LUCTOD893Ha2IdY1swYYlFBJm65flPj9rg2216xkCTNP2Zb+fmfOZavwGVnfGtI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e/Kp1RrGP6a+uVxYaeF+6ML1COyYlRQ6bWAJ27iwQ0hYUVvpN
	suXC1imlAe2ELg2ooAnQQr7R/Ej+8K9POBETe/QT7XqB6ZhyLmZUv3CaZXLWKhj715U=
X-Gm-Gg: AZFdTZfVox6ilzjFa2ZlHU9MCz3NS6u10TX1rbDT69pma7OPOisVv7yxmiuCEGKUxxA
	eq0BARP+5StwxrCqRDjubFgD4mO9F1GcRIY3D5SrUoxzeVqULxVFDByFCxdlp+fEV3YfvQliVuX
	5VU9WKqFC6NHWiBcF5ZvGSbXcdF1SeQMfVH7YbUwDKTd2P353/ruJ4tXbIkeIlib7KT4PGrJ0CO
	H6GSBFXNbdJrxKD2H7ySAcylZoTlxO4xMU+oEuX/HHtelh22FvX//sYs2XjCEGWIMecrcJgiJvW
	APpKBCh5hsJuzov4z5gZf5m35BYtVEIEcxcMQiP7wQ99V/BkSDuyAA9+ohBKAi5n4mzYgFjEM8v
	i36qFKRuZ8ygnwFPG1H3U5Gvp2g4Elffd7IaWtoKJnBQSidTDhah5lApbeAIl5qSys8qhF/jmS2
	Ni5NKXa2YXBiW5cRFKo88HW6TEtso8+g9Zm1DdeikrxEmR9DKp0M9kz0+I6T3NlOAvSmxAY8D7L
	pn+mOlbTKpNikKxaoYSNPe3AEi+bJmVaL2v2mJx/9N0jjPKi9tfpiIiN25ewjDNEvazm200kiXX
	PVAHOYqPsBL5hIcEBYNdqnfbAGwTZfI9CqMVNFAmFmBAqDluPYPJvA21cZeJFa6EpR+7pB4WtFQ
	XxPI8U1xUTR6UTI9I/YUhk2NdylRfFw==
X-Received: by 2002:a05:600c:674b:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bb8880f267mr774853405e9.7.1796293143425;
        Thu, 03 Dec 2026 02:19:03 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm283153805e9.1.2026.12.03.02.19.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:19:03 -0800 (PST)
Message-ID: <7b327751-9f4a-442d-a398-79c736f57461@linaro.org>
Date: Thu, 3 Dec 2026 11:19:01 +0100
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
Subject: Re: [PATCH v3 3/4] drm/panel: novatek-nt36536: power off on any
 prepare failure
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090911.3987891-4-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261202090911.3987891-4-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 10:09, Qianhui Xu wrote:
> prepare() only undid the power-up when the initialisation sequence
> failed. Failures of the picture parameter set, the compression mode
> commands or the backlight enable were ignored, leaving the panel powered
> with a wrong state and -- for the backlight -- with the error swallowed.
> Use a single power_off label for all error paths and also check
> dsi_ctx.accum_err after the batched MIPI writes, as those helpers only
> record their error there.
> 
> Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt36536.c | 19 ++++++++++++++-----
>   1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> index 7aa26796e2a90..e372e346d8b77 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> @@ -100,18 +100,27 @@ static int novatek_prepare(struct drm_panel *panel)
>   	ret = ctx->desc->init_sequence(&dsi_ctx);
>   	if (ret < 0) {
>   		dev_err(dev, "Failed to initialize panel: %d\n", ret);
> -		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> -		regulator_bulk_disable(ARRAY_SIZE(novatek_supplies),
> -				       ctx->supplies);
> -		return ret;
> +		goto power_off;
>   	}
>   
>   	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
>   	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
>   	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
>   	mipi_dsi_msleep(&dsi_ctx, 28);
> +	ret = dsi_ctx.accum_err;
> +	if (ret)
> +		goto power_off;
> +
> +	ret = backlight_enable(ctx->backlight);
> +	if (ret)
> +		goto power_off;
> +
> +	return 0;
>   
> -	return backlight_enable(ctx->backlight);
> +power_off:
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	regulator_bulk_disable(ARRAY_SIZE(novatek_supplies), ctx->supplies);
> +	return ret;
>   }
>   
>   static int novatek_off(struct mipi_dsi_multi_context *dsi_ctx)

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
