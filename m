Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204109;
	b=e15T+QoC3jAZ0bZZ/5WrDveSdfv8/lMIyBSNpnJPt/cyrpyFB74CbtPhOFVp8d7QPx8x
	 cEf13dxhTubM7c7DAHvFW9n9xVfa1Gu5xWuVUN+yFCDDqhWuOuXtlui+yq8NqkKcwbOf2
	 XCLsXFVlO+L46+oGFhP+woG0odlPfwthGCKhsnnA6v6zvNBNMH6ITGI9WM7IVsj2sqo5a
	 Gja8t2J5kGtHYimQm/wEEZBwY2iuW1M6PxSngH6n6xCnWeAHPL6V8iRBQKIehlzYkO0gB
	 Ej5UsdVG/+WjfXaaCgMiG1gyQ6q26mQ4xvceQNdsfrFJBLybT2xuphJSEQdFFk+U27Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5laq7uPYnaLj3mSK3kQdtSQ9It516TGshb3CVMjWHhM=;
	b=ugjBvuf2cFCSqStAbV/6PgjwbMiCbNboVrncnjGsq/rqvb6wUk4aoMOgqrS3QAgqmUEI
	 mpQkfKQn9a/nrKxK7se1lbc41MXDTnhMYBjm0bCcVgjIq9kxOfpmI+T0Roy1/sngO9GzV
	 FDH9Koml76d4JsI4rHI5zQaUUmwgx7IxmYD9hLNVg3os6kgunnfRY7wCw6IoJd2+CxdN0
	 Epf45FlMWIvEVQc4ywQqofMzjwKrho+Z3W6FDBBOdmI5PiCAqLKs2YjGNrgPcdOr/w4Ov
	 qEAftfV9Oh9y/fL7HL0CxImBr43sRsLNcbpziYSIuxXK7W64x2Ap62UO4OQLJR9Ryiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j8vD4bwu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD9D606A332
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 09:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD9D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j8vD4bwu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11565565e9.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 01:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796204107; x=1796808907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5laq7uPYnaLj3mSK3kQdtSQ9It516TGshb3CVMjWHhM=;
        b=j8vD4bwu91xNf12QcR1mRzoBKMcprNQGtp9TlBo3UYlLUA/nWCnpSyUAOXxe/IimZi
         l7BOcxqdrrGEgChggmOIUpNaExj0BQVBQ86m/P3idyGlBmcZCsinPrDQZIILLatxr8cA
         Wyj3vyQ1cxR8I2ZaxVg5+Ob8q7kG0195sNonuD8O1NgpG9M1a7Q/HvqtMZJqUIZyx5fc
         +ZP+dcvbHeQ7jPEEx5JnVDSIBkHML1DJDlax4j+w4GFDlqrqdqJUDoMiHOIYFGeao241
         I3tK8kfNdgy+8yoqeMf7bXzZ5k9INUhkuH2c+ikvuhf5wdUL+GN439jv/f+HPZ1JlMa4
         hOwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204107; x=1796808907;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5laq7uPYnaLj3mSK3kQdtSQ9It516TGshb3CVMjWHhM=;
        b=a2fFBaCWH3Kjqf0hDBJBxPKXqJ6+hA33sjahYTp6vWAp+1/YT34ou0glKdBWchGuf6
         Y7uqP9Zs0I44D7S3atrY3FUzSKYrBtFwhMRN8vx5FLEMsW+ElqwZlE3nWvqOSFexGkZb
         KXX7oiwcg7Cub22ftdOfHPiMebQsM2exW/IlZa46HXgb6VCCL5clNGixYv8eNciQB0y7
         oX+MuZ08X7/I1xkp2fx1Jrp/9gpJVDQsnCjoZXFhb+TNBlV7ezgayXqGMim2jdjqkzGh
         FudY/KaBQAYBc/j9a+QtNiROSP5KrmxzCDpsf+5l+KaTLnbNoiDxxn+Z1ZRoHjcVxHYB
         JeRg==
X-Gm-Message-State: APuU4Z+lmT6JLWVA3tJG3mwpXQMXUzZhyqUNIJM6xAbrLJxCDDjcyX84
	qf7NlDtpOaTTgxbK7aXXd/kFy8EBr+7YgYVus8hCp565L36Q5E6oSMayfuhbMHORmFc=
