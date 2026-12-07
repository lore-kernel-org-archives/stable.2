Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668850;
	b=EFIB96NAsJX3ZrW/MfM94BadQ35AoCLQnlNf9Y/yZC1TnIkcCQGnfOaPo2xhvf5A46Vu
	 X8RBhx28ibPyxwPDHOjkr/ZlBjKs8kJjY9lRg2MzZeHo3pSHb/cn73tqO7yjatJ9hA0pr
	 IMEpLpyEJKxWlRWgHyiUYaTwdiGj0q4mFpRSlgfpftG6KlzGCuTvbIWFvxZa8jpnYpEWT
	 L3crCmrn+mU06L16nbHbNnUU+UuI4q9izJkaKVnb0Q3WDKXQUq5hn40Tkuz1QUo1Y3NDQ
	 QN8cI2QFdKtilDPbTT89opVPKUBPHzauUIZO8IkzDSgGg6HNnNewMvJ1lqMLYeH1/lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668850;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DnGxM2QHFVNtVuOf8PG02nb5FEpsUhRgElcid2HAjZI=;
	b=krxGkql7O1sQ0YTsGjktOTbxeqDQJC1OCmEw84YcLfvtYePU2MYo5E/4kYjuxQZH71X8
	 E+bT9/uX/L4817S3xtJ6Oapqcvhq70+wpG+WiNY4ClKJERV7grGgShpDwiD++KsksZqKY
	 iUjHNgME5oaC6G0HV2verfGiAmstSFhQR4CK+bOoRMzXrDHQoVBSppHsFuLR+p3sWaQ2/
	 z9fEKn3vuE0NB41b/PiSbGV8jioIxxw3fJ77CdMdDPqmPxmF3wbolwOdZe6TbvCKDGYUM
	 r3y44pgcCIRn9nzUqhWjs8LkqN4pE7iuHB0h5ICCbVcfUuSxsNDp9VDRbBdfh7wkxfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGK78RWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B821606A31D;
	Mon,  7 Dec 2026 18:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGK78RWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BC481F00936;
	Mon,  7 Dec 2026 18:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668850;
	bh=DnGxM2QHFVNtVuOf8PG02nb5FEpsUhRgElcid2HAjZI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QGK78RWRmox0XMj7RYV8ra299BQrWiVW8hIR9p99k9ATSpS7DFelPhZe9noemc6fT
	 DAkbK1dlKb+6hsb2z0rgYcdf1Ii/00OxSBsNW/KJ3OIKP93HTjtYUj5c2ul7X9aPSm
	 jE5sXO/L/TXnUE8hpb97x0Cj5jWhxEqt2Pbmq8ryZjXTPwpK4bLimSBzfad6KHkMSj
	 xEVmRuY3tTOK2Kl7XAqNAANpbJjAQaBUsmi3olwttejMgohC01dTeiCd4HHYZ5UhwF
	 6R0Lds+HVVRajkzloOBBKvQI4gYopj2zj6NCvWolYs5x7RNZuSlpAnrdj6pgt6s3Gg
	 Nw7+BGcDeJx9g==
Message-ID: <eb483f5f-677b-4735-a981-e2f03e04e105@kernel.org>
Date: Mon, 7 Dec 2026 19:40:47 +0100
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
Subject: Re: [PATCH 10/10] platform/x86: x86-android-tablets: Put local
 pinctrl on error in Lenovo codec init
To: Lee Jones <lee@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
 Andy Shevchenko <andriy.shevchenko@intel.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Linus Walleij <linusw@kernel.org>, platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207175250.1097664-1-lee@kernel.org>
 <20261207180732.1253040-1-lee@kernel.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207180732.1253040-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 7-Dec-26 19:07, Lee Jones wrote:
> In lenovo_yoga_tab2_830_1050_init_codec(), if
> device_add_software_node() fails, the error path calls
> pinctrl_put(lenovo_yoga_tab2_830_1050_codec_pinctrl).  Because the
> global pointer has not been assigned yet, pinctrl_put() receives NULL
> and crashes while the local pinctrl handle is leaked.
> 
> Pass the local pinctrl variable to pinctrl_put() in the error path.
> 
> Fixes: 0536b0372927 ("platform/x86: x86-android-tablets: convert wm1502 devices to GPIO references")
> Closes: https://sashiko.dev/#/bug/linux-f105b17a-3002-408b-a74e-e61ff2e3e8a0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans




> ---
>  drivers/platform/x86/x86-android-tablets/lenovo.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
> index 52d96ae89078..e45188094f03 100644
> --- a/drivers/platform/x86/x86-android-tablets/lenovo.c
> +++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
> @@ -540,7 +540,7 @@ static int __init lenovo_yoga_tab2_830_1050_init_codec(void)
>  	return 0;
>  
>  err_put_pinctrl:
> -	pinctrl_put(lenovo_yoga_tab2_830_1050_codec_pinctrl);
> +	pinctrl_put(pinctrl);
>  err_unregister_mappings:
>  	pinctrl_unregister_mappings(&lenovo_yoga_tab2_830_1050_codec_pinctrl_map);
>  err_put_device:

