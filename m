Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639361;
	b=FCNF9PY4CtAHoC9R4knrAnLFnEPnHe0ZpxPU2DiWEKAJX4MXoNrsQQzEzlrVUIXRqpl0
	 J4iaaMggN3lWE27TRHh84V9FLjbMR8fH2aO1vB+XvoJBoNkavNW7k7ix+ysBP1SXCpHMa
	 qt6uA9FTw26C/e3CxNaj/XRVc2CO1itdZ4hf/R13r64o3v1CRMxVJjXK/25lNzyBhKSEs
	 7Ytwj4/lUDQn5VwU3Jwh1+5O0POLPoNgYVwxIYY/8kj65UaVDxNiRmCUBSsiAxbbjxDOS
	 0NJrGG7yzfn787wfJZLzEDAge4Slmgv3gfzkoWNDVUR20yuOIoWIhT9vidzz599MVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UAbN0AQUYUQu9DFQCF83rMaLBs9D1ZGbNWKSd10gwBA=;
	b=IKgJ0Fj5sBDMUpd/X8q5b3xad0t1FJMMEgTQcbgucLFRUZMSkJCcKlG5tnUmmW2XbvPB
	 IDqd20wSodwgKE+3ZE6jZsoP/IY+JwO3lN+UZErZhbDgLBg8sbALlO2/22wdALRioYqaE
	 9XCVDKvRkxphB3B4pOYqX87nA+/9cGOMGWpHMY3LCwvaeTL4d76eknUJ62TmLHv7CkorM
	 eCGQGAGdsfPi8FzXBS6fhE5D+gDwv9RYkTbTs0ZQ7GVNbxfNmpzOed8X1rUKqn/fk61SS
	 64PKq876ejSTawin4Eku7IkrVMv2MtFECwCAZzcPMWIlmPq+KlWzX+tw0fVphZH2Psg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGS78kAH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6936606A31D;
	Mon,  7 Dec 2026 10:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGS78kAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63241F00936;
	Mon,  7 Dec 2026 10:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639360;
	bh=UAbN0AQUYUQu9DFQCF83rMaLBs9D1ZGbNWKSd10gwBA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IGS78kAHSsd3G1UI9lx8A3g0Jpt3lIexcjwJNZ4EDJZXouOFPN6iZDGfowQeDC9dU
	 hFI7QNRuA0bF9ortaSwNrdzEI5H08KTuRrR0VeFQyJ9vr+bFeWLHKhibPb7Td5yIY+
	 CkDfiRT6Er0VQcArt5OpmnR44OUzGrlxZW9hOXCVvglH/6WX0t9wCGwM/pJ3q5qH0+
	 hqVAvH41aoXfg3Cp8kNa64ISgbOjFAbU6defYU/h2kTCyqWnIXD+Dxbqy858FOiL2L
	 mZXf39EdbRVynO6DOEdoQqk3Ln7q5sDuXK5zZ8pk6TdP76NDZen6GpJoUHga8vjg2F
	 ZCw4GYEBfUxwg==
Date: Mon, 7 Dec 2026 10:29:16 +0000
From: Lee Jones <lee@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 07/10] gpio: regmap: Use resolved chip->ngpio for default
 ngpio_per_reg
Message-ID: <20261207102916.GB12361@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-8-lee@kernel.org>
 <axKlwOydWaGoR5n4@ashevche-desk.local>
 <DNEEG2KEKJ1J.AYY9T3DWGAS5@kernel.org>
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
In-Reply-To: <DNEEG2KEKJ1J.AYY9T3DWGAS5@kernel.org>

On Mon, 07 Dec 2026, Michael Walle wrote:

> On Fri Dec 4, 2026 at 12:36 PM CET, Andy Shevchenko wrote:
> > On Thu, Dec 03, 2026 at 08:55:05PM +0000, Lee Jones wrote:
> >> When a caller leaves config->ngpio as 0 so gpiochip_get_ngpios() reads
> >> chip->ngpio from firmware and also leaves config->ngpio_per_reg as 0,
> >> gpio_regmap_register() falls back to setting gpio->ngpio_per_reg from
> >> config->ngpio (0) instead of chip->ngpio.  Subsequent calls to
> >> gpio_regmap_simple_xlate() divide by zero.
> >> 
> >> Use chip->ngpio as the default value for gpio->ngpio_per_reg.
> >
> > I believe Michael already addressed this in his series.
> 
> Yes, see:
> https://lore.kernel.org/linux-gpio/20261127145232.814492-2-mwalle@kernel.org/

Thanks.  Dropped.

-- 
Lee Jones
