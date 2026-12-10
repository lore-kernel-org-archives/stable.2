Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931737;
	b=ey/3dGzkiv+DIo06oIbr8mRAQK4yAW/uu6B2+YgfxRVx8673r/WD4gm8OYierjr0yFy3
	 r+61LxLWwtEgvjrFofbgOqGudYEJApGjCZbUs1e1H6eNbRQKRr3V/qjbm4PQaFCeVo9Yx
	 xYGtUoXrqmgd6S3Y/PIvZzPWJueSDYTrWtCe5EzUw1KJFnAxz0C53TBDcMFYM8RCUcAaZ
	 h5rMpjpZ+ktCvhTQ9zAAbNTfXOYitjlXch4c1Ps9F97nBBmxKTeSAh6ahpDdKdYW/ruVy
	 BTs0YZTVC2oYhIqWGLfZibJwr5wzvsvxMb4ryY6wkcutvWSHlHbzz7z4MyDEIM5LkMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/zv1t0VSHTN6sRv/j/bh6G05PMSL7iZXGgbHcgLoQd8=;
	b=s/cboKJui9jP5zsyqM+srevXmxlcoyPSZsxYMtNfQ3T1KqVXoFm+LA6QSc/RKPS5ljhF
	 YivcT7VF/sUqmL9ZBRGf07qXpeLMjDacz/mFe/HESd/Ag51D+/aiRgYfNHw/rQfzwZKjF
	 LBXP3FBeoS3ienwHURftAgi750wA8OcHV8i+UXodt8E67o8y1dj359YwgE5/8pdL5ssoD
	 dtd+88SYRDyX0wXUcPLPe36PwSUWXujcIuE2uO/+PwOPQsRNXsC/s/9MJ7h7g0tC14DHo
	 oEo9y0nlTnblTJhjlMsvJjiHP95wPlNgxrRVto+FwLoeGpCAgJ+/r60Po9KrTKTXlnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH1snMmb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2117606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2117606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH1snMmb
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4fb5d96b3so1852087b3.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796931735; cv=none;
        d=google.com; s=arc-20260327;
        b=rPTZ9sks7I5cNo8YIB0hLSwP6Dz4jlCwr4k57IE+JVi+X9zp31tdfnNRhLeoOtw4Ir
         q49f6IFZCRPlJd3ZEq7U5+fhdpX+UEN8cAS6hD0fqxY3jDYEwj+PA4p4jJftGJMiXPj4
         eXAcVEDXWzF9fivQ0rlktKbhJAQsuHj/kJCkr+LV7nxL/5wBQeZpJ2JuzQUeveIkeCCZ
         eflGxdeu2Z2doER59/zBwKpVsBfJxk2DtVpOmiZPG8dJvnNAR2fG9YPgNonGREIvFM5l
         zOiBNBPCD3DqLqrb2c6kLgFreum8kGfj1iqWJCkELtR0rsoKilIVJeCUOdULXNa+26Vw
         y68g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/zv1t0VSHTN6sRv/j/bh6G05PMSL7iZXGgbHcgLoQd8=;
        fh=J5PJwaqTusZDSJHdU77cESxKYD0Q1XOW3f0QZH4kWe4=;
        b=EV4DpjcwQGDok7NQfhME+mNtbtDFb6bCsWy23NMIjO2rxfDXlqdulkmujXlbO6HkcU
         Vhy165GwhC1gjaG0Ioaa6oOmbRVdv745onohdoP4IajwebJ57PSQbD+pRboiwKSMCLL7
         KXs0r5YlPODMfcb0RRToSNeKA1HkFPrw+C0mBhBz/pnrksCX2Md95dYggsIPjNK4nJ2U
         t5s3+HRJNG7ZIy+6xhKRS1R2+zHg5gdGl+WkeZBZ+KZATR9OUiHZpzff6vUnHTmtR5Ub
         42rC0UWOiikqqyalJjRFcfa1dTkj6h/Q61mF29hEatzvu1iywfByXl3U8pFjs33BpHaO
         plLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931735; x=1797536535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/zv1t0VSHTN6sRv/j/bh6G05PMSL7iZXGgbHcgLoQd8=;
        b=jH1snMmb/3Y7asCFbxnMmZGRY0a/mwXr3m09I6tPP4g6+WLA5D7SsuAIsFsdGCyu1+
         xiNKA+RIoy/IM5qvr+5+AJISxcegENF6swfd1f64XmMpxKTGbwjjOwepN7QrNzebUxGj
         awADkNOLcfQj6CNoe5cuUccFfXVrb73FH4A22ZculnZBDmi7Phlp0Qrjbxx44RkSLJCd
         q+H4YO68sqPCBM5Llc1cWRGWx7B+TVMnPd8cH422jbXYqc5nHKDtkNactrG7r5f9tDg5
         AJ/inwsuMDZNbHlJSC5PJ8T/d+D1uSM80zN9M7ftLcWkSmDxaGJ91jf35UrnsgOY3dxB
         KG/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931735; x=1797536535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zv1t0VSHTN6sRv/j/bh6G05PMSL7iZXGgbHcgLoQd8=;
        b=ORR37fE5snl1zu4UlqayepuwvYyWXB24TiEoVR5MCJA7cYpYs9yrIcpmhslXmxB5Pz
         JGqVfmrcZ00ChFvW0DEd487o6ZXUlBI8MXuLXZPGdwvD/l70S7TO1Q4d1GvovbJyNmEL
         tVgz39tbM0seYZCYzpwBxdEz396Fd+DpDmFu8Hl9yNg6VdCGKNSO769mLXl4hSg1wQ8M
         z8Wx2yFgXSJFCXVRCv+LrBKoNWSx8MRkf52Qhd6Bxoauda057HydgqWnGlJNnWmmh1E4
         2iGAyf7s9KdnhinUameG1UprKn7JTNy6ntZdzyadS1Y8ygc0546CpBim3XUhZ106Grew
         848A==
