Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894932;
	b=mwFwvB1mzwlzzM4iqi88EeM6ULTskNJtvUtQKHxqAt6ctIffG4aB8Tf/vIjsEVKSVoBB
	 7miTbgPoQQ8XwIVQMLho4JB9QNx+KPIGTCeJjIxV0zLYXFpVXENLHeWonBjCegb510tN0
	 8cilLjY2t4a0Z1hEkIZUTobzJ6c7mG2ZP77WTwFzqaJ2dGfTqHHtsllP62ZUa7JDI2q2q
	 UdMKGz7EuJxIuJ9USwLrMa1VDI8TEySGE8LHcEDOVHulQF5pcyOwXYWRx9Y3ElONSk+20
	 KYwpxsTJizUKqikhqODEehrNJwVyLUBNY1RrRGpwI9/1gSaR8ZSVPOofKhQE3RLSpPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894932;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=SPvzW5XICaN4n/AxAvga0juYRceyYDP/PL7ZB8OcKR0=;
	b=pk2hWKolSV219rHxqspvp4o+xNAQUT1ig+uD8JBZjlwlQe8XK3my+mc/MdmxJRRquiEJ
	 vDQN9BBnxUpZDii3JBqezCDKukXXzeuUEaGEgCxsKbinryXfXrbKTAiq78m/wDA2gT47B
	 xGViZZVul9eBiaPznty7oTs3bFhHgAWRwxv41lH9iAHQvFRNJxMBLULhDrpRSvFYUyXr3
	 5OgDE4KScFY9LliLBdf57xsSz5UT1VojukLwlzP8iXZtgfrC5cj75xm9cF8pMy/R5RyXS
	 v1nCvcSNkWmJdvs6WlmjvH+5yug/m+URxsVHd+eAVk9rHX/UrU8hAtl1ZHGEfoJJAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0oTxbLIY;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CE4606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 13:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0oTxbLIY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BA76E1A0334
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 13:02:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7DCBC608CC;
	Sat,  2 Jan 2027 13:02:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2639211550051;
	Sat, 02 Jan 2027 14:02:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894928; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=SPvzW5XICaN4n/AxAvga0juYRceyYDP/PL7ZB8OcKR0=;
	b=0oTxbLIYhPh5GWVtIyC+uTV4xGR+LbYzAqT7kB4y4YykoydzQP1pfnEieMtIAZlRo8O3RM
	/2T+HlZ6LwrtG/fnEGwdhxON9dctfYxYk0vUbrCxqSvQuHb7GHYwBdQk1OLngU8kRmhJhm
	GPpg8JlTKhCVTZv4MKuBizTauQsVLCIorDvbM4lQSn+vnU+FQ5TH9pu8XPWj00cC8K2H0M
	N9suyG6YOt9kSmgUMABTafBMuA6Y4f61PUwbtcI1kO0m3Xi12vxHykkxVt971moplzmY22
	q6+QmbZ3kxdbFIl2Kveu+oKobwzgnUXf0BkroQNi5Oe47s1tHphz687+EkdjDQ==
Date: Sat, 2 Jan 2027 14:02:05 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: cminyard@mvista.com, Changwei Zou <changwei.zou@canonical.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	nmydeen@mvista.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] rtc: m41t80: Write the time after kickstarting the
 oscillator
Message-ID: <179889490518.3079238.8109528545966366890.b4-ty@b4>
References: <20261216064220.1777049-1-changwei.zou@canonical.com>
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
In-Reply-To: <20261216064220.1777049-1-changwei.zou@canonical.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 16 Dec 2026 17:42:20 +1100, Changwei Zou wrote:
> When the OF (oscillator failure) flag is set, setting the time on an
> M41T8x gives a wrong result on some chips. To reproduce, on an M41T83
> with no backup battery (here rtc1), remove power long enough for the
> oscillator to stop, then boot. At boot, the driver reports
> "Oscillator failure", which means OF is set. Then set the time, check
> that the driver took the OF path, and read the time back:
> 
> [...]

Applied, thanks!

[1/1] rtc: m41t80: Write the time after kickstarting the oscillator
      https://git.kernel.org/abelloni/c/d7f54aceb083

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
