Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798592191;
	b=VXT/1OR/s6Cif7n3kFKAGNouosY4vdrubJ1zxyHWsxu1IoAQOAO4imDk0BaVOf+kwthz
	 MZd/qqkluln3Ad6LBJbvS68qYGOE9RilZtffzkxk7glhUWoOrsAjpmWD1dWAred+h/Jha
	 C2bkJP22RrhncLfM3eTpOkWaIcqAlM98IlhWbcnL+3j8E8YMFMur1E2HmclC3fxiVZf8Y
	 e4e2mbA9NPO3GfD6XMf3+mqZp97tpHFNJJ74MSr1Webw4WIYz2tQ8Na2GeSGhEmfBfgwX
	 2jo9/6VGKJvLE+G4251hRvI5E08hSX6vnDMpDHJdR69WUksECIPYvAXEGxK7GMMFzcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9hDxpSQeEw4M/wDghFjeQQ4ByqH9SGItieHzYQMzqco=;
	b=z0bqhYtXzw4SEIrTj9/88mZtOO1kqVtc2xXY7T6K7zKwgJM8Yp9g3X6/Y2k0DcTIRAZA
	 MwPi8SDeOsOjCStK6bvjDCFF2DGKJDTnZ+nVn6YKeKCQNfltXOBZ/CvZBpeqjQih4c3Yg
	 JaqwVd/sW8k7Ei4DvTLRYtFJY4JsJNazMh6E/DgyraRigFVKgxoX420q+RbN2b4Vsqrcg
	 58iB0pJHiVfqgCI+NDG5MsSQxgSEKBOaOB8ffA05diK8MBRMav4tA8a97fqekEdZgrHFH
	 G7icUN21fNH0RUbmhpVHJps53a72kipEsHn8Wnxft6TxBwt0vIebQ6g9z/0mMBllCow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGHZHwyI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76163606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76163606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGHZHwyI
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a36d8defb4so1580070241.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 16:56:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798592190; cv=none;
        d=google.com; s=arc-20260327;
        b=eSNF3+NO5VUjYnEQvPyEBzR40UHlFjEwEoWbaV7xpiD6zj3N6cCrMd4iZEMeaVEkx4
         ZH0I1lyDWQPdcE1STiYAcGuUo0+AH/UH4NEPTyqxB/yMPMRjCaGIFDY9r/TzyXP/7GLT
         EXflB6Fg4U1gUMxrw2YenCq3F8HdkdQRbWJY52G2e584nH8miyeTgBc3hhMdzd0SR4zA
         9S3WGrKops+ll3mADYJBEfwfv52Op5Rw4+/jgDpp8RVwfaM9+xHojo65bZ7TerfBHDeP
         5TFasW3MaAsiIX92VguSMHs7JQU1H7lQorGQ8smZxRCJNOPHg7SYw5eW/xW2fhtixnNC
         bb7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9hDxpSQeEw4M/wDghFjeQQ4ByqH9SGItieHzYQMzqco=;
        fh=hOOuAeux8EJ0wQZ7cZWxM9oEwVEvzOpJn25Z+AIuwzY=;
        b=LcEhwMDGRxSrEd1xVaxGWnR+Jkejh78eB/pz2mdVSfjuDYssCprl7nqflWm/GBn3Jr
         46VcWFkZrvJZ/FefefH5MSC7LSlLht401EWJgD4Ye0hxYErZqzToDFTyRJQ2t9RUdKAf
         7dAPWVbMtud7tdpLj792eWYLviiHIlQ+ZX5N+VVeFCQUVX/8Y/wwwasSylKOiHuV3LFY
         qmGnOlF0ArOa8yvSsVLiZuk0ptg97by3x4vfRcAItvd5GYC3ZaRbRDWHryd3ZT5FUd8Q
         oKWe7cOEHsZFclrcp6CgqulNm4lumEMj7+FjqwffFCyCFj/flV8FVuSE9XBajKs5vxbW
         8Z3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798592190; x=1799196990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9hDxpSQeEw4M/wDghFjeQQ4ByqH9SGItieHzYQMzqco=;
        b=iGHZHwyI12ImGjHtO10vCHuJMAkf8XOUA0nio+zMB9k+Vg/CoOgU1qZrGadf8Knzt5
         rFti3PPLFeUpwDAU6nuWI4XLeqmxZgMccaEdZPI4LxCJg3aOyS22qhPVZU7SnjYUxAUB
         bGtqKPN7an2KKDZ63wYVaVhiI79Gx1s6F/8owNuVT3DgoSScWTfHdm2rGNSS90k1ixoC
         8/XttvwOBr8hjDO589QzOTeHibFmkGIJEOgwOF/z8LJSPj99bwAnuQ/hFT6ykxEzAFum
         LnBAMe0lNJhOrC6v1hgAuYjviZvrfyI8MMqiD/6pOqvvfFKTgTyr21h+ifvZolomhvVn
         tacg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798592190; x=1799196990;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hDxpSQeEw4M/wDghFjeQQ4ByqH9SGItieHzYQMzqco=;
        b=jipkq33iiF60cig+EfCKG3w+LSzNx0l9bhSRdRsEacpaOM7MfQBkOWTFaNRSC5kClY
         ZGolnak+znp7JkXyaCf0dGG3OkeNHZWEPMLXsZ43vhnHYa9cwnwa1A4W4VHOB3QX/Usv
         kUJzRkNL4nNsbpwdYZrM4KcD2suHX61rTVpXa0NpXX+hs2+hO2sApnn3locA35CWg65F
         CoZz0mi8w7AKpdUPBjUo6Y2bWYNIQeNuZdLwZE5nB4K8nIiz5HLMFMlljFC9ZjpNhqDA
         kJWRorxUompUiVUeOpSYx062+kArq9bRVTiO47N7UFy0BcQewg3RRFZlZeuKE5X305y4
         HnRw==
