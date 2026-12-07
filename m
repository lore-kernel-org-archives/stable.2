Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668689;
	b=uzIPYJU/4JRU47LbaT5dNcDfJPqQx8saQa2PAJG3e7cC0SUbCm2rhSqwOljZGIqWgMWc
	 7yg8lvTy3NA0/KW/YczknHYRA18KKvl+XvYFba/2dyMtRTOdbLjpJJqHwFNG8xn3Qb1uJ
	 vC+8lzw+GV4HpsyYnSjrTrXfH6RuBGRWTGXu6K77Q80oo5sJu6/Ipuj0ol72ZY3lv3XS/
	 ioAUT++/i+4GWxy5D+5bIp7V90Wrj9os8sClKm0XoK18iAuhInfWkKxuZNkYb6JZnvKP6
	 Sfb8Jk6pUO7W7X5Xqg40lVU8L/+yvS6+mLKHyxiDrNGhATVi2rZw+wSa3oD2naxsJgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668689;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zfkZxN/1uYN+ty5q1CcRfX/rJc+RbeBmkLQF7uBOtkk=;
	b=Mxo+1Zb1dYdPuxtDvOO8DDvntTqzkK2wPBoODSr4vsGzAvtZvUqzT/SlryDNOO1LfWav
	 VSWEyFISD0p0oae/oboPcMbgqE+wSpJhIfhlV0igWkNewsZK0aulXGTcW8U5fCNcX9hsC
	 yA64j5HndBRCQabhIhseg/qbwAfY02KZ1OfpF6k49McNZyE/x2pU6SZ/lqlTgOm5Ej47C
	 YKFJLs1/ssShLq3AX+RaxFIo0mn2VzKHFyCt5VbPOGnYbUq5C4XqDkShL/oZlJj63WBCH
	 ffqXBjYj9//UmXzXmxr0dQNvXFjjuLCqnIfpdyzhJoj2r9OoS+QTZP+ZBKwzSBSdXig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9XpDdp1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9F9606A31D;
	Mon,  7 Dec 2026 18:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9XpDdp1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183881F00936;
	Mon,  7 Dec 2026 18:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668689;
	bh=zfkZxN/1uYN+ty5q1CcRfX/rJc+RbeBmkLQF7uBOtkk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=D9XpDdp1IDG33zn8ZOnxUmX2ZmKP02S53xppqWmrc2wjQO01bYNyrX0D1N5CQIV0W
	 nhM++Ys9yWFqXx/V/Mpgt2ycH082X9RISmEqURRxQtO3h3qpMwaVC7+9Ms5TRj91Ni
	 +jNFFNS4ujogN6LBNKLMIewHssrYk8/5t8T50oZAiPUZO03334VKdUpYbHPasCsbLM
	 fd8oi+WAzfdrhXY/hSkZI6oGKNZzQ4TO23WOaTKJHkukFfqCPL8fI4gu0E+1dRa7Qi
	 ghUB8m1NwTit5MG6yCjv7/Fx9depU1aVUJr00UF4mqdqs/RtYRMhQCrAeSJe3Ca0hG
	 GwBlSbzs4z98g==
Message-ID: <85ce8435-6a5a-4470-a717-bc3c5c12ed46@kernel.org>
Date: Mon, 7 Dec 2026 19:38:06 +0100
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
Subject: Re: [PATCH 09/10] platform/x86: x86-android-tablets: Avoid
 use-after-free of adap->dev on error
To: Lee Jones <lee@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207175250.1097664-1-lee@kernel.org>
 <20261207180715.1252401-1-lee@kernel.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207180715.1252401-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 7-Dec-26 19:07, Lee Jones wrote:
> x86_instantiate_i2c_client() calls put_device(&adap->dev) before
> passing &adap->dev to dev_err_probe() when i2c_new_client_device()
> fails.  Dropping the reference first allows the adapter device to be
> freed before dev_err_probe() dereferences it.
> 
> Release the reference on &adap->dev only after dev_err_probe() returns.
> 
> Fixes: 55fa3c9665bf ("platform/x86: x86-android-tablets: New driver for x86 Android tablets")
> Closes: https://sashiko.dev/#/bug/linux-8607e323-594a-4510-b7a4-286d861948ea
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  drivers/platform/x86/x86-android-tablets/core.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
> index 2c262f117235..5cd200489ee2 100644
> --- a/drivers/platform/x86/x86-android-tablets/core.c
> +++ b/drivers/platform/x86/x86-android-tablets/core.c
> @@ -224,11 +224,15 @@ static __init int x86_instantiate_i2c_client(const struct x86_dev_info *dev_info
>  	}
>  
>  	i2c_clients[idx] = i2c_new_client_device(adap, &board_info);
> +	if (IS_ERR(i2c_clients[idx])) {
> +		int ret = dev_err_probe(&adap->dev, PTR_ERR(i2c_clients[idx]),
> +					"creating I2C-client %d\n", idx);
> +
> +		put_device(&adap->dev);
> +		return ret;
> +	}
> +
>  	put_device(&adap->dev);
> -	if (IS_ERR(i2c_clients[idx]))
> -		return dev_err_probe(&adap->dev, PTR_ERR(i2c_clients[idx]),
> -				      "creating I2C-client %d\n", idx);
> -
>  	return 0;
>  }
>  

