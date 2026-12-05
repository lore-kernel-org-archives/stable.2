Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796431790;
	b=W8/P5JVUJg99fFor9N1pFtSKaVaageWlhjtPQFvE321N29SshyBbkgeuop//kGemXYHE
	 TypkoE85ZCvoapzLUx/Bciyz/gr/PAsi5cmiNmUts3yRLR6iHCsfvSxR75kyZtHOvvWP4
	 PzbebTv3s064LgF0Y92WfKXPGpHYacUZT9+r1R0L8wLBaCBGzgVban0VZ4WRJo0r2aps6
	 PsabIXAWy5Bhljb5rja/ztlWtCO6dWW1L3PlYxf7BLNKCxHcV2z+GceOqBSFUc15JIQcG
	 gDZR0VeyUikY5xibnMMK8i5XzX7LVobXWq9WyX9dm42QHx1DEVLvDe/HdQsVtnvTZAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
	b=yXNl1rvX+Wt7xgqaOgdpoh4khGJ5JGaSxD2in1br5BmIpsL3NTgwvXRuGJnf7L3xHM0P
	 JoTopfW6YCmQpPbiIBmgkNbW+F6iqDa9boCVgi0eeZ+o26Z12H77OxvVrliIeVCUtL6XR
	 1taqk8u+GEUVf5YjFqGFL/59ZRb9WQf8txrpP9iVbYXNNpHsCxqZq3T1AC22FtyfmDEpU
	 LVgzOSOmPSqSDn4DaiY2pSkZx0jxUY1wDB+kAGDYijILCQunA2obixEckpchomc9ZOm1l
	 zkltVnueB0n1wnEkwXXO8ys7764RaJhQeAU4paq7zIvEBo0xM2jaorCSAfTb2OfNaaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1lh9lp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2519606A32C
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 00:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2519606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1lh9lp
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55dc111ae86so11129861cf.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 16:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796431788; cv=none;
        d=google.com; s=arc-20260327;
        b=s19DSHzZ9R1TgsaJSZ/T5CrXWW5S3bw1xeeLPmPiRGp8+e6bQe5N5xi4Lu/jB9CU/3
         IMNWCja3FoC6X8rqsIaoafScTDGymBwyP4WZX8VrzgKpsRwfaty9cbYxMlfCxgbAoefS
         5paLqIw+L3g/x6L7mOXAWjlSE2JLdeEFSrzZVa/P6NQBzQ0Nslz76TZLlaRqY0aDM388
         oZr3FodT/oXR4KB0bBbGl5xMGH3jxxJVcTvlfIp0tzgpIl9jwnubVYLrpVLOvt4e09kQ
         4QvgE8cdsLI8R2JHBjgq1PkYH0z7SFAkd1dhTdtrdFJYM26bb080VkIV9MiLO0/yfxm6
         c8dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        fh=9C3+3XSkBLld6oTWwWWFMHexNM0covlWzrQLarz+rUA=;
        b=ILkpU+Z8GTRk6MtFiRXGujGrb2scegJW7MCkjX97jL6wj4YwWgBaO9NNktVY2o4EBZ
         TLWmochDlYiaNiKC1/tsM9T6z8w5OUxFqLjeEcLq5pdyyy7Ysx8OWVsaXVRgSe1EgNaz
         eVBhWXMgSHbFrndFymb1yE8nqfLw5rroa2BFwguRDtv0ASe/MYfaDgWP0cSf4Kxc89Jy
         50OSn1Ffud/bUrdtIdajH2pEOjBz/0QRSIf3fqt0V9Egt2HwtDKRua4MuX6CvEpAJAvk
         EJlJiELNIQYsM7m9LB1xxlMr1k9mGKTPbS+2GXRncGv9e9XNjnOJNPRjifS0EHS39I/p
         X4Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431788; x=1797036588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        b=bL1lh9lpc3sDvBe0PZLc2m1oNm7Cz+22SoQrOuHApTGFNNWCYSY4Elxn1wPDgKLvIX
         BYIsvHtd4ItuQS8Qn8z4SZ8lQOZaOp6zOeGcxuSZPjjLS9I//kzyE6gCVOSOD6KTBeCS
         Yt4CIw/hrC6FmxsUJq9s1CORqQ6DHvLz8EbtL6uNZ+sjGGy89N5xarXbRPu42I5TxKvW
         xCawez6ltmnvE51UFKP1f+2zsYGKhMAsHnTib7NTmplwBTmaGea7Bvp25JooYJzqT5NM
         FJBGCMHsKAd3u19mEfDQGOaoFZ3PRYZXqAniBFrz78gp2PCPOOyWk1PDznU8ZtJ9HGRc
         Nt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431788; x=1797036588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        b=v25ObQ9LLCQweTRM8LZvR0EQWC3XVUKmUCDOwxEzEMfPbvTRgW9atF12F4yncpgwfC
         G7PJIHoJ6FA22XMuX0pxAUC5rA1SLdjnUn1K8IfeHOrxET9nrBZ3e4wOdGu44VJe6q+S
         Vr3kfjrOxobK0IldpV4LH6uUbGd+qIsBzuLR+UgVDmoFIynTcbU4K5KlEsUVfxxFjgZ/
         +Bm/6Fc4B2yGIHkqIIgTTsWQJD1P6UnUxhx2ITXKmrNLaXS9oDxqVH8AbVuHxOWqpTRZ
         JUZEzza1cFqW2ihNPfeekKvYKNBLJl9jnJeM9XD9wqatJoPhsscdj/1uIUIS2ZgkR46o
         Ha2A==
