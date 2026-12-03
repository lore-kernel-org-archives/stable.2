Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293241;
	b=I4WTXfb6AIa5LTnW56QYc7TSfiekaXLwKi3sZ/MpkRUBYt5kYnLUOK06mUh1Q5yNY4wV
	 sQJuNRONer/NgVJEKKz5qhxUjOAxMlhv0Q/gPB5pyhpcvteNblsgHH7vHc7qIlA+W/yfm
	 sWRyzJV63LK/u+4V5um/2U4WpfHOfIhyzbDGPDqo1bTLCcjI4DTXmyMpzX/TYFGqwY4qT
	 iPGfNbVfFpos4mQ6wic7qu2pLxEb8uNX/isz37BegsyqTmxad8TG5sO/ptHdH3Vagnm1H
	 KKwrt89tZdmdItDtcKE/ICScVqLYZQmy6O4MbOKcxM2lZbFVOMZK2y0vFOFGKOtgtCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=S7kuhXbLfS211m9kD4sJ08RJoIcPr5QygyQKUFWBxe0=;
	b=jSDYlbxFyfvql7JI64X33mn+1Bb1Lue8VAlhGUsyha4ITBT83BZyU36r4syKwPQZjiDQ
	 VW0O7LZJ2dLKReJUtBj9mbwGAk4mMat/S8AxaMckLKN5i2MpvzGN4XRc7v8xUy/hkxCiH
	 2APgh7eez6KdmOmTuA4kO4RINB7pKrA6hLfe+8G9YG7/GVruXp+xHGd6G/nysesrNVvD6
	 Ln6FQTW+2qZSb33U7rr9dZuZ1suPSYosOhWgl3q2r6r3bX4wnilMcwWeq7EBRYY+Xn6re
	 n1s/G1DEu0yTqUezpvAGiEwBdN8OylXPD/anzQlqzmUfplfnKSkFjJuo3UoA+Pl50pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T2KC4rwD;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61D1606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T2KC4rwD
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so92741675e9.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293239; x=1796898039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7kuhXbLfS211m9kD4sJ08RJoIcPr5QygyQKUFWBxe0=;
        b=T2KC4rwDzu+xxLOFo8UK+woz/CMjx0f+rYqnAe58EQ0nzWYfiPVQe6QL5HBpoSIGaG
         Ere5Kb2QCRE/GrtkRqPO93XggI6UxAnmP4vqg9hIqe/XkVM7fIuDN2Az7V+qXZnjoBlH
         o+1s79QfNQHEh57yqKR5dvtg5AQESyHLaBxGI1lNDLKA1hkxrCfLCt6kKD9yHq64VB47
         G1K+reoDch61ysh55pEBQWc3nEun43P/oeSSNnWWxpjNTGuMCgz57xGPG4/SBmeWGEXC
         u8kD0FVYW7WBLVBvinpCjq7N/wwAKK2HkDYGxBYbpapXxXdO7KhSFzLbXAKtNQiHXgDU
         Y9OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293239; x=1796898039;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7kuhXbLfS211m9kD4sJ08RJoIcPr5QygyQKUFWBxe0=;
        b=kE6XCiDahovpzMQCNeyuGQWPIL+pzyeOh8tPczalYKjFXYAcjwO66BS7oRVdvXgXTL
         5l+dlRfYClKY9upCvMAjXti5aK26i8BGufdQ9Xg9jp6gcGmZqgTESx1/ZcfgT+z4tPHA
         0peY1kLCh+lfTn0u2NxyTqsX5gHhSfgLwOewv81vPeT+QWPGvB4y7dzFuzbnSQkx1fSF
         F5+1WuzqDubjdpc2MR+Mq/UsKK4AJlYd/rjpglSk4i5o7mVcRf8Ok8FcvKGVgbYLOx2A
         eJ/7mmZbC6WU7RNZiqNnpNTM10DUq4WcwNIoQjUZOiPLO49ygw5JQQKAoJBhbmqxi5ZO
         MkmA==
X-Forwarded-Encrypted: i=1; AL+hErFVFH0bry9sY0W+FllCjyLkZSS6G6nowAqgNmukmOcw7hsEDgxl8k+qZUrUvD1lt53v6jjIN70=@vger.kernel.org
X-Gm-Message-State: APuU4Z8l7PhMZ3cc9nQQxaM5CwhOrF7EGPpBhVINrOBT6IKxcPEUJ60H
	xYaMzOVbXxqcqloic4zrdiWEJRgCy8MxmHZXm1G376E/AEoHLSaxmk/PJH6h+iWLc7U=
