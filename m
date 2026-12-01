Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154694;
	b=MPpYsFrNBMa6Pr+34mclUeX1DFl7dPYksLuzqQKsb266VVEsoc8sSidizUvGt/ea4CSx
	 WaIcDET3ayFaYm8hXEckEHrpmFbTsrK0DCJTQNHrY+StIuipdNIt1VgxVD4dDzemaFTuE
	 UUfvvSlGcb+08nVscJopsNJHBHdauGdZb7zWX0ALHUw4x7TytBkwBCMleLPUMOZrzEfa7
	 /ujj43y1uwCCG4XHsO8IPn3q5ZT6ORUR/YrwLs5XRINIG12StGOA+3EaO40GeMXTb1Cjv
	 R7mDgE+GeyfQ/Q771aY+ohGh7rXsx8MV/wEojj3yBhLDoEB9nqzM3VuWdrGb0Z0sQsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fMR9hIyq9PljcQpkP452kstEemZyqVKbJgCnXKvj5D4=;
	b=XUC3tnh03zEiji5397jeEJF4fRlNpM5NwX53Xm9dHxav5lTSS2+RfnmEI4uxeja+TQhG
	 fDFQW586eXLTcMFV9FYZavCdLdyxUtZVn3vNPrWQsEdKr05Cuizz55Q97KFZ5cB38hZgr
	 /C3rPfBTKEWJ3OQ+zd2WS9PJHYpAuTcvRN5+AB3rl1Sy/i2aFU+FxN2Ga+UBOzhdX1jZn
	 2l/0IpwgHcqD9B5zIh5ugMaNJMtmaZdlnFwgrrLd8cSXeM+qU5h0TQZyHS/8MRM90O+Cp
	 gfxjFo9PorqbLRrocRLUQkM664wIFAH4kULt/+f+ZOfL8WvGVtA4BykeOuVZnetgHCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fCtn9A2z;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D551606A32E
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 19:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D551606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fCtn9A2z
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8451a619da7so7319632a34.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 11:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796154692; x=1796759492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMR9hIyq9PljcQpkP452kstEemZyqVKbJgCnXKvj5D4=;
        b=fCtn9A2zg/gW64i0DbF6TKVTuJhbiFGGNq/0KcB9UejY7way7ISJGvu9n3a3aNalfh
         uAUdQch3nwTMvlnx5T36kQ/Stiaxm8cC3GZdRhVF/YqJeEI83DUf/MEV/52M3IGRRgok
         6JyHKteUgm/haG/kK2f6Q1x34yccKgB9HrRDM51JpSkz5JsFwa25ErkkA8vIgUI5Ct75
         PDYY7MY6RdpX2QhhrtFesPixtlKn8Yn7RC0tDhI7assmDmkHFfXb7wIz++sFVeO54N/r
         0X3pYg+3lzdjUVn0Y6K9fopCREs7Exqb9JGqXpNzD9b0VqgBYXCDp30VfcdF6TF1E7GO
         2Gqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154692; x=1796759492;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMR9hIyq9PljcQpkP452kstEemZyqVKbJgCnXKvj5D4=;
        b=Z2fhIOvKeCdePrJ7KKTlnLR8sT/VBV0s0D5YYSA4xMmgU97BlifCcSUIbS0wwzs6Rb
         XamVySGkZjRrJt43F1Ic0CYMdperXfqmTtHSTnFxBWiITRB4fDYsPIL8h+Q4OYUptrZb
         KIZCfMsduMdgVeiQlVU8g1+LYK3J3Vp/roNbIXLbtcSob3ukHtpctX8pl84oiVU3k7M9
         9ivmu2OT3yRbXaN1jhFBXklSPqTwpKNbpfcmRgsSdTIGJ9YoW0lHmCRqzBQQKHGXsOXk
         HSSeyrtV3sX2/i9/RAkP+kcJYat945FEoZREdb9663EVtA96511R+GkQ6YBPtVC3O0rK
         tl/g==
X-Forwarded-Encrypted: i=1; AL+hErHoHZm1OoR4rKu0TUaeO+5NTclQ9LxTcfBwIC9a3Ok6gL7ZltQQAfHFUIhnWjrXjh/ZIYpBDzE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GjP4pKrIVKfTwiHi2o9aZwslz5QczlzI8Rlw4elHcHI3oGQJm
	wqvnn4q+EFTyMqjiR61hVslLfGwOpfjK3lXJ81dHSA5P/j8TrC/yWnPZuJRjMoONZBM=
X-Gm-Gg: AZFdTZfo5aUor5SnIxOhucKg2Afmp68bZKsRMQ4xmgYvBePav/C29vR4TjdJJHy0HzN
	ZvkgoaOFgznQR8VABboZR/X+15RI1G9go+IeTdwvuk65MqS37S/r8RDrNePC/nfAdewxVCvroot
	hZXtQQW/Hhh3GQ+S/ImUIx1oLqoZ4fVf8CX3pTejG+1cIu6pwxL/qiYBv+gS191dUwaD++jDdbl
	x9lmgFvLnkmQmamIs6WXAwFuQiMZBl9r5gJGPX0RmxO0ETjFX1PKJDgkQ7an/gv+pJ+3gImlK/2
	6tAOPgWKgiXrfszExGJvRxvVG+zbNRpbkQPBuBfF0UIPcDStxO3OMKnyqV4DU+KVri+xxYTGPk7
	nPOmBfXqftKA+k+cr/kY0jZLn3fjJjhmBQJ+NILfGdEB5sPx0yKLgy66BH3vJwI0o/YgMbV73Mi
	tnyT9T5yIj5srjZv8bECwuLAFNweq7omhdFbSTFn4ARblJHbnTIJNn7KZXpSEJ9855q3XwPGmuq
	8UBhN9Hyt9gnueRCIB8FKUeX8X79NJnKxx0dUpig6mNqClBaAgpodgKO3afy+zZ69fKI/7pneqU
	6dnj3UuCDtFv1Bs/vjq+BJmWecwtbwzCAmqCBeHWR3gKo4/r0uDUw9ReKcZ0Trvij1X11hnLB0U
	=
