Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438004;
	b=qZoK22fmNrhlBK6WWf0Y00G1E/Bg5vDyyZu/Qo5KitvsjPz/BSY/WR3KW4CUqh08ofhJ
	 ksnCPJ+SAqJnwcTYSZNd5UZ9SAMt/rSxZIXcE3hDv0iV9ylFKHe5qptcWI4nMOYn48kei
	 N0GXYxxJ9JlblJ6VkPHJQgPE2GiVZUJ7USdv83M2uCRcM+RVynVfi7bqG+HONPUJX9luP
	 Qbpo0Wd+uko12kJKaphKy/Lcl5pU5gPDQo4d1MDmVfjQnui6Rbe2lg2eDof2q5avkjOXb
	 mXDm06vTxV3tFuE0j3yjKqwi3mJuoiPWBzyGYA3YpA0gvTMz54I7LhjNSFxEIk6TNXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
	b=ITHEw62fzRoMpfFBIlKus7lCBSiLNN4UXmBxp9PfdbhlpxlFJJVLkt5HBjdUhcZYgyPm
	 pc6Y62X/i2wNf/bjsF9bsVGXqVyHf6w8TI4lIgGK2eSXO0YnKHKu/4S4ByoUb4bgZsKhp
	 PIS8kXbzJLj2bUmO0Qq5C1HiNyuHT6CAUVQbzM8YWJiCN8fgL0BSX4atd8BH7ty2MUyf9
	 yh4q7fMc0+UZPBcZJbcpnWjx3MzrAM19CmcUqFA82B8dudiVF5CODZgc6bZp7Dsm/mMnT
	 1UQOUUbtX+KGwGmxAhBpylaEjAmn/hOyRk2m/0akkxUPEPBEcWZQ+8T80+6sPcr/hNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pxgFG99c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85874606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85874606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pxgFG99c
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2519984a12.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438002; cv=none;
        d=google.com; s=arc-20260327;
        b=N5ROhtTGuLxRPifdjS3MidAMLPwqByU1dL3er+cE1JeVWrUzFrBj0T91R9nat9r4fU
         NUdG3ZsEPxmv2CJVgC9T79gkVdLphErYDSHzFDvQZ3eQV122pQovEam8cPzsCto8TQ6T
         tavK9i8dVZhzJUhaWd+kGZxhv6f8xVO7wU9kWysHCmoKGq0gY9DrOMei88jcS8NKo1ug
         4iHQFA53XdLr9uqEmm9UVyTJZwbOKsiOcCxmf+BcVTuMTLr7Bp/3fKUSCe0MCu/lreVc
         +kRZrky/Ie1kdb40nsh5RGBXSC9ZMjE7K0D4gNo4S5EzIuBri5pF38vw+qy3rE9iPTXr
         XZDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        fh=UF7DZSM9mdbs629tSLcQTR/rNiYFPTVvECmAD5GIC5I=;
        b=ezHB3BSkiW6O/RB8Fn5OspEPzK0+xuzhRCjdL9mPy8StVZxpKPsJWXsgGJfn2eCERo
         Kwf4um1PPifcbLleDmv6U/AzWlDWw/z2oHhh/9URZNZhTny53490goua5s6wozVwzd2P
         cmk4gUzL9ReqlMX9k568ZoAy6h565Em52JrDHeLpbcCJrOU22avyGdy00rdc8cqOmFGX
         4MjQ/FHUOF15HlL+OJ2XNLPoYSz0J6NnDaL9lvv43Xh+6jp1x8ae/cJN081B8Uzp+uSs
         WidKkq5cpgO6sygZMEdc+A80f3m+Hhjo0RAxwQsxSIJKgaMIVClCCRX6DQHBh58XVUZT
         /r7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438002; x=1798042802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        b=pxgFG99c4H2KKYoYCL1vOWXPZ4BOROdADWvqnKWbWIQ9Ipg7lRlLWT7X59uVPF3J/N
         NRSYhAp0NXNgazTD5BjxUtoYLrT/9iNaQmCAIjO45Dv8OIk1kCi/YHoaPwF+lqnjqY3i
         pxOgx7kVq0x8omT00+zb677186kEukAaaB1hBMb2DhTHM1gvLNtu++f3w/uW5+1sTWix
         Pm7xfvtJqczfOdXR7AiFpzov7Km0/f/Ioq7RxPSEk+/LkwQCX5/Lihf7ayNH4t/EW9o0
         hmr6Hmpdq9Q4v70XvKYQbBDf7UxIhfs9xlcZl9tIcIrqE1ZnnoVVBaRHwhXCskU1g3DM
         xs0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438002; x=1798042802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pR7F6w8zA0+FGkVvWLmE3cCLzOeqnZ3PvJ7fl0h4Nxg=;
        b=M5h1R+G0cEZKawmcNt/rQ3NtIl7p/V+4sdxblhy1AvAHGjVZCL8/Br/eRXUzd4CY/O
         lv9eIbJefgB8zk6iJ2rm6fMMvX1FCvVLR2b3W6S/hsGHm9ovX7lv4kjzrAuTLrvY9/y4
         yDNjsJR671/5V2JEYI0NYvC06TH+7Hunaz6RZJWBIjN1/khHuI3CEyzKEW/gNhAjt7tT
         b5X7vJyICVdceAw7iSNVb9wBuXR0qaDYn/ATl1C0Wt5ny82koqORlMsbAlwl7dhA6SmA
         2WK/iadvp4Hptvw6jFGyhIj/jFz9M9KMnZRDKNH7PsU/VM7z0Xy05DiPpPmdXMS6b2X9
         vhvA==
