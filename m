Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797887128;
	b=L9Vi4am4ItiUivGy7T5vGENY5JI2PR8nVCCCK0vRmVfO59mxsDXIWMT9P1tCutcaMtL9
	 dagp+d+xPq2iqPnVfgJoHw+a5mQChcEogrmjLIFaPNcp2YvT2HjEK3epNcRJruTZcsZ0z
	 Dc65LkPoyaeRvGYLxYXUqSmTRi8vFrjQysUHoMMcUqibfAunVGcHw56QcVUOe6YFKFLUF
	 iB9M3NETeyKpNQNAI18ied9+8jrWtdXpmPLTyVmlm/lUn6zFluyDCdQPSpvsEjGyK00La
	 Xrx3riyCPfx0xBJRWgcCNX+XYHEZB8VgxsVSwAzTr5PEn83USBQDGXWDKruy7YkSgFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Hv+1HzQ/itW9G8Xm8EmklcuMhFiuFIu+Rq/pVl4VRY=;
	b=hrC57jX6qRoZQT82ZIXG/3R6pHj6tYZCU1zdoPEsofZvkGt8mwa5o0WwM0e7MH1wzp9Q
	 T/P9xFAXaTm3Vde46mGbiPI7uqldvj/AaEl2CuVwhEolSLXh6IuVoCPQyfgquabTDjDJh
	 F6HKjvjoEJSIk3+yomXTFwhgEmhkjiEd1gOWWf/ZsCCCu3v/Oq3HVKZJjXgZGMzbfvPSg
	 S6YvWQyAjqxdsNFVkqhNpA1K8Ro29yP/aTJcFprpPmgLDmVCihQcy+pk9qmjKFdcDXBzS
	 cKGa4fmn3W3HFIna2Ig4XNe6mnPBt+UUzXNDGn7PmdKCI4KrAZsNsRi93ax+BEMUCoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7kjnfY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F58606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 21:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7kjnfY
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7dd924f6485so35540137.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:05:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797887127; cv=none;
        d=google.com; s=arc-20260327;
        b=KbvrDuXSqltK2FZkYtaMvUpj6Rx6rqJoqvvYNsB3CjxxVTn0FoIAwK0hWe10K6+xvn
         6Z/acwkJm+vs7ioz0hSPCDlayye7lWMSN0eQ8m1pPnznfumbTYKopGcdhTfqG7sg0k3O
         hl2gdbx9/Qvs92WRn8tt0euXLSEMVraKOxX6DGraOh8fr1wKuLBpTSJwDWVYiFPgb/90
         hUWCOXocbti8I0npxTp+h9lAgVrgRrHN3hOF3pozOgUVERIH+aa1BAoT3Rb7+We4kNh8
         +BiTn3kzvXoWS3Ew2RtOzCSCl9wCTMoHowvPCXwVYMcgndqXJvcljH+KxjXKTXKVeeyM
         Zwxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Hv+1HzQ/itW9G8Xm8EmklcuMhFiuFIu+Rq/pVl4VRY=;
        fh=E08AbxyL4LInHnV5+79pqHnFAIGHFWGc22XK/Kbs6Zo=;
        b=d2BNHZ6kzKSBAV3t/EhjcKsbStLyPwNMYTpfCaqNBzVBNlFziGUKjYU/qUX7UqRGnf
         hK8L8FQiG1BedagtIitaGB/a5f9pdOaUB//w11THWs67/0s2M7Bf8j1aLNxny6S7Er40
         IQAa9fqHhcMs2vE0aJnOyR/f2VTH3gMvtlgHy0y4RtrIqO98vBZoGlgfKxI0WdNxcJT1
         CTq1zPElFQzP4P+UOAYYfMOGCIbuP7rydZa6qWmDXDb/Na2Sc10loPeL4S+R0AMzvlN7
         dZmR597e6bjbDxjCDbK1rR4s6PFP0qCoFF0uWlFHAMiT35CEb6dQVURXHP/g1tG40Zwt
         nRjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797887127; x=1798491927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Hv+1HzQ/itW9G8Xm8EmklcuMhFiuFIu+Rq/pVl4VRY=;
        b=Tv7kjnfYVzdZIg3XSdcr79qQ5gLnis83X8d4jIv9PkMlT8+z+dWEuY4rH3hvEw85jI
         CN28nxIOw9ac1e05vsgDYRbv2aSSkTUHqxpkMe6ahiyhxtDC7FSiQBXtltGH4y+AI3C0
         9uLdWAvsI9AaM2e3utb1phL0WECw5uK+URAw+G4Jl1SVXRIzLdAEPm3bPCmq76uRHHcO
         2lTAIDoNO9n/6yZcZ4Q4iWLRSwwcxO3sFRzjwS+kLIJVhtOpkjJmV6ZZvvl9668J33cq
         ArUXNxwg+DDu0XsIPg9uvv2lbLepnBhV6RIbFWqoIuirix7Vqpxedhp+VidKeLUm+BdP
         2fAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887127; x=1798491927;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Hv+1HzQ/itW9G8Xm8EmklcuMhFiuFIu+Rq/pVl4VRY=;
        b=fXCnzxAHzRFVVJblrqHoWq94Zb3Xs2EpDknTnwgbpIXN6nlYx9DCDDVbxLbtbdIqFF
         2j375tzjit9Z1iyUDS5bWu5leImtNUFCHhDRc6D7yDIlTlgV68xT4OX0/92fZfMDJxVt
         c/Y7kE9XDk/dCeWKrybpavinxb/z6POwnhnBu2PKlBPYnqfZgJu4Gtm0XNjUHskkMR34
         e2G65Ua3clGHY7TQc+JT27qkTCTXKNZhGZ9djKcJAlOjEF9vWMdSO+vXi4JGxzE/j22q
         F439RexuFN7DC/7RmiXnzIzefywoy81xboYUltZzp3teOzkVvHKowteezL9Z+6Fyx1Wp
         eiLw==