X-Forwarded-Encrypted: i=1; AL+hErGpy/cu05AswV3gqZhxgtH/ASsh3wBk4N3t0eaA4ECU0sfjsaDRTsITtOQBxQXt3ztR2DGkXiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0R8uYhOez47HrT/v8OX5ev4edc/dQ1f9QMdMfalSQhDMPLee3
	+piUr8olavqEKmnOforZz4gDLkLxasyhJJcYY4+lMbpLC38lszGfwZ8SjPbYbNlYqq+wQ5nYZvY
	YdzvJUvGBJKD8PZg2pcmuKyjw8IC/nRc=
X-Gm-Gg: AZFdTZeIzeLkgoSSHTtsH2EzMi+wfLj7C++TlXJeMCMyExf7OZeEhWFlKbZdSsexHGL
	mZ8iQt6A1FhGuqG4JzJI0nkl9H4Rj7GXCO2ZICpb9ljnrV1PWgQQ5Okvzj8oGhIxv9Iul7ocI5H
	w+9bWQxUr/m8vByjOOJV/TaDLtV9QkiiZZVf6+kp0uVDhgYCuh0Yll2Jsg+WLBVL/4gPXQWdfNO
	d6KKmbz5pmxyCcuQjEsyMUDgofgyGNaWrqxjVIeoaFsLhgJe6gio4sLuolYsk8CMvkfUhCTcrwh
	fvzf3JQmA2tGOs4cIbno0PQmSPfAZ5gMdoXJST3wPTgz0UtR1aCQoLTYpkMVgYhY08h95iSS6yE
	eRunSCXR/cZNvUyMahgrwZU02i2FboDB3UT11574gMI/lfW7A6tpbuWLB5A9Mp4QupjKZJbAqT2
	qsda11Xgj3FEi7D8raBL3Uv6cyZRE0+zfHVIeBemNuUU0sSg==
X-Received: by 2002:a05:6102:5049:b0:7d2:7c63:5a08 with SMTP id
 ada2fe7eead31-7ddc006a9e6mr6650463137.32.1798592190310; Tue, 29 Dec 2026
 16:56:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-xps9520-psr-setup-time-v3-1-7e9a47e21eb1@gmail.com> <07936516da47cc59375c58ad86dc12d3a3c1cc7f.camel@intel.com>
