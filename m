Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844564;
	b=d4xZ18ZyLbnjrvE5i6aIWds+KAOu3Su5WI83QoywTAhA+6lef8RbeJIY/GPfdFdw/Xon
	 4jITLppGByRNaJ2J5YxkNnEP7Sir2IyAhuS296C8XheF4qcMN+G3K6XtQbH/Je5cEE1Gz
	 srLgMO94q0tVMnrGgJ2MhtBh0GIx9s1oXxR0G04uuZ5tulH7g5TOyKOE3fQKD4UZIraR8
	 YyY7WCeu1gVKLMdifX/BFl5YRTmrT0NR3hlouCwSXaL2dHPacSj9iPzbrqgkcKuoa0QnN
	 xvJBUEprTlvSFc5/8nDVNc6a9nU8cXyCuf69kUnlNJzkGEQZFz4xb4uqHE+Cyjsg8oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844564;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=kRHEkoqLpxF0gPW6YE3Enwigd1snv4bA2XL+MIhkPzM=;
	b=p1vxPIYgJ24IATdxUQc+bRtkdIDuh35Dd/YQrSocKAMyYDp9o/AyXVMyjRL/HAMF5ueC
	 E9qp6tfto7BYP8dOnJsGPADIyNjSpIgbyqh5r2k4kf7ioq7bNFz0B+LtA74gYAxV4jk/2
	 WqbkPSqV+A5l0Qz7nGcEPHMLOHQUL0FoTsgoxyLizAFFjKgu4jMsfyuXYyCLPh7payXb3
	 6yxc7A/fYQ01T5JYsoEj4EG5EC0BR8sDj5Vw7QeoVZ6OmK1JD7ncvaDovho0V8/B2IodZ
	 EalXJup6SDj/kqvIAGnffnSz/p/sgWeNBSmSWc8vdMDm8tpccuqBGsL1N0/oP37ttow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=elmMVT63;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA52606A31F;
	Fri,  1 Jan 2027 23:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=elmMVT63
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C01024E40589;
	Fri,  1 Jan 2027 23:02:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 95189608D0;
	Fri,  1 Jan 2027 23:02:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D2161155006C;
	Sat, 02 Jan 2027 00:02:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844562; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=kRHEkoqLpxF0gPW6YE3Enwigd1snv4bA2XL+MIhkPzM=;
	b=elmMVT631hv2XtFHguz3mZ4sp1zTb1RryeS+uSsRwDY6749ysnL/6xALWJCpN7gEEvT0zQ
	IoGvQ9+kdlE0zfGxG/nY7UPa+b+oUcOWpAmQWIPf7h02lli9E/6bQw+nAQ1+ohDlEhgKQf
	Nmhn9xZZWKb8wXCuBkHoeNBb5CJL/VkkPDqZAHXk9+PNF+vr/eIHZF15rZF3Ms8kyvxeyc
	L7jwPQDdqA1HpnnGxaW7pza2nnyAQM0kgb8YslXv0hw25c6JfkudNlreKUwR5KOsx1YtRZ
	Ng58YjmT2GghFamn1q3L0yqGLs/Nqs8tEsZuuzOkNKx9tAuyKLEj/ASnoAT/2A==
Date: Sat, 2 Jan 2027 00:02:40 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Akshat Rawat <akshatrawat095@gmail.com>
Cc: Hugo Villeneuve <hugo@hugovil.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Elena Popa <elena.popa@nxp.com>, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] rtc: pcf2127: fix regmap_config corruption across
 probes
Message-ID: <179884453903.3048436.4819868876050740675.b4-ty@b4>
References: <20261125151108.423-1-akshatrawat095@gmail.com>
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
In-Reply-To: <20261125151108.423-1-akshatrawat095@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 25 Nov 2026 15:11:08 +0000, Akshat Rawat wrote:
> Both pcf2127_i2c_probe() and pcf2127_spi_probe() declare config as a
> static struct regmap_config and update it in place based on the chip
> variant.
> 
> In pcf2127_spi_probe(), if a PCF2131 probes first, read_flag_mask and
> write_flag_mask are overwritten to 0 and never restored. Any PCF2127 or
> PCF2129 probed later reuses those zeroed masks instead of 0xa0/0x20,
> breaking SPI register access. Modifying static max_register and flag
> masks also races if multiple instances probe concurrently.
> 
> [...]

Applied, thanks!

[1/1] rtc: pcf2127: fix regmap_config corruption across probes
      https://git.kernel.org/abelloni/c/9af6aee46e7a

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
