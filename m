Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022999;
	b=CYDi+RooKqA07UDL5sGDzxwHo+nWz03981+s55t0JmUH86dIBoYSJA/IeH6559O1FeNn
	 FdS3tbO9bOThcr8gN1Cot36bmTaXsUjijcKfKFjiDpc/DkyVft7cFJMZWbE7BuyVs7LO5
	 YalADWqAzJzXOFzUUiyXf9HSvFR/kkto4NAAJE4cY2q2FwXQ81bsk8NU9sdR7D/UVJCFx
	 /R6kspEYLJDzS55IN731y2UocvxaX14mGY4EIG7xUvLPHBbfdGYuAjQBx0EgtOHGU1JA0
	 rehT5vXAAPelbnCsR0O8fOBlQn11w/MB5AwE2rQm8sLusDM1zikxu59qMdZzaWMpGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022999;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xy2NQ2F6EgOzc2bYToGY8MAcAxJcDBlcWgUGBUNxiBI=;
	b=cb1PQGJG7E3HmclyI11C87hcvEis+A6g4VSndZDfXbDnKYzFwJq27bysjdPT8q/U99G3
	 splZKS+4Bvzt7iTQmBbUwB6P6mIZoKd0FY2y5hD9j2xzTCq9+BPgF65I/xBW08RzNruEQ
	 36AVjMlUjEZApyrULT6P0XGzXg6JBDgNDVmqTxO0ICayAOjdX2ljiTtv9v4tQuFAI+xE1
	 EmbhTYTxnzrXF29SpyJd25G46WqODZnNkSBUVDYXOTjd9B8dzqFutujrQn8/LHVw5ipF2
	 e/9XPG4rG0Ybvz9reTBvEyYld9hQirslGf3vOqb+C2W3MWTdoEPzFobofp1NFLpFfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyBGaAlL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEA1606A31A;
	Wed, 23 Dec 2026 10:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyBGaAlL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413941F000D9;
	Wed, 23 Dec 2026 10:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022999;
	bh=xy2NQ2F6EgOzc2bYToGY8MAcAxJcDBlcWgUGBUNxiBI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nyBGaAlLhdcrUEVSvsQjhyY/0aNDeQ+d2H61bxr1AqxPHYkdrfi4cRBWHLzA0exZa
	 q/iXGEyPYpziIv/GJ1luxZUqjsiPcakq9HwWfY9tmJVKPdJ5t3ZT01rSaBPDiqESwY
	 H3TpIuAOsMIvJjFYXQ1fz2rZ2cUg0jJpAcECNLHkyG1+g1D1QvrT9nZuADUPat6bVQ
	 wkXRYeHJ2759+rELl2pE6MccbDcSNbeteWXoDbYxqw2pffDkfrzHT7vOkSxqiO1UMW
	 xa9GBaiXTe3hDbLywyGz71RpYnVRgbskDvb7R8s8rOgO2E+RfLAIB/gKrzM1kQOwBn
	 wltZvHVExW5KQ==
Date: Wed, 23 Dec 2026 11:49:56 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Atif Ashhar <atifashhar@google.com>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Jarkko Nikula <jarkko.nikula@linux.intel.com>, Wolfram Sang <wsa@kernel.org>, 
	Luis Oliveira <Luis.Oliveira@synopsys.com>, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2] i2c: designware: Release slave SCL hold in
 __i2c_dw_disable()
Message-ID: <ayum2cWO7VT17Lu8@zenone.zhora.eu>
References: <20261104133745.1432212-1-atifashhar@google.com>
 <20261112145238.3736264-1-atifashhar@google.com>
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
In-Reply-To: <20261112145238.3736264-1-atifashhar@google.com>

Hi Atif,

sorry for the late answer.

> +static void i2c_dw_release_slave_hold(struct dw_i2c_dev *dev)
> +{
> +	unsigned int status, dummy;
> +	bool tx_hold, rx_pending;
> +
> +	if (!IS_ENABLED(CONFIG_I2C_DESIGNWARE_SLAVE) || dev->mode != DW_IC_SLAVE)
> +		return;

CONFIG_I2C_DESIGNWARE_SLAVE has been removed here[*], I replaced
it with CONFIG_I2C_SLAVE and pushed in i2c/i2c.

It will be part of the pull request I'm going to send this week,
but you can soon check and test in -next.

Thanks,
Andi

9f65f8fa18bb ("i2c: designware: Remove useless driver specific option for I2C target")
