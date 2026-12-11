Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981552;
	b=igtCdpTKyFeXo5ZGRSSNqI2phylNA/1P7C8qqUe3nczRYSAy6J0dkSan8PkYIhpx06P1
	 i01BnlvCFpviQxy/RmKI9EB2ED/w8TE+yQMtxCswJ5YVcsBcDK2s+bj+6XlTmLtKVI7O+
	 8/DyiAbavEnmNAB1r/KAZLTa++UxNO9x9PBaYU27B2SZc1VirMkBzR15vhIPcYxX0QMUW
	 sNgMs6q/61NqIl6PGvwt1Fzm0cB8OMtBDoV+iuOpuUaJkpE4dh8NiP/DgGAUr0w7sgv0H
	 Jf+7DtSKvLjvGTf5OA2sjQq9iHPAN3hlJS6t4pNUw7cg/e71vvxTdJWwfYrd698VE9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981552;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=WyEcxA+NNDmqBk6xCDML94ElyoPKJbW55MKQPq0HaBs=;
	b=JWMu3BPkBqXa6Aq1nmD5ZX9PBeA6udLaAzVOpgw96tDIMBWOzesL1XKHZvcC0s0OQWyy
	 ke/BhsraS3ta+cWHZ4N1XlK9XEcIeAGPOrw2z6fUxoOyaY4K7AN6JrVV6xuCkySU1AJwB
	 yc3BRGgkp4Q+MwpFucxQLcc7bFZ/Q76dMR3IlW/dsjKJVi/9TG71X+6z6T5vugKLzKzg4
	 fj1y4eBffyqp1t52kW3qhJiTz5P2iFpTBZVrgRgrGrtZk9xq4I0FXO96Eef6Uf9u2R0Wb
	 zcM8xEYvTh9q909zie4i4J+Q945EyT2hRz531AhJGPaFIkUxDcjmbdOONfOEQ8phdTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dnvPcBpz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E087B606A325;
	Fri, 11 Dec 2026 09:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E087B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dnvPcBpz
Received: from [IPv6:::1] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: lst@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3D873201C37;
	Fri, 11 Dec 2026 10:32:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796981549;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyEcxA+NNDmqBk6xCDML94ElyoPKJbW55MKQPq0HaBs=;
	b=dnvPcBpzcFt7DNbSYhr0M4uXB5YglsztS9oVypTi7Oo5cDa4DMyN1EKIWzxmCxJ2RjvWV1
	wsRqEFNdF3NuDyKr5te4UuwiHUPP01kVSI/wBtlBX4joWUxu7Z6r/3R2yO4ii29LQZtkR8
	54FQt5L+Lld5KRkKrCvF1268ONovnOmOTyyVaxz+hNiymacgD5e+ayzVNYTzM3aApREv3q
	pRfBsPJ2YCMe89FzAIXy5QSRIXGpl+Lugws1Awx/dcyHwDgRFNkQbALwfQxkG7AaDbkZTw
	NywJYgL6mBgrWGqUYlRrfSRc0lpRqqWyOfVNcIZlHLNNy2Cd6yxQaEnzLPhkqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796981549;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyEcxA+NNDmqBk6xCDML94ElyoPKJbW55MKQPq0HaBs=;
	b=Ar9t/qkV8ozWoH+7tzpmPYD9IGZ+jmQ+usnlnDGIolu88NxAo1RoeQj4qqfFGPajBf3a3+
	Yg0U7GVBqI7XcFDKHDhRS3r0UfqX/4R9fzhIZMWOtsdcKxBMw6X6cm5I8IA2FBiONbo/Rq
	rFYB8EA0IIx7TH5dA1wd5eTD8WeW2bIMk3kjrQoCCiHKMmzNkBgWHLUDbXE6WHIzEfgcTf
	b0yJ5l6TG5U5Hw89wbBYvKF1XWu94YUVNvPmchNc94d/6EFnl62lnRGt+r/2LU0kdrkDaC
	m4Gj9acCKrp6wK7Ul372u9YY4OdStyE/bx/+8ljEOfk+yj/l7WirVNDLphBFzA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=lst@pengutronix.de smtp.mailfrom=l.stach@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796981549; a=rsa-sha256;
	cv=none;
	b=cW/yDppvsZ5w0XsBo/mddQ7Ww0LpsnmrTwCn/h5dOsWjtY733DBPIHBYNogJaMoXOSqe3V
	+QYbTrnDlziiYW3mNai7gYT23CWoW5arDhMsILJuvHv+cGgJheda5RsVHkL3Dmi2XEuajf
	n4ue40votFyqPbpz5bHMTUckJXnZfY1Uc5V5v/S6nWJfQAUgyJGnnV7dTecbcXkGK5P4Hq
	Icad+IBsCFcm2TgKgShJynlmcEVjEoQYrH+AJGLh49eOqe5aCrtxRIfBfqDBV3ZBnHidVs
	1MM2NWzsh2jmHh/4NqQKHOmjBNjGoowop03w4k5Q76IPVIb4qIzAXLWPzpZe5g==
