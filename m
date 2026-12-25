Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195630;
	b=XzMLSVdgaQA7I9nJHOorLXXsCrsg/DavmNms3+EdigH839S0B/O9VXT8B7IIfUT4bsc4
	 6souW8kqfLh12ULHglsrXivUs87ZYLhJgoED20HGT2rYOfeqbJ1dTEx227L0zrxcE6X7D
	 d9aQqUueyec4l77Waul+0HFieE4HsF7BH1DcJ57jU7NubF57jjuPP1qPfgzoseHHBFNlL
	 JBtfnwbZRBaGRB9FzUZhZ0Bh98w84FkX8ZpUiWFuAvOgwaauLUi+oWCJON+Y5aLMQfgaW
	 TRJ2JZeLDres4JsRGE5AIbmqrILSON+fncxten57AgRYhxEFUHegYXPP0ra8gPyn6gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
	b=yIXv4R/nKMEvuJLDGaTR9jkz+zA2OFXMePiP2zHk9JQiGMdxxPAnv2ic1knWrFWafr6n
	 ONpYfV8WjHYPgeQEivJzqeRiacoKFz4wT+L2fJEAMoSamyMXTSrv+CkbJraTkh9D0fd7b
	 gIoTZVAqvF+hrchRvoRX/J4V532CZygJnu1dpNhxBDMasmJ2fcen3NUByoTYR0vPpL0qO
	 zWeSx6QmVugUJvi99JrJjw7SX+AQGPJ/SAXxXpRC9WihLbxwkmVfhkdESoU2oSyT5MoAU
	 9Qx5G6Wnv/R4FUHCCij+kXrYtDcpfKsdpkyUNNadIRnCHsGACs6CLzmAUNLJ8ex33Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAG6KzSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E5C606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAG6KzSD
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b008db1662so34375721fa.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:47:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195628; cv=none;
        d=google.com; s=arc-20260327;
        b=tAh3BXQDLP979pDJz6bNWgmP2/FCcA+uW+PcYDfttjRjSR+/OTyDtWwe7aCN/j3srN
         B15a8lGOpKH29YtSrC0PXGhqgN2arV+8CkA6vlUfmrLjcBcvfzoYwTbyd1sCbCWWYOhC
         G765GNzWOA7NZoa7qF/I7zNeO3WfCNyri8mvMPXzDCXOA6vuTRikX2VNvBkjPu/All2d
         LuWrC2CpK5WIIg2oj0j+yZsBHU4oz2ZAwNL55E6xh89MHg0FIOhK36jqOWiwe7oKZXkj
         G38Y5cuVTFClO6ZGTOrO1Wzh0YXfIU+nvVZG8HOYG7AeDjYcpnQoFjYLTaeohQQoG868
         v6qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
        fh=Ba4pWF5ECQ1w382FDY3sflHyQ361qrNXkp3OwcfyPr8=;
        b=JcrouE9la9LwWenfiUsjFAdx6yweTw3bL2fN3RPLu0A7xoYQDJFF9rnSRK723zGboS
         eWgUagcum76kPfLcsdGMbe1VMqMJWYgjWS1sGDjiJFNojsf3riAccW3UJ9w7i14Q1YKz
         uuv+zGcxn4YbpEUXr/BVW8kwv2D0vyWdX84lkmqBW5Xin9wQII6a5slCYvk/cP5rlHvU
         oRuawjUOvwzQ18d7Pr5t58AjegZqt/4/YLkr/2b/CvyENij2HcEXQieVDSIStKeaxCLU
         dI4lXxfaQhveQmjgSmTgVI5t3LGQ27DA6IqRv158VKZgSTUFnVZNkB2CFcdCSg+7Sd7p
         IUQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195628; x=1798800428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
        b=qAG6KzSDBDbCI2r+OUbueibpbdfIgbeV38Ytb3IloXpKp+e+iwND8JxBJTjl7H9edk
         7JVoGx8BesnDAtVWvug4MNBc0pQ8b4v18o7P3AMWMZwQamEJeH2xAiOrf+SJfDmy1d37
         NmTAQjG7KO8RXxe9JiuxqcCrriNSe/YEfYJai18IU2o2VODLWGdklX54Iq1b69gChdyJ
         34Z2d+w9ZXQb5F/k6/QMJZWKZoLxKpowst5/xSEaBgGfACFTpeLqyHaeo8TDExa6pcEY
         coPLTzamkKQ2DdPLj+sLBElvZ1T1ZEMm/2IgplGr6Yj+w76jBA5kQevy15sMfCA2t35D
         FxzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195628; x=1798800428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
        b=m5ERifYt6EnsCFDNTFCX0w0wUXpigumczAlsW2mQeq3XId/hHZUTktuVEw8Syb2UXS
         0JvnE7ipG8vmTkB7ZKJVYRYrCgN7fq6VYRbla2Ts7z7F4KQwDuh479ogVl/FY96hfZ9A
         fWjoSRc3I5YqsHiA6vhkzT3kBbdcXx+2ySSRx23ztAkPPyfNavdP03emmFrh+KtjC0W0
         R7fiqdIfgGpHe3aLqLB3ESyLuona/8wMjccxiciFGSJnvhYJwALCmvwoT0CojKXwE6Hx
         Yr6dgFAU3K3Z32DMsMsJDQL5/REWfewZPgUxSOZg/Pd7qdznTsTUAaYqQ7oBhO0o8nkn
         LIJg==