X-Forwarded-Encrypted: i=1; AL+hErEEAQ0YUsTd+m1J1GELie2EgU/aSY6jTLZwh1mjjVgqaFU++Pbg4zVdwMMSpLge5yN+WW2O+Ao=@vger.kernel.org
X-Gm-Message-State: APuU4Z8woOYD0n+gcobo7BlXeY21UB69W40BHjMZcxOPKRCeN04ckvaN
	fuJFANGC0v/ExRewaQgqc8GWzer1jHyE+qT7+WKNefZuA3puZaXPBj8st/qQwFrwqkl4dMBReXC
	SmEfGAwQO6hpWFRxDsZ5izjIrWI7Gsvs=
X-Gm-Gg: AZFdTZeo1yB93gpGFibbq1Nj4p/WkkDQowq0c5Bu+OVorLbKglZcOJ6a8do1sExu7il
	Tl2TsXrBOxu2VuPGUfbKC6HnajulYqpEkFBKzLALlmfbu8NXxzFFdfhXE6DSt/BFdaxD1x8aUE0
	MVXt2bT+CE02uGa2lWWrHdxbPQTzvJ5PhJzdXI0F34cQokVrJKX0MdWLpMUzc+8ImLDpoZXa+7E
	7z7tPorSKIB0HFpzv3XMEhfZVlnhxVGo98Q1QiDvo4bfPYwKTBx0oj6o3fjVc7+gzEFyjKvOP/b
	g/1pR08qGJ0O8rwKLAJH6mZbL+AGl+HR3Fl9kEwb1uVMkJ8jmTaH8jJ4J9JcGJH9oFN9BOMZku8
	KaNzyb9Tx6Q78jv/2/M6Mb0uTHIrON6Og338XfutdvOGqN28ymbSYH0yDnFVXXasXANYxaHT9FP
	5P9O5JF44Pf9BSqAuuUbBK/dA85pwi5odvrosx8SvG1OyxCCchwamKQ8ga2e0=
X-Received: by 2002:a05:690c:e3cb:b0:895:8474:3c6f with SMTP id
 00721157ae682-8b75e8c0341mr1166007b3.0.1796931735578; Thu, 10 Dec 2026
 11:42:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210164906.11827-1-simongomezarango123@gmail.com>
In-Reply-To: <20261210164906.11827-1-simongomezarango123@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 14:42:04 -0500
X-Gm-Features: Aa3M54o_hFACoyRU6JcBLapP5UwB7W7fu_8Fp28yvsb3E7STTTW8F1GmV7r8krE
Message-ID: <CABBYNZKsR8ycvJtyGhGGPQ_enNr2pMTh-btB8szB+vNd6JX_HA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN
 for Intel 3168
