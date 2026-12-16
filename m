Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438073;
	b=QIFKdaL9xVfQOlqCjo1KiyxB9bFXBHHvKgxGhA4D8e8AHi1YwDZ4B1VtRBbZaNfPhgmI
	 hWcbab5sxZzWFAPSDBLN9efF3Smjh2mNpgciJeHAYvDnlIYoDEiIdO/3CH/k924cclv0p
	 MkTkg6yBjINK0bKtJkoUk+WkG+hFii3Yiw0fs/NrQuB+Yf3G7p0Gp8tg5IOF0qfJa9ODw
	 cKzLQzqxs4cBB3uz2DFv28IkYeO853MiB+PKMlJ2qKX/guHYkw8b0CMPASpbk9BaS7Kfk
	 ZOsFdTTKoG7nOOyZU6aRwvzcsLfUCYpRw4/5mmx8kEQihj4QOoQvwmXvs9vHx+euF8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
	b=e+iKU6Fd5o0CPYx0KEOrz8nGXqPTPXFKSJnguor3ttjARge3UPidbggaGBHba88QsDjc
	 dpqlt6ARNN6n5tZ0bjRxIIqPAawlNNC23caOMSDQptGs7IQXBto+zj6oFpIjE95Y77oeG
	 mhPSbJuIUk1y6ABhIil/eY75eKZ1wgjYsj2CMCeSL9gW8JrriFmjOrvgKn9pncpcSvGgX
	 wvreuB9oAddDHvESyED7/NRgqLDEWJyzA4q91Zfa9HmebRHVZqOFbimHX0gsscrWlZvut
	 snVw46YFp+bKQMbBfLInWy6tHLHt8faKJtH0io097tm6So/xTLsh4Ye5lEoP/TmcbBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="ivB4Z3b/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E26B606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E26B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ivB4Z3b/
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso341655a12.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438071; cv=none;
        d=google.com; s=arc-20260327;
        b=EcLJhz4ES02H/j47RAtoJ76PO1LIWEhP4LVh7f0KMTskH7WGBtNBOM/+5khe96HZXr
         D+AdhIhB2pM595z0XITZ0L1Vj4GvE7NGmzPqA09jImTCWpl2xjHx0L0H4VnkmtDxaTGv
         4aNUPyatDA4oWmSeJxueT7mc37aFd+VK0jylSiRMsoOrVWo2tv7MiIOTQD5CcXE0gBaZ
         Kc+aod2hZYRST/FJkghjmcC+De480OiTb0ljQWSt9VTNyF1DRVBJrMfsQtx8CqThkbOz
         zfAmOaSMO0QAIfAs9DU91BhRLNtMNVOsOJ2RB0KVpDSafW9pCvy7+6qIeGnTPosvmtW4
         JeJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        fh=kPUYIoOHIA1CIS2cAVeaMg6abG1ydAo14N+w9J7rGyI=;
        b=QJ7CJwTZ3X6stJ6+QfdiSfDBTdz3QPvEMoDPFKtSElA3WNbFsImTqdMFPugA5SIM0j
         XKu1kHtFYDPIwdZk9zQqdVEJYhIJ145R2Aid53oD4i33Qmu91mtqOAmZSJ8X/c3n31NM
         mhLkH230f4MZ17QL9gMGu1ja+wZiGfMEff5PEL5PkbSg58w5l3MEdOTyaMQk0CUejD8x
         ghaj4GsGvDO8eW5geOG2w7ZvfrbCFiX6Y9hiBgR2yD6wbZ48FhQ5D/07Cb6/oJklI3xX
         r/gN4BX4y2+U3LWPHvblKo5TLtXW5cYpstRe5jVtqXD9p8N9QKhScgsBWUYoAWWSF4aH
         KjFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438071; x=1798042871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        b=ivB4Z3b/lgmJCuQ6GEiKC2Xtc2/KfyriwnI6zb7KkM9UsndoAGcdSh5sYD3aNTXaLq
         uOilyYZVW1jfUJeFb1AOS7Q0/rVxywrExw++7rJfV/FPTU1aB2LpVXOHwiFcJf1c3U9K
         SEZIOoe5pASlnXt18BBM5M+e9LJl+13WvJxVQinlugDcc/9Vx/nOa+ndnoN0FoL3KfAz
         BMBb6d4pMDs/erhUaOUYov1VnR6ORWLBIfipXq5TC1jBtgjGbEYtdm6xilXX9xJMUxzv
         sOUBvSrXBGpWcQoNZN1yRAx7F4+nhXAy8rveqR5U5h/j+mU5/n5cfmH0JHE4fdNHWu86
         qrIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438071; x=1798042871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IOZ6Kf90xZliisGiHiDl8102GDPQn/E+frMZE6VjxCk=;
        b=EKgC6azUM+8MfdlkT+R9v8ct53KCFxKQ5jce8op432JeIOBWDj2ke83jkW//tyH74y
         J+7geTgmrz1+R9rv1ISqMpue6KUGtgHcrAdzY2M4aqhGmh7Qubb7rm1uhmok1JO/iBKr
         1Y84gI/KYYZ6d12bQgBkEHMj1NaKFv1ssyzXnv9SlxR3SvCy1gLd+b/7dBx6alWhmmpQ
         Rpz2AYUapnaOqaCow7ztSw4xir4yQMjc6bK+v59wx1CnNWvJphg6bGUooPbjvJZ0CkC5
         B7OgBHAef9c13HrNIu+6wefTsPhE5oP/T6dF9kzPm2+Pl2WK62dmBxgjaViTZFWDTGU1
         e/XA==
