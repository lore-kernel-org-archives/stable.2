Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844634;
	b=k9papFt8MxyFTuDqLQwZxxlduroxQdW5PUuIvdVoL3M0indOGw6qjEz/UMU8f/oXLS17
	 eR+8bcrbINw4iG8EycjZOVrJuQjBWYHPTAZhV9NV9wzqmX0C7T+ag4tej/IvOlSBUzPaC
	 /1tDBEVGTPnI0S7DCui+ZED48il0syhzDtW+4R8hr36abZjpbIyFDOJmlHfOC5e/h2qOy
	 5qx/qVbvMZLavHNCDR9OuGvNPT54unXc1dm0dOxcv38gqTE6MVriEOm2vY/6f3cE5Zjnh
	 6SaV1hH9A0WsJ3KciJQUSnHrOBnkcxvE0kDAMzVTsCY/voOfPP+mG+acTYUnj9A6rXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844634;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=IRhvjvChWPZk593lwWTs1WoZ1dkiHGotmPoXUc6YpX4=;
	b=N3+TlytBoriDeHaeaXu5PVerrCmlqlwPEP26QnPvf8ja9m5hQkjSz9gJE3PlCdLh89eg
	 gF13K/Sw5Iz9Qr5aRvfIrwzV6m0TjdSFcGoBjjQNvWnXH4w0S8b9wZJmbfS0AQ5pn8Qqt
	 CXsoItvpYradfDBtevK4BYpOMnhWfAzdittSlJ2wmKTtw4eXxsabCIDcbuDw2MvKlnbKq
	 KXvQfVItOmcZtf7elNTYk1kIteVjLcSnnkBbahVmJ3aw//7CsaJExlxPurKoSHfqGWNV3
	 ncWwS3ST19wNDxK208HwLFjuznWcgF4U6c6KWBunLFErACV3Z41vDzQ2ruwSNwdsPLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mmtvP3g1;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431D8606A31F;
	Fri,  1 Jan 2027 23:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mmtvP3g1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B3274C6344B;
	Fri,  1 Jan 2027 23:03:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B3439608D0;
	Fri,  1 Jan 2027 23:03:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D84AD1155006C;
	Sat, 02 Jan 2027 00:03:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844632; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=IRhvjvChWPZk593lwWTs1WoZ1dkiHGotmPoXUc6YpX4=;
	b=mmtvP3g1U5twyWWEi6vBiJIJdSxLyYRGbgYTSok8oO0qkP4bWEzAs+mekKm7xHuO9tGUtx
	3E3wGhy4X8fV8lmWaq7eqLyFIuNA5Px2J8A+8sU3caBqzv3zK362Ja4/h/USRAz6ssIkCO
	zqX+rrGT5caNoSzviwCc9Zqk4Q+CcGM9FPAARqTS6o88Ki8zJGqm+R6Nm6XiA8HcclBV5Q
	HHq1jpvYVApb/bixEwNp6OIAg0dWUCpRHBRv7SO3LOn5hcQeIiJNH0vdce8GUTZ1dcl55k
	8r291D0SzkF7lVpeyvUVYXdji9LqT/QmWf99FlssufMYKZjNRRd67ExrBd5U9g==
Date: Sat, 2 Jan 2027 00:03:50 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Shubhi Garg <shgarg@nvidia.com>, Hungyu Lin <dennylin0707@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] rtc: nvidia-vrs10: Disable IRQ wake when resume fails
Message-ID: <179884453898.3048436.10283355925475132648.b4-ty@b4>
References: <20261113231327.22109-1-dennylin0707@gmail.com>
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
In-Reply-To: <20261113231327.22109-1-dennylin0707@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 13 Nov 2026 23:13:27 +0000, Hungyu Lin wrote:
> nvvrs_rtc_suspend() enables IRQ wake, but nvvrs_rtc_resume() returns
> early if the I2C access to clear FORCE_ACT fails. This leaves a wake
> reference held across later suspend and resume cycles.
> 
> Disable IRQ wake on the error path before returning the I2C error.
> 
> 
> [...]

Applied, thanks!

[1/1] rtc: nvidia-vrs10: Disable IRQ wake when resume fails
      https://git.kernel.org/abelloni/c/6927464f1346

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
