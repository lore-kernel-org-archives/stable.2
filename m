Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061353;
	b=YwECkuJs311tVkRQg/OXFrNQRvc/8xoReqet2kVGeHGMhjhLmMwmG1d7vi/gxSXGIZsK
	 sLUMaqo1n++xHfp1ls92vXdIdaM9chE2bWlOhmjResEeX5sBRjF18AcGOqIHjey91G6bl
	 wz1D54E77gRVW/UmySdB1WjoJP4NJpA/GWlIfclhcC9lio/rYYgWfWNGxtAnvUm7Ymwzo
	 fsRpaM7WYkklHXVTmaYtQ/rqfJ9hlEbFL9LsDCPoEWEsdTs2iXVYyuTVWCeipFMObNzMu
	 kpj4ka/kRSOgQJTOoUpenrwfXtfcRhc6udgjNNE+F+Wu9XZbQkeVxqQ2orONFlpWtNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061353;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rMVh3ydnRZxFp+3ys5ih+6bJU2Lc6vbvH2chYld4P98=;
	b=pEuL3xAdib4SrotRyaIlp4SzJnDNu48Mo/6YUxCzOmzIn6l4zXIZs/Cg7byMhZ4JJwrV
	 6eteSVC42dcfjy78i4rOPoNLoFkvyWQhOyvnGIBp1KWkS9VieKArUe1iRo/hRuHd5/FIe
	 ZPZP1wi356D5DWEmAc33iwGA2kyX5iIrZBKCGilvwIjcwVyJw4SrwvVhyebrvIQ87bNrA
	 VKhxMzEyIrEX8Z0YJbNNzUDlpWKUefrFIKuWgFQltybx22tJfPB0B/cWwGswIpLvbckvY
	 AQBVMmqr2bi+cxM/eEeIO1mcJeWCJ6jL4luhuiBWliflYYTtNNnnueuiICs6ycr8PoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpq43pFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 610BD606A31C;
	Mon, 30 Nov 2026 17:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpq43pFV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 87B491F000C1;
	Mon, 30 Nov 2026 17:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061353;
	bh=rMVh3ydnRZxFp+3ys5ih+6bJU2Lc6vbvH2chYld4P98=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dpq43pFV3kN/xMC2fcDT/cc7dPMC5lUdxrs3NqnhfAPhSXuc0W4jn89z2WsUVoLDu
	 ++yxmqV0ixXtBcGvNajym0prS+I/uRnrpSRJBj1QcqWxj3sM2Fnl8WF8z692rbn2Bs
	 DqYGLQANDg5p0W9XCS4SPX5EvVWw0jqzHIMOHnCM6zMJB1hrTePj4maGdB4syooiZv
	 CaWipFJn131gDHecRt1Ce2ctX2IZJOu0dcSsk9SX7cP71ePwTj0z2h5t/t2fJOgjv3
	 Ne6GRLLeUY5p5m1EQ649PoZZaKMFafalAS6p7hRguCqLB5gZOm8xnkJNERVXTjW0u/
	 51dqAe+P6lgbQ==
Date: Mon, 30 Nov 2026 18:55:50 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Lin Huiyi <xinghui79@qq.com>
Cc: linux-pwm@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] pwm: crc: Avoid division by zero for a disabled PWM
Message-ID: <aw22oHhvjbMeXfW0@monoceros>
References: <tencent_D503EB3A48A6D7621A04B8C6CC398DBC7407@qq.com>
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
	protocol="application/pgp-signature"; boundary="emzlllj2yitzofqs"
Content-Disposition: inline
In-Reply-To: <tencent_D503EB3A48A6D7621A04B8C6CC398DBC7407@qq.com>


--emzlllj2yitzofqs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: crc: Avoid division by zero for a disabled PWM
MIME-Version: 1.0

Hello,

