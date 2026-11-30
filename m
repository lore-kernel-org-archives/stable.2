Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058551;
	b=f3DihzMYQ5CvsrDtS+0wdQ+CInPN5yQijpk5SS5htauTuXO+yjvTfVFS0MMqWH1zKXwe
	 9mNhNXzy6Cs14jLuciVA5qiM6VBitnWDsUI9Ah19hdFdmNQDTYcrpS/RvdVKMcMH/An94
	 n2iYcVWTDv2/gUrJTseAe/ROSR4sSsfmVRz0IQG4glP9iIqnw97nt/ONlT07xvAqOf0Qd
	 kokCJ30VFXtKY6/NZtZeKrb4YJTWLBgfwG70GvgIJrSJqZQ7b13QamMpEywXUwLrMBvaK
	 MAUD0bHaFijGiKlHlruYSUNdgjLnGHOxgKU2LGLYeIGtXwk2AnUkdGT6I/IyVgpASPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
	b=ivzauv4EAKWPtJMwr0W7+c4ZwmBg7obATKzoE8ke3z6U8I0hf2TG1w6Xutr9OKKYMRkZ
	 jNZpVpLx6YIry5JRa9sMK+5ZrQdIJyPJu2JFjmMGtld/d9l424aLHOzEBRXEWyINGPJ5w
	 IL96qWPISvEU2OjkwYSXHA3oITm8gu2Fdo3Xg8J0cxxW4imwtDxPCLD98r2L7P497Uj9b
	 dxaLGHH5KvPCY+jAgFaf9LftOc2yxhEyEM2m1GI9B9DByAJ6nT+niDNaL2nH6ReDrOcWw
	 wkOUrzaIyIrnljhsmw0jlkwt7GrXCyPZKoEO38lNcDfBSHgD3qbW3D70/7Ru/G485Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=petrkr.net;
	spf=pass smtp.mailfrom=petrkr.net;
	dkim=pass header.d=petrkr-net.20260707.gappssmtp.com header.i=@petrkr-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tJB9vcIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7DD606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7DD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=petrkr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=petrkr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=petrkr-net.20260707.gappssmtp.com header.i=@petrkr-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tJB9vcIB
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso89746661fa.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:09:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058548; cv=none;
        d=google.com; s=arc-20260327;
        b=ne9eK9gGO/0nDZtkEYbVTS3mz+S9tz2n05RgWfyvwGAuVIfx3+kTdEwR25ePlwqG98
         EYLF3dLl/UGbroltaA6eYbxjVt3mkw6OU1AT/OFnWSETJB8QCjiW95ncICNBzg1ivJ+j
         WLYxQuI/87kxoiisqI1FX/FV9w+7dv3BFRaQZnpU+U0exhQxanAy8vTiz32Q3hDJua0r
         MfN9sIbUJyHSNLdo6fc/dcm5gMZa+D2ELtK1e6UltvJC3WknwjzHiUMWT9BDhnd/RjHF
         nva+NXD0e2kRCfV9NaQT82FLNOistzrscEv+HSo95TOGCBMTtvkxvGt+6DSASftOzo4f
         U4hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
        fh=pt/NvUxNG5xg+gHTcvyfK/v9msNyMdL7axYCnVfRn3s=;
        b=p5HBi2lO+DirECLSwn0vbLyq1BogtqIe1gU084xlUW3xOF7f3swdB6o0hoUpse394s
         VUHrkRFzeo3NF91KSwPmo4OwGsZzP5PfexDyZPzE5uiYGsrDP2qdrhqm/X6rml01sB4f
         ieDKzAP8AQPgOAkdRc9aCdeezbWi3zF4aFLhTD50LVaFf/rPUY0SsvpHJGSVcMDk3jnL
         zxDUKTyTlkZdjQnwbxvpmx9Zs7KpjfsGIaQHLZqQIumody0U4GYhCkVORScztnyxx56L
         0rp+mIAKA1qm6aOZv994ZOPjW2nmjGKnFlFiZUyJhBOj0WogoJz+IiSgpzPqTYl6dkNe
         Dv2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=petrkr-net.20260707.gappssmtp.com; s=20260707; t=1796058548; x=1796663348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
        b=tJB9vcIBhkmMoJNiW3grKqNhWdabZMHw8auPQVqmHuFadagxrdTeKvGJuoZjXBhdwh
         2hSS+MPJBcRLOi7SGlOaJl3JsW7LSPV2rzQQw2qTeJXtlSFJik0KWAY3WC4wZjVJTU52
         E/jX7Adf4bno1vKJjIHHqe59zmPdtnl4n7Xc5m5tTxoi4SBouA6ke9s9WmIV+WCDH+na
         dc0FEc3PjxSfGGuVXqxjIX6RJh9uFCAwaob+2ka2UEeaf0QVskLuGZLNml2QTOt6hYrY
         4VqXN6bxGGFw/0pCPajQFAwGc/r8p+7qF6+d7EVcFKG/SyOt7/vJEinnau1X6RTapa7x
         0PSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058548; x=1796663348;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
        b=JliJjc2BJgLaYg0tKrWflccXh5a5uw4c9ajh9CzpuzWEMNRSEWXJR3Wsuj1AoefDJ2
         71PUUeYyfJDCUMRtVuAS2t3GfR5hvsmQmvpWc6y4z1rtyf6/4Vz4/nUa6slOOXfPNE3s
         o6drWkA9uxLj6ElDqZYDuZm+lgorah5g+S2Ptg7130+JkeeTiXrCUSMlROIPgs169wTu
         cx67ir6330lMPfQ8RgPZBxfN4aIgLyG+AXENlAa0SLQM8OzFuQSOD97KWbhApEk3Yppr
         nxu9tAALBQTIivsRUXZE97rIhAgnJnyAJf9QvvcVQblUizf1MkN2e8QsvWY0AxnJI8/F
         PrDA==
