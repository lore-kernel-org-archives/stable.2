Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938017;
	b=zoWUxCzkTxE1+v+CfGgm9z3e9Bp+7ByJsWeJsG9aGZiyPEYulL06dd3Z9G8ZLRlOSbLG
	 a7E5OEPGWGROVsPwXKxf/stmh5Lg/lgwFyAnHWHTAuDkRxG670RTbd6qmEYzK8jgJzQK/
	 iX4foeG4b+4FZ1E2++xb2lMnyMYs5UUOOwiUivWcQhgarMcyqUfvf16wnnEJKnr7Pxht1
	 oscRerENRps1fETspiv5QKARbFdbvKx5K5MTeT+kF9O47v/4gA1rTVQoJAIntyKmlmlUt
	 qQcz7WgowRp9Ank2tJsMRlkShXdmjIMk9AuOkax+18YuU5/6VuDVol8iEmgEnyESe6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938017;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zB1fASVN7KTQIL0UkzJlcPLnO7cwXkaRptR3r2dwYDw=;
	b=GOd1HDPDWBN6XXHUDbYULpl6ti+fgaPc0b/hIpVYNA244wH3ARrtVlng8QbGgUmae39M
	 VkKf4AjgtkSnSpoT4LgiAvicOxj+YgH/VTmpFq21TBg1icyUmsTA4YET/1DxB+R+hyNy0
	 F6NaLFIyYyJPCKGSeglbfAs3uOUusWPO7fqRH8+2MgjaxCW31WQ0dTyS1Pa9ks3mm/J5K
	 TXuphPEnVpg4UoBBiy54Sn9dwCe9xAYEXeCXnd67gvmkNNXnYK/bOj2tVGnQMWSkli0SH
	 k+WaHGYZv8ccTVlvCpdV/6eOnMGVvCwVY3VcBEutOmUcN+Tly4Dcfpesm1YPG03iWzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvOrvNL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C8E606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvOrvNL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B5C1F00A10
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938017;
	bh=zB1fASVN7KTQIL0UkzJlcPLnO7cwXkaRptR3r2dwYDw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dvOrvNL3kWbz+quHoofNB/T9fD//e/ocKKtcvvox5ck2bFfv6dNV73na4+pausEzu
	 Clarkb1p6ZAGv2gOZiemUKOnY5fGxhDGotnO+uxNheHwuMOJ9ALLMkDDuVnUJTE4jC
	 jcz4IFNNUMN4k1hHKJ8rmcSNxfl0x4JsCO3EH12tS0a2Btlref8F8+4VLVYiwmeIJW
	 jX/SWBJlFbo4frVfm69QubyUAj4miZXmZW+jLhlGGAJgQjajh2VwAnDBcB3GdIjn0J
	 RSwOJb9A+9UeYhe2RDLeperVJW6QlkJCUrdo6ED+udfRu25Nu3oFRUbLSN5QfbsH+i
	 PtHQLmD9e7ldw==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso118371e87.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:26:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF23/GqeJ9HhDdVcRgy14NGa/kakeLR/kAS/r0k4KHPcGwkOx1HLuO4dl9R8t2Sku4q/LRaKVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIoT7D4dyFXQl6+W3sMqDygptMKHs2yk+EVZ2lgqYO90MmaSTL
	ls1YLln+bw84L+W0Lb2dQbtb1KkVHmz/LOS2qISq3TJ4XbF6y+A1Y6OSAFGumGI4JMV0auSYnmD
	V07qm5WbRE8l4d146di3T9xglMj16lHQ=
X-Received: by 2002:a05:6512:118c:b0:5c3:9b76:e3b3 with SMTP id
 2adb3069b0e04-5c5055a4c1fmr95101e87.67.1796938016045; Thu, 10 Dec 2026
 13:26:56 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-6-lee@kernel.org>
In-Reply-To: <20261208143729.732005-6-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:26:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
X-Gm-Features: Aa3M54qlL6rOD8BPH5ZsmJ3IYGRjqXlpOmBGA97pAa8MG2DtOMke_6Mxq0nAEQM
Message-ID: <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set fastpath
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

thanks for your patch!

On Tue, Dec 8, 2026 at 3:38=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> gpiod_set_array_value_complex() passes the caller's value_bitmap
> directly to gpiochip_set_multiple() whenever array_size <=3D
> array_info->size.  When the GPIO chip spans more unsigned long words
> than value_bitmap (BITS_TO_LONGS(gdev->ngpio) >
> BITS_TO_LONGS(array_size)), drivers operating across gc->ngpio bits
> read past the end of value_bitmap.
>
> Require BITS_TO_LONGS(array_info->gdev->ngpio) <=3D
> BITS_TO_LONGS(array_size) before taking the fastpath, mirroring the
> corresponding check in the get fastpath.
>
> Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set =
array")
> Closes: https://sashiko.dev/#/bug/linux-9966f9bb-49bb-49d3-b955-762062db0=
725
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
(...)


>         if (array_info && array_info->desc =3D=3D desc_array &&
>             array_size <=3D array_info->size &&
> -           (void *)array_info =3D=3D desc_array + array_info->size) {
> +           (void *)array_info =3D=3D desc_array + array_info->size &&
> +           BITS_TO_LONGS(array_info->gdev->ngpio) <=3D BITS_TO_LONGS(arr=
ay_size)) {
>                 if (!can_sleep)
>                         WARN_ON(array_info->gdev->can_sleep);

This expression gives me the creeps, I would actually create a static
helper that
sift through the negative conditions (reversed from the positive
conditions above) like this:

bool array_info_valid(array_info)
{
    if (!array_info)
       return false;
    if (array_info->desc !=3D desc_array)
        return false;
    if (array_size > array_info->size)
        return false;
    if ((void *)array_info !=3D desc_array + array_info->size)
        return false;
    if (BITS_TO_LONGS(array_info->gdev->ngpio) > BITS_TO_LONGS(array_size))
        return false;

    return true;
}

Then the code above becomes:

if (array_info_valid(array_info)) {
    if (!can_sleep)...

You get the picture.

Something tells me this is easier to read and maintain.

Could you fix it like this?

Yours,
Linus Walleij
