Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747441;
	b=Bod7WubIMs+JSksPw6zi6sfAumw8nkkmKA9NoyobLl3Brf7EGM2dtrN/XwPwKqbs0tL1
	 fJ/HDev55sHJIxxyvfm45irLp1r6mJe3AayUwx2zzb60OeEz3j1G0Zcv3gMfqGGMV2aKY
	 SJGEldGdOJRTErHCVV270ql+beqN7vwaPWg/4/NlYVpfJ6/nw/qBs6noIZkSdTvkyIcHc
	 89PBDxAsYQZCHfICXXQw1W9wdeEVaLGA1qG6E28MLPE/II5fy4USuNNQqrZga0zdcgt3a
	 JfvjM5ICh1GJEfuY7nIKDRVSHFTp0hGgsamKn+sFVAYbo+xtPrV/gY0h4Jqx0bxGSGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747441;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sXJ1lOtU6gBqszQhGe9Fs+1HueWuZucxhNz46PKCjT0=;
	b=X3Kojgbf1rqibhp0Gh3ZNAGhD8Gxcsc8/pQEwXOeLhpv2pYGHFxeF7qZFhEtJbqvPjXt
	 7FlwKCtq83c1QZix3eYRvKNCMp4C5dEvxDrzxfP3JebdkAtA+bbGYoL8LAmNqHBobF2C0
	 8GjAUhwyImP60d1Rdh6k2u5w29C8wFrdVAncvEPmcVIH/8a2mvKQb1byPWm8EcO/TYW3I
	 KP3f1LhMU/UjvThHEINhZe/U6SJ3Cgm+mWXEibTBp2LwOJbzJSUCrLalzrFdXhpuXZiLQ
	 ezj45mEAMgSVvyMCpjYd3jS2UrwaPYlsVm6yxY6eqBPihTis0y1nUOQ4/S2xjtbyfTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rkm3V+H5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9A1606A680;
	Sun, 20 Dec 2026 06:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rkm3V+H5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9576F1F000D9;
	Sun, 20 Dec 2026 06:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747441;
	bh=sXJ1lOtU6gBqszQhGe9Fs+1HueWuZucxhNz46PKCjT0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Rkm3V+H5iYEzvHWuUqxkkq+Md9+DSXxV7uKODZARcvMk6LiLGmYoQ3OReU2BRWvQX
	 v1XBcYSamIpGzEuZponiMe5Nru9nA7x7ICz/22SBcW45TVFNrL1tE8cm9BgNY/+Z+i
	 CWtFf5771YktKNQ7nZg6hiMetiBwbFGafZWtglAu05enaJClhmLIK3vT3P6/ODIywZ
	 RZxFCg70cwOI5mr9zHzEcBvyMzQTt76ZkhnPAf9A2i6nKd5AelJJbZzzmvjLUL4COY
	 /6jF7nwYlM51zVJobZ4f8ZEY6f58B3BO1OyYQ+K6wycMEVy0tmMVl+Eyk5204N6sci
	 dlPZ0WKK5AeKw==
Subject: Re: [PATCH net-next 7/8] can: bcm: add TX_TIMER_FORWARD for phase
 stable cyclic transmissions
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org,
 byu@xidian.edu.cn, wencheng@xidian.edu.cn
Date: Sun, 20 Dec 2026 06:17:20 +0000
Message-ID: <179774744016.3144.17041963050726864926@kernel.org>
In-Reply-To: <20261218111320.787409-8-mkl@pengutronix.de>
References: <20261218111320.787409-8-mkl@pengutronix.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new uAPI documentation in Documentation/networking/can.rst
  (section "Broadcast Manager Transmission Timers") says without…

--

can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions

This adds a TX_TIMER_FORWARD flag for TX_SETUP. With the flag set,
bcm_tx_timeout_handler() advances the cyclic transmission timer from the
previous expiry with hrtimer_forward_now(), instead of rearming it
relative to the current time. Without the flag the behaviour is unchanged.

Link: https://patch.msgid.link/20261212181840.89864-1-socketcan@hartkopp.net

> diff --git a/Documentation/networking/can.rst b/Documentation/networking/can.rst
> index d6289851fc4a0..2530209c4def5 100644
> --- a/Documentation/networking/can.rst
> +++ b/Documentation/networking/can.rst

[ ... ]

> @@ -901,6 +906,15 @@ decremented anyway. Therefore, a ``TX_EXPIRED`` notification (requested
>  with ``TX_COUNTEVT``) only indicates that the ``count`` transmissions
>  at ``ival1`` have been processed, not that they were successfully sent.
>  
> +By default the next expiry of the timer is the current time plus the
> +interval, calculated after the CAN frame has been sent. The latency of the
> +timer and the time for the transmission add up in every period, so the
> +mean period is longer than the interval. With the TX_TIMER_FORWARD flag the
> +next expiry is calculated from the previous expiry: the mean period equals
> +the interval and the latency only causes jitter. When the timer is delayed

[Severity: Low]
Does the statement "the mean period equals the interval" hold for every
interval?

With TX_TIMER_FORWARD, bcm_tx_timeout_handler() in net/can/bcm.c calls
hrtimer_forward_now(hrtimer, ival). hrtimer_forward() then raises the
interval to the timer resolution:

kernel/time/hrtimer.c:hrtimer_forward() {
    ...
	if (interval < hrtimer_resolution)
		interval = hrtimer_resolution;
    ...
}

hrtimer_resolution starts as LOW_RES_NSEC, which is one tick. It only
becomes HIGH_RES_NSEC once high-res mode is switched on. That means it
stays at one tick in three cases: with CONFIG_HIGH_RES_TIMERS=n, when the
system is booted with highres=off, and before the switch to high-res mode.

bcm_is_invalid_tv() accepts intervals below that value. For example, at
HZ=250 an ival1/ival2 of 1 ms with TX_TIMER_FORWARD would give a mean
period of 4 ms, not 1 ms.

The commit message covers this ("uses at least the timer resolution as
interval"), but the uAPI documentation does not. Could this paragraph also
mention that the timer resolution sets a lower limit on the interval?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218111320.787409-2-mkl%40pengutronix.de
