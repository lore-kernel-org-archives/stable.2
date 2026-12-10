Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938101;
	b=cFubWdqItG3YwKoTiXh7LOdwQQoUx2by4fraxAWLen0KxZSfBLiL1FODC7HXpPUsdvkX
	 vPJ4Z12q3TdEepZs/Ci8evRN/xvRp0YCMs9tzJhGrXkBZJw1JuZwodUD/VOI0jQiB+ulL
	 DVIh+P+ArLqTsxRQqiV+u3UeKqG5oaE6cR9blsT8aGyhxIA5FJN6NSDVyfwSQnwC+/r12
	 AN/ILR/nxxd1r2gCd0iFY9xEr9aFEuW9enyM2O30OPdA5aU07nZtx5EGLc8+r4NBgW+Vx
	 4BrffOwlp4/S+HSH+FOYuRImT63GO9dfD/ZsgngMYShPSii6tIT+0BYl+WqoAHf1K4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938101;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J3Jg+BRoXC6C1gQjTTbSkvgo4OXZFAtM6JlEjgTrcy8=;
	b=VibO2LOJPKpXUiAVuBJub/MJwre3tI+4MF7fU5+e5DZAV0ShL3Pm/9fNCzMlgYC1MFRL
	 eVSx8bLRxYfA4Nbxui48Ui0Dq/KtglITlwo3+w/bAbKnY68YL1jOCG2VgJe5fUlLtOFUy
	 Q98avMpbCB7wM1QsFYmcXbYg2cY2Tecx2d3Uo7X3a3Ur27Wsfde6o3W4a1XOdDCqA+oXq
	 IOzD4mkyueoc77iuY82d5NRiwfOyMs470DXpLS1lRAQWzU5eABZkhWVsbbE8XmOQBjA18
	 6JbpXssYuLxKuhYlviOX/dnETVxs/9/gU/kA1Sno6XhKLSLyp1luXaCI2vbwzcyJOsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGQ+bZms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB08606A325;
	Thu, 10 Dec 2026 21:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGQ+bZms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233311F00936;
	Thu, 10 Dec 2026 21:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938100;
	bh=J3Jg+BRoXC6C1gQjTTbSkvgo4OXZFAtM6JlEjgTrcy8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eGQ+bZms6MYxVv6VGnURpt0+4eu1uwHb7pZPydwfiBGfbWDZxjw8e0CHrh9fN2wpj
	 AwPpYZNx6tZyjGwUl7OudQc1yg2O+I9anPaFHsaoNBLIM7q/+L830XCZMmCfFL8LF/
	 PwJCPai0TPewmGWzwzLx4R3tVmdExy78/4ATUk7bBYagf/WcKEx1nL3csRaKs8SUE5
	 IvnOQM5d5fEcYa4OgD3P5aitJAFt+r3XHh2plWx7rsq//rjGv4ej8hlZZH6U6AkfZ+
	 OeHkm6g3Kwt2g/Iqi7pV0H3SdksRgYsa1bZZBFJOUgyXCspfrPdqhvLwd/XbhGzZmT
	 6cJePVrcGXk5w==
Date: Thu, 10 Dec 2026 22:28:17 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
	Guangshuo Li <lgs201920130244@gmail.com>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
Message-ID: <axrYCLXNtr99uhjT@zenone.zhora.eu>
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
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
In-Reply-To: <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>

Hi Loic,

...

> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..dfe8f6c712369b052f813e2ade1aec9ce5aacedd 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -805,6 +805,10 @@ static int cci_probe(struct platform_device *pdev)
>  		if (cci->master[i].cci)
>  			i2c_del_adapter(&cci->master[i].adap);
>  	}
> +
> +	/* Runtime PM owns the clocks */
> +	return ret;

I think this doesn't work with CONFIG_PM=n and it would leave the
clocks enabled.

Andi

> +
>  disable_clocks:
>  	cci_disable_clocks(cci);
>  
> 
> -- 
> 2.34.1
> 
