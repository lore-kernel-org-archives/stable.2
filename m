Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834337;
	b=tizrxdIIc9tqB/N2QmqL2Op4IqjPShOo0FCE3m2gpTONcOPrAlECP9xyDBLdJarRlxbw
	 c0GXjPeh8AapvDWHp7mekK4uOxvEK25VQw4ALaMFKxvITH+gQX6QBG8t/dijAtLDhN13s
	 ASXWU3bkLpCvk8aquBjeFnhuI/hJuOdFkw5ZdR0w0GMJ3bcNoIFPhIA3JTWlaAaYmhPqQ
	 ZaaX5eaHKmh21L6n98v0hWIlAy8AH2LXEpe6EibNvlCJRtxIfhH05aGI7WhEm0fPibbFf
	 8I6gYh2vYZFkWJaTCiMpL4mWZ1DhYpgsPNn/V6+qbmZKF1sDUzT9TuRoNHsGb5z7DRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834337;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FPj5ny3fgqgc46ZC7ol1jzZZ/YEB9t+PAmUdiZMWnpc=;
	b=OzfWVH1nxyR0y8xr7ax2Zd1o9CrR2hzITfakhE/wKbbKoS1H1/tjp14oD6MymVXlavNV
	 3w/NXcMCdSsVy2t5O/QP8+wwA17FJ6zoDQQj0ZtHvjCVKTSQKJvhN15d5ir+VsJYVe700
	 h42/bwwpW6Hb3Evyz3pScCLZgKhLMeX3fMLdjkyYsKg4KR/q9MJtue2kbAhYVIwXMuM/3
	 NAxl6rc2buvnNLSgODCdltArKG4LcFGLdROZN7oqdagd3cftN4g924DcHIMokqrU5bHTf
	 pUBvd1oi1enLbbDpcHemv9a/tqy5MvY+7q/LHxyJilm7exSEEAmyoCetDKRs1MAY+IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zg3q/8o0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B989A606A32D;
	Wed,  9 Dec 2026 16:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg3q/8o0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED41E1F00A14;
	Wed,  9 Dec 2026 16:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834337;
	bh=FPj5ny3fgqgc46ZC7ol1jzZZ/YEB9t+PAmUdiZMWnpc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zg3q/8o0rwLVbYcPFVcsFo382hUYgXzWe4M47QC8/3aylTJjUvdqzaXmJEMeSMEeN
	 74/bx9fqPiYmYXp/9AqpcPuJskCHrraV1mPB7AeZzVTN6DQWM8PEGHrdPtBDoTCXSg
	 6sVwhVg4XaD0YwcXTKFtW7DRRcQ6uxGt86JLUawsrnWA2eWdMzUIeTgQkBhzF/Ax5l
	 7OOpu7BO2tAmaCkbN35b9bkWoJEP55Oza4xpJ+VDySWUNpPfLErJmdnrYNGxI9vjQg
	 dS4QOekgcrjPx1/uRrwerttNSiN7dNbjS4oLzjEQk6lPTwKAQl8KF2A0/9T+5KY/tL
	 4cKkeB8dpy3UA==
Date: Wed, 9 Dec 2026 16:38:53 +0000
From: Lee Jones <lee@kernel.org>
To: Fabio Estevam <festevam@gmail.com>
Cc: jic23@kernel.org, andy@kernel.org, mfd@lists.linux.dev,
	imx@lists.linux.dev, Frank.Li@nxp.com, stable@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v6 1/2] mfd: mxs-lradc: Pass parent IRQs to child drivers
Message-ID: <20261209163853.GT12361@kernel.org>
References: <20261127180709.315826-1-festevam@gmail.com>
 <20261209163652.GS12361@kernel.org>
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
In-Reply-To: <20261209163652.GS12361@kernel.org>

On Wed, 09 Dec 2026, Lee Jones wrote:

> On Fri, 27 Nov 2026, Fabio Estevam wrote:
> 
> > The MFD driver stores raw DT interrupt indices in IRQ resources but
> > registers its child devices without an IRQ domain or IRQ base. The child
> > drivers consequently receive the indices as if they were mapped Linux
> > IRQ numbers. IRQ index 0 triggers the platform_get_irq_byname() warning:
> 
> Still doesn't apply.
> 
> Can you rebase it onto v7.4-rc2?  Either that or wait for v7.5-r1.

Collides with pretty much everything:

error: Your local changes to the following files would be overwritten by merge:
        drivers/iio/adc/mxs-lradc-adc.c
        drivers/input/touchscreen/mxs-lradc-ts.c
        drivers/mfd/mxs-lradc.c
        include/linux/mfd/mxs-lradc.h

-- 
Lee Jones
