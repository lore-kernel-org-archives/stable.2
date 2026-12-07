Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649254;
	b=4wY8+R0emtzNbCUpKBr6+oSsj1KN4LxX64fi/xe/6s9crKgf5xb3bFivcIO+Vg5BmKG/
	 g09XG34EUcspSm9KwifRNPAEpQshNPAl6qHExZpEoGGMkpLE+NhFu0MFm0G5fMVasM3oo
	 x+fg06fO5CkCyKPP4aXe41sp3OYonVQ+Wj3/1vEz146W44EPQtNakspswioY+JLba+h9o
	 ToNWTSN8Z8mssNtrNVGcb9M5jTiM/1iig2KJOM/Y+5uJgCVckd5c/M/4OfwYQwzQUyMyE
	 wWlkNLl3qtEy0REr3FfwJSa7b6O0iLwxb75Cta4g6uqGPwyRZKcFt217hLFltjzHVjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vPz9MKw751pin3bTvvzUnoMPJYu3KXkIToUNAhqYncw=;
	b=5PkjLdG8JBfrkEuFFnOsZObdumEW5koX7tIl4N7nfZbtx5GTIoE/kJkGK6qkPP1UmyEB
	 Aeg35l6co5UPGOX4rHQoR4maZEYD/ckLaGDPM0EHFKNdr7vGg11VLfLMKVSIEEiJxflTW
	 phaOL1xwS1HkoxZgzXLJ4y25p48ouLIs/ivf73NEz5bFQe2LN/Nw9XI2PqU8oomge5cRR
	 hLe/NA3tt2LD7oolqR3X9vZDBUHDKenQJc5NW6+e+VFc9QBXPgTy7xVbNpui7linDCiTx
	 YaWnqQGSVH5aYpEV7e7YKcOTJjy2bN31WC9qXK/Xht/Ylg5HEH7pf7AyI0iK7CWa9Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FubQAjS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8919C606A31D;
	Mon,  7 Dec 2026 13:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FubQAjS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA521F00936;
	Mon,  7 Dec 2026 13:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649254;
	bh=vPz9MKw751pin3bTvvzUnoMPJYu3KXkIToUNAhqYncw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FubQAjS6FNdUrVodg2bcej00JqL6HZApOBeVee6RYZ7tA/O332BiCQCQoJLODfTVc
	 VWs5yeJ8ntpJEHbpTdjWIzwATSNXNjp8M2FltqXCqQSHI415D/Jf6jrJSdLAZs7FVL
	 2o4CfiEKKTLhyfMFZOSIaxh5SjzyWuvOTOLk15GaprGaH3rnHpgRMZmJ170ItJcECi
	 Xoy18KPgvZEdjXzOHYSChBv9QzZVffkxqVji8VGfAQPnepjD9niuferOnlyOO8pqZv
	 V8PvW3s3Kx0dISwfZhql7BgcaZBX8f4cC4cfAduhqUnR3q2JFzQdUMivhk/iid6/F5
	 V4GLjW9mTxZKw==
Date: Mon, 7 Dec 2026 21:14:10 +0800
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
Subject: Re: [PATCH 4/6] gpio: twl6040: Fix firmware node reference count
 underflow
Message-ID: <axaxIrR14lUs5028@tzungbi-laptop>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-4-3899179bf9d1@gmail.com>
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
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-4-3899179bf9d1@gmail.com>

On Wed, Dec 02, 2026 at 10:45:49PM -0800, Dmitry Torokhov wrote:
> gpo_twl6040_probe() attaches the parent MFD device's firmware node to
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
