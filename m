Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998506;
	b=iQ1+Lew9JKQ3pt05zAaUXg2gyLIMTHLNVa2uejbSBuwGtjR8vYo3zTgxt3xI1ftmR8Z+
	 LsEmp6COOu26eA4PRQBgVhF2K/sJy8jBagynQeN2m9PbHEnBu+uepDzu0yxCxTodRhPny
	 jPsW8npG/BaMmFNveQ9vZGLjD3J5ASxtY+4vyRGAtfIvfGK+P1LGEGssfW14CoMY2J+Jz
	 7wxzKruhPG5FZkEpCM8+eHSLMZqHrzQTd4GSmxIx6G+Upr4hXtS+T0bMkNYy2TrMq46uf
	 AoyTxGXJd+naGPAy4keIz7ljynM+mhelFggTsfuwZoVw5FAtHdL6YGuLHRybmHrEb7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
	b=pbhUP+IiEqtLXXzTjo1UX6xgjUI0YW4byIPx9XkEtxO1S6+BxFLvmFVZ9f7DQWu9m53s
	 M+6/6qqXSm/Xq6Dt0oIzQ27A+YbKapwjIAUeOIojUgD5kjZZTomxPCJTtbQ04ZbUM42EF
	 wj9IW1XSi4jetSAxwDuzhr6ib3gAA/J6MJlT/DMj2aR9BZY38IFs/iOyrxpH5E9eOyzlp
	 iyyzk3ZvUfFPabhx2QK49Yzpt5jA2wbj5ljczIaR8SEFjtEZP7T2rT0yzkBG2X0rdkdls
	 UZpV3kAJPMEVUODHA7vxPpDwirxpkVm3/8v39d1p6q6kX3Hr5teOdh8hBT2xmOXTDXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ITexbnCX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978D6606A330
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978D6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ITexbnCX
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so500248a91.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:15:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998505; cv=none;
        d=google.com; s=arc-20260327;
        b=JiwaDzh5VLV0GRt86M756ukyySaZaZeMDXnP7ubMgzqrd+/fPFJFbIaITNzIjEkJA7
         bl5KD7l1Y05KbXBpqCqSNvIuGWBAPb2+8vnhbcPVsqiNJmgVQJ0lodmzYEtw32PEClyO
         aVpxlrMF2IRUveMX1TW55CjievVSmCWrFfQSOJccAR3xWl0ffTVEPFTfct/BmshswxaU
         K8SxUpsP/4ncKu/1DM1MOmjb9N1DP8Lyqt9GK3DgpMjt0GxnUMeLYxlQxZFfI40O9y0E
         b9UpsbjCQ6IKBB/v6kYu0QOZwiwQNSfIgPsr9fxxiCkBaHBCId5j95SyEEKMQ9pCYnX0
         Xk4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        fh=RbRmZ4ABrJUvHuidLJMu0FJkCwQ0Cl/06X8qHQGfffU=;
        b=BW7F3cujFqR0POaEdtRl2o+p+o1a0YN6z9Y9JBx9JIAd7g5x9MhkMQhJenLTBPrzkT
         P1EhZ12Nqhd1hcFowzY7JzgPwvJnIhEDX3fFD0dtRq7FHhl8jLF3Hq7OACQqAV/aOF6s
         W5p/crfVV5O6nIf7hDJ6CGOijr1l1O+6TZ5Vj73nXafXQepTLC2IjHVHWY4OKW4X9LQd
         ywgeTTJ9Cq1VZSQ4iwWW0x8eEcyBN0QsS0UCne1M98JKFGd57McRx8lxU/QGaB9GzF4N
         Ckef5n2doysGKyXuStfI61LAjUV6y5iD2iwKYtioabvoJdDob0B9m2fz2EVjuLi8adoF
         NH1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796998505; x=1797603305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        b=ITexbnCXJ4QG9j5tlEiFPuMIPOHxd/IFOUpDU/lSoWs7Q+7mt62VjOLNHylRQ2ifbj
         8tWkqtaYkrs7lg7NkOuNa07B9R//yiHD00WR60kidcV9jTFYewWVTyracmOT1KWNIhjP
         K01KAnBI8CyLoN1HK4A0iecgtYscV+0oGFl8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998505; x=1797603305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        b=qIEmfLGY0noiGIQ9xj0wBZ+3EcVwv5H2ahgk7pufcWc3mhB7GCRzDbELXN9gW3jP/h
         sEKNtff9k38pZuue2tmeibXe7GTaVyt74C+EcVR2DAtBetv8ZKNjJf1hOrlz9npkji2Y
         jSUCZN8b/BB+ehD9IUuHsOhw5P8Fe81djZVkuKHP1MOwinoOC4YjjrDV/k0tchB15PsF
         elJYf4JQXNDRmSJ3o5slm8wa//QoN1wpCnURgO+/TrzQ/5oey2Lm30eou84kAf4wsu4J
         09aiq6OtKhisf1Hw65OfgZKEJTQC1HNPfkeB3UaQ8lTIs8YL4QW1MlUhyb5vav2B+M3o
         OCfQ==
