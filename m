Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117180;
	b=jnkT5L7KunAWbOaEQv6Ia1VcmeqUSgA8o/6N7Y49Dtf1XliqAmRBr5v13ommR/83xemq
	 2sAAoEcTtuDIQIRc5RRVUsPN/eOzLSdKPp5+uD/J1FgbeMfgZ59MDMqrw/D0WKGz/orNO
	 vdFTMFQpIjBUpAnQrmUgdT5HncOiGNhTokiQIGK7tZiH849VmB2+HjtLDsrBmjEOdWtzT
	 yb0M82UBOtQ7w7GWoQtfD4xMXSB2jBneQl4lUmBs08Szh55PuNdjqvt3aL0wEQ9/qWoVD
	 dpFdZTEF05XV1hM0wQv/yOgUqL+DPUSoe9xPj1dP+Xo8itz9ETqFF8YVFeMyIGOPp5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9BHYLSOPMz3LMcmBsNo5j8N2zrhS8Ra9ReUD/bxRZCo=;
	b=CmlPGN0hvmB/h3rVRKR/PeQi4UQvoXNQrM1bY/qEVVrw84BB/kka1GGbIOsxdjGmdMbE
	 jIwR1NcABPQsuhKRQPariUmhrMK7tekqUdaZYSPFotrOAGIyxfLi9vIe56SkCc2NLcIql
	 AuX7uAIQgDlGLNOJDiJep6PXzuEvZvZW33PYBvh5AMECx6ihg8PHE0YNM9bB9rvRCK4B0
	 r1pdTdXYaMgHK41lSUYsv2XwQciNAX5mFAN9ScK1SRkF63X0OXKBSPziOnYfJiH/EcYdQ
	 BKXIGtKP5Q7ebMZQoPXfI3wh9/Jb5ZppYirGvN/gIp6V8AwMgojkcqxMLDvZ64KHUTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvmTnEMZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36702606A336
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36702606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvmTnEMZ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so14415438a12.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:26:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796117178; cv=none;
        d=google.com; s=arc-20260327;
        b=qoBDgl9QUB//sUCaLx9uijImmmq04X2daHRfv6w0bl8pp5y4hqNzUUqUJm4cQwZTtb
         BXxC8E0RmwpqUbT2+8sK2POszw4jW8Zjh0JNAduRnC2/m/NfkviKmtS4ZcAlNzH4l48p
         zNv6WN27TjHhQW3Y/ta36OMcF44F5vnzHJurgb+A9QIp0jWJKAV3st2ye/Ffiu2gTNCD
         zfbMwt1mG0XfdA62P12Ni8JYxDf15UrsHqb0HjsimIV+QI+fx36CkCLDQgapBaXgdr6f
         4MTHqoeLIqbvPD+Cy2J6tnB6duM2+kE/gXs01GNf56npYEVI/9xI7fVv2jbPdRhz6+IX
         Rbow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9BHYLSOPMz3LMcmBsNo5j8N2zrhS8Ra9ReUD/bxRZCo=;
        fh=LoG8V4zAF69CO/KYCXaQy7FXTnr8WCRqQpjTKCz7E8o=;
        b=Sr+p3G7tOjXXMKQLn5+I3uXing87wVSGLdma0Bzy+zPVttbHAWNznp4S3v2llnIeyV
         mYYvQ8RgedIO5Osd5lqjA9javaV/YNBoNBX9FKig/+OI61iN/p5THJDfNkcVTRMCUp15
         3kr8YXNerPbw8b85QdfG9W6rmsQp51p+TzUkVSH+ZLA5OVzOnp218lm/Mu5oAdRYyW8R
         91S1tkchLXvwnCLqo+5KYuzeg4YSt1CYcysadjN75h3tjynnMyOY7Y//UkcNTt03yi/8
         9ZXdFAs1vGeAnoTjbeiVedhOvsqHIZbRmwi9+2+ECTn5qcKtXBiOqwU6Zj5nh3POnP1s
         YLoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117177; x=1796721977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9BHYLSOPMz3LMcmBsNo5j8N2zrhS8Ra9ReUD/bxRZCo=;
        b=ZvmTnEMZ/mvTbj1G9z8B1VQOOrUJvdYXm9fuGLlvcEkURgVdNjb3K0elKlus8bNJRM
         aL6ZNuL2+Rrl53r291lu+n9FE12ml+WD6xjqBjLcoQ124ev/mSuujxYV9Jpon1El289p
         9nry7/B9je3PCCab+DLmqmx97Y4FrJyXrdXHqCB1hZOJuIdLDTVlMi/EnSQJ4o6JtUSW
         VedrlSblXfVcdn/4Lmo0pdzSxfO/B2In2lMGbrKblxrqN0J++sxUeRZ15nRUdtBcNVog
         61ofKiBcQMsznosQaAUswzxJ0AAGT2fhOM1YtTKfhBphYC7Nn3HOdk5IEuMT6IgBRope
         pd2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117177; x=1796721977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9BHYLSOPMz3LMcmBsNo5j8N2zrhS8Ra9ReUD/bxRZCo=;
        b=pA32KleerUcRxFxzsv+mQ+Y5ObsXfipTfzfc5UYQ45KyDXpjmLIK+rSM+ufqCifRNx
         EwvEqcHDev1L6gIcFhYA+uQOb3KE/4XWVK9UitwVFNehGsO5uAA6zAw4Y5lQBP9dvtsg
         5x+HlqmY754erwsQEWwrWokLSG5b95ssgOEf+/eTS1sqyorHXQIEY5ReVD2KRvokm5f1
         2YfsJ+xBsHKFD14ur1dLgBsA+TDV9WyORXu4x6S/mk7Odhiud4DbnCH2c3/JxubUlLn6
         NLxR6YHDXkIhkjxho9jzYA+xsUg6yvBQqQllqcJPYJ/CnC3kWTbZk6WUSRl2+ij36IR1
         Y5lA==
