Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982301;
	b=BTemXxkfg2Saotm5TWvgelcyZphNgUMm1oBaEeOIhdRAKaZDFNzpMHKmCR2yUTKq4JBe
	 hol72E7LL7OyUnOMAb3ChwKMVMv2at6998MpBQKnK13VkFCYAx/jVHtDyuGsUl3q9B1zd
	 bcq1hQl2L1CNPjrOkUcEMEXECgOry4crQoYFt4KgPZ5NuYovKFJ8zGx5kw8gf9OvIsxop
	 DfuIv/c0VwYIUDAH0Mg7aTQJ67yyttWSyugD8qETt/qcmfQb0dbTYT2HgkuoRT05+bZh/
	 uzS1RlO9n7PXzHITIDAs0GhWhu/oShvshZSbgr27ZWo0ps2BWRWW2Dyhdw+yyXkR+uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982301;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=Hc3kraps7WA7ssQoWmR2WDXOjWJ78ItENrOwU3+y2X0=;
	b=uPWjDLofaBZ9XrO+n0wZ/ndAYm7ovWZifHv8MLsfKkdFbAAcoG7pfl/43xJbuDFoJClL
	 kCW8HPcCgviR005NQg60MD49lT3nhtvsdx+NnxyLL6F4s9xRL5kOXVLubU5U0IxbEnGBn
	 z/bHRmiBJIY56c8Pn3nqfbJOU8APAstCzwkE/qJLFfR6rcWHxXkzESKo4qYAaiYvygBUA
	 zxCw3ccNjkLTsjiWQJR5kzEmNJSwB0x+hOG/cWw8NHKzq0t6PCL6bSK7rTCKwJqvqjAHw
	 1qA387P1qrn/Y0QZoRzOSntBZny7GyMypfJAeiwdoVah46SWRiQdjXAEmVD/KjGR/Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KnbB5uLg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1786C606A6A9;
	Fri, 11 Dec 2026 09:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1786C606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KnbB5uLg
Received: from [IPv6:::1] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: lst@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C14F7201838;
	Fri, 11 Dec 2026 10:44:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796982297;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hc3kraps7WA7ssQoWmR2WDXOjWJ78ItENrOwU3+y2X0=;
	b=KnbB5uLgt5zYGdL0w99TlKKuEDNwSWUAXWSwTMSXL7T//yP3O1kPtY9ap/lFJbap/ME6gU
	ycnlsYGBVovGHwDKuaD/oyZJdRE1MDvDbyao7gvKC7OH+lT8Q6E141A4pgIQbn3E2dKBTL
	NS4EnnvLLBuUHEyzaer/0sLZ91FeeSC/23TunmudHp+hBNnHxHKK8sjxkk/u+0S7POa04A
	ylMBc6SanxzAk2Etkmvh2VmOwYqyB9MYyNK7nsGD3mjr0IhkNybIGogEFaLlFaBd/HdEdR
	bxLYD1K1yHd4Tkq0quH5fUK16YZtGVN2qc9hsyLk4Ee31QO9v4u/2vcEb9ZJpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796982297;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hc3kraps7WA7ssQoWmR2WDXOjWJ78ItENrOwU3+y2X0=;
	b=GVAF3Ni9v3frnt0C5Lw1nOPSOHZmo9QMz72iT0k4A5ktSzgn1li556NxVhcrjsAjVqWd95
	wM++Zt3W4UL2hwxpaqxGSZ1PGrDQ2oUK2FmKHrusjGe1NudWA+FW6jXtEaRoH0WSQG1n7P
	sbZpveywMvSWb2PwYnKJna11I9A5pO55X9iSQ9vUXziAqz0Qx7SHSBPeFtds4fIOF3ZSQk
	hMw/prtn2vwJ35pI21Yp36RLB8eRaZp9dYjDEGWXZX9XbqDAkmkyWv+46g6Lj/pgKosXHG
	Hst8JbWi3FudU2mkT7rsDhM0oW6L9mz5wWR+20dpqdFsnzKTw+Y2wM0u2YlqsA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=lst@pengutronix.de smtp.mailfrom=l.stach@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796982297; a=rsa-sha256;
	cv=none;
	b=MjfIoG7AyppaXZJ50d9YoC01IxUTNJ+XUGmvXeg2OVsiUkRKzsQvAvNGA2L6pp4D62TUo6
	I76n64NuPH+xWV0YHxHkvxyn19rDf4OwOqBLkxyXpoGlF1WU2U6eVGrE5L3oR198vFy5oX
	f2csUzHOyEdkpSjfYWViyZJTkHC415QgOO/zG/y7kbgQ+aoerWGC8cLM+90532Z6FykWxr
	NbFE5Wpo6qdGODb3UXXfDwl0tCUQn4o5oyOFPAMsmfVz6KfWYBpR4PLP9dnlhvXvUjtGsj
	eoHLL/ZQAVOtilcJ568tnMYA6AGzkBOE8bjZLWjzk7H3a/ppd5M2NBLbF725qg==
