Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649207;
	b=XeoI/qApSn69btsV4CcPlYPUESjCOKTLS2USjKC9YIeReZto87Fcd4BR/tBBbPpSnBET
	 S3eUPYGfod7j+4Bgi2v80glg4XLuxZMoZKACCwYWlDGUIIShfQfYpTFdRQsbcvRHNt/LA
	 VKSAtGUb0MMzWcu5nZh2NJds1JZb129xCz/CwizGWSfoGqppakOOmRaGq8O7YvXbGNRWL
	 RZ1Eg96OqLBPEp2daXRERdyevNh9nqKYsp4TbIyPWV6ZZhoxDTtOW8Xxz7AfjcIOXk8iL
	 CMVf5QB/6DPi3mGFSUwu+Ojex7p4BE7rUQMpjbhJMWd4jWy5UY0pTo4cGVrb9j0SNoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649207;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ze9wFfGHT3iv+Dh3n9hkv8dfdM6NKJ0flhcHCpEwqGk=;
	b=yy2ZKhYuucpOw+/CU0npAnMK9/05IKKzy88AD+s/JXer6OBO0cY4JhvD8abmhdT17iec
	 hjb1sKMXfFpTpKqjUm9FK4zrGdXGIExXQpXRtvJagzGDyvGPgHVtLHrX9i5gLjIIearA2
	 toCmnleNJTieftz/zKY4p05x+Vuk3UxiKx32z2k33XkPGwxz3aXR4g1BDiKlWRBTC4Op5
	 8BM79CXQYNrCMhxqRHCI19JBUtHudj1SrvhgUkIl1Hkwy2yNW8eHcM3mxFWaRsT3YtcA1
	 ObT9DIgFJM0OXWfgtHn6uOUUMXRAkHA2s9YfWk4cyK9ZbpItuzTGrzu2A+VTHji7cdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9sDEkgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E529606A31D;
	Mon,  7 Dec 2026 13:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9sDEkgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3C0E1F0093B;
	Mon,  7 Dec 2026 13:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649206;
	bh=ze9wFfGHT3iv+Dh3n9hkv8dfdM6NKJ0flhcHCpEwqGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F9sDEkgmCnIYAw2MvMLh6DM1QNaqO0claGj0CYurdqvOkDsGdpR+G7etS8OYVKoFK
	 2LRYN0TGKoAWBxjpNtdy8gSJZFmLo0QId35MrdGZzdE9AyvITfO2HkPLFHNP2rpl0V
	 szevIWnWPkm+iPG4fHyXtIjoa4pm9oPBN7pfirY/xn9lD/LJQwe3xZAIo/FbpTce/+
	 YcoCVY4J5v5MRBlGZIguRDp6FnwhJ1ZSaU6EUuASOv7IIxHJqe+TWHHfvWleRwHZ+w
	 5LLRZtxopZXiPlfovJAqBSQ/WckNndHARpq0YcJiTLuSoL/LSdqFruIx/cMjF5zDUv
	 7Ovni0YboipMA==
Date: Mon, 7 Dec 2026 21:13:23 +0800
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
Subject: Re: [PATCH 2/6] gpio: tps6586x: Fix firmware node reference count
 underflow
Message-ID: <axaw8ykDyMntI-El@tzungbi-laptop>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-2-3899179bf9d1@gmail.com>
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
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-2-3899179bf9d1@gmail.com>

On Wed, Dec 02, 2026 at 10:45:47PM -0800, Dmitry Torokhov wrote:
> tps6586x_gpio_probe() attaches the parent MFD device's firmware node to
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
