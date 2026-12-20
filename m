Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735535;
	b=cvQ4iwEgGVG9+i0P3WnGh/ZsBvhLDgySdTEQGysDyHsFUfcyNVdK1ASFiF/ng6ora2Qg
	 uyBwohPktYPPHLPhk0oV3Qd7uRWJETXL50dEVxUFvCpuHxqveBv6N82pXhUhtdLbCqU1N
	 yzxvVKU7rRl7cOzkw564v2/fDKNJRwaAne1nFQnIW5sVyHGT/DHcjpRiYGHUF3cRa4+VV
	 zIF6JjA0iId5a5VMrFfC+znJs4YxLjynPYjv8tcWsV857+jpTOGZ85dW8q6NPUrU2e0qV
	 gDB71V63R9XQnF3BlIFtKNaxitL1JGV04rgzp5vLOMxYua8v6XwavWUM0ZgVp7wzBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735535;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fsa65V3F23A0OYdofZnfZVezpzeinvn9UoB3ON9XLB8=;
	b=OD6dNNVI4tbkFqhckDwhXmTybNpJTt/eHwIHbKrbL1pa0qgvqDCQDbRPMSWyB/EPSvtj
	 MQ7e0i4A7DXY/pZn+v6ASN7LP+l/RJ4VkpcJMrZEVIDx+U5S89bRGB87g/fYxTivcbNjL
	 U723bNTfuZJBeUCYq/9QqUgBDi6AhaG9EukprtKgW1ZlHkoQHxjXAm8YWaw8v1C/ucU6R
	 h5xSn3ZeX7eLUeEt9klrB4M4FuQ7zBhgaOD3yS7M4JwHEfYs0l2dSYZ6/W53x1KFJFirk
	 pjFPKvDXsmMeDl2aN4y3jCCs8DjfX21b0d8LLk3S8LFcUDpmzJoWNsNzewHByc+O2rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kumba.dev;
	spf=pass smtp.mailfrom=kumba.dev;
	dkim=pass header.d=kumba.dev header.i=@kumba.dev header.a=rsa-sha256 header.s=fm2 header.b=BcnOD5wz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dZBrsqXl;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACBF606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kumba.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kumba.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kumba.dev header.i=@kumba.dev header.a=rsa-sha256 header.s=fm2 header.b=BcnOD5wz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dZBrsqXl
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3F25B7A0157
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:58:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Sat, 19 Dec 2026 21:58:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kumba.dev; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797735532;
	 x=1797821932; bh=Fsa65V3F23A0OYdofZnfZVezpzeinvn9UoB3ON9XLB8=; b=
	BcnOD5wzMLMFFYlwUB5nO9mw1awTp9F0KOsqBIRiwdD6FWWHYP605m3ncyis5saL
	8U1uNourt4WGy6RJnLyeExfUH1asoaBQAdV9VCtraWSwSIjsUDm7WNmHqs3qp07P
	gffJ5JfCUhazX1dvahGFbT2Qfl5gWPS+eWpEiNS+rbn9pFo+okU202Ou42AcWcB2
	fKh0xWg9zhCMZ9PLLmeVBfJQtwcr/qd5b8rlRuJO7kEkMOJ5PR5kO5huO1+ZER8o
	DGtKNyiLV+HpILkQ2suCJ8fCm4W+GND1+FmcWHsM1rD4UCn5ttLZGWfY/lG5MBZy
	VqViB1qwEt1CRM3V6jX/hA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797735532; x=
	1797821932; bh=Fsa65V3F23A0OYdofZnfZVezpzeinvn9UoB3ON9XLB8=; b=d
	ZBrsqXl41FlJQ36HXb+BvpgxMKO7+bxyLvu/w9ehU5G6A4rPqhmA1zBvymoaUIy2
	TjcbwiHQJCtwCeAC8zswPk12Bi4L7HYrer+rRr0igaoWYe7BJ0fO2FnAJ4s9kcJa
	3wnX/+XguzR43qII9XKEMIWmz0e4BtDMaGLK8Oz1PzK0I00h1nBIC+DY4HTXYOPS
	ZD2IFbcrcxaPF7jptSDIRW7iqq5YWa8aAooakRETlMRrkhlq8z7NKKJgkLUF4MAP
	t15fDlLUu9IbCkcRfmolsfKxljIexFRFrmoeNJKO37zFjirlrs2h23m8hXDwVIrq
	QMAQeDk8B8yZxj42TQ6FA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kumba.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797735532; d=kumba.dev;
	mf=PGxpbnV4QGt1bWJhLmRldj4=;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:gVbjLD8UG7JL7cJ+gmPovaXGnQjmLsifxvOCPIL7CBp9Rpn
	09cQEx2YJovlsgtc9fZx2Hkb7lZDR7SwOnRLu/FDXa4FDRiw4UiuVXMr7DLhL7Rp
	vEFTFcsNpLVoVhB4xmFFHV2+GNd0+PtXjw9gTdsmYy0DIrd3X0y9E6K4NsRUa1Ii
	386AaKjqKXFsKHx8a7Rettpl2dnOzOMExyXIiBZVgfjziolCEqlBtYxlFOHUFsjK
	o6c05V2t7vjBDUYQ3J31sVAHcvxq5n1cl66lu+ENl8agLUkYGGJuHZ1jNV/SZh+7
	wMsX2sqk9MTtxVXHM38LO575BGdGSd6n51KPjAw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ph30bQ0Nb1hJI+APWpkI3KsP/V+mtLHaY5OYeHDejn0=:yL/bGNKHtX0eDc1qb/8iDkCcE7yzcMB8uAVA3ykZMaM=;