X-Forwarded-Encrypted: i=1; AL+hErFL7sbqrdFWgAj/vAlKlKNJtOd/nVcKdSl9EqZJXyePsPORz9YUyaUvnBeENYhO3Gvr7D6PgxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BfhB8Bf4RhGcBEbnWo/j51XGyMV+u6+Iy1nAht5gHm4Du3Nec
	WHmr+Q95uczCiZER11nZIPOp10Xq/CYiFHZfYfu5KzM6eB0k8eShJQGB0wc5+3Hz6Nbi3Jttorz
	dlcJViJBXsG8wr2tDauntkV4wHjRclOI=
X-Gm-Gg: AZFdTZd7KqKpD+CJHh32HnlUvNzdsD7cgystSO/bEha8dq166nQYkg1G8MINMWvIj2j
	G+kGFvqGFUJ3uXX1npMNZ+WnrMzrTXYwWwe6Ul4sBfQ2QFqB43HRA92sUBdYy7IbDdIko8fQD08
	z29jdAZ/xgN5uaxWUctr1iQRarnQ/SNCzTM5RKawtEPg7AtoJCoNVg3ih5+AaYrDERxbJQDCOnt
	h6DBp1WFJiydTX1C2Ihg3yBAhiCOMzAvQQTTMW4BVVRO5/6ptQy45hfZ5QBj/UhZoDrVhSTU0O6
	i0rnPaeu/RE3X/GI3p//KNAaZX9z/lC2r+ppPCYqsOh7KC5bpcmDvHiW1aCY1Xx7y0nxBshnSSC
	oqMdDJkB7WZO1WsdF0m5Fv3ekaEi9SgUPrbzegT46k7Ebo83+2mmf4l2ahcWGF9tR1A==
X-Received: by 2002:a05:6402:51d0:b0:6bb:2576:13a3 with SMTP id
 4fb4d7f45d1cf-6bb257619a8mr14312184a12.6.1796117177231; Tue, 01 Dec 2026
 01:26:17 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
 <CA+m4KrC3o4oaxYxm_BAhBoRmb8n6bfaub7+W5stkYBX1-3N70g@mail.gmail.com>
In-Reply-To: <CA+m4KrC3o4oaxYxm_BAhBoRmb8n6bfaub7+W5stkYBX1-3N70g@mail.gmail.com>
From: Pengyu Luo <mitltlatltl@gmail.com>
Date: Tue, 1 Dec 2026 17:25:26 +0800
X-Gm-Features: Aa3M54rLU2VSqJLFx3fOwS-AwJ_btwzxvRzd0U_SoQ4NLzw2IEUoD4RPkFGGshs
Message-ID: <CAH2e8h6A+APZ8ohUjN5YqRum11NgPdon3WBexkGhi+D1AirfvQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] usb: typec: ucsi: gaokun: Distinguish empty
 updates from EC errors
