Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527167;
	b=AFYFGhZdastfCQoMgc+M1f0L/+2Bzack1K0KVtJZ7M5pnGgFpZkYDp5IgQHlIC7B5jV0
	 ruH3fWarI2lI+xj4vr/B+6qojyRgknK2APMlY/k4GegQXEev49H/PFROLoiaR/Nbm3Dc4
	 0Wvt8GqhWPpObKx5gzWpTHgXF6Wb+9I4z65rFyxxVPInUsL30E4Y6tmj6BG2Z04J4q+33
	 c4eG9lYYaQySku9VupmHqe9/eIzeK7QzfRKmog1X/7gDuHsswVTxqlZ7ahaXExvxyBUno
	 myJKOsyD3aceRGSNh55YNNHUsDE+s9luVLUP1FlVEKSnl0c/KQSRpA4jFXSJWbLsglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527167;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1sfqGy41vzvuzN0j3nr09rnwx0buMvRn87rQonLl+HY=;
	b=gszUsGpzem91+GVJGNLt7xAwF6CWvD0qIM8Onk5ZPdOwiolAYUt4EzPKTQ5kLX9DxoT2
	 qXT2G5QRMd7h8XdjpaAVcDc8lxhK1Y4rJyVq6GzBw4nxySYpPjehO2qAP3ytcZ7Sq6yIW
	 84gzGRPzuOilM+v+CrnDBWcHdFt5mfxOtdctVH7lWqzltHHvsjiCISIIm1J+qPy3+E4o7
	 O6Zk28rqWm09ucw29QsmSoicIWflIR3asthN7Ba8Z7NkgPbeNZCPAY9c1pGvTOcWV3z0S
	 tRfHVWRsSyB35gzXiy8OoWpDYC/lq0ki4DPm68asx0bb3uOEEDnCK8FbroZoK+0MxZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXJVRUYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED75E606A31D;
	Thu, 17 Dec 2026 17:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXJVRUYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C4671F000D9;
	Thu, 17 Dec 2026 17:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527166;
	bh=1sfqGy41vzvuzN0j3nr09rnwx0buMvRn87rQonLl+HY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IXJVRUYghiKHvaaejN0b47XlvqpiIl0XclTfwJspQUH2w646sZKzRWl2AdILG4sSA
	 YIst4N5pUNMdBXSlHNgCjyVPlYRvvcb8KTfTdvEIC8GxFLjNGBzbMwM82PH78ZSiC+
	 UzHlhJQNklzUjnD5ZcjXKkRQczP/Rm+b8vzKF8NmlCwsXAcruHG12Hvk4EMOSQCFTk
	 ZobzIfzrlxvXIwubd7Jev5gavw52uj4PbA/h9FImYTpKv4GY95fkA6u3vPRth8v/+o
	 z0dI9Vqp+BV7CbWQBhNKrigYV3a2M9aTkFqKrYDCB0f9cjoNpjl6VzB9eGZnQ4JPpR
	 BOlpI/d+BgH5Q==
Date: Thu, 17 Dec 2026 17:06:01 +0000
From: Lee Jones <lee@kernel.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>,
	Sai Masarapu <Sai.Masarapu@imgtec.com>,
	Andrew Bresticker <abrestic@chromium.org>,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	Naidu Tellapati <naidu.tellapati@gmail.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] pwm: img: Unregister PWM chip before disabling
 runtime PM and clocks
Message-ID: <20261217170601.GA87716@kernel.org>
References: <20261217131719.2704773-1-lee@kernel.org>
 <ayQMOhT2nKDvH1Ob@monoceros>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayQMOhT2nKDvH1Ob@monoceros>

On Thu, 17 Dec 2026, Uwe Kleine-König wrote:

> Hello Lee,
> 
> On Thu, Dec 17, 2026 at 01:17:08PM +0000, Lee Jones wrote:
> > img_pwm_remove() disables runtime PM and gates the PWM clocks via
> > img_pwm_runtime_suspend() before calling pwmchip_remove().  While the
> > PWM chip is still registered, a concurrent consumer calling
> > img_pwm_apply() can access the controller registers with clocks gated
> > and runtime PM disabled.
> > 
> > Call pwmchip_remove() first so all active consumers finish before
> > disabling runtime PM and suspending the clocks.  Because the PWM chip
> > and its driver data are allocated with devm_pwmchip_alloc(), they
> > remain valid across pm_runtime_disable() and img_pwm_runtime_suspend()
> > until devres cleanup runs after img_pwm_remove() returns.
> > 
> > Fixes: 277bb6a29e00 ("pwm: Imagination Technologies PWM DAC driver")
> > Closes: https://sashiko.dev/#/bug/linux-b06bab8d-dbf2-4ba2-9f5d-c5e141076abd
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> 
> Applied to
> https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for-next
> with Joshua's R-b.
> 
> Thanks for going through Sashiko's reports and address the issues. Very
> welcome.
> 
> Will you attend FOSDEM? If yes, I'll bring some German chocolate cookies
> to eat together.

Sadly not.  However, I look forward to this at Plumbers. :)

-- 
Lee Jones
