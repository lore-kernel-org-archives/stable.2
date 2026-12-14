Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797223693;
	b=uNeNmIWYK23Njzi/gGt/0GQDlyXIMsCqGLAQsjISlaJQKwPDzHOpA+OmTH6d2wwBqKC7
	 D+qoF+tKa/tRsnO3KpTOHtn/3i361+vN4wJYhjDUJU0xMuJrLk7AtTsU3eHMtXtCHiJM0
	 FkO178X/6OMDKNCDiUSJn/QhXofIX6q5kMfDvjow0bZAbIHmO0p02juLGJ+Z3XSmxCWsJ
	 calLK8coUwga+3yXEiUMWHhCDO9lxZKwVc4JN7DKXEW5wvO0qI7KHoUrwlICWQ27tN9C0
	 ckcORengtdP/YL/PHBlC7ystTFJuXw3bT+rw2u9AiEX3181DD4luGoPS/Wd1PmUyPOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223693;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=tvTWFtxCn79hWh9T4i4gHW3WYHTJlFs0n7Ab/gJVe7Y=;
	b=grrZfA8HuJnHSRckKajPe2gV0M1tXRS/DbNo9S/8TfheykNDAlLGPrDR6IdpoX3cz4gL
	 J+UiSYBJHTeo+eRSNnsGOZ8zoWKIimv37Ks2vMliEZkQZj9FGHO4HkcTk2O8XcaDCW/CE
	 ipnM7Q0g5ewVOpWuDJ1sxBqIwzeUxY6TF6yDBo1qOv3dRiJRHX317EUmdVK7YlAJkupDp
	 FIVKirSbmWPrMuj0VemA4pwG9tc/0rB55FyRZUggcznYGWNqufrwn59O/QaFAsXsKoKVV
	 0zw60Rp5MemYWkIWfoqU81bEP7i77Ff/4OCTgM9QvY6MZKQ8Biuxlimf2qu7xWanCdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=W4spIy8x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A6B606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=W4spIy8x
ARC-Seal: i=1; a=rsa-sha256; t=1797223674; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ZLL5UAGYB5NYc6KKH5+SNs4T4l+hwJJwUg6SPBwwh1JnIv1qGfmOlSsrq8Hn8fybxTNbTL3OLpCsJx8+oHTAbx5aNVOdMwJpuIqZaf5HUB39EtOvpZ6L5s06kYJVyVm5kUij037vJoGdqOAIX8eT61XpQ3imiSrfO7Hb0cNxC/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797223674; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=tvTWFtxCn79hWh9T4i4gHW3WYHTJlFs0n7Ab/gJVe7Y=; 
	b=UHTPAnaVlfcDOM9qqpgPwKVXppn/NKHLzZ6cz2WG7CVZRq9DvHY8nMN5+JifyNjbLFF8FmZpw9umiT+Y1QPNVFuuxoRSuLxCKDIze4KLsmIQOYzUT4xWA96DP3Gls14/jaK0mejtiXpGabLtJmGkDyIpPZFSTfXbg36UutiRsCM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=W4spIy8xipSxG+fRO6u7xjgrWSW/2pzNU8QPlg1gTuloV20O0ivx8GYqJ8L846IG5j+RV4T5S+8J98cOGgBcLKhL7PNHMx98Vci3n3e6bg+uojdSmkrdvYBbfDKLOhQMbw4liERqp+AMzygvIzLcRgI9cbNa/NgzSYtN0U3lYfE=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=tvTWFtxCn79hWh9T4i4gHW3WYHTJlFs0n7Ab/gJVe7Y=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797223671748864.6838654391232;
	Sun, 13 Dec 2026 20:47:51 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id C516EDBA308; Mon, 14 Dec 2026 05:47:47 +0100 (CET)
Date: Mon, 14 Dec 2026 05:47:47 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: lee@kernel.org, linux-rockchip@lists.infradead.org, ejona86@gmail.com, 
	mfd@lists.linux.dev, linux-arm-kernel@lists.infradead.org, sallysocial-int@yahoo.com, 
	diederik@cknow-tech.com, stable@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] mfd: rk8xx: Move the poweroff handler before
 efi_power_off
Message-ID: <ax90yyw13bwP3Zh8@saturn>
References: <20261213190240.3476278-1-heiko@sntech.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="kwaybigy4ojkbvcq"
Content-Disposition: inline
In-Reply-To: <20261213190240.3476278-1-heiko@sntech.de>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.213.25
X-ZohoMailClient: External


--kwaybigy4ojkbvcq
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] mfd: rk8xx: Move the poweroff handler before
 efi_power_off
