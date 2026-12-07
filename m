Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649272;
	b=aC0nTZLcbO2C5MMNxfBJpmu2LX6loxTbnwHJJtt/yaJZKvYfGw7XyUvHz7C7ZRsCuNQv
	 u4a2i6g2AmPSlIOORKOu1UXPnMOg+vBSEPxFms4AqiWNcOzP3ixjYJnhg+BqbKEpNVS5z
	 ET1Zhvr03ozLcxNcqmJgKS54OHiyqheiidnqQ9SPeHswayr4VSWS9ABRfF8O0k3m1nvam
	 Bh/TAWrVlJqJw/uokBpzEeJh8L1H0MK1fIsIkeukwqqWezFjpY4Qz133Xa5o1ltCct1jO
	 QaxfeQ93ZeXatf/6/RFDXSRpF8XNUAj6VjLD3TsmMoMZ2h7UelVV2yl03WCs5wchr7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZLKL08NNvNNNlKiOFP1jSZ0lV/PDrJw9lh2boCNvHHk=;
	b=Q3ZrS9yHLFM7m/lLisxMmtaVQchYFiB1qJArOJY8akWHTd0v3Bn+tkcAyAm46DDQlBY7
	 Dsc9L5xt7d13gaxed7Z7Q1CIHhsPsRo1+ZuIaZqv4iiH9bPxei88MAAdLjKegDlAW7kxm
	 NrgAzSEmOy8ICeHs431N1sR/AObzUBPXlVDYI1WN24yhfITCmn8vE5GR35bAmWp/WkP3m
	 6GRu/P9KcFntY7gOv5P2jCXaG+YVcM8w3lVm+PhUO/b/IBkTIZ22JDae8xvSr7AY3lQCX
	 e2paC55D60n8To8aMjDIhDs74HHOpgCwQUTUkmOKKCbXiWFFmXvWpGq5bWr94dGM55Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba3v5s+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274DF606A31F;
	Mon,  7 Dec 2026 13:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba3v5s+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8321F00936;
	Mon,  7 Dec 2026 13:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649271;
	bh=ZLKL08NNvNNNlKiOFP1jSZ0lV/PDrJw9lh2boCNvHHk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ba3v5s+UZcj4cNxh9gpZSPr7SZwimPcyE/2qRLqvkKb6CItY06aHzfOnYx+pa1in4
	 lAOS/EnqGYwRsYgscYvEGF8p8dpdUvhHBKVkhv7bwGkg0VV8Yjtpvcv8ndRhDh1HnJ
	 Ozx/lDsekstK2E/kxgPVqy4/sPVM1PckEoPY1ha7HxDrh7qJ0F0ql5noSU06MyWoNE
	 qQoibFv2MXBEwQUzwajAx/GgAWIsuIeJZbDFKuCyrHLnW8Qpy3cq/XGp13HJdr3JL3
	 +LGdP6nGLGsJjIABddtdzJInHGQy5vS8a/JLMLgwUGvzg5vwAYCccfu+q5IJ3yQw9y
	 UDnqTKSWxWUtQ==
Date: Mon, 7 Dec 2026 21:14:27 +0800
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
Subject: Re: [PATCH 5/6] gpio: wm831x: Fix firmware node reference count
 underflow
Message-ID: <axaxMz5ButKxg6gg@tzungbi-laptop>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-5-3899179bf9d1@gmail.com>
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
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-5-3899179bf9d1@gmail.com>

On Wed, Dec 02, 2026 at 10:45:50PM -0800, Dmitry Torokhov wrote:
> wm831x_gpio_probe() attaches the parent MFD device's firmware node to
> the child platform device using device_set_node() without taking a
> reference. On teardown, platform_device_release() drops a firmware node
> reference and removes any attached software node, underflowing the
> parent's reference count and prematurely tearing down a parent software
> node.
> 
> Pass the parent device's firmware node directly via gpio_chip.fwnode
> while keeping the platform device as the GPIO chip parent. This avoids
> mutating the registered platform device during probe, preventing
> re-probe reference leaks and platform_device_set_fwnode() warnings on
> software or secondary nodes while remaining backportable to older stable
> kernels.
> 
> Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