X-Gm-Gg: AZFdTZcO68r+DOKNaUUcP66ZQ/P14JMEOCv/GD30lPsVOA7TuSDyMg7kFWiRpw2t97s
	J56Nhbi2wrUt5pvN0bMDuH/Rgrkeyn1awvL69NhiMWPIRgBmAVfppNHsIAMoJXpmSE9A5M3U32u
	UeKFTL53ZKIxcisvBMg8cc8JJ3BXqnNzFkUfSDoRaX85FYb2zSgM6jD5LdxbB3SqFuhN0xtlOU1
	FYQrvIIxtahko0VtNmmrY3QDRNJxj43NO4HLkEkNC3e8DjTVFjMN/vwXJLzK0sg4ROFfUfhfQ93
	4dqg/AUs03ZrDYgAaXxk2eVVVlUHxJKRYX6kf+LD83IF9BpZK14BcR560Z3SL6jtcs0S0wuo73C
	YPiR1Ta6/NAKYyqBI5oO6fSlZEFxhsWt4JANn1WV8pc5H9E1EDnxzOYi1N+ZnYMEpTkUcUvfHQ1
	m/OE3btdvY0oqHOnrc+2n1XPFhDXxHLcnYz68P9SA2b9qZfdhnmnSaJWX4GEPa1R84zq0YEDfrg
	eQm21SVUjjP5+Af1nJg1+nGEaF1585fYYV4HFlT6jycYOoWCyvwHCVuLWqMhZ1VK3IOdaoU0RjO
	qYG7RhlBCzRzx2MUr5MBcZQMiDrjIM03t8elAUVX3sBk1NC3OEL5VJ7paVr6RMiNwfwe2am2TkF
	stE7jwl8=
X-Received: by 2002:a05:600c:3b16:b0:4bb:e287:f4f3 with SMTP id 5b1f17b1804b1-4bbe287f78cmr24979195e9.15.1796293239038;
        Thu, 03 Dec 2026 02:20:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm77187021f8f.25.2026.12.03.02.20.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:20:38 -0800 (PST)
Message-ID: <9dd703d1-af65-444f-adc1-e07fc281a5d7@linaro.org>
Date: Thu, 3 Dec 2026 11:20:34 +0100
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
Subject: Re: [PATCH v3 4/4] drm/panel: novatek-nt36536: reject enable when
 prepare failed
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090911.3987891-5-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261202090911.3987891-5-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 10:09, Qianhui Xu wrote:
> drm_panel_prepare() cannot report a failure to its caller, so the enable
> part of the bridge chain still runs with panel->prepared unset. Provide
> an enable() callback that returns -EIO in that case, so the panel is not
> marked as enabled and the backlight stays off.
> 
> Checking this in drm_panel_enable() instead was considered: the state
> lives in the core, but drm_panel_enable() is void and there is no way to
> tell "prepare was never called" from "prepare failed". Panels that never
> implement prepare(), or whose bridge ops skip drm_panel_prepare(), would
> then be skipped as well, so the guard stays local to the driver that can
> actually fail.
> 
> Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt36536.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> index e372e346d8b77..d38ddf271b0cd 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> @@ -123,6 +123,12 @@ static int novatek_prepare(struct drm_panel *panel)
>   	return ret;
>   }
>   
> +static int novatek_enable(struct drm_panel *panel)
> +{
> +	/* The bridge enable chain can continue after a failed prepare callback. */
> +	return panel->prepared ? 0 : -EIO;
> +}
> +
>   static int novatek_off(struct mipi_dsi_multi_context *dsi_ctx)
>   {
>   	mipi_dsi_dcs_set_display_off_multi(dsi_ctx);
> @@ -186,6 +192,7 @@ static int novatek_get_modes(struct drm_panel *panel,
>   
>   static const struct drm_panel_funcs novatek_panel_funcs = {
>   	.prepare = novatek_prepare,
> +	.enable = novatek_enable,
>   	.unprepare = novatek_unprepare,
>   	.get_modes = novatek_get_modes,
>   };

This is a hack, fix it in the core instead

Neil