X-Forwarded-Encrypted: i=1; AL+hErGhsQEPNAYfx+iZjoDD6gyb7h2mY5Scu1z6bUVc54W83iUZB2sRgsRbmvBtzknZ/Ik77VsIVs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk94XvRh6MPcSygRXqqf3ZxEeOSRpsU6zKbcxPZCQM1d6DsVab
	POkSrIIOqdhVbZ/aeeU4BVUh5H4WFp1lyKYhE8Jmtwh8+35NRez6vPGrsfoVFw9ie23cquIIJ9/
	rPe2NUw5mQcrGn31JpcjgGHkVhnEzRKaePESkIM/V
X-Gm-Gg: AZFdTZe3twxhwSnVbfB9Kp+C/1z8Daj0OlXbt+gZjTXDp0VaH3cOfWG9apLSv0nvHxU
	qNzQtoA+TZfzcbljpW2bViqlOYp/sIG/PCej3+TKAIcEFvXANHV59yDatn7ADpQ3uyFrJq91grz
	ZUG5+CuxcdF/YNudx+TIxtaf+FvpusXUgOcn90AfgVRiOKaeDY1z8xAbz7foDxFKmhHrItTWqpQ
	5twmCD37NwaKker+5QM4WI44wyEM8GgmMsMwgiruVnXMOYoOCf4v9PwM+d0xPczBxiJx1/jCtoI
	Ws9M8m858yZBfQVfta7Z+Hk+tWDYGmup+tD3Qiz6omBPNF9M7A3bcz+YsnYH5yswcSImaV07OL+
	V1aRiBnoZL8fXyNpH6oLUmQbIMn18Znu51nlWGzSCE1V0cMaC0Y/oe9ELoWvPi0X+X25SVdl1iP
	sis5cprNK1jFVg
X-Received: by 2002:a17:90b:4a03:b0:3b5:c654:bd84 with SMTP id
 98e67ed59e1d1-3b8ba803374mr2744891a91.60.1796998504843; Fri, 11 Dec 2026
 06:15:04 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209050231.387-1-luob87709@gmail.com>
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 15:14:53 +0100
X-Gm-Features: Aa3M54pOwBU6xFTNv9NU3RBaYxGqtHvkIrkBVpRxGb5gIKOkgkmXyLtr4aFRKwU
Message-ID: <CAMMMRMdam6yDOi4HOgYZwHg-zD2+De1xPnWtXTpxA2Wq-hpJgw@mail.gmail.com>
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before typec_altmode_vdm()
To: luob87709@gmail.com
Cc: Benson Leung <bleung@chromium.org>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Jameson Thies <jthies@google.com>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, chrome-platform@lists.linux.dev, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:02=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e=
0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>
> Snapshot header, vdo_size, and up to VDO_MAX_OBJECTS VDO words (when
> vdo_data is non-NULL and vdo_size > 1) into a local stack array under
> &data->lock, clear the fields, and unlock &data->lock before calling
> typec_altmode_vdm().
>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Tested-by: Andrei Kuchynski <akuchynski@chromium.org>
Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>

> ---
> Changes in v2:
> - Drop patches 2/3 and 3/3 as partner altmode work teardown is already
>   addressed by an existing in-review patch.
> - Copy VDO payload into a local u32 vdo_data[VDO_MAX_OBJECTS] array
>   (clamped to ARRAY_SIZE(vdo_data)) instead of a single u32, as suggested
>   by Andrei Kuchynski.
> - Drop the unrelated Fixes tag for commit 3b00be26b16a and keep only
>   the Fixes tag for commit dbb3fc0ffa95.
>
>  drivers/platform/chrome/cros_typec_altmode.c | 27 +++++++++++++++-----
>  1 file changed, 21 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index 0d06fb2a7d0b..f94340b643f8 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -41,18 +41,33 @@ static void cros_typec_altmode_work(struct work_struc=
t *work)
>  {
>         struct cros_typec_altmode_data *data =3D
>                 container_of(work, struct cros_typec_altmode_data, work);
> +       u32 header;
> +       u32 vdo_data[VDO_MAX_OBJECTS] =3D { 0 };
> +       u8 vdo_size;
> +       bool has_vdo;
>
>         mutex_lock(&data->lock);
> -
> -       if (typec_altmode_vdm(data->alt, data->header, data->vdo_data,
> -                             data->vdo_size))
> -               dev_err(&data->alt->dev, "VDM 0x%x failed\n", data->heade=
r);
> -
> +       header =3D data->header;
> +       vdo_size =3D data->vdo_size;
> +       has_vdo =3D data->vdo_data && vdo_size > 1;
> +       if (has_vdo) {
> +               size_t nr_vdos =3D min_t(size_t, vdo_size - 1,
> +                                      ARRAY_SIZE(vdo_data));
> +
> +               memcpy(vdo_data, data->vdo_data, nr_vdos * sizeof(u32));
> +               vdo_size =3D nr_vdos + 1;
> +       }
>         data->header =3D 0;
>         data->vdo_data =3D NULL;
>         data->vdo_size =3D 0;
> -
>         mutex_unlock(&data->lock);
> +
> +       if (!header)
> +               return;
> +
> +       if (typec_altmode_vdm(data->alt, header, has_vdo ? vdo_data : NUL=
L,
> +                             vdo_size))
> +               dev_err(&data->alt->dev, "VDM 0x%x failed\n", header);
>  }
>
>  static int cros_typec_altmode_enter(struct typec_altmode *alt, u32 *vdo)
> --
> 2.43.0
>
>
>
