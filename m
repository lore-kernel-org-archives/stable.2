Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188776;
	b=LntQ+l7jLttfVdU4oYLShCqNjHpPnUEsyo1qvJItyfZ5sN+o2HwUdAL8mXSGLcl+USiz
	 HWPfPKCc33K8Jqpb++5W4XsO1tfP7XqEwwMTF6HLZkYe31Q/rd8y47deF14x1tZ1/FB0r
	 tIf0qlCDvLTXKnaoj4rGUy+wVxRbf46C4+rDkcYKokH968pffTzsNynp21QeCktqwuh0O
	 jHFPJKfRi2ipHfufGFR1Ez3NyGg07cIomt1yy2fgM+cXf4Pr/LqCYiYHuFqHaGHq9QWVF
	 tAhAdoSKIbruXDxTgMhQy8uvs89G0HO4W13avyN1CgP/Nt0GcW3YJEp+0+W05H+yvCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
	b=PPBmxwLWuBQsSAJcLc0B3hm/UO/ngxjKR7JJtYDocPyXop+ZU/jlzDSqOb1Hh4xomdQx
	 GQYNPXYxqCdAdWZRhzxdyaeUwNJE3M3yH61JeJW6ytFLZiuL43zk/EcwjR7Lq9wf3JTyT
	 VNs656+uPWUvMKE2U6N+2zv84Lzhk8wAtzfbJfWH4ZxzkMCjhtcxMjG7J9DhiDfoO96HR
	 kJRwetK/B0rzKWZ/qseHxKz6TTxdSM62ZyUOKetYipcHxxDdbyEoq3bPfrqeptDI1RFk8
	 E9nliRayFBMUMoyKNVYMgxJr6S8I/7Mzf40xlWQxQ+biYqt5TDNdWFiZg0/S3IBJ6Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQ94AzGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0D7606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 19:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQ94AzGY
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso256589866b.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 11:06:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797188774; cv=none;
        d=google.com; s=arc-20260327;
        b=aawhavIYJy873GOnQdchOpU7nIcCdFFlQp4R8rIfq7wq3OgYJV1vfykRhDCFGxrd8z
         5KAgWoBLaOpq5Roke6XAMeEfn7Z9ymL+TObDj9aQNs+cAQIKAjHVM97pDzLP7suUHtEw
         BJJT2VGE8oesfSZHcZevO2Af/wxBa2MDEe5PaHe8ric2LQpHij17v5hUciRb6hKXIq5j
         k2xIMLLmPsRFEli0K+xJZAD4GFyh4d8Ok+RfORaTW1gc1PhHYgrnbRts0dg8THb2m6Jw
         ckTdBzrdvkbj7c14gruDyP13tDCcujzvJRNGRsFHvM1z660f3Al/70z4p2URakGJP+Wi
         sNOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
        fh=MFnGBK+UXfR3hqdqxBRX6LJD7/VPZnXHS/M0L2t+5MQ=;
        b=NF7q5ffRRJq1SChV5fkcGY7+qJLQ7rfBBkItN1yhiOUstEkqVaIJNjuznmLTVQQb6z
         K4CTC31/xeb6inPlCwv/LVWwMT/cOvKN6c8totvM+7Tf2WgszOf4brrl9ELn4lELlyMn
         Jyu1+6XEz9aTRfzMbDZPtLI3u5ktUDwV1llH2Ozh1UxbH4THtO3Uk24QnCSPPgr43AgF
         Ie19A8BXZ83jK6xiwo/SigxREn+Z2zUS6RSPkC5tGMovgWeJh8RgxBnr2tPDGDitPKOU
         jFluCfM2l8kGuZdaqNDb2pr/PfNChsD6L7gmssubraODJ5u9bFj6GJZffDkwKSdr3ubv
         sSuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188774; x=1797793574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
        b=yQ94AzGY/ZxrpXB0bbA9T7RaoicHw8Ztr4UvEU3Gmoi/8q+ASoM3oB4OG6MMxfu3RH
         /BYtomLYA0rbVVttTKbM/0uBJJqM0ht7nq2gll236eC0briLKSKZCYSY0RCtQQo0kHpk
         I6biaskrhEafnBhQTapF90rUq7016EmQEfJ41AvjKqDxPA+yqikZUdiXPYlEI4bnRkai
         6jDppf0xutyX14JivrgVGxKzRd36jVDiuOHI4IbIFfxoPER5KVtQS1ZPD+WczUTu8K1L
         f+Giu8PI3FHBqpkxt9bI8STMvg4snwk7WJGK3FlnPgQBv8NtiYiBd2oh8CsGZNlZjiTR
         ZFpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188774; x=1797793574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
        b=Z+wIOgnoCFBv1Mqvd37evMyNbro4BXvv4+fR8idKyUj5OJWx8vEROSupuPQf3IPhDZ
         bNfF3/uUMy5w5LWq+xaAhFM8vLzQnOmBjq/fcrUJfXo7Y/KKv4mZms55ARK6cucjq205
         b7TdUeF6a+/u3auHkxlF9skFzIAwKMwkvQOY0HrDWXPFJdZ4eDGtA8cXgY9j0/6WnkcF
         56nUTU7dJ6r720UOG3dHJdeTS9bPPmmEG0rT2NTrkI/S1gQJIu21qRjqD/KO2aaZKv1/
         e3n5tgo3uM6xG8IJgxgG4G5zbGU7geyWnCJrt2nZ3/GLG7NvTSztai/T2ukMuXEmWHy0
         B9uA==
