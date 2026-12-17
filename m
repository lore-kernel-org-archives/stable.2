Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513217;
	b=KUf60G20DAeVUZkmWO2buN67Vm5aePW495jxupLxlhPkagv+idyLL8tGYJxJKS0E3y7W
	 d2lRxOrLcR073e2ta93I6m+QnXmg1lfut/TRJd5Wsfs2cOum/gA70lQyULl7OtnlLPzTI
	 XZAPyrFTqg/6PWTWcEFIkZYAbEI0IPfBsUnGqvU81eiu+6qhkzDiZ0Ds3HBxgnIFBe9x3
	 CMmQvvBcwTyt1ZXu6GycnHt2xzEzjhBh+tuNzBWb18X1LmhLoGDx+XDH29jADQbwn0L8X
	 YVqGvsjszCDJx0HNt3p8OcxTE5lWgF2OM4Fzr6MjMFXOiF/DGmEoH5PcDBTg06QX/Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
	b=lRVISsvYKIAnVIz7LyZ2FYMJ65i6PTO4+0aSNcnPuaUeW61amlixHZnVCi6a5n7zgs+f
	 VPs9F8jN5hOw17UhlSMf5PbzUFQSJKqp2cHzPUINWap1z05R2Le7eO2WeC0JATE94QIOb
	 AX7dPETz1nAHwT3dVD3j/6VcJEGrTPBwFs8yAhcJ8yE0IsqbLVJSdwTpwThUa8DyoQS1C
	 6gvdY5guG/94FA0l/uTrppFAMmM+IMSVw76gImkCLIhJaJDWxsefDovrRNG/lpbix1oNP
	 o+NmEtz8oM6PlJsYogBi1nH0Hp6Qi+RFcOh+CZk1ZT3Z21YXVRozr1oHnmB10hlRlpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="cEs0/PXq";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C457606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C457606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=cEs0/PXq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso6803975e9.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797513215; x=1798118015; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
        b=cEs0/PXqsWemqZjmJvoJwD8Kx/+XUftXgEm/0vTnMOm57v8ZZXTNPz7CRh/vCPLRmz
         msG7ougUk2W7IY6Y87jrN7hpj5xpRoUNWM8kmB/ct6NhlMAdzhd9SX1YZu3UD+h9Zb6Z
         Ms1OMCUdm0RdSvVr45YP6/PAJeMgWwPAdFOmR1h5hVetAlKNKT4uPbYz9+w2C6Jd74EF
         x8IlR3OdPOkRmrxuxjkv1SlcVNUIw50dpB7m2+i/LLlFJLnNgsLdFmkNJ3CApnCWAJ94
         12SCVNrepWJrjZWqcPs8Pn13MzLcGnPO2Lpj8ZvICMp2zB9hPqP0eaHYiUhsrA2Oh7GR
         Hy+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513215; x=1798118015;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
        b=1ZTOk+9RZFnVY4orVBEAJXsPjottME57rW1pei2d9mACe6W3dQLuN/8KyWijjefa+i
         UkOU8IbicTDXPzK/JbrU1GNjNZ4CtoO/JCiYJal/MsTAYpMzDLtygQQ0kTBGI/c1pHv3
         x+vhZEiy50iEOwgoKr1gZLiJm/vtmN1Kst6mpz5QGK1g4Ok/xU6vHf7/qT1KnuMRFffP
         fVCtE5kH+rVHjw6yFe3S9T2FkAR6S0WWSkY2sikokUvDiWnYEb8dNiMYLwo95q27de+X
         Wd/J8DOcSg0gWp/hhK7yaaPeeulT0boDY0rUNXoXORFp8DdNLGrrHruHEUKAWhyFyTb/
         ujNQ==
X-Forwarded-Encrypted: i=1; AL+hErFk/2qtwdU1DT1RLA5nRTOnF1ce1KIZIQiEbDlx3JkIKoVFzId2+rSWaXmZzTd87/0ax+s/ct4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF47b6gjY2w151efb/LGSq7A6+kVp+k62in92l8wuTw55hMSjkq
	xGjwa4+AmFf7PlE6aO9tKPc2KlZp8Wx+oB1BwzC5HMJo8rhrd+Bc9h6y5QBHClkk0Oc=
