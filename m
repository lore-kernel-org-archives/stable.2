Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649223;
	b=U2UZ5m6CMepdqA97z0MkFy3DH6WAM6T6KP3Mjn/f9aUw9qKwa4e7kfLMUyfOJlO6ozkj
	 vcBh+LYt93dOgioziNboJsymGwUwEAcfhmFYjiJqfFs2RL2yTKXhxiwUSCqcbLJpzGZN+
	 LArvNhFuoWNqLzI7iQsb+ycQ79lY8S0XBREPpjbLomJnFFJODDefRzQt13QZVY7+miUpG
	 Kftu/RF0HdIbQS9wLSO3wT0tt+aed4oQB84M3PnAc5Q8KHzZaPemumGRgkov/uu3xaIeY
	 nFxFjPFk63njwSk3i2I4jH0eH5AosjzYLCvoWn18Tp0chNzmoWe8VvbYU+f/awENZow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XKihCKxvi7/sRad1bSN+Imfh27qKIEa14Z7ebXN+oEs=;
	b=e3jZMy/oFVIz6iedugpbTKEIssaD+ogprrQxr0/2hFnEgNHU/EoqzOBjNHulHznBP365
	 948JfDDIuLH/q5e2qWwn3DOMO53zL5Nh17XQakqK4kUntmbHcA0C+iTwNIMQ1dofjVtJq
	 ttZhHG6ytYxi/szCqTmWHdnqzxPAaNSNYUXycHJE01UFhhDG4u+x58aU2esacnVsSwCny
	 kgTemefby9D/rRV9ztWLJSyZPUe+a8ScJ6UcOYDYH4NygPsNwBMLLzeEdRmTdvIytUH5b
	 LdMQ3rzEh/2QOuB5/lFk2rkZbL407oBd+T9EK6j8h1Wn5xHs5JBeENQnrJV+KqADYtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/n1TU+s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B4D606A31D;
	Mon,  7 Dec 2026 13:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/n1TU+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B41E91F0093B;
	Mon,  7 Dec 2026 13:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649223;
	bh=XKihCKxvi7/sRad1bSN+Imfh27qKIEa14Z7ebXN+oEs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C/n1TU+sITedyQJKAcXRsGtpYp0EgsKR+3aqrVyHOQl/vQUCJ/QOeHVlHFBdHlf13
	 Mopl0v9oyed2u5vNDR6zZlGooGPQ6GC0/J91iIPqIBKlHm9p4gUV+e6lNPTzL0LSIm
	 u58RnC2Kt23oEBZRheTNTHILEAWj0DgaGuipKpS9AD6wRkcEaxTD13dbgwGfQ4x4WP
	 u182spI9Hhnga/YBm50tmbuwBBeivijga2S8n5LdpoCiMFaG79QCw1DYxvHGqsFnBx
	 HxsRcA9Gv0OZGsBNBWnF2TKtd+aGQY7Kd4VBSa+s26XeCWfXGxdUXPFjj21KbjXBjr
	 1jJyAEv+ZsMtQ==
Date: Mon, 7 Dec 2026 21:13:39 +0800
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
Subject: Re: [PATCH 3/6] gpio: tps65910: Fix firmware node reference count
 underflow
Message-ID: <axaxAxpDQ0TwvbBc@tzungbi-laptop>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-3-3899179bf9d1@gmail.com>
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
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-3-3899179bf9d1@gmail.com>

On Wed, Dec 02, 2026 at 10:45:48PM -0800, Dmitry Torokhov wrote:
> tps65910_gpio_probe() attaches the parent MFD device's firmware node to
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