To: Simon Gomez Arango <simongomezarango123@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Kiran K <kiran.k@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Thu, Dec 10, 2026 at 11:49=E2=80=AFAM Simon Gomez Arango
<simongomezarango123@gmail.com> wrote:
>
> The Intel Wireless-AC 3168 (8087:0aa7, Legacy ROM 2.x revision 5.0
> build 25 week 20 2015) advertises HCI_Enhanced_Setup_Synchronous_Connecti=
on
> in its supported commands, but rejects every invocation with "Invalid HCI
> Command Parameters" (0x12). This happens for both CVSD and transparent
> (mSBC) air modes, so no SCO/eSCO link can be established and HSP/HFP
> headset microphones are unusable. Userspace (PipeWire) sees EINVAL on
> the SCO socket:
>
>   < HCI Command: Enhanced Setup Synch.. (0x01|0x003d) plen 59
>           Handle: 256
>           Transmit bandwidth: 8000
>           Receive bandwidth: 8000
>           Transmit Coding Format:
>             Codec: CVSD (0x02)
>           ...
>           Input Data Path: HCI
>           Output Data Path: HCI
>           Input Transport Unit Size: 0
>           Output Transport Unit Size: 0
>           Max latency: 10
>           Packet type: 0x0380
>           Retransmission effort: Optimize for power consumption (0x01)
>   > HCI Event: Command Status (0x0f) plen 4
>         Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
>           Status: Invalid HCI Command Parameters (0x12)
>
> The same failure occurs with the transparent coding format used for
> mSBC. The transport unit sizes are already 0 here, so commit
> 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for
> HCI data path") does not help this controller.
>
> The same headset works with this adapter on Windows, and with the legacy
> HCI_Setup_Synchronous_Connection command on Linux. Set
> HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for this device, as is already
> done for QCA and MediaTek controllers, so the core falls back to the
> legacy command.
>
> Tested on 6.18.67 with a Soundcore Life Q30 headset: with the quirk
> set, both the CVSD and mSBC HFP profiles establish SCO and capture audio
> from the headset microphone.
>
> The failure was diagnosed (btmon trace above) and this patch drafted with
> the help of an AI coding assistant (Claude, claude-opus-5-5). I reviewed
> the change and tested the result on my hardware.
>
> Fixes: b2af264ad3af ("Bluetooth: Add support for HCI_Enhanced_Setup_Synch=
ronous_Connection command")
> Cc: stable@vger.kernel.org
> Signed-off-by: Simon Gomez Arango <simongomezarango123@gmail.com>
> ---
>
> Notes:
>     Testing note: the identical quirk was tested as an out-of-tree btusb =
build on
>     6.18.67 (Arch linux-lts), where it fixes SCO for both CVSD and mSBC. =
This
>     exact patch against bluetooth-next has not been build-tested locally;=
 it
>     only touches the Intel quirks table and probe flags in btusb_main.c.
>
>  drivers/bluetooth/btusb_main.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index c18844e..1747ee3 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -70,6 +70,7 @@ static struct usb_driver btusb_driver;
>  #define BTUSB_INTEL_NO_WBS_SUPPORT     BIT(26)
>  #define BTUSB_ACTIONS_SEMI             BIT(27)
>  #define BTUSB_BARROT                   BIT(28)
> +#define BTUSB_INTEL_BROKEN_ENH_SCO     BIT(29)
>  #define BTUSB_QUALCOMM                 BIT(30)
>
>  static const struct usb_device_id btusb_table[] =3D {
> @@ -530,7 +531,8 @@ static const struct usb_device_id quirks_table[] =3D =
{
>                                                      BTUSB_INTEL_BROKEN_S=
HUTDOWN_LED },
>         { USB_DEVICE(0x8087, 0x0a2b), .driver_info =3D BTUSB_INTEL_COMBIN=
ED },
>         { USB_DEVICE(0x8087, 0x0aa7), .driver_info =3D BTUSB_INTEL_COMBIN=
ED |
> -                                                    BTUSB_INTEL_BROKEN_S=
HUTDOWN_LED },
> +                                                    BTUSB_INTEL_BROKEN_S=
HUTDOWN_LED |
> +                                                    BTUSB_INTEL_BROKEN_E=
NH_SCO },
>         { USB_DEVICE(0x8087, 0x0aaa), .driver_info =3D BTUSB_INTEL_COMBIN=
ED },
>
>         /* Other Intel Bluetooth devices */
> @@ -4628,6 +4630,10 @@ static int btusb_probe(struct usb_interface *intf,
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
>                         btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED)=
;
> +
> +               if (id->driver_info & BTUSB_INTEL_BROKEN_ENH_SCO)
> +                       hci_set_quirk(hdev,
> +                                     HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYN=
C_CONN);
>         }
>
>         if (id->driver_info & BTUSB_MARVELL)
> --
> 2.56.1

Sashiko flagged the following problem:

https://sashiko.dev/#/patchset/20261210164906.11827-1-simongomezarango123%4=
0gmail.com

And I have to agree, we can use the likes of
INTEL_ROM_LEGACY_NO_WBS_SUPPORT to set
HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN as well.

--=20
Luiz Augusto von Dentz