X-Forwarded-Encrypted: i=1; AL+hErF0c1irc8UBgaEKUNqF6j9Uw80pWdt4mnIhjSqiAVIcPsGJ36toTBcxVrmELWJm+OlqCutJScU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGStXgQJtBbfuIFUT2AwyMVCJj79RaArNNjiNMSPvq/n8+ivFCN
	9YI87HTSPPb1+hWyzgD+xSfrURBpe93pvI5/XEP8nlb9yd+M6/z7ZJPG7ShNP+SVS42EjWmQeh0
	p5e+t8E/MP9fUM+qVlLa0lQscGvNHuysUCMxk6ed1zg==
X-Gm-Gg: AZFdTZf2etwFTDUAANZ0Qulu4JJ381c/fZdRaa+lEW1qHQUdtnQ1kDrLwIezbLas1Vp
	RGpgqJS3wefugV2n74Cbq1Y+Jb+OexNsDZz+uRGyZ3eEA0ZpMx6KvcIsdzQoJEV/mOuVwdOyR9Q
	nxf1p5i1FjTOcUgW7AWlfI3sbaZz/z3Rnexu1hEGtm/BUdhNrfky7O3cZbbzlN41F91QL3/tmxZ
	k2pF7aJwiesq939Chrewfff09oWBRZDI7ioNGI/R+e//K4WvuoRH0ZU4hGSyNBXaEancz2pfbHW
	GN20wQ1uTtyERQPKZWXdonmwU2nnm6jD7Jj0Bx0woCCSc3XWurDO36Epuxgq5vej6w/gbAzzAiG
	RnR2djj4ps7jufrTUCvMIVsh7fg4nNmRp4dRkQppdq8w3AlcGVJ9a9tFvamyC0ZXZWddkyAFrj1
	PqBFpgtTkaU7MGTn70
X-Received: by 2002:a05:6402:60c:b0:6c8:4534:b242 with SMTP id
 4fb4d7f45d1cf-6c931ea9792mr1756258a12.13.1797438001803; Wed, 16 Dec 2026
 08:20:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org> <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 16 Dec 2026 16:19:50 +0000
X-Gm-Features: Aa3M54rXfmMcHNBrFrRk3Bwsj3Gpz3zvkeoDQMbwcC4LF29dYx9xrlIh22hLd_4
Message-ID: <CADrjBPpxdZRgqB4Z_sPUZnEjy9FZB_==y2ZcRL5wc+iWP-h8Cg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 at 14:17, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
> register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
> Setting one of them makes the PMIC transfer measurement data into the
> readable data registers, and the PMIC clears the bit afterwards.
>
> With the register cached, regmap doesn't notice that the PMIC has
> cleared the bit: it skips the write when the bit is set a second time,
> and reads return the stale cached value. Measurement data can therefore
> be latched only once.
>
> Mark METER_CTRL2 as volatile.
>
> Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
> Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
> index dfba9e08e09e..b62372235a88 100644
> --- a/drivers/mfd/sec-acpm.c
> +++ b/drivers/mfd/sec-acpm.c
> @@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_re=
gisters[] =3D {
>         regmap_reg_range(0x40, 0x8a), /* Meter data */
>  };
>
> +static const struct regmap_range s2mpg10_meter_volatile_registers[] =3D =
{
> +       regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits)=
 */
> +       regmap_reg_range(0x40, 0x8a), /* Meter data */
> +};
> +
>  static const struct regmap_access_table s2mpg10_meter_wr_table =3D {
>         .yes_ranges =3D s2mpg10_meter_registers,
>         .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_registers),
> @@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter=
_rd_table =3D {
>  };
>
>  static const struct regmap_access_table s2mpg10_meter_volatile_table =3D=
 {
> -       .yes_ranges =3D s2mpg10_meter_ro_registers,
> -       .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_ro_registers),
> +       .yes_ranges =3D s2mpg10_meter_volatile_registers,
> +       .n_yes_ranges =3D ARRAY_SIZE(s2mpg10_meter_volatile_registers),
>  };
>
>  static const struct regmap_config s2mpg10_regmap_config_meter =3D {
> @@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_re=
gisters[] =3D {
>         regmap_reg_range(0x40, 0x9c), /* Meter data */
>  };
>
> +static const struct regmap_range s2mpg11_meter_volatile_registers[] =3D =
{
> +       regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits)=
 */
> +       regmap_reg_range(0x40, 0x9c), /* Meter data */
> +};
> +
>  static const struct regmap_access_table s2mpg11_meter_wr_table =3D {
>         .yes_ranges =3D s2mpg11_meter_registers,
>         .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_registers),
> @@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter=
_rd_table =3D {
>  };
>
>  static const struct regmap_access_table s2mpg11_meter_volatile_table =3D=
 {
> -       .yes_ranges =3D s2mpg11_meter_ro_registers,
> -       .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_ro_registers),
> +       .yes_ranges =3D s2mpg11_meter_volatile_registers,
> +       .n_yes_ranges =3D ARRAY_SIZE(s2mpg11_meter_volatile_registers),
>  };
>
>  static const struct regmap_config s2mpg11_regmap_config_meter =3D {
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
