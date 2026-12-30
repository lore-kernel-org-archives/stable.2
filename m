Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630218;
	b=NjOTs+qunOM72tT5Yy2URu9afQHfjFF1x/FDFhoxoXv8hwOTAtUB3G/AK4sVrXijRXiW
	 Jy5W59vl07YJeal3L2zEWi8V2vplBdBa6cg0WmU60xuGiWu7CVET7pTCC3sbNCbd30TDC
	 7rU/sYAbwmDWUNhPZWV35ezWhOBxfcfvuUUAg0P0qfTZdJ9swtUFHph4pUSKYy7izRSeB
	 pYfNAJTcoDthL788ngskALMY+qtDEgXrA7u/0DVK9eMOIJ7ioX242xhGrX/SaJJV75NiF
	 UW4sie7hXykQGzHkbR3ICTdugKt/WGei47J67Pz6bdvXv/j1Hm3MfXM9oZYRrShGm3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630218;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=bv95mbGF7ZrpTGyK48/mr6sDICt3JSfVYn2hQKEdRpA=;
	b=m3q6PzW5zqIZf8MXJF3eJZzZEQ272Pxm3+z0UT1QPWJk0b1mD31lgEA7jxgITJ/B1o0o
	 57p9occXk4oLNRXEzw8inX5244UI3nWFJ+s1Et+0W246uFSRK6+WtfLobhvogKRcyfGs3
	 oZRu716k4CXTUPQSagzfeYqNZ7zBDkJhoMtXkH0/tIHMPNGnaA+Gg1Rk8zUEX8GlE7x5z
	 WljZcS8PkLTISAraSyTj/qpM7tbzbqi4rsVp6Yvz/0PmsPtQlnKrFXv+S7rbotUK5rC1/
	 f64sXnwT/Lu0ruDXnZ2CQ/+VKT/z7HDujkJI7GoU4fST8aavLocWvYYrhq3efqICLoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uq74L8hb;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4E3606A31F;
	Wed, 30 Dec 2026 11:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uq74L8hb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798630218; x=1830166218;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=bv95mbGF7ZrpTGyK48/mr6sDICt3JSfVYn2hQKEdRpA=;
  b=Uq74L8hbtsKBQH44RC+c75xj76S1thWAwVb3v7DSDlGk/Xl0uUFzHYSb
   heN7zVBNXDyPLplXn9V20AIQJurQDl7YYWdUQnnGmCZbi7o59cBZ6Jx+D
   rns3LFNVuHoqD1kPlJbb/YAZ30QBTbOnZ4NhcrzE6umStZm2oo/52nfoj
   KMJ7aD/s5zms1x5VNnuQ8fYK6MSs4rqsmLMwXk+wtcVAyLfw3QcHn14Ts
   TKclHqcc4arljnVMXAQxxQVSrbou0JRgo1pX0GuonX7pUlHeXehSo6qRn
   izRPuCeCR8FBEbz0QopLlUxLZl58mtuRTg70w9D8D2o3WTX0fI4At68rd
   g==;
X-CSE-ConnectionGUID: swvA2aV/TqOsPKVRaOSSaw==
X-CSE-MsgGUID: Kw/5zXPDRv6Zcp8rgPyAQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7517309"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7517309"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:30:16 -0800
X-CSE-ConnectionGUID: 8VOj8g75RHCKf0yKGy0soQ==
X-CSE-MsgGUID: kPL+1tkkSqa6AtQ7TmLi/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21190920"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.90])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 03:30:12 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 30 Dec 2026 13:30:09 +0200 (EET)
To: Luo Qiu <luoqiu@kylinsec.com.cn>
cc: Rong Zhang <i@rong.moe>, ikepanhc <ikepanhc@gmail.com>, 
    mpearson-lenovo <mpearson-lenovo@squebb.ca>, 
    "derekjohn.clark" <derekjohn.clark@gmail.com>, hansg <hansg@kernel.org>, 
    platform-driver-x86 <platform-driver-x86@vger.kernel.org>, 
    linux-kernel <linux-kernel@vger.kernel.org>, 
    stable <stable@vger.kernel.org>
Subject: Re: [PATCH v3] platform/x86: ideapad-laptop: Fix DYTC profile
 use-after-free
