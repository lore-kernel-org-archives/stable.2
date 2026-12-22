Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981764;
	b=OGCIn1H7q6qTdqCqlXYl8bz2XfK172jiEtZdLPGQL6MZGj8orC/ZWDfIf6GtsyLcAGg8
	 vSBfaLJoqCuV+xnFrA4YoTzICjB3PXbjYAPV4DA4cm92QYokYLPVKY9WLlzwWrEP/KJbn
	 Eg2LpO5x1hEBEKVPvSSQ+7/XtK1+e4rhRJDthTjaP9aNiZ959/gTrkDmePQ7Avq7P+HUI
	 Lp9H58DKp5+qR/FqqPzcR09wrpj+2Iby7XGSkTJPnLwwY7JBk7M0JRvF9ID4SjvYtGZQ2
	 /oUM27jw+/MICWDyN2tE4zA2PiLIg5fp2qDrZNkE8Ciy1ip+r3zhboUNhocPk7r6XPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981764;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CzVCOjkEOcP6ek8QqvTEtKD+fhcSMbjsFrXCzpKaViY=;
	b=vr5ls2H5R5U5Axos0Z16uKWFqurnbB+yG8+Q7gV+MK+pKQkFeJ4a37LdS+CsWhyDaHei
	 OeaeexgYU2GZjRGKgYB7c6HQoTqFJPXus1YMC0diNgZupbYEG/qfLYkTRcsphfb/GOhQR
	 pR3yLrO1vgsx+5d6uFpGipEGk+9swqelEfX+a/FhRwaFIatUFVr3UOHoCLbQg8Z0Y1GMY
	 GmLTwhLW2qVDQzqtB/QyIvReQSOcgDgZrA2ONu28tPjcPb+5Pz4hYGsZxarm7HK4qLYlJ
	 hXlFzIVTFo5m8jdM6hBF1znY1t0dcYkul019Ub4CSDgQBwWH8Qz4J/VuG0RndbvKkoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJCcZ+Xg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD603606A31A;
	Tue, 22 Dec 2026 23:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJCcZ+Xg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77B41F000DA;
	Tue, 22 Dec 2026 23:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981764;
	bh=CzVCOjkEOcP6ek8QqvTEtKD+fhcSMbjsFrXCzpKaViY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WJCcZ+XgqCRCT3S5Kb5nnIC1NsLr+dGa2zx/xYQQZTYonof5LKq8T6JmqTcrA70Ap
	 COZiqzVqYAapGZkwZvHx6pkMnFKCiOMOLbdY8fxUIPy0Nmw78MUENl7394zJd8mY0p
	 nTUEhxiVNvEDWVtDRiE4dzMIA8KyBJwIle5vORCwE1yx+w5n+QFGD5ZT5q1QX0rQGu
	 oV32zYz5dl6kPC/SnpCPEXaYaxnBRpyKNKqWzZ5ta2kaxNJd4CJ4C5FSV5QZt1/plX
	 ugBWVGWGbcgtoxcVbiF/+G5S8+vTyS/8DdY4gG9Cb8D2gL+BO52VxGYbx3Q8vXY2uU
	 9HO9OkVW5I4iA==
Date: Wed, 23 Dec 2026 00:22:40 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Todor Tomov <todor.too@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
	Guangshuo Li <lgs201920130244@gmail.com>, linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>, stable@vger.kernel.org
Subject: Re: [PATCH v10 3/9] i2c: qcom-cci: Do not disable the clocks twice
 on the probe error path
Message-ID: <ayr7IkANe38rpNgV@zenone.zhora.eu>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
 <20261218-cci-imp-v10-3-a84394fc76ee@oss.qualcomm.com>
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
In-Reply-To: <20261218-cci-imp-v10-3-a84394fc76ee@oss.qualcomm.com>

Hi Loic,

On Fri, Dec 18, 2026 at 11:11:06AM +0100, Loic Poulain wrote:
> From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
> runtime PM: the device is marked active while they are on, and the devres
> cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> the device synchronously and so disables the clocks. An error unwind that
> runs after that point has nothing left to undo and must not disable them
> again.

Still, we have an open issue here. If runtime PM is forbidden
for some reason (e.g. the user writes "on" to
/sys/devices/.../power/control), the usage counter wouldn't
reach zero during the managed runtime PM teardown, leaving
the clocks enabled.

One solution would be to avoid using managed runtime PM.

Nevertheless, runtime PM functions always get me confused,
so please let me know if I'm missing something.

Thanks,
Andi

> Only call cci_disable_clocks() while runtime PM has not taken over yet.
> pm_runtime_enabled() covers both the error paths taken before
> devm_pm_runtime_set_active_enabled() has succeeded and a CONFIG_PM=n
> build, where devm_pm_runtime_set_active_enabled() is a no-op stub, no
> devres cleanup runs and the clocks stay on for the lifetime of the
> device.
> 
> Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
> Cc: stable@vger.kernel.org
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/i2c/busses/i2c-qcom-cci.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 8e1b669cae6458f93b8a4512823a6325e3d01c94..ab7eaedf38a8326ae38776f5cfb22a7bccc4bfe3 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -809,7 +809,12 @@ static int cci_probe(struct platform_device *pdev)
>  	/* Keep the handler off the hardware once the clocks are gone */
>  	devm_free_irq(dev, cci->irq, cci);
>  disable_clocks:
> -	cci_disable_clocks(cci);
> +	/*
> +	 * Once runtime PM is enabled it owns the clocks and its devres cleanup
> +	 * suspends the device, which disables them.
> +	 */
> +	if (!pm_runtime_enabled(dev))
> +		cci_disable_clocks(cci);
>  
>  	return ret;
>  }
> 
> -- 
> 2.34.1
> 