Message-ID: <7ab4bc55cf16d34f76c7a4c8757e9a76aa0124ec.camel@pengutronix.de>
Subject: Re: [PATCH 4/7] drm/etnaviv: Don't change the clock of a suspended
 GPU
From: Lucas Stach <l.stach@pengutronix.de>
To: Christian Gmeiner <christian.gmeiner@gmail.com>, Russell King	
 <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Christian
 Gmeiner	 <cgmeiner@igalia.com>, stable@vger.kernel.org
Date: Fri, 11 Dec 2026 10:44:56 +0100
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-4-445fc6eacddf@igalia.com>
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
	 <20261120-etnaviv-gpu-freq-trace-v1-4-445fc6eacddf@igalia.com>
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
> pm_runtime_suspended(..) only looks at the runtime PM status and takes
> no reference. It returns false while a suspend or resume is in flight,
> and nothing stops a suspend from starting right after the check. So the
> cooling device can write the clock while the GPU turns its clocks off.
>=20
> Check gpu->state under gpu->lock instead. The state is RESET or higher
> only after the runtime resume or the init reset has programmed the
> clock. A GPU that is suspended or not reset yet only stores the new
> scale, and the next resume or the init reset applies it.
>=20
> Take gpu->lock in every place that sets the state below RESET:
> etnaviv_gpu_rpm_suspend(..), etnaviv_gpu_unbind(..) and the failure
> path of etnaviv_gpu_init(..). etnaviv_gpu_init(..) also keeps
> the lock from its state change until the init reset is done. Otherwise
> a cooling request during the reset is not applied until the next
> resume.
>=20
> Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
> Cc: stable@vger.kernel.org # 6.6+
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 0a28e21feb8b..c819f5fc4418 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -886,9 +886,12 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
>  	    (gpu->identity.minor_features10 & chipMinorFeatures10_SECURITY_AHB)=
)
>  		gpu->sec_mode =3D ETNA_SEC_KERNEL;
> =20
> +	/* the cooling device may change the clock from here on */

Again, this comment describes one specific issue that is fixed by this
commit, but really the implications are much broader: The GPU state
should only be manipulated under the GPU lock to avoid all places that
check the GPU state to race against the state manipulation.

The code change is very much correct, but the comment make the
implications seem a lot smaller than they really are.

> +	mutex_lock(&gpu->lock);
>  	gpu->state =3D ETNA_GPU_STATE_IDENTIFIED;
> -
>  	ret =3D etnaviv_hw_reset(gpu);
> +	mutex_unlock(&gpu->lock);
> +
>  	if (ret) {
>  		dev_err(gpu->dev, "GPU reset failed\n");
>  		goto fail;
> @@ -952,7 +955,9 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> =20
>  fail:
>  	/* the GPU is not used, a resume must not set it up */
> +	mutex_lock(&gpu->lock);
>  	gpu->state =3D ETNA_GPU_STATE_UNKNOWN;
> +	mutex_unlock(&gpu->lock);

This doesn't do anything. A single value update is always atomic and
can not race. If we really fear a race of something against the init
path, which I do not see right now, the mutex scope must be much
broader to cover the identify and reset stages of the init, as they
mutate the GPU state.

>  	pm_runtime_mark_last_busy(gpu->dev);
>  pm_put:
>  	pm_runtime_put_autosuspend(gpu->dev);
> @@ -1792,7 +1797,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_co=
oling_device *cdev,
>  	}
> =20
>  	gpu->freq_scale =3D state;
> -	if (!pm_runtime_suspended(gpu->dev))
> +	/* a suspended or not yet reset GPU picks up freq_scale later */
> +	if (gpu->state >=3D ETNA_GPU_STATE_RESET)
>  		etnaviv_gpu_update_clock(gpu);
>  	mutex_unlock(&gpu->lock);
> =20
> @@ -1888,7 +1894,9 @@ static void etnaviv_gpu_unbind(struct device *dev, =
struct device *master,
>  	}
> =20
>  	/* the GPU is not initialized any more, a resume must not set it up */
> +	mutex_lock(&gpu->lock);
>  	gpu->state =3D ETNA_GPU_STATE_UNKNOWN;
> +	mutex_unlock(&gpu->lock);

Same, single value updates can not race with anything. On unbind there
is a very real possibility that there are still things in flight which
might check the GPU state, so the mutex scope should probably just
cover the whole function.

> =20
>  	if (gpu->mmu_context)
>  		etnaviv_iommu_context_put(gpu->mmu_context);
> @@ -2031,8 +2039,10 @@ static int etnaviv_gpu_rpm_suspend(struct device *=
dev)
> =20
>  	etnaviv_gpu_hw_suspend(gpu);
> =20
> +	mutex_lock(&gpu->lock);
>  	if (gpu->state !=3D ETNA_GPU_STATE_UNKNOWN)
>  		gpu->state =3D ETNA_GPU_STATE_IDENTIFIED;
> +	mutex_unlock(&gpu->lock);
> =20
>  	return etnaviv_gpu_clk_disable(gpu);
>  }