X-Gm-Gg: AZFdTZe7YEpB4PgsZa64THx7L4xv1WFXn8UNnt/4vpIjgSUgGM6vfDX0uk0RnIofVi+
	w53q+ltfbBl6v6s6UoPcdc8WyLCcFMOUmCgjUkt4/GPcCRfBnlZJJBKDdaammOLZ49WkApi48M8
	dXEAluRyQtgA6pi7jXBx++HNPC1+8koYGDYUKNBEE1UsIXHnjght5uGv5zEn61xvrmkYpeMBM5W
	ESxiQ9g/IT+rXE9hiIUvW28LrVCZaxVUJxiRHtGv90Hu4BifklxSiCdAiw7nq74LLQECPYKe6xF
	mHbEPtTaBSuSy5e7fSPzxQCDyy9gCH/KqcdTgrLFril8bGgYjLIYeTB78QC7BEfL+F80OjFMOz4
	9BxhlSJ+Zh8FrE2jM/x0EpPE0BxGxQZzIH/u3VMuUq0Bpb5GF5s5IX3IADhprCoe1pkn4yXCZtG
	TV/XNSkIr4ije6Zq7YG8B7ltU2mwhoNfZmrNOUUDCz1tT/MfVRwuE2L/qAQ3HLMhFpSYnElP5/w
	1+aTRsYyX1fSqFbrbxON+htN6QQNcvGCDq0p38GHUUqm5RfIQPCWjFXymBFI+R/1wtS1QOOJJ5I
	j9llcd2KlCABJ9eEuBwajv7JWZ9uVpfHLIu3LCkLjcmvlrLxW5Rf3B8ju1zZs+Se6z+0au9aRDc
	1BIj9c3Frs6MYUsx3Mw==
X-Received: by 2002:a05:600c:474a:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd9e0ce4a2mr33690755e9.21.1797513214951;
        Thu, 17 Dec 2026 05:13:34 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm174037515e9.7.2026.12.17.05.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:13:34 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 14:13:33 +0100
Message-Id: <DNN196H354X1.QDHRCUUFCCFA@linbit.com>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH] drbd: shut down remaining device timers on teardown
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: <luob87709@gmail.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <christoph.boehmwalder@linbit.com>,
 <axboe@kernel.dk>
X-Mailer: aerc 0.22.0
References: <20261207073845.508-1-luob87709@gmail.com>
In-Reply-To: <20261207073845.508-1-luob87709@gmail.com>

On Mon Dec 7, 2026 at 8:38 AM CET, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>

[...]

> Fixes: b411b3637fa7 ("The DRBD driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/block/drbd/drbd_main.c |  2 ++
>  drivers/block/drbd/drbd_nl.c   | 10 ++++++++++
>  2 files changed, 12 insertions(+)
>
> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_mai=
n.c
> index 111111111111..222222222222 100644

What's going on with this patch? Obviously, it doesn't apply.
Please resend a proper patch, thanks.

> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -2163,6 +2163,8 @@ void drbd_destroy_device(struct kref *kref)
> =20
>  	timer_shutdown_sync(&device->request_timer);
>  	timer_shutdown_sync(&device->start_resync_timer);
> +	timer_shutdown_sync(&device->resync_timer);
> +	timer_shutdown_sync(&device->md_sync_timer);
> =20
>  	/* paranoia asserts */
>  	D_ASSERT(device, device->open_cnt =3D=3D 0);
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index 333333333333..444444444444 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4486,6 +4486,16 @@ static enum drbd_ret_code adm_del_minor(struct drb=
d_device *device)
>  		_drbd_request_state(device, NS(conn, C_WF_REPORT_PARAMS),
>  				    CS_VERBOSE + CS_WAIT_COMPLETE);
> =20
> +		/*
> +		 * Stop all device timers before flushing sender_work so a
> +		 * firing timer (notably resync_timer) cannot queue device
> +		 * work onto connection->sender_work after the flush.
> +		 */
> +		timer_shutdown_sync(&device->request_timer);
> +		timer_shutdown_sync(&device->start_resync_timer);
> +		timer_shutdown_sync(&device->resync_timer);
> +		timer_shutdown_sync(&device->md_sync_timer);
> +
>  		/* If the state engine hasn't stopped the sender thread yet, we
>  		 * need to flush the sender work queue before generating the
>  		 * DESTROY events here. */