X-Forwarded-Encrypted: i=1; AL+hErFWJqDG+R0no3+oBVx2vX9RwRV6J5wUiVeoszKBPYFIcZzEXF1rVMDHd0zM/cxSvay4bHF2nWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbVultScYmIfSXF22zIFnyuFZiULmv/kBuZb9SyWzH+JGyCSZi
	ip3+uiHZXHuXL48nPvFpO2b9t93Vr1fi2o9K3zlEJIyu0jwa3SHfPw1IojMyS6h6L++lnVHjnHA
	ttrtJ9uFUIe/S0EfH9//Hdwmx0NnPLCQ=
X-Gm-Gg: AZFdTZfl4muNrqQ79L6WX/rchoF+7T94Ny4rG9tWfSDPfuS7rcbqTsKAIHtYnPZKBwu
	l2+dRX8WNbgO11iGH1Uqj4l3fXrQMdTLkH/Yv2f9CYulsvrTkp8vB5T3R6BPjc9CN4n9nrnWJ5x
	xT8wvrwk5oKEiwvu/cKlfys2ubjoCDaitzMjX7p4bZ0ZFgltrep4kQCMUGJUQTMhrLEIGwILmgG
	xRbpbmsUP8PSoP8HrIAC76AiDdau/RpFDPtXWgDKlf+aR1Y2pye3EIppXpeXoNZG494K4WtcT53
	NKwEE3AuHkJRPEjNP3giEehuoDjprDe/6Wr+PpSO2hEPjn5widtmKaGnucK+tf3vyIYvhPukMs1
	SAlA6Mo9uXoFOSm8M41t+9HkllC5IP0ZwRCdAC/Wtk6h5+vHyAqolyqKsyMAdxb9rGJPqVY4rQI
	Lfh0wGTLE1JI49tnvkUqv+Y+BJVEx/j5VEjPsCJ/87QX00T42g8Lf3Kytamok0QlsYe4ok2HdB6
	GvR
X-Received: by 2002:a05:6102:3e95:b0:7d2:75bf:2fd6 with SMTP id
 ada2fe7eead31-7ddc000cafemr19767137.18.1797887127185; Mon, 21 Dec 2026
 13:05:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220-xps9520-psr-setup-time-v2-1-096a6da87027@gmail.com> <7a7fd25fba2ff84d250ed0ce757ce21746a7d325.camel@intel.com>
In-Reply-To: <7a7fd25fba2ff84d250ed0ce757ce21746a7d325.camel@intel.com>
From: Ani Aggarwal <antiani100@gmail.com>
Date: Mon, 21 Dec 2026 13:04:51 -0800
X-Gm-Features: Aa3M54owmh2PZgyvZSK-SrewJAdV-08e96GxAI6MGL_Np1h3GOVKyzswgmfN7Kw
Message-ID: <CAOE9uVasDGw6KZRFK4sbwATWVs=4rKwaY6TCxjWN1dF43j4y1A@mail.gmail.com>
Subject: Re: [PATCH v2] drm/i915/psr: Add quirk to ignore PSR setup time on
 Dell XPS 15 9520