On Tue, Dec 01, 2026 at 12:58:55AM +0800, Lin Huiyi wrote:
> crc_pwm_apply() computes the duty cycle register value by dividing by the
> requested period:
>=20
> 	u64 level =3D state->duty_cycle * PWM_MAX_LEVEL;
>=20
> 	do_div(level, state->period);
>=20
> The PWM core accepts a period of zero for a disabled PWM:
> pwm_state_valid() returns true early in that case, and period_store()
> writes the user supplied value to state.period without further
> validation.  Writing 0 to the period attribute of a disabled PWM
> therefore reaches this code with a zero divisor and crashes the kernel:
>=20
> 	$ echo 0 > /sys/class/pwm/pwmchip0/pwm0/period
> 	divide error: 0000 [#1] SMP
>=20
> Return early for disabled PWMs once the backlight has been switched off.
> The duty cycle and clock divider are irrelevant while the output is off
> and are programmed again when the PWM gets enabled.
>=20
> Fixes: a3f37a104bc4 ("pwm: crc: Add Crystalcove (CRC) PWM driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lin Huiyi <xinghui79@qq.com>
> ---
>  drivers/pwm/pwm-crc.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/pwm/pwm-crc.c b/drivers/pwm/pwm-crc.c
> index 98ee5cdbd0..05f6517443 100644
> --- a/drivers/pwm/pwm-crc.c
> +++ b/drivers/pwm/pwm-crc.c
> @@ -72,6 +72,9 @@ static int crc_pwm_apply(struct pwm_chip *chip, struct =
pwm_device *pwm,
>  		}
>  	}
> =20
> +	if (!state->enabled)
> +		return 0;
> +
>  	if (pwm_get_duty_cycle(pwm) !=3D state->duty_cycle ||
>  	    pwm_get_period(pwm) !=3D state->period) {
>  		u64 level =3D state->duty_cycle * PWM_MAX_LEVEL;

The find is valid, but I'd consider it more natural to do the following
instead:

diff --git a/drivers/pwm/pwm-crc.c b/drivers/pwm/pwm-crc.c
index 98ee5cdbd0ba..19f6cc9e0b81 100644
--- a/drivers/pwm/pwm-crc.c
+++ b/drivers/pwm/pwm-crc.c
@@ -64,12 +64,16 @@ static int crc_pwm_apply(struct pwm_chip *chip, struct =
pwm_device *pwm,
 	if (state->polarity !=3D PWM_POLARITY_NORMAL)
 		return -EINVAL;
=20
-	if (pwm_is_enabled(pwm) && !state->enabled) {
-		err =3D regmap_write(crc_pwm->regmap, BACKLIGHT_EN, 0);
-		if (err) {
-			dev_err(dev, "Error writing BACKLIGHT_EN %d\n", err);
-			return err;
+	if (!state->enabled) {
+		if (pwm_is_enabled(pwm)) {
+			err =3D regmap_write(crc_pwm->regmap, BACKLIGHT_EN, 0);
+			if (err) {
+				dev_err(dev, "Error writing BACKLIGHT_EN %d\n", err);
+				return err;
+			}
 		}
+
+		return 0;
 	}
=20
 	if (pwm_get_duty_cycle(pwm) !=3D state->duty_cycle ||

Given that then state->enabled is always true further down in
crc_pwm_apply(), some simplifications can be done there (with both, your
patch and my alternative).

Best regards
Uwe

--emzlllj2yitzofqs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNuKQACgkQj4D7WH0S
/k78YwgAkOF+xPjsPmAr68CQIcKBY65K/klBnCnq16o0V7QvmS4no2emde/MbiWE
ujqzqbEiLJbWb3D9RHK6gpGLoaqPXZf58SDuqL9qmsmcFVYwYvXbd8psxizZVO7V
kL22GV5KQOVCB2C3ziotB6RgZNShqi9NZD1BYTPrNH/B/RXFQo/6Veia8d29Kraq
SI7ZHrz1NTc5xoSWqOqJovptT4ZqS/T9p6VzF07INckFHqe+QWoiSTvZpZoUfh/m
Czpxlfi5HEaT+Gjy73MNALDONM+Hzcs6y/uyYn+2qA29c183GroIVnfCrqXhehcs
mMl0fVYa8fpWICckpJwzesietiI06A==
=3L8j
-----END PGP SIGNATURE-----

--emzlllj2yitzofqs--
