Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797792012;
	b=5DqmUP2dTKISePHO0mmDiiiWnT6YYAjV8R3u5SPR/m0bjHOv5Hl9e6JPFhW8+EYz84E/
	 BAGk7hAC7BE/S7YOg115FLRxy1azVr4unbBqJjZlIJN294BEV90lM8xUv7XmhTAjjJhxl
	 rc+6v7pewVgVBRB4TLrj33YlaNuyr77Ym+/Zm6E35FzUz9xp3jtDF9k2rgO8Iq21ac7+Y
	 O+smpyu8lkaGFgMImd80xpPxzYS8Zoh0um2HB1+AkTCHHjzWq3Fj/CO6388F6f6lt9XTH
	 H6aVcUeZIbsKnPuXcyqlNF9KaFXT0IM6nX8gO0HOXYSCVDNJcrH8hQ0sQLuezPoEIyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
	b=hnu0L/glhjh+AUWZ+4sgl52MDZ6prbG3Z8XjfqPTWZxG9c5/jF1zCD6mfcy9yxRbZOs8
	 UPP1JsrBfUrYyzQ9+7PbNJ4BpyQZ4lxTOxg7sphASmwRvxxHBzBjMf5XzfNvNUesg9LC9
	 cGs6zGStreiG2v7MA+4aNmVwrtXrIkMiXxgZSgxLa2bfv48Vw8MxhZHfNXXpVeKJX48kD
	 xA+wIuz9kTcEngr3O+4+tPIPS81fOJS9xHScFXfJpxWfcCEZJ+RsTnkRwJgCpC2ly7vgC
	 QVn0qB0+P6HW7OdpIpb3gmSkQKF1uTyMfVLvBQIC2+7V3/BxmRCuIIMg/soCCMcE2Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjdzK2FC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9172F606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9172F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjdzK2FC
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f039516555so1187058e0c.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 10:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797792010; cv=none;
        d=google.com; s=arc-20260327;
        b=YpHStD4ccsTqMQ/PR37guPfIQeYpcfcHEhaRMvFT4uiyCo7jFp214McbODB8wlu8dc
         HyTx3sCuXvc2JfiuOfARmBP2ABcK2zrbkz7z8tOMViiOBu9rbWjQHojetq+LK+XfrEjW
         Ez7/QsFTM15MFevbp4geytzw+HVaHRuyQwbQifIJSBYzFjiHB1K2t62/0cinTM6CVYIj
         MAXS12keZHkOCUkc7hfjUI3003X53Oua1vvvTKxJWQ1JfUIej/H/uKRGtuGFMusFWFs+
         L+NJOjPYxZ5rBym1189YeNiAg0T7GF4OGEiMsl3u45HdnCw5TbM/f8wD/crOldeHn7wz
         /nlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        fh=icu9IvxuhsaNWds9cnZJpev2G16BEN2YWzI0NfuTY+8=;
        b=RicbOGiqsV4phhb918JOM73XSSbwPfOA5HbIRdblLVl2t1GmuBuPwm4AQxOEjYEqds
         ocnMuZGQ+pFmXGqPWDmOrLqsl+4SAE+HBQTTbxRZ2vLzs62LSV+8nugb/EPC4Tf83Fht
         gWSdTtT69WpQVX2JKEl+qE8Zfblxb+tkPfLkIinhSC72efbepo2kGE26AVifX7+kLh5T
         Hi0kcjYAYLoMw+G793e3I5kyeeGEKQnlO1VEUPjP0S/S0O7SpCuKkSWzBYA+R9xDEfiK
         WkZs5skeWrlY14QRNeC+OTPfIfAXCUimG/kKm0sH1Ifn+t1dBqivUXuUvtzsG0nZNVow
         jI7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792010; x=1798396810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        b=KjdzK2FCXV6CYnIjZZJ5BlA1pimz43E8GyedqbzAgCoMQdV5pTO3QDFDLbVof8ZqwN
         3M/ztavkGqPCSDpmm9fygRsQ3XPh0dZ/GkrjuAOsM1JQvx9YtMFIrJEixi9Jl+E7DsPV
         WKzncv14Uux/dCkEDWZLO46rhrFOHgVMzWq6mGcBopX5pWmmUaBNfrXKorbovOfcCFY+
         GdPN+gNyFxCCPxEqIL27wWT4onVBfKL7M/Z4C1J7lAQHjqrjx91nxAvMUz1OOnTF8vBk
         HGMT7y8ffyrGWmLjhhaex+kspegi6BsNvKWQOttZIiu8GIc0V07eJY908IX1zosb4s2D
         u4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792010; x=1798396810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        b=MPZuuyCs0o4CLpEeipsnlIpvvaMd8fNXir9QcHq8nV7imRzMLnKfTwSrj8eN1IhVcG
         icacV8mAlSqxUnPSHObgokodFHnRZ+M7LwtLPBA6BeoKWsBv59Q6yqsYLEB7FoL0boDQ
         lyshRpgrG2BTiHFQsZQA/PddWkKC1jN/MuS3zPqKGin2zATcIpptgIlkOU6MlybuDbtx
         GNfABOOr099zuenV1qH5BujOFrKYGXE3gogA7pIG9FJJR1VEwDyGZBMdr7uIl6zImuB6
         eA7+oTEFk6O7lW5ea6Lx+tAmJ452SrLIYpD2tGcgYS7uohBSvIwy0PahzeEnuEtX0fUI
         tp3Q==