MIME-Version: 1.0

Hi,

On Sun, Dec 13, 2026 at 08:02:40PM +0100, Heiko Stuebner wrote:
> The RK8xx PMICs are specific to Rockchip platform designs and Rockchip
> platforms released so far do not provide firmware-based poweroff
> functionality in trusted-firmware-a or any other firmware-parts.
>=20
> On ARM64 platforms the EFI driver will always register its power-off
> handler if firmware simply reports that efi_runtime_services are
> available. Having basic EFI support i.e. from U-Boot helps of course
> for things like booting generic images.
>=20
> So with the current status, if EFI is enabled in U-Boot, efi_power_off
> will run before the rk8xx-based power-off, preventing actual power-off
> and instead the system will just spin in the final empty psci_power_off
> call to TF-A.
>=20
> In commit d40908f2621e ("efi: Fix efi_power_off() not being run before
> acpi_power_off() when necessary") the EFI firmware-driver already solved
> a similar problem with acpi-power-off and simply set the EFI poweroff
> handler to SYS_OFF_PRIO_FIRMWARE + 1 .
>=20
> So while not the most classy solution, use the same mechanism to move
> in front of efi_power_off, by setting the rk8xx priority to
> SYS_OFF_PRIO_FIRMWARE + 2 .
>=20
> The rk8xx poweroff handler is conditional on the system-power-controller
> property and if set we can be very certain that "we" are supposed to be
> in control of the system power-off.
>=20
> If future firmware variants want to do power-off-handling themself, we
> should simply expect that the devicetree handed to the kernel does not
> contain the system-power-controller property.
>=20
> Fixes: 128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic pha=
se")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Closes: https://lore.kernel.org/regressions/065715c1d0a40709680e50b84bb62=
803a34da4fb.camel@yahoo.com/
> Signed-off-by: Heiko Stuebner <heiko@sntech.de>
> ---

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  drivers/mfd/rk8xx-core.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
> index 058cd4ed671a..5c2af8ddf97b 100644
> --- a/drivers/mfd/rk8xx-core.c
> +++ b/drivers/mfd/rk8xx-core.c
> @@ -875,7 +875,7 @@ int rk8xx_probe(struct device *dev, int variant, unsi=
gned int irq, struct regmap
>  	if (device_property_read_bool(dev, "system-power-controller") ||
>  	    device_property_read_bool(dev, "rockchip,system-power-controller"))=
 {
>  		ret =3D devm_register_sys_off_handler(dev,
> -				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
> +				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_FIRMWARE + 2,
>  				    &rk808_power_off, rk808);
>  		if (ret)
>  			return dev_err_probe(dev, ret,
> --=20
> 2.53.0
>=20

--kwaybigy4ojkbvcq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsfdO8ACgkQ2O7X88g7
+proDBAAmFQUWA+i11YV6wNKNtNGNap1pQz8e0bENcMrsLljrBaZzCYceM3dlkvA
zdCSo3zQReZ4xNJjObzWXd6Zes5WZeApQMEXgVrfD+064REkDxqzoSUkg9fW3sNn
WfUbK/0MPanmb7mCEA6PUGR2vMfQcxHUdK73RxJKTJBTghgjYlmUp9q/WQa1NwTJ
DH7beH4g6sU2kMJlptbWO+FZaQ1zVqreetvjA8u4tbXD5KtD+enTlHSiVtJ1Tf3V
fVgWk1H1BqXPA9+kBdvBJj4CEdkDLF00HLFOiefJ5nzzXQn0WOzAFnOJNjBR7tyK
2mdxMk3VmcASiAm2JiJsLFcx02zyBSXwjIiPwUQ+116uWYKlYJPsiitVVEWNxiRh
8l8kSaQXIRxj/szgSg9UuetAyrCZ8tVTvB5qncPPXX+tvAsHTKvRBoymjAwLCGNk
Sbl7iPbvCbaHW6rFt4xV6pDFwQ3G9UuBLlu/SaiX4TIW/zLLRTs+D07tiOCE7ugA
dBlZFCAty3ix8zRmLl8cq3EoTFL33Woi5rq87w0nm4nbqPdVSHrbjPD516DfeMcz
x6g2y4GKIkQM4QXOHglnkzNRZ46rFOj0xuCHPi6y/d0qxvBmkoYmVezpWuG5zUXj
MuwabHIrQPcUFUc/B6DtwDc+ljqXPHzgKu+TLdftJOaHU0o8IN0=
=LMUY
-----END PGP SIGNATURE-----

--kwaybigy4ojkbvcq--