X-Forwarded-Encrypted: i=1; AL+hErEQbVK/dty2zSSGLVujzK4Zh7VHP7BsRWHpNd/infijehwN8GJFS9xdwBGeJ/HCCzxWtvg8KVk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/o476vPGh5IYEjlB3k1MJc74ubiGQYOYhuSkQQSt1HtiJwy80g
	1AAMq38qffv4ykCgihkOBmkLNfnhk7TPfxbVVABtdLtfS01o4N5hz8WPze3MNaY0O0pYGIcUNzp
	CyvGJ7ovTLxoDNs7+nVy4nCAeAXrYI+M=
X-Gm-Gg: AZFdTZcylq+09FG9O9jkAm9QCSjw6Cb3S72YmmoQ+fHmn9GXACc4477/xiDQYdSn2qa
	uxENjB6M7T59bK/i6ZP+ypvFXlx3IIAyC+Tpl9v0dlfk5LF4hGc06avpH62UaHROlq2hHK5KgUx
	lHTz9+QzAKQ/W/94M3kZUoK3ssQcWijx8PvcyeW0boNfk0GP/Wv8fVnBHN5aG/Q36VDwaAZcurL
	Nw/ChQ2Xa71bkVjvhWXproCKAmkO2oi7fof9/mWR8OCq3p+KqLWE5z66qPKPJggHHvVviSIGpQp
	JiF4u8M8I3noQyOjp8GlvyWmIEO0D0fFiQT0dgYVTLDtiT0P0roHcRpMpzfxuRahb6NIUX4QsUu
	Vcy/S1ClttZLFP1H+dB4b9Z/dXIxEcdAO0OHK92pmKN4zsLLWc/y+Blx0gII1DOomU6Ch8tU401
	fsJo2e
X-Received: by 2002:a05:622a:1a89:b0:55c:ec48:1999 with SMTP id
 d75a77b69052e-55e38d72068mr69258111cf.58.1796431788424; Fri, 04 Dec 2026
 16:49:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204235141.1264368-1-kelvmod@gmail.com> <p0Y8QxcKC-gxVlneR1jKaKMPDog5OPuZQ2r653WspVHIiwH01XYPNyReG_nC-4u7BLxCC85vUf41d-5UMYdBdg==@protonmail.internalid>
 <20261204235141.1264368-2-kelvmod@gmail.com> <2f0f7621-3f38-4836-82a1-1340f59224ec@kernel.org>
In-Reply-To: <2f0f7621-3f38-4836-82a1-1340f59224ec@kernel.org>
From: Kel Modderman <kelvmod@gmail.com>
Date: Sat, 5 Dec 2026 10:49:11 +1000
X-Gm-Features: Aa3M54qI-DN8ht7fdNvMwpK28t9RPYGNRUQ4YsvGPLnRb4-k61_I8mlfDzW3Ugw
Message-ID: <CAFcu4Sbys77t8KmKxTiCcF7ziJ7jHFADAV-uvESJRSnOg5OADA@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: iris: Skip the IOVA reservation when the range
 is already reserved
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Cheers Bryan,

Thank you. I understand your position; and mine is that the upstream
device tree, when configured outside of the manufacturers firmware,
leaves me without a working display for now. I'll try to nudge radxa
on the device tree issue and hope for the best.

Thanks, Kel

On Sat, 5 Dec 2026 at 10:10, Bryan O'Donoghue <bod@kernel.org> wrote:
>
> On 04/12/2026 23:51, Kel Modderman wrote:
> > "iommu-addresses" reserved-memory node, as the firmware device tree of
> > the Radxa Dragon Q6A does.
>
> Not in upstream.
>
> grep iommu-addresses * -r
>
> arch/arm64/boot/dts/exynos/exynos7870-on7xelte.dts:                     i=
ommu-addresses =3D
> <&decon 0x67000000 (1080 * 1920 * 4)>;
> arch/arm64/boot/dts/exynos/exynos7870-a2corelte.dts:                    i=
ommu-addresses =3D
> <&decon 0x67000000 (540 * 960 * 4)>;
> arch/arm64/boot/dts/exynos/exynos7870-j6lte.dts:                        i=
ommu-addresses =3D
> <&decon 0x67000000 (720 * 1480 * 4)>;
> drivers/iommu/of_iommu.c:               maps =3D of_get_property(it.node,
> "iommu-addresses", &size);
>
> #( 12/05/26@12:08 )( deckard@sagittarius-a
> ):~/Development/qualcomm/qlt-kernel@linux-7.4-rc1-ife-v2=E2=9C=97=E2=9C=
=97=E2=9C=97
>     git show HEAD~9
> commit fd568e1139cc43b39fad1108463d1f7681d82ce2 (media-committers/next,
> media-committers/HEAD, bod-media-committers/next, bod-media-committers/HE=
AD)
> Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Date:   Thu Dec 3 21:51:50 2026 +0530
>
>      media: qcom: camss: Add Glymur-specific resources
>
> Fix your downstream DTS
>
> ---
> bod