X-Forwarded-Encrypted: i=1; AL+hErGoDOlex/Y8rzAd/CwZqoSozKo2+fw6QWIcRs/UvztvZYI+guUtlg1qhbH0Uj00kmYTVXNwPgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uELjM+mwTKlN4W1rieOiO1rykOWiJc7i/DMrxBdm6ubAjoZW03n
	xGHrkzKz1ScuBXmFDxhcpo9WaOjq91stzFd2U51xNCgxmDmp05VKvEoNJREQMzq55aANGJGC84O
	wbD0VF92h9VZ+cj/vm2+t3CEgnlmaEXTOh0BmEiPNPg==
X-Gm-Gg: AZFdTZeP6/YPsWfapCWe+hPtEHe+EGYcKtUKSQLdZXZFUKYjAgHjz4obZsEhc7Hvz02
	T5RdlFdZ0EYXEFUQbMgDHPqQETIcex8+ipOOLWJW0Ib4pNUj6GFX3cRMxrPLdyWjeOZHpB1ES9o
	nLvOOSR5vuWsNH8C5lcB0lhVlWLd/qLF0O8uqYdfV7849FKBtU3NGqS8/bOze5U4pZMR6it5E0/
	frXiJuFwwiIbL/F1z6hVzermpYak9ae7wZssECTwUBH9YVlO9HfZLu2odlIanTIj9eE5KP7yKBU
	bjlQUFS+WOuH71/0OcAvXdaHAhOLZzwCV22hTiHSbCaZBL1/QMmeUx0uF5Us0h+3Yw33buOnIgm
	/Iv0b403kAQOlaB2o/+4tKTy0Ef/LlR5Twgpytm3iMQGeIDwpI3kXg+Pf9iDXsD40Vd893Q5M0F
	L7ewamSoYvOJDzWg==
X-Received: by 2002:a05:6122:2893:b0:5f1:cb48:3f54 with SMTP id
 71dfb90a1353d-5f1d9f08318mr1268736e0c.16.1797792010595; Sun, 20 Dec 2026
 10:40:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com>
In-Reply-To: <20261220064108.9457-1-wujianyue000@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 02:39:33 +0800
X-Gm-Features: Aa3M54pvu4cqoWwEshn7kDkt0Zbswillgtgf-wGcl_Q-rM989vw9nIiVxpLOy5I
Message-ID: <CAMgjq7C+5F+GOk238r8gOpPaUJ_xqSGFYzZsAd058iEvNQd_og@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 2:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.com>=
 wrote:
>
> Attempting to hibernate a system with an active swapfile on a network
> filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> dereference.
>
> Network-backed swapfiles have no underlying block device, so
> claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> kernel, automatic hibernation crashes in find_first_swap() and
> SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> the NFS swapfile precedes a valid block swap device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:find_first_swap+0x64/0x80
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
>
> Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helpers.
> Regular swapfiles on block-backed filesystems remain eligible because
> their sis->bdev is non-NULL.
>
> Verified with an in-kernel loopback NFSv4 swapfile:
> - NFS swapfile only: automatic test_resume returns -ENODEV without oops.
> - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
>   /dev/vda, and automatic test_resume skips the NFS swapfile and complete=
s
>   snapshot write and restore on /dev/vda.
>
> Fixes: 21bd900572f3 ("mm: split swap_type_of")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> ---
>  mm/swapfile.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 697ee88f7010..b3dfe68d81f7 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -2308,7 +2308,7 @@ static int __find_hibernation_swap_type(dev_t devic=
e, sector_t offset)
>         for (type =3D 0; type < nr_swapfiles; type++) {
>                 struct swap_info_struct *sis =3D swap_info[type];
>
> -               if (!(sis->flags & SWP_WRITEOK))
> +               if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
>                         continue;
>
>                 if (device =3D=3D sis->bdev->bd_dev) {
> @@ -2495,7 +2495,7 @@ int find_first_swap(dev_t *device)
>         for (type =3D 0; type < nr_swapfiles; type++) {
>                 struct swap_info_struct *sis =3D swap_info[type];
>
> -               if (!(sis->flags & SWP_WRITEOK))
> +               if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
>                         continue;
>                 *device =3D sis->bdev->bd_dev;
>                 spin_unlock(&swap_lock);
> --
> 2.43.0

Looks good, thanks!

Acked-by: Kairui Song <kasong@tencent.com>
