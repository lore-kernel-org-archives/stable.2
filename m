Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798441953;
	b=BEg7bAzNlbbaq4pI0gZkL4/MRjfR6bC5elocqj9YC/0eYG80k5ufpWhCibi8lcUA48Pa
	 Lo8aoGJRCcmXCYQjS+9ntKFSGPt+CCfcBmjShDZzxzUgU/aOHl03D++Fa4v2PLzsiSCHe
	 fxrI55LIUrU0U08zO3YEB3rJZHe04mfW5D5TIYU8rx1ASIdmtAMc6Ef3AqSMezHyr0NFu
	 t2At9JvxEHrBCgDnfllS0ET8mwolXUXl8SxSoUNUUE+5ohoh0PDTKL19EemxzO6d2bTCo
	 O1pfaQSwTQDUAGImDamBaZAa/kXUUiF38zAwS/F5baqPgMbhPHuOBfd4cBTb5/An2Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5PfSpXEDgKKqipNA6P5HPT0LnDvc2xgDAPOTej713Qs=;
	b=y2lJG9p6HTl/YXQk0fDfxJPLMHlCdeE64s+DCMJZDSq3As27jixTBvBOxOp1HKTnslWW
	 aaB8W46Sa1Yw8pvBItQyy8FlHs01q32807VOw6fETZ+cPPbyRzY76Ukv+LVT+mJ4/e8CB
	 TJh3596h+52j71gTf5S1dGHNRWTVRzyQWS2lcL9mdgzNKa2zgAaVcatQYoxrwcQ3lDWPT
	 hCkzjwaskwEgPDBejkUEnvRyHoOO5sJC5ZHHUUutta425kwgtXlRs89Zf/TtqH0ynMqq9
	 Ho8CQr9FGYJlNj001PAUVjaw5MXK1tAEQUKBvdDQxe9rhTm+1kgknmQxeq8Ov3uT5dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYNOVLPM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.139