To: "Hogander, Jouni" <jouni.hogander@intel.com>
Cc: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, 
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, 
	"jani.nikula@linux.intel.com" <jani.nikula@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jouni,

Yes, that solves it, thanks!. I tested it on this machine: the quirk
applies, PSR1 is enabled, and at idle the package now reaches PC6 and
PC8. Thanks for explaining the Windows value, and sorry about the v2
commit message.

v3 sets the setup time to 220 us and drops the display version check:
https://lore.kernel.org/all/20261221-xps9520-psr-setup-time-v3-1-7e9a47e21e=
b1@gmail.com/

Cheers,
Ani

On Mon, Dec 21, 2026 at 2:56=E2=80=AFAM Hogander, Jouni
<jouni.hogander@intel.com> wrote:
>
> On Sun, 2026-12-20 at 23:43 -0800, Ani Aggarwal via B4 Relay wrote:
> > From: Ani Aggarwal <antiani100@gmail.com>
> >
> > The Samsung OLED panel (EDID SDC 0x414d, sink OUI ba:41:59) in the
> > Dell XPS 15 9520 reports a PSR setup time of 330 us: DPCD 0x071 bits
> > 3:1 are 000b, the default encoding. Its only mode, 3456x2160@60 with
> > a
> > 528.19 MHz pixel clock, htotal 4016 and vtotal 2192, has a 32 line
> > vertical blank of about 243 us. intel_psr_entry_setup_frames()
> > therefore rejects PSR on this display version 13 (ADL-P) platform:
> >
> >   PSR condition failed: PSR setup time (330 us) too long
> >
> > so the panel never gets PSR, DC5/DC6 are never entered and the
> > package
> > does not go below PC3 with the panel on.
> >
> > Forcing the check to pass (a 220 us setup time, which fits the
> > vblank)
>
> I don't see 220 us setup time anywhere in the patch? I just see
> intel_psr_entry_setup_frames returning 0 when quirk is applied.
>
> > lets PSR1 enable. The sink enters self refresh on a static screen, no
> > PSR aux or sink errors were seen, and idle package C-state residency
> > moves from PC2/PC3 to PC6 and PC8.
> >
> > Intel's Windows driver also overrides the PSR1 setup time for this
> > panel. Its registry key on this machine (driver 32.0.101.6881, INF
> > section iADLPD_w11_DS, matched on
> > PCI\VEN_8086&DEV_46A6&SUBSYS_0B191028)
> > contains
> >
> >   "Psr1SetupTime_4C834D41000000000000"=3Ddword:00000002
>
> That value means 220us.
>
> >
> > where 4C834D41 is the panel's EDID manufacturer and product ID (SDC
> > 0x414d). The other panel choice for the XPS 15 9520 (SHP 0x1516) did
> > not have this entry.
> >
> > Before display version 20 the setup time is only compared with the
> > vblank length and is not programmed into the hardware, so add a DPCD
> > quirk for this machine and panel that skips the check.
>
> I don't see display version being related at all. Panel is just
> informing wrong PSR setup time in PANEL SELF REFRESH CAPABILITIES dpcd
> offset.
>
> >
> > Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17943
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ani Aggarwal <antiani100@gmail.com>
> > ---
> > I've been running v1 backported to 6.18.64 as my daily kernel since
> > Nov 24 (about four weeks) with no PSR errors or display problems. v2
> > only moves the display version check and adds comments; build-tested
> > with W=3D1 on drm-intel-next.
> > ---
> > Changes in v2:
> > - Keep only the quirk check in intel_psr.c; move the display version
> >   check and its comment into quirk_ignore_psr_setup_time() (Jani)
> > - Note in the commit message and a code comment that Intel's Windows
> >   driver also overrides the PSR1 setup time for this panel (Jouni)
> > - Rebase on drm-intel-next
> > - Link to v1:
> > https://patch.msgid.link/20261127-xps9520-psr-setup-time-v1-1-692c17859=
301@gmail.com
> > ---
> >  drivers/gpu/drm/i915/display/intel_psr.c    |  3 +++
> >  drivers/gpu/drm/i915/display/intel_quirks.c | 27
> > +++++++++++++++++++++++++++
> >  drivers/gpu/drm/i915/display/intel_quirks.h |  1 +
> >  3 files changed, 31 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_psr.c
> > b/drivers/gpu/drm/i915/display/intel_psr.c
> > index 6c68d63a2..e50b95a5c 100644
> > --- a/drivers/gpu/drm/i915/display/intel_psr.c
> > +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> > @@ -1347,6 +1347,9 @@ static int intel_psr_entry_setup_frames(struct
> > intel_dp *intel_dp,
> >               return -ETIME;
> >       }
> >
> > +     if (intel_has_dpcd_quirk(intel_dp,
> > QUIRK_IGNORE_PSR_SETUP_TIME))
> > +             return 0;
> > +
>
> How about doing same thing as in Windows. I.e. quirk psr setup time to
> 220 us:
>
> if (intel_has_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME))
>         psr_setup_time =3D 220 us;
>
> Is that solving your problem?
>
> >       if (intel_usecs_to_scanlines(adjusted_mode, psr_setup_time)
> > >
> >           adjusted_mode->crtc_vtotal - adjusted_mode-
> > >crtc_vdisplay - 1) {
> >               if (DISPLAY_VER(display) >=3D 20) {
> > diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c
> > b/drivers/gpu/drm/i915/display/intel_quirks.c
> > index ec3a79c87..ab02aa2fc 100644
> > --- a/drivers/gpu/drm/i915/display/intel_quirks.c
> > +++ b/drivers/gpu/drm/i915/display/intel_quirks.c
> > @@ -94,6 +94,22 @@ static void quirk_disable_edp_panel_replay(struct
> > intel_dp *intel_dp)
> >       drm_info(display->drm, "Applying disable Panel Replay
> > quirk\n");
> >  }
> >
> > +static void quirk_ignore_psr_setup_time(struct intel_dp *intel_dp)
> > +{
> > +     struct intel_display *display =3D to_intel_display(intel_dp);
> > +
> > +     /*
> > +      * Before display version 20 the setup time is only checked
> > against
> > +      * the vblank length, not programmed, so the check can be
> > skipped
> > +      * for panels that report a setup time they don't need.
> > +      */
> > +     if (DISPLAY_VER(display) >=3D 20)
> > +             return;
>
> I don't really see need for display version check at all. This quirk is
> not supposed to be set on on device that doesn't need it. Anyways it is
> not related to display version at all as mentioned above.
>
> BR,
> Jouni H=C3=B6gander
>
>
> > +
> > +     intel_set_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME);
> > +     drm_info(display->drm, "Applying ignore PSR setup time
> > quirk\n");
> > +}
> > +
> >  static void quirk_disable_psr2(struct intel_display *display)
> >  {
> >       intel_set_quirk(display, QUIRK_DISABLE_PSR2);
> > @@ -303,6 +319,17 @@ static const struct intel_dpcd_quirk
> > intel_dpcd_quirks[] =3D {
> >               .sink_oui =3D SINK_OUI(0x00, 0x22, 0xb9),
> >               .hook =3D quirk_disable_edp_panel_replay,
> >       },
> > +     /*
> > +      * Dell XPS 15 9520 with the 3.5K OLED panel. Intel's
> > Windows driver
> > +      * also overrides the PSR1 setup time for this panel.
> > +      */
> > +     {
> > +             .device =3D 0x46a6,
> > +             .subsystem_vendor =3D 0x1028,
> > +             .subsystem_device =3D 0x0b19,
> > +             .sink_oui =3D SINK_OUI(0xba, 0x41, 0x59),
> > +             .hook =3D quirk_ignore_psr_setup_time,
> > +     },
> >       /* Dell XPS 16 DA16260 */
> >       {
> >               .device =3D DEVICE_ID_ANY,
> > diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h
> > b/drivers/gpu/drm/i915/display/intel_quirks.h
> > index c64d0fc39..1d05fd439 100644
> > --- a/drivers/gpu/drm/i915/display/intel_quirks.h
> > +++ b/drivers/gpu/drm/i915/display/intel_quirks.h
> > @@ -25,6 +25,7 @@ enum intel_quirk_id {
> >       QUIRK_DISABLE_PSR2,
> >       QUIRK_ENABLE_DPCD_BACKLIGHT,
> >       QUIRK_ALLOW_EDP_JOINER,
> > +     QUIRK_IGNORE_PSR_SETUP_TIME,
> >  };
> >
> >  void intel_init_quirks(struct intel_display *display);
> >
> > ---
> > base-commit: cc523b0b9a50a29cdefb23b51a53850df4def4e9
> > change-id: 20261124-xps9520-psr-setup-time-c24d3512cf2b
> >
> > Best regards,
> > --
> > Ani Aggarwal <antiani100@gmail.com>
> >