To: getfeus@gmail.com
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:42=E2=80=AFPM <getfeus@gmail.com> wrote:
>
> A failed port-register read returns the same sentinel as an empty update
> mask. The USB notification handler then acknowledges an update even
> though it has no valid register contents. Refresh also overwrites the
> port count that bounds the array allocated at probe.
>
> Check the initial port count against the register layout and retain that
> count for the lifetime of the device. Reject inconsistent counts and
> out-of-range mask bits before updating a port. Return a connector number
> for a valid update, zero for an empty mask, or a negative error.
>

This is a quick review, I will conduct a full review later when I am free.

You hardcoded the number of ports as 2 in the main EC module

https://lore.kernel.org/platform-driver-x86/CA+m4KrC4-oEkg2_+_B=3Dkn5ObqAd1=
ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/

Inconsistent with here. Should we change the logic in the ucsi module?
Either hardcode or reading from registers.

> Keep the empty acknowledgment for a genuine USB event. When handling a
> connector timeout, consume an update only if it belongs to that connector=
.
>
> Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi dri=
ver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
> ---
> Changes in v2:
> - Add Cc: stable@vger.kernel.org, as requested by Heikki Krogerus.
>
>  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 55 +++++++++++++--------
>  1 file changed, 35 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 56f8bbab9..d4c66de48 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -273,23 +273,29 @@ static void gaokun_ucsi_port_update(struct
> gaokun_ucsi_port *port,
>         spin_unlock_irqrestore(&port->lock, flags);
>  }
>
> -static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
> +/* Return a one-based connector number, zero for an empty mask, or an er=
rno. */
> +static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
>  {
> -       struct gaokun_ucsi_reg ureg;
> +       struct gaokun_ucsi_reg reg;
>         int ret, idx;
>
> -       ret =3D gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +       ret =3D gaokun_ec_ucsi_get_reg(uec->ec, &reg);
>         if (ret)
> -               return GAOKUN_UCSI_NO_PORT_UPDATE;
> +               return ret < 0 ? ret : -EIO;
> +       if (reg.num_ports !=3D uec->num_ports)
> +               return -EIO;
>
> -       uec->num_ports =3D ureg.num_ports;
> -       idx =3D GET_IDX(ureg.port_updt);
> +       if (!reg.port_updt)
> +               return 0;
> +       if (reg.port_updt & ~(BIT(reg.num_ports) - 1))
> +               return -EPROTO;
>
> -       if (idx < 0 || idx >=3D ureg.num_ports)
> -               return GAOKUN_UCSI_NO_PORT_UPDATE;
> +       idx =3D expected >=3D 0 ? expected : GET_IDX(reg.port_updt);
> +       if (idx < 0 || idx >=3D uec->num_ports || !(reg.port_updt & BIT(i=
dx)))
> +               return -ENODATA;
>
> -       gaokun_ucsi_port_update(&uec->ports[idx], ureg.port_data);
> -       return idx;
> +       gaokun_ucsi_port_update(&uec->ports[idx], reg.port_data);
> +       return idx + 1;
>  }
>
>  static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
> @@ -324,20 +330,20 @@ static void gaokun_ucsi_handle_usb_mode(struct
> gaokun_ucsi_port *port)
>         gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
>  }
>
> -static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
> +static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expe=
cted)
>  {
> -       int idx;
> +       int num;
>
>         if (!uec->ucsi->connector) { /* slow to register */
>                 dev_err_ratelimited(uec->dev, "ucsi connector is not init=
ialized yet\n");
>                 return;
>         }
>
> -       idx =3D gaokun_ucsi_refresh(uec);
> -       if (idx =3D=3D GAOKUN_UCSI_NO_PORT_UPDATE)
> -               gaokun_ec_ucsi_pan_ack(uec->ec, idx); /* ack directly if =
no update */
> -       else
> -               gaokun_ucsi_handle_usb_mode(&uec->ports[idx]);
> +       num =3D gaokun_ucsi_refresh(uec, expected);
> +       if (!num && expected =3D=3D GAOKUN_UCSI_NO_PORT_UPDATE)
> +               gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDAT=
E);
> +       else if (num > 0)
> +               gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
>  }
>
>  /*
> @@ -366,10 +372,13 @@ static void
> gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
>  {
>         struct gaokun_ucsi_port *port;
>
> +       if (idx < 0 || idx >=3D uec->num_ports)
> +               return;
> +
>         port =3D &uec->ports[idx];
>         if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
>                 dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT=
");
> -               gaokun_ucsi_usb_notify_ind(uec);
> +               gaokun_ucsi_usb_notify_ind(uec, idx);
>         }
>  }
>
> @@ -383,7 +392,7 @@ static int gaokun_ucsi_notify(struct notifier_block *=
nb,
>         switch (action) {
>         case EC_EVENT_USB:
>                 gaokun_ucsi_complete_usb_ack(uec);
> -               gaokun_ucsi_usb_notify_ind(uec);
> +               gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_NO_PORT_UPDAT=
E);
>                 return NOTIFY_OK;
>
>         case EC_EVENT_UCSI:
> @@ -411,8 +420,14 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi=
 *uec)
>         int i, ret, num_ports;
>         u32 port;
>
> -       gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +       ret =3D gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
> +       if (ret)
> +               return ret < 0 ? ret : -EIO;
>         num_ports =3D ureg.num_ports;
> +       if (!num_ports || num_ports > ARRAY_SIZE(ureg.port_data) / 2)
> +               return -EINVAL;
> +       uec->num_ports =3D num_ports;
> +
>         uec->ports =3D devm_kzalloc_objs(dev, *uec->ports, num_ports);
>         if (!uec->ports)
>                 return -ENOMEM;
>

You don't need to quote and reply to the last message.

Best wishes,
Pengyu

>
> On Mon, 30 Nov 2026 07:41:58 -0600, getfeus@gmail.com wrote:
> > Hi,
> >
> > Changes in v2:
> > - Add Cc: stable@vger.kernel.org to both patches, as requested by
> >   Heikki Krogerus. No code changes.
> >
> >
> > On the Huawei MateBook E Go the EC reports UCSI connector changes (0x21=
)
> > and USB port updates (0x22) on the same threaded IRQ. The connector
> > callback currently waits up to two seconds for an event that this IRQ
> > thread would dispatch. Also, a failed port-register read is handled lik=
e
> > a valid empty mask and can generate a PAN acknowledgment.
> >
> > Patch 1 validates the EC reply before selecting a port or sending an
> > acknowledgment. Patch 2 moves the missing-event recheck to per-connecto=
r
> > delayed work. A real USB update retires only the matching recheck. The
> > existing two-second interval and the first-set-bit policy for a real US=
B
> > event are preserved.
> >
> > The IRQ wait and the mutable port-count bound were also raised in this
> > earlier review:
> > https://lore.kernel.org/r/20260607214621.9586A1F00893@smtp.kernel.org
> >
> > Testing was done against usb-next, building an arm64 Image and modules
> > at each commit. To exercise the firmware-facing behavior without moving
> > cables, substitute the D3 register reply at gaokun_ec_ucsi_get_reg()
> > and capture the connector argument to gaokun_ec_ucsi_pan_ack(). For a
> > two-port reply, use update mask 01 and port data 04 00 02 00. Queue a
> > right-port connector change and let the timeout expire: there should be
> > one D3 read and no D2 write. Next deliver a real 0x22 with update mask
> > 02 and port data 04 00 09 19: the driver should process the right port
> > and request an ACK for port index 1. A valid zero mask on a real 0x22
> > retains the no-port ACK. These cases replay EC outputs on the host and
> > observe the resulting firmware inputs. They do not emulate the EC's
> > decision to generate a new interrupt.
> >
> > The two patches use the existing EC API. The separate EC transport fix
> > is needed for the parent to report all short I2C transfers reliably.
> > This series does not add speculative firmware ACKs or change DP trainin=
g.
> > The isolated series has been tested in host-side replay. System suspend
> > and resume on hardware remain unverified.
> >
> > OpenAI Codex assisted with source inspection, the fixes, regression tes=
ts
> > and drafting this series.
> >
> > Thanks,
> > Lee Youngjoon
> >
> > Lee Youngjoon (2):
> >   usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
> >   usb: typec: ucsi: gaokun: Defer missing USB events per connector
> >
> >  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 138 ++++++++++++--------
> >  1 file changed, 85 insertions(+), 53 deletions(-)
> >
> >
> > base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