Received: from mail-ej2-f11.google.com (mail-ej2-f11.google.com [74.125.228.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F32606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYNOVLPM
Received: by mail-ej2-f11.google.com with SMTP id a640c23a62f3a-c56bd47dbf6so201313266b.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798441952; cv=none;
        d=google.com; s=arc-20260327;
        b=Wi/5A8IpMmm+AcRBlxxCLULbmlu1G9KdTI4tHlnKTjP4s2rS4imgGIV1uLTEuxoTRC
         vJNOOyD5Vn3YDgXxzFgH7yngOhgQCbjyq+/ZAxijVp99KhMCJoz05/pN6llIW+VKl5OU
         COV+6ZH2GIXl8CcacySM0WEi8jLmY0vFHz1PGget2i/PIV12+B2bL31t0nOBbvQCxp0Q
         cB3XfCI+MiLVaSCDzsqZ/zG2RYLI7z1qLKhEVO/0yAEEdPDY/BLZ66YXqHcLuxOttepW
         Ag5kyNeGC4ydRnLBvmy0p5LExwcacM/+mY1Iiq6VLZ9SNFXvgL2Rzkd/zRmjytSqbhgC
         KLCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5PfSpXEDgKKqipNA6P5HPT0LnDvc2xgDAPOTej713Qs=;
        fh=TovJqwDl+9lqbFQZfVgGgWr21qYoMihc2BIojY8/JCc=;
        b=R8s0FdjYhsZMBZ7k9JHfNd06oigzv4i5kJ13WhU5BPvxAx+IB1BT+g1Zr8O+8hn/6p
         m0x00Zrs28DSy/u0Et1RyuGkN5yb54o7ReeBDuQNPTuCqXmH18SSrdWISHd17oMKkcVY
         /hiXghPM23F7063wAo6yw1l5xChCSYJD/6ypsK+clnqO+QFpmUtk6Wjvw5uTZikTWmg2
         T4IHVtkUP9DaUVgdgg5HzOhOKAYCenxutrt6NxgaER2NXzJoTNRVEu6ptTnep+hvTs0j
         j9ZAcJLbJvb1X5UXqCgepDPwzzRmhllvQHI39ctyBYj+OuE6oUBywih42ox7NkY7Hy0D
         JE8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441952; x=1799046752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5PfSpXEDgKKqipNA6P5HPT0LnDvc2xgDAPOTej713Qs=;
        b=vYNOVLPM5jW6tH6bOwYvCdohac7JNw9PRE9JyYwnooS4K0hnczRz2tyvVk7wyySjyZ
         021BHaP2QjEyRW1bI/g/iz1Irwtpy7rxQxQh7947vwgh5NrrE4d9tgekiSaSDdJ8QNSO
         AeHnT7Ok2b+XRTwBqLT8M7eZ1MWBOYfbe1MdD/8lVFNYlj4+bkvUJSWwnWQ5G9VmDkEF
         vI4gI9F++iZ92yDHyGDjhTHd1eFyM28xn/6G5O1sjVCL+LSzqOKNqJtrrqq13eo93DEk
         Z8dbfxlxTDWreYeHutZon8E2VFFXJK72Qm4URIZDrKwT1HnzkbmhWUB2Ty6WaVsqxbi0
         X33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441952; x=1799046752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5PfSpXEDgKKqipNA6P5HPT0LnDvc2xgDAPOTej713Qs=;
        b=aAVHQWcBEyX8FgXACvOMxzvKzqw0vyKDCg3ZsqQGUQ2TppNUHfTX6+lbkxQyqr6GEG
         P1STSyNEK8Z78Cif1ZGi/HIdgW82Jqv70BLnzX1MdjxjgqTtOO3GZgN1khr4TpIxb3TY
         J9FA+vEdFZ2/trM4Tho3EdnmlCnyvvdGe9unnuZ74nADT//eMLmYLfF9YR0CX0VQYPd7
         jWr9ihdKmvCeNHV8ROoPj/VUntPpptL+StC1JZC3kGMZYPBpw8CEtFspfbBDgftWVPDf
         mZaaswsfu/XefCLZNLr/wMOW4nF+s/8XoFF4MeNlB4wWO5CSu7EXFxqGaCM8+xacko+J
         tbjQ==
X-Forwarded-Encrypted: i=1; AL+hErGtbOWuH3ycTgGzneasiOOEHDyegjxMM8ln4JAUMlWoQH25w99bTW7gQEKD6bEv0mNnJZQwHL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHElaf3w5kV8tSesgULKPgcbUJlLaigCNaBYGxZRiiiKTtAkvo9
	ASw9kkbHPTTh6k/TeHvBUBfI/0zgVHKPGHbLjUDnXp3WoGOoD1Z5tw7n/g2zlspK5lTFmbzBeNP
	bWZbKf+BdHrTkMveKnwI8VzV9gPRKLQ==
X-Gm-Gg: AZFdTZe5gHHZmBqIzAfb91W+7opAQFPINnyaySe+DCzjpokV5+42NlbMGzVnzKp4RwQ
	OGx9eugrI6viASN1ayFh8pnd3yAmYm1ZUQyDNHJZEkpXT20DXEfbaqIeXTnAHuGafWzIXrMRmdk
	z5WrDwvhuiesOO4X75LUONJ7DfyGIc7piwG8jqHiDniNF56aFin0w4c8ie1d56nqQvs8RUYIIHy
	BeBjuhal+PCVQVGH43wa5NQx64yugD1EwL+g3jo5NTgk4OfcgYOHD2PAhd7/yBn+mF2d06YWyTl
	PS4tu5ZIIYpl8kq1MYCnXAA77+TZ9G+rJbrlTleYwFRpojHOXALTx0Kf1QRA3AP9s8XlyyzAduT
	WnZFlGM3mEDYCgFoghrXYSGM/kO9KPleNAHV9yw98Lgtzlw2EJrqMR2E=
X-Received: by 2002:a17:907:9614:b0:c54:e209:58bd with SMTP id
 a640c23a62f3a-c59ea963c94mr1242139866b.48.1798441951448; Sun, 27 Dec 2026
 23:12:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210111741.79633-1-drunkbatya.js@gmail.com> <ax_5HRfYHgftrUyg@black.igk.intel.com>
In-Reply-To: <ax_5HRfYHgftrUyg@black.igk.intel.com>
From: Max Andreev <drunkbatya.js@gmail.com>
Date: Mon, 28 Dec 2026 10:12:20 +0300
X-Gm-Features: Aa3M54r-MogXOYzDzA_PxRRWJjZxaK8lCRbkJZGruqIx5vHd_4Qpo47x86YvWnY
Message-ID: <CAGCm0M5u1f3xcwdnf38k2G9v=kiGDVaksBHG2sPutAY702xFpQ@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: tcpm: clear vbus_charge after FRS
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Badhri Jagan Sridharan <badhri@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	stable@vger.kernel.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi there! Just a gentle ping on this patch. Please let me know if any chang=
es
or additional testing are needed.

On Mon, Dec 14, 2026 at 5:11=E2=80=AFPM Heikki Krogerus
<heikki.krogerus@linux.intel.com> wrote:
>
> On Thu, Dec 10, 2026 at 11:17:40AM +0000, Max Andreev wrote:
> > On FRS TCPC stops sinking and starts sourcing VBUS by itself.
> > TCPM finds out about it through the TCPM_SOURCING_VBUS event
> > and sets vbus_source, but nobody sets vbus_charge back to false
> > and calls power_supply_changed().
> >
> > This is another part of the same problem as commit 863c74a0a63c
> > ("usb: typec: tcpm: fix missed frs_sourcing_vbus() call during FRS").
> > On FRS TCPC switches the power role on its own, and TCPM needs to
> > update its state to match. That commit lets the TCPC driver know about =
it,
> > while this one fixes TCPM's own sink flag.
> >
> > The port's power supply still reports being online with the old
> > voltage and current, even though the port is now sourcing power.
> > On Pixel 11 Pro XL the charging session is not closed and the
> > battery defender state is not reset, this makes charging throttle
> > after the next attach.
> >
> > Clear vbus_charge together with setting vbus_source.
>
> I'm not sure I understand everything, but let's wait for comments from
> Badhri. The change looks very straightforward.
>
> Thanks,
>
> > Fixes: 8dc4bd073663 ("usb: typec: tcpm: Add support for Sink Fast Role =
SWAP(FRS)")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Max Andreev <drunkbatya.js@gmail.com>
> >
> > ---
> > I'm also not test theese changes on mainline, but tested on Pixel 11 Pr=
o XL vendor
> > kernel 6.1 with the same vbus_source and charge handling flow as in mai=
nline.
> > ---
> >  drivers/usb/typec/tcpm/tcpm.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcp=
m.c
> > index b95946d42162..c966138dedfa 100644
> > --- a/drivers/usb/typec/tcpm/tcpm.c
> > +++ b/drivers/usb/typec/tcpm/tcpm.c
> > @@ -7194,6 +7194,10 @@ static void tcpm_pd_event_handler(struct kthread=
_work *work)
> >                           port->state =3D=3D FR_SWAP_SNK_SRC_SOURCE_VBU=
S_APPLIED) {
> >                               tcpm_log(port, "sourcing vbus");
> >                               port->vbus_source =3D true;
> > +                             if (port->vbus_charge) {
> > +                                     port->vbus_charge =3D false;
> > +                                     power_supply_changed(port->psy);
> > +                             }
> >                               _tcpm_pd_vbus_on(port);
> >                       } else {
> >                               tcpm_log(port, "Discarding sourcing vbus!=
 Invalid state %s",
> > --
> > 2.47.3
> >
>
> --
> heikki
