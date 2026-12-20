Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788711;
	b=JfoWvXiraVgzD/+nDwTo8bOkrYnpvrL6qViCeJiEvDAL72d7j5f196GQgDBlpyfSUNBx
	 iBrbHBOlNt86/2Z16XOpyMsw7p318xp8NyppRkWe3yBMnFun5+UduSbUMIUpAc7AKO9qt
	 B8h2ZKfVtvK3IyRUS7Ym19a6FOSByrxsa1z3nJpczcWO7qJTLl61P2Sdn4F2eQ0er8ItE
	 tsE9+rceuRsRhi7JUGBM4SCmt+NZTHy4/a2ysT9R3tRNDmjYKYIn5Fn6kl7/2KC/5x7zV
	 LC4zYUmrE5ee5n282GhRet+nUrfWXdHoishFQY/h+E9b/sFTzecIH+//6pTB7Mt2y/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788711;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=e1S2u4y4sxPQGFLXq18Pc1lvFGHFw2czKuyPvyUrR0M=;
	b=qNLaQo7RPB2W6/XowAcjDGfAt7o6qg6/gML9cl1OuzfNQ1j3efOqFsT1bKaX9seTF6oB
	 MYY5xUh94t2ie/dYmbrz4wuwN9OZPO0ztWiUhqxAgvnIV//B3ZMftvGq0I5tTkkCiR+29
	 Jcuh3SHOfrNkvuEkvtTvllrcq/i0ThZTAFwe3qA8KNbsAUXPmv3R+wemJZSOxts13aUyR
	 pjGS+DIGRz9rEmBz0Sull+ZuPM1/O94OcTfr6NnxVvUoZpetpT19D2XW2Fz9momRemyu2
	 g6YSpXvwvGcXY7Yx7yGF9AQcNcv1rXwnjKTTpLaWzwCpkCgHNllsMsBfSFN0SH6mDNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iterationlab.io;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391E6606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iterationlab.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8654b652497so2265954a34.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:45:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797788710; x=1798393510;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1S2u4y4sxPQGFLXq18Pc1lvFGHFw2czKuyPvyUrR0M=;
        b=ouTptcbe4hcniEdzjA3Nj4Z0UapR6xdi7fPWwMvCVnTemMUclmKnNO3CRNZsHZCOwP
         Ji8rv4Wl2+dK3qKK5Mcaxd2YVf+RWRM7vBy0RyeEpaKCp2ZXx8DTie5v43mfb+wTD1xn
         uYH5u2dGeJB+fret8cmSJ33QvsCzKgdG/GPL82qWcIiL8ZsvJKJUkHCQ6reOQdODBEQE
         L1qySf5m4aTUtgzjt0kNF7JzabZN4bEKgDTLd9OHyLOWqSTfxbaWI5PJcVV9Yh5aO047
         e2g5VlDzGz3Zqhy2TyyuwQpTC2RyFvcBMRYyQ9g9E/hnafobsGcr/8tEnlqQZSO0d1hK
         BRpg==
X-Gm-Message-State: AB4q+uGN/wizZgEOTzCummpaNdFl/Pwy+hc5uX+GEFCKc0/fBQJxRyJu
	3Q2qUYSwl8quDxlYiuEOaP1H7MRyRkicnNerJpZGMZjhN5cy1lymydrByaHqWA==
X-Gm-Gg: AZFdTZc3TfPqb8tk0Z3/SpjR/VIIAyKi9l4XW59c2/uYL3gLFcjeSb7K8FXUHD0b8h9
	hXbogFirq8OQ6V98cV/Il06+vE2ErH+Xdc7QeBOe2Gy77a3aUMRozy00nWKAkbCAGv1K1M8n2nX
	54CwIgvUkSkc2eOL8JHxJBM+0FCtXjW1beWZdZHINnhBuc79MP2opEr+wBBPWFgk1hWJ1LaDTem
	bar523shIk1WZ43PG7XN3/uMCADsMm8hMvx3mZqYDT5cr+On/wTKHPLn2Ne77NHF95/bSUmrjHk
	EnG6hwrBTAlNUmV96AfH+pXSa8T/3WbD7VSQ5MS8pWTXlQRiEmB+GAckXOz79dRHKqkdGYWqOtl
	b67KUa8E+8OqBrfrdOWMKi30/0xGefzWx0xnecnI7CVYI286PW6SnTTM1zjjiiYZ610pgwdvhAB
	BD/foggD6IBKjwxtX8iLCPV8JBcjMnj1M/CXkBMD5Ui19PJlcX1HqxDhI1gbHsisTiEAYfe1PDL
	8eL9LphoEujACkYMuo9KnCuueHekBmqfQAvjlt6QNVLhb2iO78pbJKn4M9HQlxEqNWnj+KAeWK3
	wy5Uq6VpW+c7Irh4q4QPUDkTGeDsVq5ag6bmabPmB1RSwYa++5MI7YHFa6xqG+iokcs8N06c1Zx
	hbrWU5JSbQUjqn2emy9cfbPtEHMPn2dyPvqdV2v8XMmgHpKl9xdLhLhnQ4uye0R4+m9mtpmNkk8
	7YgQU/2w==