X-Forwarded-Encrypted: i=1; AL+hErHAJMGgI3a1e2nyt8Anb7KMovGPF18F+iRgsGJu+JqvU5EdXxG76HHF9ydKItF+b0ln+TUHXiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeSFezq15C+yFYmjKH3mVdLH0miItg4OZcHponycUdJV66UwK9
	tOEH9W7jC/GhtDPyR93EpfiC+UMKKdF4lLuoJ8GlTCQ/8fE4cnEE5d/o7bMHDzQAnmkZRanR3pA
	YnIY+FVK30MnO4IOQuFRHDoyifVOJHE8=
X-Gm-Gg: AZFdTZcKa7L7kPpbpgkTJpLyO74iJRmcfHTDMhPYz4vmL1rcA7z+J7DMNMsTuQA6y6Q
	xx16/DJTz6PBFHnbDdAH6uDPxzugq5tH2sSF6x48XilqwQ5DPN+7JE7f5QhvFGYXcxGbEraWPmG
	mj+pmGkPmwA2c/nqxPrs/5hSutAnW/kGAPdxdQ2dFhoVPB8JaymL8mGAMrzyb4zsERee0ofoidL
	NKTU/TaMEutKo1yJDWAFeFStuCG6Msdv+/GLuTDyMl/BJtvg1TRIs4e4NYYcC8zcLu+PbMAAAUV
	+mNylgFPLde8JaTjJ2ydruz1oV4B/BAdAa9nFlmdISt9jKTrmTMYZjmY+E5J4kqW72Pl8+fg0bs
	A9hGntpzsbCqEmyP2vouv98u8UpRi3f2itsabiGqFknuSQbFXWAbtw0VgBOxq8bwFvVOCZIco4B
	s1QwRPfbdtUT/q43jcm81cqhS9LW96P8nKFH2t2ItTbQHpawFO5cFkaQHUsFrUakPCuVwy1D9jm
	blrh+QeLS0c
X-Received: by 2002:a05:651c:1504:b0:3c6:aac7:6712 with SMTP id
 38308e7fff4ca-3c6aac77071mr2392031fa.9.1798195627950; Fri, 25 Dec 2026
 02:47:07 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
 <324b70e749adbbe5ef17c000013d4c89@gmail.com> <d0686162-ea2e-4bab-ab4e-84dbe389212a@gmail.com>
 <1b6e48b683e74efaa0781a460bfd0a87@gmail.com>
In-Reply-To: <1b6e48b683e74efaa0781a460bfd0a87@gmail.com>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Fri, 25 Dec 2026 19:46:30 +0900
X-Gm-Features: Aa3M54p37trOfY7jlqCkuuYKxlTRxnYlyHl2j_Ece_YchpFv1p0jyRLNK6UjcZQ
Message-ID: <CABxCQKu2+3MD04exiPN9PHWTKnfW_F4-CbXR+N1Ah9m7Qm2QHA@mail.gmail.com>
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: me@maltehorst.com, Malte Horst <maltehorst@gmail.com>, 
	Yuan Yao <yaoyuan0329os@gmail.com>, yaoyuan@linux.alibaba.com, 
	Vishnu Sankar <vsankar@lenovo.com>, linux-input@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

> Vishnu, do you happen to know if JYT_NDT TrackPoints support
> press-to-select at all?

No, they don't. The TrackPoint firmware team confirmed that JYT_NDT
supports neither press-to-select nor the 0xe2 0x2c read. They expect the
device to reply 0xfe to it, and 0xfc if the byte is sent again. The
firmware is not
shared with the other vendors, so limiting the change to JYT_NDT looks righ=
t.

I see exactly that on a ThinkPad X1 2-in-1 Gen 11 (JYT_NDT, firmware
0xa1, 7.4.0+ without your patch):

  2c -> i8042 (parameter)
  fe <- i8042 (interrupt, 1, 12)
  2c -> i8042 (parameter)
  fc <- i8042 (interrupt, 1, 12)

It was the same in 100 s2idle cycles and 200 serio reconnects. Every comman=
d
got a reply within 5 ms. There were no lost ACKs, no "Failed to enable mous=
e"
and no lost synchronization, so I could not reproduce Malte's failure here.