X-Gm-Gg: AZFdTZeN+P+e2zLMD6FXzaC3SWSCeaJQ4TwzRjmZHQTERZGqBpNyOXpLa+xNZYSYtSc
	dtHyfo4P0mwfgB3QROqL/5lYG94R6WByH/imzzK6FHIk+uKgcwy6whYLTy4Muu8H3LXmBc5uKY8
	/R6tWCYLv3HjdpikkA2DC4R45PF3EdKTYgyeN0oiA1IZIH4NOkSAB3mAYv4+8c/JwH3RUUcPVhf
	Y8CIgJBxNQWWst1rdlaDx+KZhIGyBAChwAwXi9b36UCGr/i3JFi14n7hNzVSE+WKAZ+J9PYOwyW
	5koSoE1M/4HySlQ+ayd7BjPGFQFXndlkMeqp9NDfu/W5qY/j3jDuhCTOuyOQxLZwEup+kGpbAbP
	YWJZWyORUIK+Eiki34m/UgvhB8KtSuS6Ka+1RcrGbVKCcCM7PCViD37lsjLwuZWV6iIGjIVmvX/
	IaFEqo28ve1v+p2Cp+hRvqRLLFJ28HTtlfZCE67n7gtUjKURriC8XHY3Jsc9dj2p6i1b7MffjgT
	QaH7UJxiqdXPlMNB3CMTpLXQuaaCMf43rAsbHbEKDoqmCUjLLaXELXRf9aQg6Bjak551w6xnqCF
	TxgsmH+7kPxhBfykbyazGStTPHa2xDrDbQlJhdf0P8NPEfiOYdiJH2kmCFWc5rMITAtt0KggWTp
	gpfHEy/aU
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bb88817ef1mr818294085e9.24.1796204106949;
        Wed, 02 Dec 2026 01:35:06 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:70ee:b799:4e14:5156? ([2a01:e0a:106d:1080:70ee:b799:4e14:5156])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1334934745e9.6.2026.12.02.01.35.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:35:06 -0800 (PST)
Message-ID: <397c3307-0e6c-426c-b2a0-044f6fee169a@linaro.org>
Date: Wed, 2 Dec 2026 10:35:05 +0100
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
Subject: Re: [PATCH 12/12] pinctrl: sx150x: Register threaded IRQ after adding
 GPIO chip
To: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>, Gregory Bean <gbean@codeaurora.org>,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <cover.1796203691.git.lee@kernel.org>
 <8870b35b8eb43112b7aa44e401ec92970520178e.1796203691.git.lee@kernel.org>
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
In-Reply-To: <8870b35b8eb43112b7aa44e401ec92970520178e.1796203691.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 10:30, Lee Jones wrote:
> sx150x_probe() calls devm_request_threaded_irq() with IRQF_SHARED before
> devm_gpiochip_add_data().  If a shared or pending interrupt fires before
> the GPIO chip is registered, sx150x_irq_thread_fn() passes a NULL
> pctl->gpio.irq.domain to irq_find_mapping().  Because devres tears down
> resources in LIFO order, this ordering also removes the GPIO chip and
> its IRQ domain while the threaded IRQ handler is still active during
> probe failure or device unbind, causing a use-after-free.
> 
> Move devm_request_threaded_irq() after devm_gpiochip_add_data() so the
> IRQ domain is created before the handler can run and torn down after the
> IRQ is freed.
> 
> Fixes: 0a04d767af8c ("pinctrl: sx150x: Use irqchip template")
> Closes: https://sashiko.dev/#/bug/linux-a189ae4f-4985-46ad-acce-6092c69d60e0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>   drivers/pinctrl/pinctrl-sx150x.c | 12 +++++++-----
>   1 file changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-sx150x.c b/drivers/pinctrl/pinctrl-sx150x.c
> index 0cf68fe22f89..bbc8c4f1f44a 100644
> --- a/drivers/pinctrl/pinctrl-sx150x.c
> +++ b/drivers/pinctrl/pinctrl-sx150x.c
> @@ -1164,7 +1164,7 @@ static int sx150x_probe(struct i2c_client *client)
>   				     I2C_FUNC_SMBUS_WRITE_WORD_DATA;
>   	struct device *dev = &client->dev;
>   	struct sx150x_pinctrl *pctl;
> -	u32 irq_type;
> +	u32 irq_type = 0;
>   	int ret;
>   
>   	if (!i2c_check_functionality(client->adapter, i2c_funcs))
> @@ -1288,7 +1288,13 @@ static int sx150x_probe(struct i2c_client *client)
>   					"unsupported irq trigger type %x\n",
>   					irq_type);
>   		}
> +	}
>   
> +	ret = devm_gpiochip_add_data(dev, &pctl->gpio, pctl);
> +	if (ret)
> +		return ret;
> +
> +	if (client->irq > 0) {
>   		ret = devm_request_threaded_irq(dev, client->irq, NULL,
>   						sx150x_irq_thread_fn,
>   						IRQF_ONESHOT | IRQF_SHARED |
> @@ -1298,10 +1304,6 @@ static int sx150x_probe(struct i2c_client *client)
>   			return ret;
>   	}
>   
> -	ret = devm_gpiochip_add_data(dev, &pctl->gpio, pctl);
> -	if (ret)
> -		return ret;
> -
>   	/*
>   	 * Pin control functions need to be enabled AFTER registering the
>   	 * GPIO chip because sx150x_pinconf_set() calls

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