X-Forwarded-Encrypted: i=1; AL+hErGyjcOVt4bz7f7OYNUaQyxFjBnm+2tBjnVx4ZQe9fCARTbKIg3ueaskSH+hkWDrfxGGVlB6OXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGjPAyfpBzTyqJWfhcXEYm0akgS14jHD2nXr6RCiRIM13BWf8A
	24S9xSSaHwo73IRo2I2LdlKZUkx/sUs1Xa0Lq7mIEwZYvONaG8mW7/esNwEjWgODU6JkWg1iH7/
	2huqe0jhEnziiU4nY+JTFOiXkjs/YpiM=
X-Gm-Gg: AZFdTZcC/cB8LC3+l7rffV9qoOXdJ6BEp+x5f8VpqhXUBrF8Qv5acvFSHLWcJz6QTh+
	2jcxCbzpngf10SWCZ45kohSGiIerb3jhpv+ht+Btt7Ord6kGCYdsxmIY1ZLKoOJwmzyCCqtyyAQ
	q1R4tgTZdprJqcMZEGQ51BDxSGm+vHtlo92UWzXEuuJVj42vwfUDHucMC2rB1XiVI8qYXNe8dgC
	WdTEyCG5Ar5rKEHsLSiRhCL5NeinpvYx77z3+JPhgcbHrPkQFXWHhMLTUrHrkKj19Byhu8P6LSD
	BwwQCFeadIkvzvq68vu5W55gTUKiUkAlieFLKPvU3RLi3vcz/etLiY3e1DvvTs3zUuH2t6fU2Uf
	mCCFyzBjpsJNFDK0TarrRLmhuxheegk9GtWCF2PIkmzI3ytvzZPZYtdLNP/SFwCFK9QZjGNcGbv
	um9nZLcTSeXjfYwWNeGoC+Rg==
X-Received: by 2002:a17:907:b41e:b0:c50:576f:b3a8 with SMTP id
 a640c23a62f3a-c55f39d6337mr241437166b.48.1797188774119; Sun, 13 Dec 2026
 11:06:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213161447.3225155-1-lee@kernel.org> <20261213161447.3225155-7-lee@kernel.org>
In-Reply-To: <20261213161447.3225155-7-lee@kernel.org>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Mon, 14 Dec 2026 00:06:01 +0500
X-Gm-Features: Aa3M54rPFihCcPMRkO-3AuAEk2-LBKdzX169KMtU_M_0-ONH68IrwMsM6evo9UA
Message-ID: <CADqcGBnGRg4dPT3nKKG0H4vKwKGGj4bUS2WxRLfuGKg0V6WYFg@mail.gmail.com>
Subject: Re: [PATCH v2 06/10] platform/x86: hp-bioscfg: Account for alignment
 padding in hp_get_integer_from_buffer()
To: Lee Jones <lee@kernel.org>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 9:15=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> hp_get_integer_from_buffer() aligns *buffer up to sizeof(int) with
> PTR_ALIGN(), but checks and subtracts only sizeof(int) from
> *buffer_size.  When *buffer is not 4-byte aligned, the skipped padding
> bytes are not accounted for, allowing out-of-bounds reads past the end
> of the ACPI buffer.
>
> Include the alignment padding in both the remaining-size check and the
> *buffer_size subtraction.
>
> Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
> Closes: https://sashiko.dev/#/bug/linux-b411fc99-dc9e-4a5e-a19f-b8833f861=
cca
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>
> v1 =3D> v2:
>  - Rebase onto latest linux-next (no functional change)
>
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platf=
orm/x86/hp/hp-bioscfg/bioscfg.c
> index e6b5489aa5ed..40f00e6159a2 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> @@ -38,15 +38,17 @@ struct kobj_attribute common_display_langcode =3D
>
>  int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_size, u32 *integ=
er)
>  {
> -       int *ptr =3D PTR_ALIGN((int *)*buffer, sizeof(int));
> +       u8 *aligned =3D PTR_ALIGN(*buffer, sizeof(int));
> +       size_t pad =3D aligned - *buffer;
> +       int *ptr =3D (int *)aligned;
>

The padding-aware bounds check addresses the out-of-bounds read.
Suggestion: express the alignment and read width in terms of the
parsed u32 field using sizeof(*integer) and a matching pointer type
rather than int/sizeof(int).
They have the same size on supported architectures, but tying the
calculation to the field type makes the buffer format explicit.
This also addresses the earlier review feedback on this helper.

Muhammad