X-ME-Sender: <xms:bEQna-jnFOGkyIL2LbNNIJ-VWphQd0x9CG7aSI0slFCP1zKyVaAAaQ>
    <xme:bEQna7Ar2Xiwo0QSACCU37fTtnJs-hY9cIrtNVPELBfNtnDn1FnPn2zx1Dh0Z5Hq_
    l825ZKFY9TmkRSn6Ib6dRT5cQLeybVvtknt9dXKx3-MDDWw-prcNfQ>
X-ME-Received: <xmr:bEQna4QKu_pJVlr-aowg9Wluxe_rb_xkQHpacAPV2xCvYpLwe2HXwj40GvjEKAd397duVsgfQ9Zh4WKi73xfcJa-6iW1DduJMjSyNoGTtl4dNwA>
X-ME-Proxy-Cause: dmFkZTER6FJgAE1q/SsEm9wL54sXaQeIlhxULRtaZK3VXhtnYeNY+LjcyhYAE8fVZA3noe
    u3yv703KSyRMEshFnGANrPq4vGUXnRoo8hy54JJRI7FY1SDxWCRtKHXbVc0FYLdDwD3sAf
    WWoruBH9mVn3pfn4RYtOl4+K1BpucMkcGwLfRi+ztvT8XG2J/Ic79XbHkUNDa1z8qZSs3/
    A8MwgzsqlrY5kwoFEyXqjkS+B5L7cZJy7XsrrJVo1Rn5qCselQ/DuLFgJ+q+ldaRBs1aMD
    57HbzGeZbS5TYzq1FZCGCMWds1ux8pgiSYIjTOSQGcXUZYU7wnVfcnZJIxhzgLFc8B4CNL
    JZelvh8Uv6C9qxDBQljv8G2s95H3EIdS23Gt8kfkkx6lLprf9HaXG4Nd4IsnTIB11nEOL+
    t5b2hCH9LibglVjRsfpk7h9WWyrfxj2QosL+IDkyb4THCWvRxKpFV0G+lOlwjTMR9glD7I
    RCcp3cMSZ3i1r8+sGXIXblolmKiZPpHJwb3s9et1bYk0Gpk8LLWJaD7y2kZjvWDxtUCDp6
    lZmfRdgnoiCIQTG676jxgi/HqnXMbASYLou17Rn0yPxXwnkW5iIEijUd2FjlVXJQ02klfx
    0t7xe3syVVRi+5zo5IBA9OoreUpfajwpsHnjhVwQGcECuQPAROAHBYXad5iw
