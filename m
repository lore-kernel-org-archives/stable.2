Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507749;
	b=L0UBWz2fiHAEQeuqm3DhFyj9u/CQ6ZyOxCE/zm5kz9rwtfVe3liHxky6yXbyMHyc1Bpv
	 XDCMmz1Ts5Xn39/H7tY/U7uBRZH5CDxGYJmkDc2d5TF0374ELM5Hw452VWhLZadcGriI+
	 ILEfV5/zgUNIPXJh2XFiwgo5Y1OlBWV5c9iAV8mUUw6i+fnO4DJGBWazBcQX2+MFMLYRc
	 QBwgGvmnmeG7k6/YUY+PA+gHkQCkP8vq+7r3EJNwHSJKQB4DpDsmqRvmW+1VyqKQv/A7K
	 t7toGBP4ToJRn7cJNJ+EydqwqYCqwUD7sfS+2tzD48vs+IgpCO4zZCTHTBb9IpB6t/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507749;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=zX3cKYcRM3IaTop7nRYKWiqpYtsAGXDHxYYLQ+/HUWY=;
	b=bJaEf16lNiALwTuBVxJVPnmVphb6fJP5O9ySONiVPojtgLCWP8erB/5EtXRrFgF8BBVV
	 OEuaJLpX42hwahd41Me7jOqwz6ekrY6P9phLOpI/YGNTgWL2+GgDiUJ0XCfOZG4MFuanh
	 nVKJKRo9ASs8pXo5d9Kq8Gjf0FSe8ZmckfslvteoZBrd9J5O4ymKQOFyBpVox6Fr8Z6OI
	 tPmiY9iwpirbT3mPlPhD51a/+wboqnZ+2/BvAXl0jR1PVsC/5NPEelnAetaVSlA1Czz8k
	 FSvI29nkYxbFNgKQhFepX+1fUXmuiYAjP3m37VFNgxAMOo32X85b4DL5kpbSuB+eKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb9QCbbz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB256606A31F;
	Sat,  5 Dec 2026 21:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb9QCbbz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB95D1F00936;
	Sat,  5 Dec 2026 21:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507749;
	bh=zX3cKYcRM3IaTop7nRYKWiqpYtsAGXDHxYYLQ+/HUWY=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=Tb9QCbbzFYE70o2OD2HRPfvbPLLZShD4dRx9O+fnWZEhBMoI7ae1+3P5TzqanKlA+
	 aU6ZTExK9mMWHQ5rN5Edqon2FzfiVxp0GzwoB3Fm97FrQSY7bo8FbqteN7kmcktkfr
	 bLU8/I9w+LFpDAlHW2TXYEtnUd5kNz2f9ZaQd7SEEQ/mj0ctM3L2F/VxLdRvTlggSF
	 aZFqzjbMcJYS9Pb9H/GzQViNtgJAqzvLxRTVs8nr4H7K3n1rsaBPb28Ovy7kd0Yq2F
	 EfblPGcg1+vpG+bONOpOcSRPAQ6UAD+8TJ1NmBnuGMhtLZ93rm0pzLLLdsmxRhf3RP
	 5oBtHRGN1xoug==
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
Date: Sat, 05 Dec 2026 22:55:46 +0100
Message-Id: <DND4UH9CTGQ7.2D2OXLOYJCI9O@kernel.org>
Subject: Re: [PATCH v2] drm/nouveau/therm: mask the update bit when reading
 back the fan PWM duty
Cc: "Lyude Paul" <lyude@redhat.com>, "Martin Roukala"
 <martin.roukala@mupuf.org>, <dri-devel@lists.freedesktop.org>,
 <nouveau@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
To: "Alex" <xnderv@yandex.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261029130012.21738-1-xnderv@yandex.com>
In-Reply-To: <20261029130012.21738-1-xnderv@yandex.com>

On Thu Oct 29, 2026 at 2:00 PM CET, Alex wrote:
> Fixes: cb9fa62671ac ("drm/nv50/pm: add support for pwm fan control")
> Fixes: bc79202f4c8f ("nvd0/therm: implement more appropriate pwm fan cont=
rol functions")

<snip>

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c b/drivers/=
gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
> index 684aff7..f56e763 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
> @@ -74,7 +74,11 @@ gf119_fan_pwm_get(struct nvkm_therm *therm, int line, =
u32 *divs, u32 *duty)
>  	else if (indx < 2) {
>  		if (nvkm_rd32(device, 0x00d610 + (line * 0x04)) & 0x00000040) {
>  			*divs =3D nvkm_rd32(device, 0x00e114 + (indx * 8));
> -			*duty =3D nvkm_rd32(device, 0x00e118 + (indx * 8));
> +			/*
> +			 * Bit 31 is the update trigger set by pwm_set();
> +			 * it can still read back as set after a write.
> +			 */
> +			*duty =3D nvkm_rd32(device, 0x00e118 + (indx * 8)) & 0x7fffffff;
>  			return 0;
>  		}
>  	} else if (indx =3D=3D 2) {
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c b/drivers/g=
pu/drm/nouveau/nvkm/subdev/therm/nv50.c
> index 9cf16a7..9272256 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
> @@ -72,7 +72,11 @@ nv50_fan_pwm_get(struct nvkm_therm *therm, int line, u=
32 *divs, u32 *duty)
> =20
>  	if (nvkm_rd32(device, ctrl) & (1 << line)) {
>  		*divs =3D nvkm_rd32(device, 0x00e114 + (id * 8));
> -		*duty =3D nvkm_rd32(device, 0x00e118 + (id * 8));
> +		/*
> +		 * Bit 31 is the update trigger set by pwm_set();
> +		 * it can still read back as set after a write.
> +		 */
> +		*duty =3D nvkm_rd32(device, 0x00e118 + (id * 8)) & 0x7fffffff;
>  		return 0;
>  	}

Those should be two separate patches, can you please split this one up and
resend?

Thanks,
Danilo