X-Forwarded-Encrypted: i=1; AL+hErH62uAtBk12kR7k+B1p5Ab+a3vUIcJmHaZAD5G7UaUUVGi+00PSrBv800g3E/hUqqVu+gGmQKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAZGfRk/WiB6qNbBsaZQ/vZHM8JBNUXqC1DbFYrU5fm2FFn8yu
	p0jtQTQdOKgVS+k43rL5Fm4LESsnnvYnxKIzMguazgMoGS7okE+XwFtBOFHGgq0u1bGX+8MhaI1
	uIxVtHgmGUDyZXu5zCpSV5HaBnpFUQgBBgQK5Xd+BRw==
X-Gm-Gg: AZFdTZcEU201DF2QGzbS6QvvvvrrWRIUMPWdPyldzT60RgaVN4vkKWfy3L+Sx8hx1VA
	VPVFnt0DuBAHHIetC/tVr5BpcD2bYfC5GmG65q4bSrmeEuTaQUGR76I3VcyU6+R1/BZ3yDakbjl
	UXNdPc+8PGYCr0uygWU+exhmcg/dSUnQcri5L0ELkgUDZuwXnpbARO1mV7PlUIvb0VTjmWh5gOx
	sNbxlTPdLHTDQxiSJiR3mWrQ9K1hgYe4Hun79ySzchmgUrvK8DWhI698H0a/e3AmLTBlVBApDbe
	Eo8qAvTdh3vEfgMuTggbmezt652G8bfBfiWueyTumiJfNLFaHeQ0yXD5CyFSgKBt6Bw7v7pNaXC
	KTkQ7P2M6wp4d/3ntr2w0pm9wrpPMz7u5JfqUOBF6fec9GQvwEfsEXTxoqpE5KpNeUEDJ6X8PxY
	vgWlNcr6o7LM829ba5KdwniSo0aR39e5YAvfzhLA==
X-Received: by 2002:a05:6402:438b:b0:6c8:2c89:5c1a with SMTP id
 4fb4d7f45d1cf-6ca905b89f9mr329126a12.5.1797438071274; Wed, 16 Dec 2026
 08:21:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org> <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 16 Dec 2026 16:20:58 +0000
