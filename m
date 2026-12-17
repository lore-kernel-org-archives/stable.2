Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505003;
	b=mlu9V77UCKjBRbWH8biqBD3ZkYqyXZKzjmeWViFdK5MaQ+p7KD2B/kVD4GtK2clnyS+u
	 hnnX1TDWwytmCkz7IEj3hYAZfZS74Rejcc7eMBAmTQkS9HUCaKDj63I+KzTrOBgkoii4m
	 QOxXESYOU21pgcDvyBrOcwl768qTGI4diwjaO2GkgymSO/8MXkUiUibWO69rAXsUAcl30
	 zqDdfXwQE85yy5rLuotMk0k2J/LbSDEKUgJnF31jV5H5pLbQwACEftwvqEtkqhRINbgqo
	 lp+noijuqcNckOG5bSCPYTIuNw+Y7iAZfAcLbVNTUfpUp78W5zq/ZCEVhprlAb2+msA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NJDTEK4KTVapN2/2g8KHNYYY9npYtg74bXO3smoSkvM=;
	b=ekOH+dOzggADfvYxyWDCJ3sWkedewC7njWQUhXV+E25bRNG84GTnIRc3O6iYveHM10GR
	 z/ZtsaUmP2q0EHqrbgoQ8H+MU2RjYTdsbrxkzLDJ6bSK73KLhASheqYFjv8UL4fgLF34X
	 JZlgwTZdvfW5fjGPEabvPUTsA4988CIup3FCaHIEa8Yoz1h1+2RwBt/tJ3iR//6KnCFmF
	 RX1XoaNyplUQx5oZ0IXC2mVsAUPrsQTYqlVs8pugF3WKZOghSh8eJQFo1vaydWZ4/4Xt2
	 8zuTJnPNa1LmaW6NlnFv8Php+kC2JKP75Xn8j5aVj8TuaNalgSCe+lUwmDYgn8qRfeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glP1lBWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6E9606A31D;
	Thu, 17 Dec 2026 10:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glP1lBWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F8D01F00936;
	Thu, 17 Dec 2026 10:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505003;
	bh=NJDTEK4KTVapN2/2g8KHNYYY9npYtg74bXO3smoSkvM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=glP1lBWMMJ57N6gtSzvZzg9iAkle/JfAsQxwMUzMQPGZ8aT7MaAf6F4pmZkeySvWd
	 8IZBFhpoJWoydzI13K7CixJnwosNYoXT2fcdI6j26hV29QZcJTh/WqNg8kofRF2Obg
	 DDsPcu9x7o4FbQEi2RTT+9ihBlQpylvBaegIih2Z7UBajaC4jcpAtkKVtNToxWtGFw
	 Wnr3poZ9oXnSv/fUtggNwtp7U0sCEFRgH69FAkdluR22E/c8udEXBywNBvRMXf6Xxf
	 0mRRkFDQ2yywsYiwrNQBtW7UlPNvkg/yTMw+4PZ7o6oMsZfUR+iRsKPF2wpB/UxtTh
	 mrUusAijKmlxg==
Date: Thu, 17 Dec 2026 10:56:38 +0000
From: Lee Jones <lee@kernel.org>
To: Fabio Estevam <festevam@gmail.com>
Cc: jic23@kernel.org, andy@kernel.org, mfd@lists.linux.dev,
	imx@lists.linux.dev, Frank.Li@nxp.com, stable@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/2] mfd: mxs-lradc: Pass parent IRQs to child drivers
Message-ID: <20261217105638.GV87716@kernel.org>
References: <20261209172634.330445-1-festevam@gmail.com>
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
In-Reply-To: <20261209172634.330445-1-festevam@gmail.com>

On Wed, 09 Dec 2026, Fabio Estevam wrote:

> The MFD driver stores raw DT interrupt indices in IRQ resources but
> registers its child devices without an IRQ domain or IRQ base. The child
> drivers consequently receive the indices as if they were mapped Linux
> IRQ numbers. IRQ index 0 triggers the platform_get_irq_byname() warning:
> 
>   0 is an invalid IRQ number
> 
> The children then try to recover the indices from their resources and
> map them against the parent OF node. Besides duplicating IRQ names in
> the parent and children, this relies on invalid platform IRQ resources
> and fails when IRQ 0 is rejected.
> 
> Resolve the interrupts with platform_get_irq() in the MFD parent and
> store the mapped IRQs in the shared LRADC data. Drop the child IRQ
> resources and duplicated name arrays, and have both child drivers
> request the mapped IRQs directly. Map the MMIO region once in the
> parent and share the mapping with both child drivers through
> struct mxs_lradc, removing the child memory resources.
> 
> Tested on an i.MX28 EVK. The mxs-lradc-ts driver probes successfully,
> touch events are reported, and the touch-detect and LRADC channel 7
> interrupt counters increase as expected.
> 
> Cc: stable@vger.kernel.org
> Suggested-by: Lee Jones <lee@kernel.org>
> Closes: https://lore.kernel.org/linux-input/CAOMZO5CgTzo6GuXptD4mFTN=UsJJqpkixDW1Q64gqZGrij8+uQ@mail.gmail.com/
> Fixes: a85a6c86c25b ("driver core: platform: Clarify that IRQ 0 is invalid")
> Signed-off-by: Fabio Estevam <festevam@gmail.com>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Acked-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
> Changes since v6:
> - Rebased against 7.4-rc2
> 
>  drivers/iio/adc/mxs-lradc-adc.c          |  53 +------
>  drivers/input/touchscreen/mxs-lradc-ts.c |  35 ++---
>  drivers/mfd/mxs-lradc.c                  | 184 +++++++++++------------
>  include/linux/mfd/mxs-lradc.h            |  12 ++
>  4 files changed, 115 insertions(+), 169 deletions(-)

With only a few days left of the cycle, I think the smart thing to do
would be to merge this after the next merge-window.  Then we can let it
sit and soak for a bit before it hits Mainline.

-- 
Lee Jones