X-Received: by 2002:a05:6830:442a:b0:862:a48e:24c7 with SMTP id 46e09a7af769-86315a868a5mr40875173a34.30.1796154692597;
        Tue, 01 Dec 2026 11:51:32 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:7f4f:87d:32a2:1768? ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f6d33sm26516933a34.18.2026.12.01.11.51.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:51:32 -0800 (PST)
Message-ID: <e76ef77c-a6bc-43b1-9be5-b6b30b77ae80@baylibre.com>
Date: Tue, 1 Dec 2026 13:51:31 -0600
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
Subject: Re: [PATCH] hwmon: (da9052) Tie the tsiref regulator to the hwmon
 device
To: arina.kharlamova@mbzuai.ac.ae,
 Support Opensource <support.opensource@diasemi.com>,
 Guenter Roeck <linux@roeck-us.net>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Jonathan Cameron <jic23@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261201-s2p-lpr-hwmon-v1-1-c9dacf93eae1@mbzuai.ac.ae>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261201-s2p-lpr-hwmon-v1-1-c9dacf93eae1@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 1:26 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> da9052_hwmon_probe() calls devm_regulator_get_enable_read_voltage() on
> the parent MFD device, because the tsiref supply is described in the
> PMIC node. The reference and the enable then belong to the parent and
> are not dropped when the probe fails later or when the hwmon driver is
> unbound. Every new bind enables the regulator once more.
> 
> Look the regulator up on the parent, but enable it with the plain
> calls and disable and put it from a devm action of the hwmon device.
> 
> Fixes: d72fd5228c9f ("hwmon: (da9052) Use devm_regulator_get_enable_read_voltage()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> The tsiref regulator stays enabled after unbind or a failed probe,
> and every bind enables it once more.
> 
> I found this with spec2patch. I model-checked the probe and remove paths
> of the driver with CBMC against formal specifications of the kernel APIs
> it calls. The specifications are checked against the kernel source, and
> some of them are proved in Rocq against a transcription of the kernel
> code. I also checked lock usage separately. With the help of an AI
> coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
> ---
>  drivers/hwmon/da9052-hwmon.c | 37 +++++++++++++++++++++++++++++++++++--
>  1 file changed, 35 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/hwmon/da9052-hwmon.c b/drivers/hwmon/da9052-hwmon.c
> index a795b71c54f6..428da8022695 100644
> --- a/drivers/hwmon/da9052-hwmon.c
> +++ b/drivers/hwmon/da9052-hwmon.c
> @@ -391,6 +391,40 @@ static irqreturn_t da9052_tsi_datardy_irq(int irq, void *data)
>  	return IRQ_HANDLED;
>  }
>  
> +static void da9052_tsiref_disable(void *data)
> +{
> +	struct regulator *tsiref = data;
> +
> +	regulator_disable(tsiref);
> +	regulator_put(tsiref);
> +}
> +
> +/*
> + * The tsiref supply is a property of the parent node, so look it up there,
> + * but let this device own the reference and the enable.
> + */
> +static int da9052_tsiref_enable_read_voltage(struct device *dev)
> +{
> +	struct regulator *tsiref;
> +	int ret;
> +

Could use a comment similar to the one from devm_regulator_get_enable_read_voltage()
to explain why we use optional here (to get -ENODEV here instead of -EINVAL later).
It is not actually optional.

> +	tsiref = regulator_get_optional(dev->parent, "tsiref");
> +	if (IS_ERR(tsiref))
> +		return PTR_ERR(tsiref);
> +
> +	ret = regulator_enable(tsiref);
> +	if (ret) {
> +		regulator_put(tsiref);
> +		return ret;
> +	}
> +
> +	ret = devm_add_action_or_reset(dev, da9052_tsiref_disable, tsiref);
> +	if (ret)
> +		return ret;
> +
> +	return regulator_get_voltage(tsiref);
> +}
> +
>  static int da9052_hwmon_probe(struct platform_device *pdev)
>  {
>  	struct device *dev = &pdev->dev;
> @@ -413,8 +447,7 @@ static int da9052_hwmon_probe(struct platform_device *pdev)
>  		device_property_read_bool(pdev->dev.parent, "dlg,tsi-as-adc");
>  
>  	if (hwmon->tsi_as_adc) {
> -		tsiref_uv = devm_regulator_get_enable_read_voltage(dev->parent,
> -								   "tsiref");
> +		tsiref_uv = da9052_tsiref_enable_read_voltage(dev);

Why not da9052_tsiref_get_enable_read_voltage()?

>  		if (tsiref_uv < 0)
>  			return dev_err_probe(dev, tsiref_uv,
>  					     "failed to get tsiref voltage\n");
> 
> ---
> base-commit: 32a9f95f4fd42a0b7c0b750597e68175948fd3d0
> change-id: 20261201-s2p-lpr-hwmon-fb3f04daaa75
> 
> Best regards,
> --  
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

I made a few suggestions for improvement, but the important parts look
correct so...

Reviewed-by: David Lechner <dlechner@baylibre.com>