Malte's system reports the same firmware ID, but replies 0xfa to 0x2c
and then sends no data, so the read times out after 500 ms. I have asked
the firmware team why, and also whether a reset is required after
s2idle. Until they answer, I can't say if dropping the read is enough,
or if psmouse_reset() is needed as well.

The __psmouse_reconnect() change looks right to me. I have one question
about psmouse_connect(), which also ignores the return value of
psmouse_activate(). If the reconnect fails, serio probes the port again
and we end up there. If the ACK for 0xf4 is lost at that point too, the
port stays bound in PSMOUSE_CMD_MODE and there is no further retry.

Do you think this should be handled as well, for example by retrying the
enable command once or twice? It could also be a separate patch, as it
is not specific to this TrackPoint.

Regards,

Vishnu

On Fri, Dec 25, 2026 at 2:34=E2=80=AFPM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> Hi Malte,
>
> On Tue, Dec 22, 2026 at 11:49:27PM +0100, Malte Horst wrote:
> > Hi,
> >
> > I reproduced the issue on unpatched openSUSE kernel 7.3.9-1-default wit=
h
> > i8042 debugging enabled.
> >
> > The attached log includes four s2idle cycles. After the third resume, i=
t
> > reports:
> >
> >    [1514.625058] psmouse serio1: Failed to enable mouse on isa0060/seri=
o1
> >
> > The preceding f4 command has no acknowledgement in that sequence. After
> > another suspend/resume, the TrackPoint worked again without
> > unbinding/rebinding.
> >
> > I haven=E2=80=99t tested the proposed patch yet. This capture is from 7=
.3.9
> > rather than the requested 7.3.8; would it be useful for investigating
> > the same regression? I had difficulties downgrading my systems kernel
> > version, so I would prefer keeping to my current version, if possible.
>
> Yes, 7.3.9 is fine, no need to downgrade to 7.3.8.
>
> The i8042 trace was very helpful. On all four resumes, reading
> press-to-select via 0xe2 0x2c in trackpoint_sync() gets ACKed and then
> never returns a data byte, hitting the 500 ms timeout every time. Right
> after that, cycle 1 loses the ACK for 0xf3 and cycle 3 loses the ACK for
> 0xf4.
>
> On top of that, __psmouse_reconnect() currently ignores
> psmouse_activate() failing and leaves the device in PSMOUSE_CMD_MODE
> with timeout resync disabled, so the truncated 2-byte packet on the
> first touch after cycle 3 shifts all subsequent packets off by one byte.
>
> Vishnu, do you happen to know if JYT_NDT TrackPoints support
> press-to-select at all?
>
> Malte, could you please give the test patch at the bottom a spin on
> 7.3.9? It drops press-to-select on JYT_NDT and makes
> __psmouse_reconnect() fail if psmouse_activate() fails. Let's try it
> without psmouse_reset() first to see if stopping the 0xe2 0x2c command
> is enough to eliminate the dropped ACKs. If it still fails, please
> capture i8042.debug=3D1 again.
>
> Thanks.
>
> --
> Dmitry
>
> diff --git a/drivers/input/mouse/psmouse-base.c b/drivers/input/mouse/psm=
ouse-base.c
> --- a/drivers/input/mouse/psmouse-base.c
> +++ b/drivers/input/mouse/psmouse-base.c
> @@ -1703,8 +1703,10 @@ static int __psmouse_reconnect(struct serio *serio=
, bool fast_reconnect)
>          * PS/2 devices having SMBus companions should stay disabled
>          * on PS/2 side, in order to have SMBus part operable.
>          */
> -       if (!psmouse->protocol->smbus_companion)
> -               psmouse_activate(psmouse);
> +       if (!psmouse->protocol->smbus_companion && psmouse_activate(psmou=
se)) {
> +               psmouse_set_state(psmouse, PSMOUSE_IGNORE);
> +               goto out;
> +       }
>
>         rc =3D 0;
>
> diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/track=
point.c
> --- a/drivers/input/mouse/trackpoint.c
> +++ b/drivers/input/mouse/trackpoint.c
> @@ -211,7 +211,8 @@ static bool trackpoint_is_attr_available(struct psmou=
se *psmouse,
>
>         return tp->variant_id =3D=3D TP_VARIANT_IBM ||
>                 attr =3D=3D &psmouse_attr_sensitivity.dattr.attr ||
> -               attr =3D=3D &psmouse_attr_press_to_select.dattr.attr;
> +               (tp->variant_id !=3D TP_VARIANT_JYT_NDT &&
> +                attr =3D=3D &psmouse_attr_press_to_select.dattr.attr);
>  }
>
>  static umode_t trackpoint_is_attr_visible(struct kobject *kobj,



--=20

Regards,

      Vishnu Sankar
