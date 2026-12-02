Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226092;
	b=wEN7tUUsOlBysHaDoV/JDRQKJvh/3emiGsDBB96CXtnd8Wv6fJGvOlHCeiddQXSiCCDO
	 ZU9YZrnDxVynW7kB3IgezvOJKHbmmHdU8vV2e1xA++PQLY6ze/rrPlfAIzTk7zPQ2nBcE
	 kDPPk8CxpUKyENIQMW88//yThAd7/IrcNZo8NgFCLD2pDvOFkoAt96pbRe3Ei9lnYiuRJ
	 K0H8Dz95bTsZ9oQAe3vQJmRY+QYya/JjWR1dyQ3Capb7EQ4UOike/wLq/2YcIDvtFAZKx
	 sPCqkExPNCD2G2te1MA5pnxTDi6RgnFhuqVbacNA0odWUJdJG/HMf94229mfHV9MgTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:To:References:In-Reply-To;
	bh=YP1DfnveybkimyStJzPoI3Ec8OJPRFruMLXQHu42x6o=;
	b=PS62HF/5u6JlnZbVKoFzktnTkR1ROYPIFPT5haaVnnMspf3BTkXOqcXSs0QwOuOb0NN4
	 QwDvtGnqcWwq7pTWZiXZDOnpDnOYTLACL0w6KDz1iCUhA9gvjSKD0o7xgZI8Jv3h4adkL
	 oJTLGnrO+JgiecOw2XhmrwQTVhk0sDYGcKZYlg7eLbwLBQvbmnRpBc/Ni5fKInlYDgUk9
	 +Xrdrwd+z6x2Ugd9qZ200cLaQrv0iTOBXcB4BnIR5ZBYBfua+AlzoVEiTWzxpmydfBGnX
	 dgooWom255D/tb6McyU4N/CxUfKdbU+ksLbGNWY10ne2NGC2MBMjMobCY5gwEfXKU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tjp+Rlg4;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4468D606A333
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4468D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tjp+Rlg4
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11862389f8f.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796226091; x=1796830891; darn=vger.kernel.org;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YP1DfnveybkimyStJzPoI3Ec8OJPRFruMLXQHu42x6o=;
        b=Tjp+Rlg4hGZgNvTNLkNdloPgeySymNRuXeOjhN9CbSt2kki9h/3/aCir0EbdBWohvW
         UxECCrxMAn4LvbHUQrcZQxSG+yclTTL7sFxYrKDZ1vHJyr4KFjUnzei3MmR3VlAdOgam
         1ayHGtiYx/vgfzeitKnUmnZfDVFjhZdddz+syA4HGwNVYTCZL1csVJuMisM31+xPFcfr
         7iydB24NMlCOdQ8NsYKj0yF+gluvhNWBJSwZBzIFoh229kwuXePOCtvIYmjlJqJCNBF4
         dQjxHnaa4PNIUr6uHJhlXp+yDqtwBQeDEE5vk90VzHWRxdJ79bGxp6vr5wlhlkvcbbaW
         52Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226091; x=1796830891;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YP1DfnveybkimyStJzPoI3Ec8OJPRFruMLXQHu42x6o=;
        b=Alu8wp4iGbjFHNpdgII03mFW1yhGPi75n2CESjUGvu7ViFrv64HboRoScPYp6Jq+lB
         /S5HIDjP9L4MxqV9EeUTqsZc24HYR2H4LMIRgRThE0ixf5cUvUD+w6lL8AGI7LqA2Ize
         5SC9dmZPBPfuYNvMgdG6F0xlgXiBY58OGTZ8KaPFqM83zUQLvTHiMYPzbSzie3XWke29
         9R54K4RuierJX/+MhJbUlPGTHH7YswOqs9pV68YCscsN/+FJTzRlyHzIPo6VLvm8jYvQ
         rFeAk62NcgF7MdYi0F8GeeFC0DBnTWPYQxwaomx4Acx2ko09N0P9d7YMyQXRFVfLcGjw
         X7aQ==
X-Forwarded-Encrypted: i=1; AL+hErGo+E7WF64xw6DfWVddn/mYdmcwLFqyekfzm3O/ZCLLhpXpeFzIH/Hg9Gfc1TiPqoGVDOTOpiU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XhFFSIR2Nm60pNwJUB9trVRLLC2MDmHr+NPAV3tm+BcZRZ9Yh
	WlSxOA2gyJKHlMDTr5Rwe5Jwv0byV3dk37iGwLSg5y9eN9+X7IDPdTNVLp/8dqEbg8M=
