Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649300;
	b=YTpPiuTktUmP973HY87Rcd4gHSKYUi368wQHRhVoaAoxxJZLTdHlwTyiUMtYzV3u3Y9z
	 zneZYRqePkO+1++bI1J0EQEzCMAlUlx7U4mzLBLRQ+VzGsNKRNMrbaVnfinu9ArQ7tpqJ
	 qlPOfntxwjN8V7irNge3inTtGRroKmrXjN7ylVLvpDuaP4fJPklW0kZ31v0Cssl/OCJFo
	 /Z2753KybnMrOul555cPjhgd5PaW1jcA9gHdkdmJiP6XMhi/KyoFhcR8gpdg7j7rp/QUr
	 wZaDpkY3xqEENuXklcCjeXckMWmMBYt2sgfJbTDvT+NO3YbTPZx1HOXvn/i5yP/gAtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649300;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ml/UpLtJwbJOQfd3W0krRMNJGme8ix2cemExyU9Yp4M=;
	b=NJP5gCNR7jkR6OMipcoYnwRMjFbANYTb+iw7m2gLuCQI9a1H7mVBsoH2aBljognhZ1jH
	 P9DAimqyqUlO1jNYYxlieNJgHv9PjAkoOavcfVYQli1UfXcOOOJvEDsQlWW2ABl6eK1f0
	 gDIc4OF3CJ85CfaytLSrqUW0E/I21+innj4Jz79THywpT+aOs5v4IvyoCUFZmsaK4c+x2
	 n9gPbv6OtM826vbrMOy1ncrcr793htFRLkVlM1VGT6MaCdFaN7aXWDDrpOScezTHPtq4+
	 DByEFOj/P/J5eBSbJUXGv3p+0rb1GmHz+rAxjOmeM2k7scd73qPTyqTG+p+2+IVGfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2hv6J2u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF927606A31D;
	Mon,  7 Dec 2026 13:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2hv6J2u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF701F00A07;
	Mon,  7 Dec 2026 13:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649299;
	bh=ml/UpLtJwbJOQfd3W0krRMNJGme8ix2cemExyU9Yp4M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z2hv6J2uvlHwN8F/8JpS7CZG9yrpO6nQN04X8Squ9dqgVrmsA9ZCAlgsOx2lhKnvq
	 IO+Z1O7I1ahjHuF7iLNWzzhh3sf0CAvQETrcaJxV9tmsy/1jUg71HFT1+j2hfrimwb
	 NgyXzR6tKfb6A8ERSKo7LPy8i/IxbdUtFCF4LqkcB42sP+YjtSs8wC2atL7Pdr3ix4
	 AHv0Q7Dx/M1Xzl4Z3w6Zjgdi+XSvRq2ERZ8UiSkyYmzj2e9q7pgMX0BkGVHXBoCw/6
	 CEzUzm4zTwEEWW2LfOHx5JSuKjVwF6yuLmzrQQ+TOEJNUGTcK7ouMpUO+09Et3itdG
	 /16trrjxGImuw==
Date: Mon, 7 Dec 2026 21:14:56 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>, patches@opensource.cirrus.com,
	linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 6/6] gpio: cros-ec: Fix firmware node reference count
 underflow
Message-ID: <axaxUEM9awgHtG6U@tzungbi-laptop>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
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
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>

On Wed, Dec 02, 2026 at 10:45:51PM -0800, Dmitry Torokhov wrote:
> cros_ec_gpio_probe() attaches the underlying EC protocol device's
> firmware node to the child platform device using device_set_node()
> without taking a reference. On teardown, platform_device_release() drops
> a firmware node reference and removes any attached software node,
> underflowing the protocol device's reference count and prematurely
> tearing down an attached software node.
> 
> Take a reference with fwnode_handle_get() when attaching the protocol
> device's firmware node if the platform device does not already have one,
> and register cros_ec_gpio_put_fwnode() via devm_add_action_or_reset()
> before devm_gpiochip_add_data() to clear the platform device's node and
> drop the reference. Because devres runs in LIFO order, the GPIO chip and
> acpi_gpiochip_remove() on the parent device finish before the node is
> cleared, and device_del() unbinds the driver before
> device_platform_notify_remove() and platform_device_release().
> 
> This preserves ACPI companion attachment for acpi_gpiochip_add(), which
> inspects the parent device while cros-ec-dev does not propagate it,
> while gpio_chip.fwnode is also assigned explicitly.
> 
> Fixes: f837fe1bffe6 ("gpio: Add ChromeOS EC GPIO driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