X-Received: by 2002:a05:6830:a201:20b0:864:5109:216c with SMTP id 46e09a7af769-8664ba97a1emr2802116a34.18.1797788709992;
        Sun, 20 Dec 2026 09:45:09 -0800 (PST)
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com. [209.85.210.48])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86659ba63fbsm3002316a34.15.2026.12.20.09.45.09
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 09:45:09 -0800 (PST)
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8654b652497so2265948a34.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:45:09 -0800 (PST)
X-Received: by 2002:a05:6830:34a7:b0:866:61f3:1a9d with SMTP id
 46e09a7af769-86661f31d15mr1501009a34.12.1797788709548; Sun, 20 Dec 2026
 09:45:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220173901.38248-1-aaron.ilift@gmail.com>
In-Reply-To: <20261220173901.38248-1-aaron.ilift@gmail.com>
From: Aaron <aaron@iterationlab.io>
Date: Sun, 20 Dec 2026 17:44:58 +0000
X-Gmail-Original-Message-ID: <CAPBNqWv==Pqj=7v0bH25rkG+Xb=tzyuf-FwaNXEHsYjwkoJ8VA@mail.gmail.com>
X-Gm-Features: Aa3M54pDEV4q-2AsZ7U2TY2wRPiSzaugFKZx2MN3lgzVPlaOH2SQqkS_0UA1bdA
Message-ID: <CAPBNqWv==Pqj=7v0bH25rkG+Xb=tzyuf-FwaNXEHsYjwkoJ8VA@mail.gmail.com>
Subject: Re: [PATCH] ALSA: hda/realtek: Enable mute LED on Acer Predator PT314-51s
To: aaron@iterationlab.io
Cc: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please disregard this one. I sent it to the stable list by mistake
while testing git send-email. The patch is going to the sound
maintainers and linux-sound for review, and will reach stable through
its Cc: tag once it is merged.


On Sun, Dec 20, 2026 at 5:39=E2=80=AFPM Aaron Lloyd <aaron.ilift@gmail.com>=
 wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> The mute LED on the Acer Predator Triton 300 SE PT314-51s (SSID
> 1025:1525, ALC295) stays lit whether or not the output is muted, as
> no quirk entry registers it.
>
> Probing with hda-verb shows the LED on GPIO2, lit when the pin is
> high. Add a fixup that sets it up as the mute LED and use it for this
> model.
>
> Tested on the PT314-51s: hda::mute is registered and the LED follows
> the mute key.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
> ---
>  sound/hda/codecs/realtek/alc269.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 2cc76b251dea..c0508c2b8eff 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -3607,6 +3607,12 @@ static void alc287_fixup_acer_micmute_led(struct h=
da_codec *codec,
>         }
>  }
>
> +static void alc295_fixup_acer_mute_led(struct hda_codec *codec,
> +                                      const struct hda_fixup *fix, int a=
ction)
> +{
> +       alc_fixup_hp_gpio_led(codec, action, 0x04, 0);
> +}
> +
>  /* for alc295_fixup_hp_top_speakers */
>  #include "../helpers/hp_x360.c"
>
> @@ -4577,6 +4583,7 @@ enum {
>         ALC256_FIXUP_ASUS_SPEAKER_COEFS,
>         ALC245_FIXUP_MINISFORUM_V3_MIC_NO_PRESENCE,
>         ALC287_FIXUP_TAS2781_I2C_DAC,
> +       ALC295_FIXUP_ACER_MUTE_LED,
>  };
>
>  /* A special fixup for Lenovo C940 and Yoga Duet 7;
> @@ -7518,6 +7525,10 @@ static const struct hda_fixup alc269_fixups[] =3D =
{
>                 .chained =3D true,
>                 .chain_id =3D ALC245_FIXUP_BASS_HP_DAC
>         },
> +       [ALC295_FIXUP_ACER_MUTE_LED] =3D {
> +               .type =3D HDA_FIXUP_FUNC,
> +               .v.func =3D alc295_fixup_acer_mute_led,
> +       },
>  };
>
>  static const struct hda_quirk alc269_fixup_tbl[] =3D {
> @@ -7566,6 +7577,7 @@ static const struct hda_quirk alc269_fixup_tbl[] =
=3D {
>         SND_PCI_QUIRK(0x1025, 0x1430, "Acer TravelMate B311R-31", ALC256_=
FIXUP_ACER_MIC_NO_PRESENCE),
>         SND_PCI_QUIRK(0x1025, 0x1466, "Acer Aspire A515-56", ALC255_FIXUP=
_ACER_HEADPHONE_AND_MIC),
>         SND_PCI_QUIRK(0x1025, 0x151e, "Acer Nitro AN515-45", ALC2XX_FIXUP=
_HEADSET_MIC),
> +       SND_PCI_QUIRK(0x1025, 0x1525, "Acer Predator PT314-51s", ALC295_F=
IXUP_ACER_MUTE_LED),
>         SND_PCI_QUIRK(0x1025, 0x1534, "Acer Predator PH315-54", ALC255_FI=
XUP_ACER_MIC_NO_PRESENCE),
>         SND_PCI_QUIRK(0x1025, 0x1539, "Acer Nitro 5 AN515-57", ALC2XX_FIX=
UP_HEADSET_MIC),
>         SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIX=
UP_ACER_MICMUTE_LED),
>
> base-commit: 48f4c2276a92de7f89ecd1dd1c6609bd20658ed3
> --
> 2.53.0
>
