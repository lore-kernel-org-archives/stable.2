Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797975169;
	b=ys29yYyWeKOSqMj6JEKqKaug51VbV6juSkPcsPw40b94oHnjJgu7eZTS+5n9Rhz/Q+rm
	 56/6FM+TWNZOo81UPtQZkhW6YrK+UKnbS5LO70t6n9I34Hw8DsaqOOZ6kAql63oxOWBbe
	 BvQzE3LAJPMW8APc1tz/a4oET9CJONEo1OjMv0UzzNqQeABUbgaOsCLaF+UO66um6zMjC
	 K7wdLqGsUQCSMecJNk4D8qfaInDGBC8FIz/oU7A4VtS0K9v0L2o3LE53mTpmkyCgf3DLX
	 ornMUJeNQ31AC0GZZOsqNmmXmx/94zieQyQ4ULPq/QcxvtguHmDLxx+TBjQ/w+oXTnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3JPhWoaH7Z7PhfCWNPuwNymRkwKrTIEGQi2csAJv7rw=;
	b=AhDdWVn8xo5+Tv1uDIwnK4bp6LaDLzRpwadMbrZlWl7wiROHOej/bG5gwAqoOm5nxBFj
	 lF5utS+rxVoyTclP1t0MDibSBE1k+O5gUocXLSyNwp+ve6FiHdk2klevskeLNEYbYBTCr
	 Jhbyygi/gMRYE6xib/fvt/x6iGOnHcOLXFJRN5aY7e0b5wNwMEYnuSv+yVz0yE+BkzhAL
	 +vKZeQIbSFb5kFyekR5l++0IrihrxUxX5L10JRp/0PGbcBcGojfUER/+Dm7pZhYcu4HtC
	 MRgSregwiZSwb/gvdsUyCz5AUPhonMxcD5Px2/lG8e3zmnjmdAOh18nI/VwjEq0dxAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Utb7JOlv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A48606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 21:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A48606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Utb7JOlv
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-5848dfa446cso635887b6e.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:32:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797975168; cv=none;
        d=google.com; s=arc-20260327;
        b=RQgkOAilLnAFda67PWqavd0cgqv0Bs/m8rf7w6VPe4RknZvFnZrvRsSGbxlraaMDgz
         rBLej+w6plI6Dg+GAQGyCDEfsIRVlGgNp3vW0TvobFx0BTjwFXZ1TdNGjR1bUkw/gGyX
         1icIiFjkeZUh/kJOKIQh3s3aSjP3D72QeuYfRiz2tPHZ4ddAeEzWv718qwHSJbyfSM3R
         flQWVWPSZngPgBgnKl6PpI+WMWYzdVUk0FGdHNGyGw+kG9VRQccSKowgjCSf1JFsdnuq
         Op3mCu3eG8YZOEfLtqvLbDK5ndpuFbazF4QgRJgCdP2f+uuT68gYNNR3VD4XCP0kFefd
         XYhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3JPhWoaH7Z7PhfCWNPuwNymRkwKrTIEGQi2csAJv7rw=;
        fh=k5mDF5d5EqkwKXvib/bAFm3sAFhnKo30XRXCe+pWkjo=;
        b=i3sodIBlOlm0FRIk+uCJoXyCLfz47NFSFxbRAymDSiAkVPYubJpWVsLrBZzczyJtaB
         jI2OXbCqGmR9sPaS8i0F0KX9zwyECoxSb6UCIJolxg3ZWOCA3GzssTuMnZHRj82V5gyY
         a8l7grZv3BFVb3w/ykuUWZwRuzkztXGCRXX526sboj2y8PiB43Sz/oDXzEtJd+thr3Pj
         k728opz2q94WR4Om/5y3lDjlFJmn5EctPwLvjJ4rn7xVbZGNpHlroSq80lnEVRKW4C3W
         MbRWHVcYZhb7TqkxGznIvSw+tMgmpzUB7NkGXecQdUELaN7rFrIopbG5xcFZyXKnzBea
         bFXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797975168; x=1798579968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3JPhWoaH7Z7PhfCWNPuwNymRkwKrTIEGQi2csAJv7rw=;
        b=Utb7JOlvsvZnPBP/nhgmsdXRSwdpwJh8E17PShcefHDFCHa2nbtadQqVmcOa3DlB9X
         eAiuhJRUNO/r8fc+wD0KvSDwYRzwYNBJ5vyhTVw8qFsrCE6L0kZkqNW8bc2KttKIJTn1
         P/YygW/HLhGbgjp+xM9i+9Hkv6FJNEmuwvf0om91veIeyMYz1Rj2BC9FPSqyMEBxKCT0
         +hC8WQvro9icoDlMNuaRPzLt4BJEELdD8mtiRRJPG6KY6TU06Wia2Qn1PRM49lpu047o
         WuvJFlkM0K0JNQGypyc5knszDs2vJChaQVn6balp/ZUWYB0xObc/0/Joqb7yur3GYexZ
         Djuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975168; x=1798579968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3JPhWoaH7Z7PhfCWNPuwNymRkwKrTIEGQi2csAJv7rw=;
        b=1b2RFWlGWVuESFyvZ1EWfPD+RCl/jZ/5h1w5+opdxr+3lYnUOi2c5TNCnO8uv59KFk
         mGxj0D/PUmntZhi+yO4QW0O8oU1b703OtJN3dFgZu6SUpomjws8McKuRThva3g4Kbe5v
         W3jd79P+u8VH2skbRnOIZeQzpmSbr1hKKFLTPXkZ9xK1CnDAImp9NV6jEbj5Bhy1Jhf/
         YKUSGFC+6oPmZF1RruavU5vj90I8/2RMl+cQjLvRekQ4Js5byU08sXa6X0GWAGZujCXu
         L3mwIgupIT2cttlApf+0GArSuJHwBPttJYxUzBI+HSeOrCvPqp0Hb7VQUi4mYHIOoyo+
         o8cw==