X-Gm-Features: Aa3M54otGvCyfw6MJrINRuEwIXfkpyqPlV20bgp6XhSQ44vS4zva9Om88SXKtSs
Message-ID: <CADrjBPoKcYCFZBodi=cf-MM+6YeZOpDONJKXXKgc=0m2PCOUnA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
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
> All S2MPG10 and S2MPG11 regmaps in sec-acpm use REGCACHE_FLAT with
> .num_reg_defaults_raw. This causes two problems:
>
>   * REGCACHE_FLAT does not implement .drop, so when an ACPM write to a
>     non-volatile register fails, regmap cannot invalidate the cached
>     entry and subsequent reads return the failed write's value instead
>     of hardware state.
>   * The common and meter regmaps on both PMICs, as well as the S2MPG11
>     PMIC regmap, have unreadable register gaps left invalid in the cache
>     bitmap by regcache_hw_init(). When debugfs inspects those gaps,
>     regcache_flat_read() warns about a zero-initialized flat cache and
>     returns 0.
>
> Switch all seven s2mpg1x regmap configs to REGCACHE_FLAT_S so failed
> writes drop their cache entry and unpopulated entries return -ENOENT.
> Also drop .num_reg_defaults_raw so cacheable registers are populated
> from hardware on demand instead of triggering eager probe-time ACPM
> reads.
>
> Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
> Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/mfd/sec-acpm.c | 21 +++++++--------------
>  1 file changed, 7 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
> index b62372235a88..dbf0fa7bd2df 100644
> --- a/drivers/mfd/sec-acpm.c
> +++ b/drivers/mfd/sec-acpm.c
> @@ -89,8 +89,7 @@ static const struct regmap_config s2mpg10_regmap_config=
_common =3D {
>         .rd_table =3D &s2mpg10_common_rd_table,
>         .volatile_table =3D &s2mpg10_common_volatile_table,
>         .precious_table =3D &s2mpg10_common_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG10_COMMON_SPD_DEBUG4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_pmic_registers[] =3D {
> @@ -142,8 +141,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_pmic =3D {
>         .rd_table =3D &s2mpg10_pmic_rd_table,
>         .volatile_table =3D &s2mpg10_pmic_volatile_table,
>         .precious_table =3D &s2mpg10_pmic_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG10_PMIC_LDO_SENSE4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_rtc_registers[] =3D {
> @@ -172,8 +170,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_rtc =3D {
>         .max_register =3D S2MPG10_RTC_OSC_CTRL,
>         .rd_table =3D &s2mpg10_rtc_rd_table,
>         .volatile_table =3D &s2mpg10_rtc_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG10_RTC_OSC_CTRL + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg10_meter_registers[] =3D {
> @@ -217,8 +214,7 @@ static const struct regmap_config s2mpg10_regmap_conf=
ig_meter =3D {
>         .wr_table =3D &s2mpg10_meter_wr_table,
>         .rd_table =3D &s2mpg10_meter_rd_table,
>         .volatile_table =3D &s2mpg10_meter_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG10_METER_BUCK_METER_TRIM3 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_common_registers[] =3D {
> @@ -273,8 +269,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_common =3D {
>         .rd_table =3D &s2mpg11_common_rd_table,
>         .volatile_table =3D &s2mpg11_common_volatile_table,
>         .precious_table =3D &s2mpg11_common_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG11_COMMON_SPD_DEBUG4 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_pmic_registers[] =3D {
> @@ -327,8 +322,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_pmic =3D {
>         .rd_table =3D &s2mpg11_pmic_rd_table,
>         .volatile_table =3D &s2mpg11_pmic_volatile_table,
>         .precious_table =3D &s2mpg11_pmic_precious_table,
> -       .num_reg_defaults_raw =3D S2MPG11_PMIC_LDO_SENSE2 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  static const struct regmap_range s2mpg11_meter_registers[] =3D {
> @@ -371,8 +365,7 @@ static const struct regmap_config s2mpg11_regmap_conf=
ig_meter =3D {
>         .wr_table =3D &s2mpg11_meter_wr_table,
>         .rd_table =3D &s2mpg11_meter_rd_table,
>         .volatile_table =3D &s2mpg11_meter_volatile_table,
> -       .num_reg_defaults_raw =3D S2MPG11_METER_LPF_DATA_NTC7_2 + 1,
> -       .cache_type =3D REGCACHE_FLAT,
> +       .cache_type =3D REGCACHE_FLAT_S,
>  };
>
>  struct sec_pmic_acpm_shared_bus_context {
>
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
