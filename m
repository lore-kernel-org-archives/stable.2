Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836121;
	b=iE+Ovy8nTB7FdByo8pKDvzxCugAZHOA+Nv8BEURyv3GjhN6Yc8362zXg9nGFGRdqHFjp
	 7h3v38rVL+JX6GJUZilubamMXOQBjc7gnedkWUcb6LKMDvTjcuh0Av0Ima93smWLPvXDg
	 8KshRKhMWw10IZRfyfyzwAx9u9/3Ux9UEwphMrShdHf/th3P/bhcIS7+Z+AWiFqdRLyYL
	 jQi+CgmHuGtT8WI1nhJR9wqyKjaIFYPQhI7p2d037Iy/L9rNtKAZcB5bCBFauSGsBMJWy
	 QNDoBL0wPVmYgKngztFJZskz/Z50IYOcKZyK4zwQQgWH+gzmfIkLkfjJbOUH04vJmZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836121;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=pCCFfjBHheDt+pIprTUWmr5mSke7stgPiao160P8r3k=;
	b=u3KT0ujQQfGpRyE2412rj63aYg5bKTcTBtQazDOR6EEd0epTf+p+bDKlKdjfvwypQgBH
	 ahTnfItfbDVVNXk1ZEuIBNNsWG/6yTywjQd2ptgfM37rnFygWbDA5CX+M+LHI8m1XYNge
	 nqaVklvGCA4Av6nImsATl311bmTvmVK3wmUwOXBGCQtj76rJlssgnMkL2wUCWMA1bswgH
	 +640UyoRgC7+rKiNR25867MhqXqItn4U6l5Y0gHBsfymVFcy+8KOZxyzEaHQcYcHbzK+/
	 +fnkgx79swVR2mpW18JEAzRwTcWlOI+f/hjhDQJvbngPsAO3s/7o0iY7b5zNzAp+UyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NywGLsuP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73857606A31D;
	Wed,  9 Dec 2026 17:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NywGLsuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCCFF1F0092B;
	Wed,  9 Dec 2026 17:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836121;
	bh=pCCFfjBHheDt+pIprTUWmr5mSke7stgPiao160P8r3k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NywGLsuPEG1g3oIeIUgyLUdhR8MpDqxqGvghMglHaiUrjtVXQdy9TGHw6ig0+udb7
	 WqY5/8E957EQrZ7EJT4L/7tRbsVOiDKvztfrLCrQfQFjdjMjq8CSVL2/rWX8VA64wm
	 NBCgVHXgk+UWVKcRAT2w+jWBgsoVqkrQnaPX+zOoZYXVKwwGp/wBFwZ2tcZeaoz+7W
	 y9cO7SLpQ4NcsDsvexuGJLKVPaSlnpLmRzz1/AHpeCOkrtfytsDqqeiLgl1sDNOCxP
	 cmgykgQEgsSNvnKshOxFdFaucmYJOkslOKTe3frDu6NF8iskf1r/tc5TxJsmW+k9k6
	 zf47cO1Bk86Ow==
Date: Wed, 9 Dec 2026 17:08:37 +0000
From: Lee Jones <lee@kernel.org>
To: Romain Gantois <romain.gantois@bootlin.com>
Cc: Pascal PAILLET-LME <p.paillet@st.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	mfd@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] mfd: stpmic1: Do not ignore main IRQ mapping failure
Message-ID: <179622729872.84330.5432911497731383038@kernel.org>
References: <20261130-stpmic1-main-irq-v1-1-a3b05b289abc@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-stpmic1-main-irq-v1-1-a3b05b289abc@bootlin.com>
X-AI-Review-Draft: <20261130-stpmic1-main-irq-v1-1-a3b05b289abc@bootlin.com>

On Mon, 30 Nov 2026, Romain Gantois wrote:

> The PMIC's main IRQ is found and mapped with of_irq_get(). The driver only
> errors out if this function returns a negative error code. However, a
> return code of 0 indicates an IRQ mapping failure, as indicated by this
> function's documentation.
>
> Treat a return value of 0 as an error case, when calling of_irq_get().
>
> Fixes: 51908d2e9b7c7 ("mfd: stpmic1: Add STPMIC1 driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Romain Gantois <romain.gantois@bootlin.com>
> ---
>  drivers/mfd/stpmic1.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mfd/stpmic1.c b/drivers/mfd/stpmic1.c
> index 7904f4d5b2b49..0120059125b1e 100644
> --- a/drivers/mfd/stpmic1.c
> +++ b/drivers/mfd/stpmic1.c
> @@ -164,9 +164,10 @@ static int stpmic1_probe(struct i2c_client *i2c)
>  		return PTR_ERR(ddata->regmap);
>
>  	ddata->irq = of_irq_get(np, STPMIC1_MAIN_IRQ);
> -	if (ddata->irq < 0) {
> -		dev_err(dev, "Failed to get main IRQ: %d\n", ddata->irq);
> -		return ddata->irq;
> +	if (ddata->irq <= 0) {
> +		ret = ddata->irq ? ddata->irq : -EINVAL;
> +		dev_err(dev, "Failed to get main IRQ: %d\n", ret);
> +		return ret;

Since of_irq_get() can return -EPROBE_DEFER, we should use
dev_err_probe() here.

>  	}
>
>  	ret = regmap_read(ddata->regmap, VERSION_SR, &reg);
>
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261130-stpmic1-main-irq-fcad681fd3c0
>
> Best regards,
> --  
> Romain Gantois <romain.gantois@bootlin.com>
>

-- 
Lee Jones