In-Reply-To: <DNXTXMTEPTB2.2HYVEJLN8PW65@kylinsec.com.cn>
Message-ID: <8d1a62a1-db53-0545-4d6d-cf4f88a76fc0@linux.intel.com>
References: <F06BA9926C942537+20261228023508.182979-1-luoqiu@kylinsec.com.cn> <179856897108.738135.6184790180406564112.b4-review@b4> <DNXTXMTEPTB2.2HYVEJLN8PW65@kylinsec.com.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-780719046-1798630209=:1073"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-780719046-1798630209=:1073
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Wed, 30 Dec 2026, Luo Qiu wrote:

> On Wed Dec 30, 2026 at 2:29 AM CST, Rong Zhang wrote:
> > Hi Luo,
> >
> > Thanks for working on this.
> >
> > On Mon, 28 Dec 2026 10:35:08 +0800, Luo Qiu wrote:
> >> ideapad_dytc_profile_exit() is called from both
> >> ideapad_acpi_remove() and the probe failure path. It destroys
> >> priv->dytc->mutex and frees priv->dytc, but the platform profile
> >> device is registered with devm_platform_profile_register().
> >>=20
> >> Devres cleanup runs after the driver remove callback, so the profile
> >> device remains registered after its drvdata has been freed. A concurre=
nt
> >> read of its profile sysfs attribute then calls into the driver with th=
e
> >> stale pointer:
> >>=20
> >>   BUG: KASAN: slab-use-after-free in dytc_profile_get+0xb1/0xe0 [ideap=
ad_laptop]
> >>=20
> >>   Call Trace:
> >>     dytc_profile_get+0xb1/0xe0 [ideapad_laptop]
> >>     profile_show+0xe4/0x1d0
> >>     dev_attr_show+0x4a/0x90
> >>     sysfs_kf_seq_show+0x29e/0x4a0
> >>=20
> >>   Allocated by task 411:
> >>     ideapad_acpi_add+0xd1f/0x2420 [ideapad_laptop]
> >>=20
> >>   Freed by task 7150:
> >>     kfree+0x1c7/0x500
> >>     ideapad_acpi_remove+0x148/0x3d0 [ideapad_laptop]
> >>     device_release_driver_internal+0x35c/0x560
> >>     unbind_store+0xde/0x100
> >>=20
> >> Subsequent reads through the stale drvdata also observe corrupted
> >> values. They trigger WARN_ON(val >=3D PLATFORM_PROFILE_LAST) in
> >> get_class_profile() and fail with -EINVAL.
> >>=20
> >> Keep the DYTC allocation and mutex lifetime under devres with
> >> devm_kzalloc_obj() and devm_mutex_init(). Register the platform profil=
e
> >> last so reverse-order devres cleanup unregisters it before destroying =
the
> >> mutex and freeing dytc.
> >>=20
> >> The caller continues probing when DYTC setup fails. Wrap the optional
> >> setup in a devres group and release the group on error so partially
> >> initialized resources are cleaned up without a custom devres callback.
> >>=20
> >> Fixes: 0d882fae334b ("platform/x86: ideapad-laptop: Use devm_platform_=
profile_register()")
> >> Cc: stable@vger.kernel.org
> >> Suggested-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
> >> Link: https://lore.kernel.org/4130b5c2-34e8-8a3f-562a-a39f64a314b7@lin=
ux.intel.com
> >> Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
> >> ---
> >> Changes in v3:
> >> - Use devm_kzalloc_obj() and devm_mutex_init() and remove the custom
> >>   devres release callback.
> >> - Wrap the optional DYTC setup in a devres group, release the group on
> >>   failure, and remove it on success because ideapad_acpi_add() logs th=
e
> >>   error and continues probing.
> >
> > I am not in favor of the extra gotos.
> >
> > Could you try (on top of your patch, untested, feel free to add my
> > Co-developed-by and Signed-off-by):
> >
> > diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/pla=
tform/x86/lenovo/ideapad-laptop.c
> > index 9c1bcb1b4405..510bc1186619 100644
> > --- a/drivers/platform/x86/lenovo/ideapad-laptop.c
> > +++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
> > @@ -1203,11 +1203,13 @@ static const struct platform_profile_ops dytc_p=
rofile_ops =3D {
> >  =09.profile_set =3D dytc_profile_set,
> >  };
> > =20
> > +DEFINE_FREE(ideapad_release_dr_group, struct ideapad_private *,
> > +=09    if (_T) devres_release_group(&_T->platform_device->dev, _T));
> > +
> Hi Rong,
>=20
> Thanks for the DEFINE_FREE()/__free() suggestion. I am preparing v4 and
> have a formatting question about the cleanup expression.
>=20
> The concise form is:
>=20
>   DEFINE_FREE(ideapad_release_dr_group, struct ideapad_private *,
>               if (_T) devres_release_group(&_T->platform_device->dev, _T)=
)
>=20
> This matches existing usage in files such as include/linux/tsm.h and
> include/linux/i3c/master.h, but checkpatch --strict reports:
>=20
>   WARNING: Statements should start on a tabstop
>   ERROR: trailing statements should be on next line
>=20
> Splitting the if statement onto two lines reduces this to only:
>=20
>   CHECK: Alignment should match open parenthesis
>=20
> Using a small helper function makes checkpatch --strict completely clean,
> but adds a five-line helper for a single if statement.

Checkpatch isn't always correct.

It's still a useful tool but sometimes its relatively simple heuristics=20
just don't get everything right, so use your own judgement.

To me the above two-liner looks fine and there is no problem in=20
understanding what it tries to do.

--=20
 i.

> Which form would you prefer for v4? I would prefer to keep the code conci=
se
> unless checkpatch cleanliness is required.
>=20
> Thanks
> >  static int ideapad_dytc_profile_init(struct ideapad_private *priv)
> >  {
> >  =09struct device *dev =3D &priv->platform_device->dev;
> >  =09struct ideapad_dytc_priv *dytc;
> > -=09void *devres_group;
> >  =09int err, dytc_version;
> >  =09unsigned long output;
> > =20
> > @@ -1239,41 +1241,35 @@ static int ideapad_dytc_profile_init(struct ide=
apad_private *priv)
> >  =09=09return -ENODEV;
> >  =09}
> > =20
> > -=09devres_group =3D devres_open_group(dev, NULL, GFP_KERNEL);
> > +=09void *devres_group __free(ideapad_release_dr_group) =3D
> > +=09=09devres_open_group(dev, priv, GFP_KERNEL);
> > +
> >  =09if (!devres_group)
> >  =09=09return -ENOMEM;
> > =20
> >  =09dytc =3D devm_kzalloc_obj(dev, *dytc);
> > -=09if (!dytc) {
> > -=09=09err =3D -ENOMEM;
> > -=09=09goto err_release;
> > -=09}
> > +=09if (!dytc)
> > +=09=09return -ENOMEM;
> > =20
> >  =09err =3D devm_mutex_init(dev, &dytc->mutex);
> >  =09if (err)
> > -=09=09goto err_release;
> > +=09=09return err;
> > =20
> >  =09dytc->priv =3D priv;
> > =20
> >  =09/* Create platform_profile structure and register */
> >  =09dytc->ppdev =3D devm_platform_profile_register(dev, "ideapad-laptop=
",
> >  =09=09=09=09=09=09     dytc, &dytc_profile_ops);
> > -=09if (IS_ERR(dytc->ppdev)) {
> > -=09=09err =3D PTR_ERR(dytc->ppdev);
> > -=09=09goto err_release;
> > -=09}
> > +=09if (IS_ERR(dytc->ppdev))
> > +=09=09return PTR_ERR(dytc->ppdev);
> > =20
> > -=09devres_remove_group(dev, devres_group);
> > +=09devres_remove_group(dev, no_free_ptr(devres_group));
> >  =09priv->dytc =3D dytc;
> > =20
> >  =09/* Ensure initial values are correct */
> >  =09dytc_profile_refresh(priv);
> > =20
> >  =09return 0;
> > -
> > -err_release:
> > -=09devres_release_group(dev, devres_group);
> > -=09return err;
> >  }
> > =20
> >  /*
>=20
>=20

--=20
 i.

--8323328-780719046-1798630209=:1073--