In-Reply-To: <07936516da47cc59375c58ad86dc12d3a3c1cc7f.camel@intel.com>
From: Ani Aggarwal <antiani100@gmail.com>
Date: Tue, 29 Dec 2026 16:55:54 -0800
X-Gm-Features: Aa3M54qBBXwVtHf3SLQWS0OzSTNcIok3_9T4FMSGaE9HB8MJAbWWfnDztcCvQo0
Message-ID: <CAOE9uVZUcHcUMPaO5VFa+4=-C9niLoWy+_XAP1uug2uUcyTTLA@mail.gmail.com>
Subject: Re: [PATCH v3] drm/i915/psr: Add quirk to override PSR setup time on
 Dell XPS 15 9520
To: "Hogander, Jouni" <jouni.hogander@intel.com>
Cc: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, 
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, 
	"jani.nikula@linux.intel.com" <jani.nikula@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jouni,

Thanks for the review! v2 and v3 didn't show up on intel-gfx or intel-xe..
I think they're held for moderation because I sent them through the B4
Relay; I've asked the list owners to approve v3, or if you known
someone who could release it / start the CI that would be great too!

Happy holidays,
Ani

On Wed, Dec 23, 2026 at 3:40=E2=80=AFAM Hogander, Jouni
<jouni.hogander@intel.com> wrote:
>
> On Mon, 2026-12-21 at 12:56 -0800, Ani Aggarwal via B4 Relay wrote:
> > From: Ani Aggarwal <antiani100@gmail.com>
> >
> > The Samsung OLED panel (EDID SDC 0x414d, sink OUI ba:41:59) in the
> > Dell XPS 15 9520 reports a PSR setup time of 330 us: DPCD 0x071 bits
> > 3:1 are 000b, the default encoding. Its only mode, 3456x2160@60 with
> > a
> > 528.19 MHz pixel clock, htotal 4016 and vtotal 2192, has a 32 line
> > vertical blank of about 243 us. intel_psr_entry_setup_frames()
> > therefore rejects PSR on this ADL-P machine:
> >
> >   PSR condition failed: PSR setup time (330 us) too long
> >
> > so the panel never gets PSR, DC5/DC6 are never entered and the
> > package
> > does not go below PC3 with the panel on.
> >
> > Intel's Windows driver overrides the PSR1 setup time for this panel
> > to
> > 220 us. Its registry key on this machine (driver 32.0.101.6881, INF
> > section iADLPD_w11_DS, matched on
> > PCI\VEN_8086&DEV_46A6&SUBSYS_0B191028)
> > contains
> >
> >   "Psr1SetupTime_4C834D41000000000000"=3Ddword:00000002
> >
> > where 4C834D41 is the panel's EDID manufacturer and product ID (SDC
> > 0x414d) and the value 2 means 220 us. The other panel choice for the
> > XPS 15 9520 (SHP 0x1516) did not have this entry.
> >
> > Add a DPCD quirk for this machine and panel that does the same. 220
> > us
> > is 29 lines in this mode, which fits the vblank, so PSR1 gets
> > enabled.
> > The sink enters self refresh on a static screen, no PSR aux or sink
> > errors were seen, and idle package C-state residency moves from
> > PC2/PC3
> > to PC6 and PC8.
> >
> > Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17943
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ani Aggarwal <antiani100@gmail.com>
>
> Patch looks good to me. For some reason it is not visible in Patchwork
> or in https://lore.kernel.org/stable/?t=3D20261222081616. You previous
> versions are there. Anyways:
>
> Reviewed-by: Jouni H=C3=B6gander <jouni.hogander@intel.com>
>
> We still need CI results before merging this.
>
> BR,
> Jouni H=C3=B6gander
>
> > ---
> > Tested with v3 backported to 6.18.64 on the XPS 15 9520: the quirk
> > applies, PSR1 is enabled and the sink stays in SRDENT on a still
> > screen. Two 60 s idle runs on battery spent about 20 % in PC6 and
> > 52-55 % in PC8, with no PSR, aux or underrun errors in the log. v1,
> > which skipped the setup time check instead, was my daily kernel from
> > Nov 24 with no display problems. Build-tested with W=3D1 on
> > drm-intel-next for i915 and xe.
> > ---
> > Changes in v3:
> > - Override the setup time to 220 us, as the Windows driver does,
> >   instead of skipping the setup time check (Jouni)
> > - Drop the display version check (Jouni)
> > - Rename the quirk to QUIRK_PSR_SETUP_TIME_220US and reword the
> >   commit message to match the code
> > - Link to v2:
> > https://patch.msgid.link/20261220-xps9520-psr-setup-time-v2-1-096a6da87=
027@gmail.com
> >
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
> >  drivers/gpu/drm/i915/display/intel_quirks.c | 20
> > ++++++++++++++++++++
> >  drivers/gpu/drm/i915/display/intel_quirks.h |  1 +
> >  3 files changed, 24 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_psr.c
> > b/drivers/gpu/drm/i915/display/intel_psr.c
> > index 6c68d63a2..f42baad13 100644
> > --- a/drivers/gpu/drm/i915/display/intel_psr.c
> > +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> > @@ -1340,6 +1340,9 @@ static int intel_psr_entry_setup_frames(struct
> > intel_dp *intel_dp,
> >       int psr_setup_time =3D drm_dp_psr_setup_time(connector-
> > >dp.psr_caps.dpcd);
> >       int entry_setup_frames =3D 0;
> >
> > +     if (intel_has_dpcd_quirk(intel_dp,
> > QUIRK_PSR_SETUP_TIME_220US))
> > +             psr_setup_time =3D 220;
> > +
> >       if (psr_setup_time < 0) {
> >               drm_dbg_kms(display->drm,
> >                           "PSR condition failed: Invalid PSR setup
> > time (0x%02x)\n",
> > diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c
> > b/drivers/gpu/drm/i915/display/intel_quirks.c
> > index ec3a79c87..039268a4f 100644
> > --- a/drivers/gpu/drm/i915/display/intel_quirks.c
> > +++ b/drivers/gpu/drm/i915/display/intel_quirks.c
> > @@ -94,6 +94,14 @@ static void quirk_disable_edp_panel_replay(struct
> > intel_dp *intel_dp)
> >       drm_info(display->drm, "Applying disable Panel Replay
> > quirk\n");
> >  }
> >
> > +static void quirk_psr_setup_time_220us(struct intel_dp *intel_dp)
> > +{
> > +     struct intel_display *display =3D to_intel_display(intel_dp);
> > +
> > +     intel_set_dpcd_quirk(intel_dp, QUIRK_PSR_SETUP_TIME_220US);
> > +     drm_info(display->drm, "Applying 220 us PSR setup time
> > quirk\n");
> > +}
> > +
> >  static void quirk_disable_psr2(struct intel_display *display)
> >  {
> >       intel_set_quirk(display, QUIRK_DISABLE_PSR2);
> > @@ -303,6 +311,18 @@ static const struct intel_dpcd_quirk
> > intel_dpcd_quirks[] =3D {
> >               .sink_oui =3D SINK_OUI(0x00, 0x22, 0xb9),
> >               .hook =3D quirk_disable_edp_panel_replay,
> >       },
> > +     /*
> > +      * Dell XPS 15 9520 with the 3.5K OLED panel. The panel
> > reports a PSR
> > +      * setup time of 330 us. Intel's Windows driver also
> > overrides it to
> > +      * 220 us.
> > +      */
> > +     {
> > +             .device =3D 0x46a6,
> > +             .subsystem_vendor =3D 0x1028,
> > +             .subsystem_device =3D 0x0b19,
> > +             .sink_oui =3D SINK_OUI(0xba, 0x41, 0x59),
> > +             .hook =3D quirk_psr_setup_time_220us,
> > +     },
> >       /* Dell XPS 16 DA16260 */
> >       {
> >               .device =3D DEVICE_ID_ANY,
> > diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h
> > b/drivers/gpu/drm/i915/display/intel_quirks.h
> > index c64d0fc39..85576e218 100644
> > --- a/drivers/gpu/drm/i915/display/intel_quirks.h
> > +++ b/drivers/gpu/drm/i915/display/intel_quirks.h
> > @@ -25,6 +25,7 @@ enum intel_quirk_id {
> >       QUIRK_DISABLE_PSR2,
> >       QUIRK_ENABLE_DPCD_BACKLIGHT,
> >       QUIRK_ALLOW_EDP_JOINER,
> > +     QUIRK_PSR_SETUP_TIME_220US,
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