X-Forwarded-Encrypted: i=1; AL+hErEnlgGBByLimSemiCxkHE05sNNl7xlFB5iHMW+jJS2XGyoZKctDPwlnSSRu/e8agSfQE+Jm194=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kk9ifC0YgkgcUkpQHCVoyt0Vq6575ql2916HysFF/IMNsa0e3
	Gu0lokLyHwp8BMOXUP1tJ5aHopiijheeHYLyuI7/WB8VCwkjWkvNXeVADWfmC5dAqcUgX8xq38B
	ZoSufvv6wKdruYLa5+0P6eFlKjCmn8ZmiC7GJc6ytnQ==
X-Gm-Gg: AZFdTZcvWfyv1Z2BXYpJxZSTC72tIulSEctes6VigYoKq++3Rnpi0XslxtPVPmyWich
	htubMp0KY+Gvz6MEUkHQiNNqcrNxRqWBL61Xywg08XVUc/EF4Wi3+fbiCcoGs+gD9SsrmjAIw0O
	rvwfV0B9To/al2zopKSxn4doUgsnxB7JuOSzfVT+PyokfP4Dfrykfh3nQvsCcP7rtPhd8rvQhvJ
	pmHJjNaDd0mQl+fSlF89Dw69wPs289S1VpcwIaiqjZerMTYXyzVw3Xm5ZWwIu5nuB4sZrP5mPYT
	oSLYYE1QUIUJBzDIcOxBjOgIKZpsS6DM6h9wlDHDWxfZdkMyM3GSg2gSLp39YZLctJ0H6dKDT67
	45nKYxlkNLA1hIbEpeGMY+PZJSLUZ1k3CjoQDrFmnyP6MgXg9HJZwqJGIyzOYMnhbRy7HHvoKqS
	lsDaIz0Ng40ubqTsrQEFRYI6o0axYE1wdXAhmHTshqJmnYxzGZ7AbdkQ+HyfGd7FjNSs2bDeoae
	73XLgfYvNPuPfU=
X-Received: by 2002:a2e:bcc3:0:b0:3ac:f164:4449 with SMTP id
 38308e7fff4ca-3ae7fa96e1emr113008371fa.29.1796058548211; Mon, 30 Nov 2026
 09:09:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-imx415-vblank-fix-v1-1-0878e9928fd6@petrkr.net> <5edd0889-401f-4ce8-935e-582f269e9d3a@collabora.com>