X-ME-Proxy: <xmx:bEQna4XyeSlJC4EbQC3r1unMZHuAeXZVeiPDBcrlc3LK5V49dO1mWw>
    <xmx:bEQna5eViai5MWeQgs7F7WqH_Gs1hIsdASJWqoF25BCjOgbTyt7_wQ>
    <xmx:bEQna8IQu0XyV5hpYRnrXqoLUqJxPUZMf1dv4QCr1qSWD4a-erEg1A>
    <xmx:bEQna2yeDPLgRbuyOOQ2Ho31BzLoXO5xdxDX7jjxFfGEpgzLwS_2ow>
    <xmx:bEQna7MH36xxugQEEiMkI7yCov62N0ypHvVtWRpHxFEHnUmMvlPkjURf>
Feedback-ID: if8114916:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 21:58:52 -0500 (EST)
Message-ID: <0380511c-7c32-4050-98d2-a3db5685ec03@kumba.dev>
Date: Sat, 19 Dec 2026 21:57:07 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/10] rtc: ds1685: check driver data for NULL in
 ds1685_rtc_poweroff()
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Andrew Morton <akpm@linux-foundation.org>, Imre Kaloz <kaloz@kernel.org>,
 linux-rtc@vger.kernel.org,
 Matthias Fuchs <matthias.fuchs@esd-electronics.com>
References: <cover.1796242916.git.lee@kernel.org>
 <41127c05af67966df97cc011ae12d16f4f7abac1.1796242916.git.lee@kernel.org>
Content-Language: en-US
From: Joshua Kinard <linux@kumba.dev>
In-Reply-To: <41127c05af67966df97cc011ae12d16f4f7abac1.1796242916.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/02/2026 15:22, Lee Jones wrote:
> ip32_poweroff() invokes ds1685_rtc_poweroff() with the static
> ip32_rtc_device platform device.  If ds1685_rtc_probe() previously
> failed or the device was unbound, platform_get_drvdata() returns NULL
> even though pdev is non-NULL, causing a NULL pointer dereference at
> rtc->irq_num instead of entering the intended fallback spin loop.
> 
> Verify that platform_get_drvdata() is non-NULL alongside pdev before
> dereferencing rtc.
> 
> Fixes: aaaf5fbf56f1 ("rtc: add driver for DS1685 family of real time clocks")
> Closes: https://sashiko.dev/#/bug/linux-0a1838c9-65d2-4d1c-bc21-35a6a2582144
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
> v1 => v2:
>   - No changes
> 
> Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Imre Kaloz <kaloz@kernel.org>
> Cc: Joshua Kinard <linux@kumba.dev>
> Cc: linux-rtc@vger.kernel.org
> Cc: Matthias Fuchs <matthias.fuchs@esd-electronics.com>
> 
>   drivers/rtc/rtc-ds1685.c | 6 ++----
>   1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/rtc/rtc-ds1685.c b/drivers/rtc/rtc-ds1685.c
> index 3d0f491d0e88..4af63cd9e479 100644
> --- a/drivers/rtc/rtc-ds1685.c
> +++ b/drivers/rtc/rtc-ds1685.c
> @@ -1370,14 +1370,12 @@ ds1685_rtc_poweroff(struct platform_device *pdev)
>   	struct ds1685_priv *rtc;
>   
>   	/* Check for valid RTC data, else, spin forever. */
> -	if (unlikely(!pdev)) {
> +	rtc = pdev ? platform_get_drvdata(pdev) : NULL;
> +	if (unlikely(!rtc)) {
>   		pr_emerg("platform device data not available, spinning forever ...\n");
>   		while(1);
>   		unreachable();
>   	} else {
> -		/* Get the rtc data. */
> -		rtc = platform_get_drvdata(pdev);
> -
>   		/*
>   		 * Disable our IRQ.  We're powering down, so we're not
>   		 * going to worry about cleaning up.  Most of that should


Thanks for finding and fixing this!

Acked-by: Joshua Kinard <linux@kumba.dev>