Message-ID: <61d85becd1fde7362e25bfa0eccfa64473c0a4cb.camel@pengutronix.de>
Subject: Re: [PATCH 2/7] drm/etnaviv: Register the cooling device last and
 unregister it first
From: Lucas Stach <l.stach@pengutronix.de>
To: Christian Gmeiner <christian.gmeiner@gmail.com>, Russell King	
 <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Christian
 Gmeiner	 <cgmeiner@igalia.com>, stable@vger.kernel.org
Date: Fri, 11 Dec 2026 10:32:28 +0100
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-2-445fc6eacddf@igalia.com>
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
	 <20261120-etnaviv-gpu-freq-trace-v1-2-445fc6eacddf@igalia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> From: Christian Gmeiner <cgmeiner@igalia.com>
>=20
> etnaviv_gpu_bind(..) registers the cooling device before the workqueue,
> the scheduler and the clocks are set up, and etnaviv_gpu_unbind(..)
> unregisters it after they are gone. So a cooling request can come in
> while the GPU is not set up yet or already torn down.
>=20
> With CONFIG_PM the GPU is runtime suspended at these points and the
> request only stores the new state. Without CONFIG_PM
> pm_runtime_suspended(..) always returns false and the request accesses
> a GPU whose clocks are off.
>=20
> Register the cooling device as the last step of bind and unregister it
> as the first step of unbind. A following patch makes cooling requests
> wait for the queued jobs and needs this order too.
>=20
> Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>

Reviewed-by: Lucas Stach <l.stach@pengutronix.de>

> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 42 ++++++++++++++++++-----------=
------
>  1 file changed, 22 insertions(+), 20 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 2a15ae6135f5..2a56bdf2510a 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -1808,19 +1808,9 @@ static int etnaviv_gpu_bind(struct device *dev, st=
ruct device *master,
>  	struct etnaviv_gpu *gpu =3D dev_get_drvdata(dev);
>  	int ret;
> =20
> -	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
> -		gpu->cooling =3D thermal_of_cooling_device_register(dev->of_node, 0,
> -								  dev_name(dev),
> -								  gpu, &cooling_ops);
> -		if (IS_ERR(gpu->cooling))
> -			return PTR_ERR(gpu->cooling);
> -	}
> -
>  	gpu->wq =3D alloc_ordered_workqueue(dev_name(dev), 0);
> -	if (!gpu->wq) {
> -		ret =3D -ENOMEM;
> -		goto out_thermal;
> -	}
> +	if (!gpu->wq)
> +		return -ENOMEM;
> =20
>  	ret =3D etnaviv_sched_init(gpu);
>  	if (ret)
> @@ -1840,20 +1830,32 @@ static int etnaviv_gpu_bind(struct device *dev, s=
truct device *master,
>  	INIT_WORK(&gpu->sync_point_work, sync_point_worker);
>  	init_waitqueue_head(&gpu->fence_event);
> =20
> +	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
> +		gpu->cooling =3D thermal_of_cooling_device_register(dev->of_node, 0,
> +								  dev_name(dev),
> +								  gpu, &cooling_ops);
> +		if (IS_ERR(gpu->cooling)) {
> +			ret =3D PTR_ERR(gpu->cooling);
> +			gpu->cooling =3D NULL;
> +			goto out_clk;
> +		}
> +	}
> +
>  	priv->gpu[priv->num_gpus++] =3D gpu;
> =20
>  	return 0;
> =20
> +out_clk:
> +	gpu->drm =3D NULL;
> +	if (!IS_ENABLED(CONFIG_PM))
> +		etnaviv_gpu_clk_disable(gpu);
> +
>  out_sched:
>  	etnaviv_sched_fini(gpu);
> =20
>  out_workqueue:
>  	destroy_workqueue(gpu->wq);
> =20
> -out_thermal:
> -	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
> -		thermal_cooling_device_unregister(gpu->cooling);
> -
>  	return ret;
>  }
> =20
> @@ -1864,6 +1866,10 @@ static void etnaviv_gpu_unbind(struct device *dev,=
 struct device *master,
> =20
>  	DBG("%s", dev_name(gpu->dev));
> =20
> +	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
> +		thermal_cooling_device_unregister(gpu->cooling);
> +	gpu->cooling =3D NULL;
> +
>  	destroy_workqueue(gpu->wq);
> =20
>  	etnaviv_sched_fini(gpu);
> @@ -1887,10 +1893,6 @@ static void etnaviv_gpu_unbind(struct device *dev,=
 struct device *master,
> =20
>  	gpu->drm =3D NULL;
>  	xa_destroy(&gpu->user_fences);
> -
> -	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
> -		thermal_cooling_device_unregister(gpu->cooling);
> -	gpu->cooling =3D NULL;
>  }
> =20
>  static const struct component_ops gpu_ops =3D {