In-Reply-To: <5edd0889-401f-4ce8-935e-582f269e9d3a@collabora.com>
From: Petr Kracik <petrkr@petrkr.net>
Date: Mon, 30 Nov 2026 18:08:57 +0100
X-Gm-Features: Aa3M54oEGb8-e1zXfoeh7yxUCxndLR07KJVELtsKJtr8QYiSnBvUvcJhhV8NnFE
Message-ID: <CAC+H8Q4Dm8dnxCS3zkVK1pyPBm-oJPQ_M8AuvvSAR=wx5oVetg@mail.gmail.com>
Subject: Re: [PATCH] media: i2c: imx415: Use the new VBLANK value for SHR0
To: Michael Riesch <michael.riesch@collabora.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michael and Sakari

Yes, it seems that patch fixes the same issue in the same way.
Please take it and drop mine.

Sorry for the duplicate, I missed it.

You can add
Tested-By: Petr Krac=C3=ADk <petrkr@petrkr.net>

Tested on a SigmaStar SSC338Q board (IMX415, 4 lanes, 891 Mbps)

Regards.

po 30. 11. 2026 v 9:29 odes=C3=ADlatel Michael Riesch
<michael.riesch@collabora.com> napsal:
>
> Hi Petr,
>
> On 11/28/26 01:31, Petr Krac=C3=ADk via B4 Relay wrote:
> > From: Petr Krac=C3=ADk <petrkr@petrkr.net>
> >
> > When V4L2_CID_VBLANK is set, imx415_s_ctrl() writes the new VMAX and th=
en
> > falls through to the exposure case to program SHR0 =3D VMAX - exposure.
> > The exposure case computes VMAX from sensor->vblank->cur.val, which sti=
ll
> > holds the old value at this point, because the control core updates
> > cur.val only after s_ctrl() has returned. SHR0 is therefore calculated
> > for the previous frame length. If the exposure control is not written
> > afterwards, SHR0 stays wrong and the actual exposure differs from the
> > requested one (for example when the frame rate is changed).
> >
> > Take the VBLANK value from the control being set instead.
>
> This patch:
> https://lore.kernel.org/linux-media/20261018-fix-imx415-vblank-exposure-s=
ync-20261018-v1-1-920383f39185@gmail.com/
> was submitted a while ago, can you check whether this fixes your issue?
>
> Best regards,
> Michael
>
> >
> > Fixes: 3bcae55ab96a ("media: i2c: imx415: Add read/write control of VBL=
ANK")
> > Cc: stable@vger.kernel.org
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Petr Krac=C3=ADk <petrkr@petrkr.net>
> > ---
> >  drivers/media/i2c/imx415.c | 9 +++++++--
> >  1 file changed, 7 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/media/i2c/imx415.c b/drivers/media/i2c/imx415.c
> > index 7bb27bdf1446..282dc0c3e021 100644
> > --- a/drivers/media/i2c/imx415.c
> > +++ b/drivers/media/i2c/imx415.c
> > @@ -697,6 +697,7 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >       struct v4l2_subdev_state *state;
> >       u32 exposure_max;
> >       unsigned int vmax;
> > +     unsigned int vblank;
> >       unsigned int flip;
> >       int ret;
> >
> > @@ -715,10 +716,14 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >       if (!pm_runtime_get_if_in_use(sensor->dev))
> >               return 0;
> >
> > +     vblank =3D sensor->vblank->cur.val;
> > +
> >       switch (ctrl->id) {
> >       case V4L2_CID_VBLANK:
> > +             /* cur.val is updated only after s_ctrl returns */
> > +             vblank =3D ctrl->val;
> >               ret =3D cci_write(sensor->regmap, IMX415_VMAX,
> > -                             format->height + ctrl->val, NULL);
> > +                             format->height + vblank, NULL);
> >               if (ret)
> >                       break;
> >               /*
> > @@ -729,7 +734,7 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >               fallthrough;
> >       case V4L2_CID_EXPOSURE:
> >               /* clamp the exposure value to VMAX. */
> > -             vmax =3D format->height + sensor->vblank->cur.val;
> > +             vmax =3D format->height + vblank;
> >               ctrl->val =3D min_t(int, ctrl->val, vmax);
> >               ret =3D cci_write(sensor->regmap, IMX415_SHR0,
> >                               vmax - ctrl->val, NULL);
> >
> > ---
> > base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> > change-id: 20261128-imx415-vblank-fix-32d83a43da46
> >
> > Best regards,
> > --
> > Petr Krac=C3=ADk <petrkr@petrkr.net>
> >
> >
>
