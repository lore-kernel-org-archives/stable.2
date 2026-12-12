Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797074883;
	b=eWp7GwUF8XDGqdtPHwNQObnWYAsUvrLYhg5dUEX30HEnVZr9RQ9LZ18LoLLNTL3Rrukx
	 jsl+dUatW6JgWokrA2wC7kPS/RcLaJdGJ2+S4CzUCeVjcY8vrW5sPafyyxADsMGPlyDrE
	 qh5iqyFkAr0pu4tVc//xs/J2BBM09B+J9+JuiwK1WkhNk2MvPsJqX41xC4ZZZGiZMkZvG
	 oSYlBC2PF/pU9ms6OKehqoNYPcsx2VH4tFWQHLsSsRQkzV+xUcWNO9C4wZN/ZK+xTrfcX
	 ZtQzI9QyhSeYeGYE7qplPFaKBHt7+q5hV3Wzig5KDayDhzK3l9WYf5H5qlsty73B9rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074883;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=YMHjlXkCB1Fp2T4naheewOOmoWDeHulGMUMmELfGVUU=;
	b=ZiDMa5CBCkMWjX/BiGTdLIUJHR02UaCUA0d6U1XTNs6LwR76Poe8RCFd0E2LJUfP13Sh
	 RR2j9D0cpKELtpZ1zndSXXIvaSatsJ2ElISdTSd1gsjt6bBHpTgMDYw9j5XzVm5Yo/vSG
	 9JGHrTkiUAtTsPYf8Os+XbLgi81+AH+/tXe5iAXj+oQHECf3dMvj8kKNfFxFOQffDdmTx
	 YQ/SLTCPdpQTW0Xb+QT9RWUMHdfoH4ud/kZ6vcAJ3CkiUR/uZUhrpytDjo1HjEYJ2VcT+
	 w2U0WzAIaB41fr33LRKqC5HOoV/6ywmpF/0NH40lAoN7HX4WEry+WGur8pmeHmxS+jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=f+cr0IX1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F337606A31A;
	Sat, 12 Dec 2026 11:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F337606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=f+cr0IX1
ARC-Seal: i=1; a=rsa-sha256; t=1797074873; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CwM5n3KMMjf6rE62Ugo8IVeBkjsZgmBdECNRIlDcTCTNwvSJhATY4bEigiS21df37ykPYt0q6kA2oXwd9qvmYH4+FGraUO7IaLmFNjTuA4HEgIkzQBNX8axt7k220jZQxJv/eiRMFRlend5M0qx/pd2mG1slQ59D7RuhHa2ZZeE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797074873; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=YMHjlXkCB1Fp2T4naheewOOmoWDeHulGMUMmELfGVUU=; 
	b=bRpxCgzWNVtVOs71WWwA2RDrKo8bkx8+J7/mDwWUv0wqCtmyVwa7zxg7v4Ew/WwwqJD0qZzB2NszYuVT9k+H4BatC1YqPsXGy4E4ajJQgepw63bS5kjADFfY9S3TgeH3VtmJNHq17+8UpMjC8R3XWdKUfidezkiB2uA7OvdK+2I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=f+cr0IX1S6qQFAHojzyW+qIC37kwo7Gn9qEGC3qNEytZA6QfBmWMezRr/zbkBpcuPBpWG8qxcFA+P8siuC0FINNeuLrI0RQalY2P/o0kukW8Xt7RBR0C91c7n5YDT9Kl3IaWU299o2zjmhsjJGu/Ia/yuCLaruTsE0wKJ4hdNuptpirgR4/oaNWDkyXzYHHqXdUe3vnEP8MxYcRGSBvkBiUbLhUNl0pO0Rz18gcCr4FK2/FUm7mXRbPZvyiKO236ps02W4Osg353mC/6YrCSV9SEmkFuQVtPl3ttnK3tXJMaowh6cDQwEe+8jNIF9A04GDaIoDy9/4xNxvBp73Pldw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=YMHjlXkCB1Fp2T4naheewOOmoWDeHulGMUMmELfGVUU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797074870367142.75671808226332;
	Sat, 12 Dec 2026 03:27:50 -0800 (PST)
Message-ID: <1e59239389b5280e1b413b2d51fcc209e1b789e7.camel@rong.moe>
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Don't hide zero-valued
 attributes
From: Rong Zhang <i@rong.moe>
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede
 <hansg@kernel.org>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>, Mark Pearson
	 <mpearson-lenovo@squebb.ca>, Kurt Borja <kuurtb@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
In-Reply-To: <33b2845f1d3179b041402e8c17c471013e9c4fcd.camel@rong.moe>
References: <20261211141448.761440-1-karpenkovladyslav227@gmail.com>
	 <33b2845f1d3179b041402e8c17c471013e9c4fcd.camel@rong.moe>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 12 Dec 2026 19:27:27 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Vladyslav,

On Sat, 2026-12-12 at 00:38 +0800, Rong Zhang wrote:
> Hi Vladyslav,
>=20
> Thanks for working on this.

