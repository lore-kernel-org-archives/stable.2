Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649188;
	b=KSPrCXxTEhUfz2Y8zBdSJNvUpRlsrpuvh5R3/v7Zx7+Rdmb86FAmhneIn9dB4GGxNUNs
	 lEmPQjIppJUJ6qAMY7wBxJwdbaW97FkC/5YZV9DlqLulpO1eqYBv23k6WvzTe6n948+Hm
	 uvgwLsqRO/RTfIfQahPzULjJ5ljuCkRIPc/G/J3fhUTZLt55X5f0GWEuduE49853OE2jq
	 cgZFcOCbKl2/OU1UAOm8ib/QHChRKDlrA/hkHv5QTFUY49U0Kv0GvoupZrSO8Y3ghQvmj
	 Km2GT5PZth9P7/N08j6GTmYO7KD8Wt6HAN+jfSiaQekq+b5Q79UcibWVTfPf0gDIPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649188;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3Cs0kU7o+H0kOGgXdFHLgFiyWxgDdBcV8ppHMgqvo84=;
	b=YIQJO9aktQdP4iCVufxzThO5k5/teVKbaUbOFbPhQDJb/pMb56MQvxpi8yA4XlcZZc/W
	 +ytiFtA187jBYWLsUptHC3MZe4xPw6/eZPofBIyRti1/ZqVp+kqqw4O80WVtFfSYwAU+R
	 hGiulle2M2BrlDhjfYZt0dP4APHTTfPfOml+4YFZDw2/CbsIrsApXjqRwcCuw3fKt8yBn
	 EQvq4W3qfixPQc8KfnODxlUCZTxRfC0sz+/Zowwdl6S8qpsinDzyDrKtQHgU5MGxtquyx
	 7Tzq2hn6xmvowfg8aX8ziGFN9qfCODpWem9ME3OLAT9AYKIo9kIkD4kid2sKtgLDxbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyKxDjSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B5B606A31D;
	Mon,  7 Dec 2026 13:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyKxDjSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634331F0093B;
	Mon,  7 Dec 2026 13:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649188;
	bh=3Cs0kU7o+H0kOGgXdFHLgFiyWxgDdBcV8ppHMgqvo84=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YyKxDjSkp9knTajy8DTr9JfB1RCwR6u+OvtSIewT8roOnxqzFYFrfIJlIWZI7s3sU
	 aU0lnaqxnPjjH4XZCxeA3/wi/MpQFQZ2xUcj9EP3kgy3ZbG6jp8WSBpDT9OMzo/gAa
	 DyK984rAkwPfPvC5zqxvkQaT75t+PvC1ruSkrG/E7gr2z/jODWGzirfk69YM2+5LKa
	 95fwVvf6kJycFGYXv4aR8aUZ1c+HOaDQhXFp65dPWE4VwyRmglfIl+ilnDYgiMyjR2
	 C9zc70cI5KhqDdvzSw6GGvh/dvBtse7titjz5zGqixFOXLJLQQZR3rzkGRz9TXVwQe
	 /HtNq2r9f66WQ==
Date: Mon, 7 Dec 2026 21:13:04 +0800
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
Subject: Re: [PATCH 1/6] gpio: arizona: Fix firmware node reference count
 underflow
Message-ID: <axaw4ArLyNK9HtVe@tzungbi-laptop>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com>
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
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com>

On Wed, Dec 02, 2026 at 10:45:46PM -0800, Dmitry Torokhov wrote:
> arizona_gpio_probe() attaches the parent MFD device's firmware node to
> the child platform device using device_set_node() without taking a
> reference. On teardown, platform_device_release() drops a firmware node
> reference and removes any attached software node, underflowing the
> parent's reference count and prematurely tearing down a parent software
> node.
> 
> Pass the parent device's firmware node directly via gpio_chip.fwnode
> while keeping the platform device as the GPIO chip parent for runtime
> PM. This avoids mutating the registered platform device during probe,
> preventing re-probe reference leaks and platform_device_set_fwnode()
> warnings on software or secondary nodes while remaining backportable to
> older stable kernels.
> 
> Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