X-Forwarded-Encrypted: i=1; AL+hErG39F5E7c+gK4j6ggIHZaE//sKtghf2G2KUUhZ9LCinIsQm2hJyHUkEGWoxA083T271SSmAtoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUcHBDP2tyZMlU89DwkzQyLvjH6JrbhbCeaz4lVHP5px9GnP0e
	cvhfmxsE2k6PDflQxcO3Zkj+l2YbahrEszctrOGwGmED3oPSpYb6SpYiztTgb8Gq655BPH8k12B
	JfQppm/Ez1Ja+ge6c8lksLcqZDsDPGJ2epOoFsyjP
X-Gm-Gg: AZFdTZdJLSVW5JpKa0KjqZFZh/gQTkb7g3TnNYbsHe5jxXTzOyJ5Bv/0+jMJ5wuBJde
	rAaGkwfHjN+ba8tEnbbEL5ECKnoY/vstcy7+6e88mTT83609aSrTHk6TXgfMo81jYcLK9cHidpZ
	BCreLIj9AMZWJ3b58aD8rdqvlGvAzrgTKGa62oJginK2t5jCuYLwOY6c4xsmlgZ+uML0pUq7xrf
	IkN2yTl8ieoFaO1gF33ZPWhA/8MrZCIV6Njxf56s7KujW6IGOXot0TfzxenZ8UXKIhBKTQt4oUK
	2OIhRIT+GkYr86jcSfVFUzXWxwR/NuvkH0M+q/onFhI62CfHJkP8qH1fBDV3dkhg68HYumVd3WZ
	6BZseeJub8zrEisCrbU+SJl9G847UOXMAAVy8odjwzythu0zEIeEey2myVPKLbmFquMwY/1imsi
	RWjHKLLK9uyh2+g6QGVdCeOvqfzG8nI247
X-Received: by 2002:a05:6808:6603:b0:587:a8d9:c7c9 with SMTP id
 5614622812f47-5899dfc122amr3123496b6e.67.1797975167625; Tue, 22 Dec 2026
 13:32:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_758FD31C4A57EBA75B14CB050CA514794008@qq.com>
In-Reply-To: <tencent_758FD31C4A57EBA75B14CB050CA514794008@qq.com>
From: RD Babiera <rdbabiera@google.com>
Date: Tue, 22 Dec 2026 13:32:36 -0800
X-Gm-Features: Aa3M54ptHSyLdDFGBG3v7tiycd_miZtho4KunAv6iYmdCjvsNZM6wK-_sA0dzxY
Message-ID: <CALzBnUGvtb=xTSPQAvQzaNgct0YnTxuU60w2ETpgVq_TbrSY1w@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: tcpm: fix the SVID used to resume Discover Modes
To: Zhang Hewei <memoriaru@foxmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-usb@vger.kernel.org, 
	badhri@google.com, gregkh@linuxfoundation.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zhang,

Thanks for submitting the patch. I have one style nit here:

On Mon, Dec 21, 2026 at 6:38=E2=80=AFAM Zhang Hewei <memoriaru@foxmail.com>=
 wrote:
> @@ -7401,7 +7401,9 @@ static void tcpm_vdm_discovery_work(struct kthread_=
work *work)
>         case VDM_DISCOVERY_PARTNER_MODES:
>                 /* Not all modes have been discovered yet */
>                 if (modep->svid_index < modep->nsvids) {
> -                       msg[0] =3D VDO(modep_prime->svids[modep->svid_ind=
ex], 1, svdm_version,
> +                       u16 svid =3D modep->svids[modep->svid_index];
> +
> +                       msg[0] =3D VDO(svid, 1, svdm_version,
>                                      CMD_DISCOVER_MODES);

The entire statement now fits on one line:

msg[0] =3D VDO(svid, 1, svdm_version, CMD_DISCOVER_MODES);

>                 } else if (tcpm_can_communicate_sop_prime(port) && tcpm_c=
able_vdm_supported(port)) {
>                         tx_sop_type =3D TCPC_TX_SOP_PRIME;
> @@ -7434,9 +7436,11 @@ static void tcpm_vdm_discovery_work(struct kthread=
_work *work)
>          */
>         case VDM_DISCOVERY_CABLE_MODES:
>                 if (modep_prime->svid_index < modep_prime->nsvids) {
> +                       u16 svid =3D modep_prime->svids[modep_prime->svid=
_index];
> +
>                         tx_sop_type =3D TCPC_TX_SOP_PRIME;
>                         svdm_version =3D typec_get_cable_svdm_version(typ=
ec);
> -                       msg[0] =3D VDO(modep_prime->svids[modep->svid_ind=
ex], 1, svdm_version,
> +                       msg[0] =3D VDO(svid, 1, svdm_version,
>                                      CMD_DISCOVER_MODES);

Here as well.

>                 } else {
>                         goto unlock;
> --
> 2.39.5 (Apple Git-154)
>

Best,
RD