I am working on solving
https://bugzilla.kernel.org/show_bug.cgi?id=3D221347

Thus, I will integrate your patches (this and the RO probe one) into my
series with my proposed fix.

Thanks,
Rong

>=20
> On Fri, 2026-12-11 at 15:14 +0100, Vladyslav Karpenko wrote:
> > lwmi_attr_01_is_supported() probes LWMI_FEATURE_VALUE_GET for CUSTOM
> > (0xff) and NONE (0x00) modes and rejects any mode whose returned value
> > is 0. Because attribute visibility is determined once at probe from a
> > runtime value, valid attributes whose current value happens to be 0
> > during probe (depending on the active thermal profile or state) are
> > hidden for the lifetime of the binding.
> >=20
> > For example, on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW), runtime
> > LENOVO_CAPABILITY_DATA_01 advertises gpu_nv_cpu_boost (0x020bff00)
> > with supported =3D 0x0407 (includes VALID|GET|SET), default_value =3D 0
> > (20 in Quiet mode, 0 in other modes), min_value =3D 0, and max_value =
=3D 20.
> > WMI Other Mode implements both GetFeatureValue() (reading EC0.GCDB) and
> > SetFeatureValue() (writing EC0.GCDB and notifying \_SB.NPCF). At probe
> > time EC0.GCDB reads 0, so both mode probes return 0 and
> > gpu_nv_cpu_boost is hidden. The same issue affects other zero-minimum
> > attributes such as gpu_nv_ppab (0x0201ff00, range 0..25, reading
> > EC0.CGDB) whenever they read 0 at probe.
>=20
> A typical LLM-generated paragraph. It's not helpful at all to mention
> ACPI paths when you are not working around a firmware bug.
>=20
> In the following paragraphs you've mentioned "all three read real EC
> registers," and that's enough.
>=20
> >=20
> > Keep preferring a mode that returns a non-zero value, so attributes
> > visible today keep their visibility and cv_mode_id; only currently
> > hidden attributes can become visible. When no mode returns a non-zero
> > value, fall back to a 0-returning mode (preferring cd_mode_id) only if
> > capdata01 reports full VALID|GET|SET support and a valid zero-based
> > range (min_value =3D=3D 0 && max_value > 0).
> >=20
> > Across all eight capability tables (CD01-CD08)=C2=A0in the 82XW BIOS, o=
nly
> > CPU tau, GPU ppab, and GPU cpu_boost satisfy this predicate and all
> > three read real EC registers, while every stubbed GET has supported =3D=
=3D 0
> > or no capdata01 entry. Legion 7 16IAX10 (83KY) [1] is likewise
> > unaffected: its zero-minimum capdata01 entries also have max_value =3D=
=3D 0,
> > and its stubbed CPU FPPT attribute has no capdata01 entry. Requiring
> > max_value > 0 is a conservative restriction that also excludes entries
> > advertising support with an empty 0..0 range.
> >=20
> > [1] https://lore.kernel.org/r/DG60P3SHXR8H.3NSEHMZ6J7XRC@gmail.com/
> >=20
> > Fixes: 03bb5147da08 ("platform/x86: lenovo-wmi-other: Limit adding attr=
ibutes to supported devices")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
> > ---
> > Notes:
> > - Based on pdx86/review-ilpo-next (f5982feac39a), on top of Rong Zhang'=
s
> >   lwmi-no-singleton v2 series (744ec3e964de) which introduces
> >   tunable_attr_01_ctx.
> > - Because earlier/stable trees (7.1-7.4) still use tunable_attr->cv_mod=
e_id
> >   instead of ctx->cv_mode_id, stable backporting will require a trivial
> >   context adaptation; happy to send a rebase onto pdx86/fixes or a stab=
le
> >   backport if preferred.
> > - Live-tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) with an equiva=
lent
> >   v7.3.6 backport (gpu_nv_cpu_boost exposed with cur=3D0/def=3D0/min=3D=
0/max=3D20;
> >   write in Balanced returns -EBUSY); compile-tested with W=3D1 on
> >   review-ilpo-next.
> >=20
> >  drivers/platform/x86/lenovo/wmi-other.c | 55 +++++++++++++++++++------
> >  1 file changed, 43 insertions(+), 12 deletions(-)
> >=20
> > diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform=
/x86/lenovo/wmi-other.c
> > index 60c8a03f6..3c2860a4f 100644
> > --- a/drivers/platform/x86/lenovo/wmi-other.c
> > +++ b/drivers/platform/x86/lenovo/wmi-other.c
> > @@ -1327,9 +1327,11 @@ static ssize_t attr_current_value_show(struct ko=
bject *kobj,
> >   *
> >   * If the attribute capdata shows it is supported, attempt to determin=
e the mode
> >   * for the current value property get/set methods using a similar patt=
ern to the
> > - * capdata table check. If the value returned by either mode is 0 or a=
n error,
> > - * assume that mode is not supported. Otherwise, store the successful =
mode in the
> > - * cv_mode_id field of tunable_attr_01_ctx.
> > + * capdata table check. Prefer a mode whose get method returns a non-z=
ero value.
> > + * If no mode returns a non-zero value, accept a mode returning 0 only=
 when
> > + * capdata indicates full VALID|GET|SET support and a valid zero-based=
 range
> > + * (min_value =3D=3D 0 && max_value > 0), preferring cd_mode_id. Store=
 the chosen
> > + * mode in the cv_mode_id field of tunable_attr_01_ctx.
> >   *
> >   * If any of the above checks fail then the attribute is not fully sup=
ported.
> >   *
> > @@ -1341,10 +1343,13 @@ static bool lwmi_attr_01_is_supported(struct lw=
mi_om_priv *priv,
> >  =09struct tunable_attr_01_ctx *ctx =3D tunable_to_ctx(priv, tunable_at=
tr);
> >  =09u8 modes[2] =3D { LWMI_GZ_THERMAL_MODE_CUSTOM, LWMI_GZ_THERMAL_MODE=
_NONE };
> >  =09struct wmi_method_args_32 args =3D {};
> > +=09bool zero_mode_found =3D false;
> >  =09bool cd_mode_found =3D false;
> >  =09bool cv_mode_found =3D false;
> >  =09struct capdata01 capdata;
> > +=09u8 zero_mode_id =3D 0;
> >  =09int retval, ret, i;
> > +=09bool zero_allowed;
> > =20
> >  =09if (ctx->initialized)
> >  =09=09return true;
> > @@ -1367,26 +1372,52 @@ static bool lwmi_attr_01_is_supported(struct lw=
mi_om_priv *priv,
> > =20
> >  =09dev_dbg(&priv->wdev->dev, "cd_mode_id: %#010x\n", args.arg0);
> > =20
> > -=09/* Determine cv_mode_id, returns 1 if supported  */
> > +=09zero_allowed =3D (capdata.supported & LWMI_SUPP_VALID) &&
> > +=09=09       (capdata.supported & LWMI_SUPP_GET) &&
> > +=09=09       (capdata.supported & LWMI_SUPP_SET) &&
> > +=09=09       capdata.min_value =3D=3D 0 && capdata.max_value > 0;
> > +
> > +=09/* Determine cv_mode_id */
> >  =09for (i =3D 0; i < ARRAY_SIZE(modes); i++) {
> >  =09=09args.arg0 =3D tunable_attr_01_id(tunable_attr, modes[i]);
> > =20
> >  =09=09ret =3D lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALU=
E_GET,
> >  =09=09=09=09=09    (u8 *)&args, sizeof(args),
> >  =09=09=09=09=09    &retval);
> > -=09=09if (ret || !retval)
> > +=09=09if (ret)
> >  =09=09=09continue;
> > =20
> > -=09=09ctx->cv_mode_id =3D modes[i];
> > -=09=09cv_mode_found =3D true;
> > -=09=09break;
> > +=09=09if (retval) {
> > +=09=09=09ctx->cv_mode_id =3D modes[i];
> > +=09=09=09cv_mode_found =3D true;
> > +=09=09=09break;
> > +=09=09}
> > +
> > +=09=09/*
> > +=09=09 * Some firmware returns 0 for unsupported modes/attributes,
> > +=09=09 * while 0 is also a valid current value when min_value =3D=3D 0=
.
>=20
> s/current //
>=20
> > +=09=09 * Keep checking remaining modes for a non-zero response first,
> > +=09=09 * and only fall back to a 0-returning mode (preferring
> > +=09=09 * cd_mode_id) if none return non-zero.
> > +=09=09 */
> > +=09=09if (zero_allowed &&
> > +=09=09    (!zero_mode_found || modes[i] =3D=3D ctx->cd_mode_id)) {
>=20
> Lines can go up to 100 characters.
>=20
> > +=09=09=09zero_mode_id =3D modes[i];
> > +=09=09=09zero_mode_found =3D true;
> > +=09=09}
> >  =09}
> > =20
> > -=09if (!cv_mode_found)
> > -=09=09return cv_mode_found;
> > +=09if (!cv_mode_found) {
> > +=09=09if (!zero_mode_found)
> > +=09=09=09return false;
> > +
> > +=09=09ctx->cv_mode_id =3D zero_mode_id;
> > +=09}
> > =20
> > -=09dev_dbg(&priv->wdev->dev, "cv_mode_id: %#010x, attribute support le=
vel: %#010x\n",
> > -=09=09args.arg0, capdata.supported);
> > +=09dev_dbg(&priv->wdev->dev,
> > +=09=09"cv_mode_id: %#010x, attribute support level: %#010x\n",
> > +=09=09tunable_attr_01_id(tunable_attr, ctx->cv_mode_id),
> > +=09=09capdata.supported);
>=20
> Ditto.
>=20
> With them fixed:
>=20
> Reviewed-by: Rong Zhang <i@rong.moe>
>=20
> Thanks,
> Rong
>=20
> > =20
> >  =09ctx->initialized =3D true;
> >  =09return true;
> >=20
> > base-commit: f5982feac39a9181dfacf83bd3ee93b6ec79c14c