X-Gm-Gg: AZFdTZcBFj3149uHGnHxYqX+OqMpuO0zbFcVtBsZ6B3K6wREuTRdNI4Wl0gX3gf+O0h
	QtmJ/mMyHX7upBlzQiIK2ExkuxY8w8U4MrRUuaqXEtilG0QYIxWf4CYgJTY2W3oiFPn/6SbThcS
	ygg+ZDt86y/35IEvay3RqxXHDfCbUrR1tncre/nufbTWdvKcex0bKhVL3dPr33Jk/9PK6tqDkSA
	JgAFofvXiV3C79bKkUQEjEJv7HFohfeMySfi5WrI6sRYkuQe4jgYg8C3+dJ5da+H9ZXXhhQtTJJ
	7/J69dueqCbHGoqE4I9If4MYqnJtWertU3xqGY8SdWut152kdl53zAMw8xkhwYYq/BDnwpu9O0x
	ismpYNxEdQKc1OfMaNgFe3+7gH8MNsMRZg0e3MJOFFV+Tfy4NA67AGNCBQ9+nNLR0G+FaXX5rK4
	4gTnFqLXzpfv8Q1YvssBOr+Hh1tf9KG6JPYH3If6G2Jee20Ewa8L7TOw9BCVDoYTzb9yNIQlaGr
	kFiJySFGcuFy6HABKiSwaATp55jutKmCXTrtd8iugj72D8mwI/D3n8SEbiAksqpdM9n8P12yVd3
	WT0e1SZaWIk0ZuB1raGQ+pZkUs8NPXk=
X-Received: by 2002:a05:6000:2601:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4abb9642f3fmr90514335f8f.52.1796226090436;
        Wed, 02 Dec 2026 07:41:30 -0800 (PST)
Received: from localhost ([2a01:11:8f11:bb70:17d2:d825:e2b8:2e8f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm82098440f8f.29.2026.12.02.07.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:41:29 -0800 (PST)
From: Rui Miguel Silva <rui.silva@linaro.org>
X-Google-Original-From: "Rui Miguel Silva" <rui.silva@linaro.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 15:41:29 +0000
Message-Id: <DNAD09P1XH3A.2QVK77ZZ49HZ5@linaro.com>
Cc: "Rui Miguel Silva" <rui.silva@linaro.org>, <linux-iio@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH] iio: gyro: fxas21002c: Get the regulators from the
 sensor device
To: <arina.kharlamova@mbzuai.ac.ae>, "Jonathan Cameron" <jic23@kernel.org>,
 "David Lechner" <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>
References: <20261201-s2p-lpr-iio-v1-1-dd9309a0c65d@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-lpr-iio-v1-1-dd9309a0c65d@mbzuai.ac.ae>

Hi Arina,
Thanks for the patch.

On Tue Dec 1, 2026 at 7:27 PM WET, Arina Kharlamova via B4 Relay wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> fxas21002c_regulators_get() passes dev->parent to
> devm_regulator_get(). dev is the I2C client or SPI device, so its
> parent is the bus adapter or controller. The vdd-supply and
> vddio-supply properties of the sensor node are never used, and the
> regulator references are added to the bus device. They are not
> dropped when the sensor driver is unbound or its probe fails, so each
> probe adds two more.
>
> Pass the sensor device.
>
> Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

LGTM, even tho we will end with the dummy regulator, because all the boards=
 with
this do not define this regulators, but they will continue to work.

Acked-by: Rui Miguel Silva <rui.silva@linaro.org>

Cheers,
    Rui
> ---
> The supplies are looked up on the bus device, so the sensor's own
> supply properties are ignored and references leak on every probe.
>
> I found this with spec2patch. I model-checked the probe and remove paths
> of the driver with CBMC against formal specifications of the kernel APIs
> it calls. The specifications are checked against the kernel source, and
> some of them are proved in Rocq against a transcription of the kernel
> code. I also checked lock usage separately. With the help of an AI
> coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
> ---
>  drivers/iio/gyro/fxas21002c_core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21=
002c_core.c
> index a88670207cec..aa12783579c1 100644
> --- a/drivers/iio/gyro/fxas21002c_core.c
> +++ b/drivers/iio/gyro/fxas21002c_core.c
> @@ -912,11 +912,11 @@ static int fxas21002c_regulators_get(struct fxas210=
02c_data *data)
>  {
>  	struct device *dev =3D regmap_get_device(data->regmap);
> =20
> -	data->vdd =3D devm_regulator_get(dev->parent, "vdd");
> +	data->vdd =3D devm_regulator_get(dev, "vdd");
>  	if (IS_ERR(data->vdd))
>  		return PTR_ERR(data->vdd);
> =20
> -	data->vddio =3D devm_regulator_get(dev->parent, "vddio");
> +	data->vddio =3D devm_regulator_get(dev, "vddio");
> =20
>  	return PTR_ERR_OR_ZERO(data->vddio);
>  }
>
> ---
> base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
> change-id: 20261201-s2p-lpr-iio-a5a7788c9af7
>
> Best regards,
> -- =20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



