Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035955;
	b=a2gHWP4ygyhGMtbVXW7kDQFtfjIQ+A44j7k9oMbgGa4am7RRAnupXSn4IxQT0tN1DBAn
	 qJv8mCTPqRYYQFgTXKyLNIx69Pvj7KhGNhEqlNyOinowgoC9yboP+soxbDDhaiQBySLgC
	 oXF+O3qVWzZBMiV66r7QNxKsRmQNgKBckf8Shc3AFYLsFUQ8R9fgH/JlIhkqYaMGiSPf9
	 y3a/KDLKGRKAsW3LLuLAp6xlXmOONA6p0Dh0dlxWg822uQAaTa+jzVw2wmQMZdJJi+rDk
	 FhQnWdbzwQ7yaobVNfJ5ugCSB9+MhsfutCUIxw0C8qECEHvC5l0IiqvqcV7/uyuaWXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
	b=Nt2Cba8bswK2VNbofuJLHLn+ofSw2gEPX2HLnNYC9OR6PmV4zjCllODSej7vWS8z1zkq
	 n+Tu2PSHOKwZVha6Hs/SAEdf5Jn7/nYLChU3kbmwmQOyl/6pKN9PXj74GMj2DHc7ehvx8
	 G2jjBrgZELKPKXW6v3/iJIQT3oqaEbkGLcrG94GQWabCxLyoFUSotZZNbBGht5Nm0V5wf
	 FzGtuBYQPoK0nesGFkpkwIHK/pfqzrXeirhB5Z29y7vIV5s0/YTwXt7GZyI+zXZaJWJnJ
	 Ncwabkd/Hob7AtD06m2upG7qyXHKeTGh7O1kThPVnt8ImaYKEz3Y7wLSJRdOV5XfHEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RBjNSxDv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7473A606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 14:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7473A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RBjNSxDv
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f79ad9e321so4723375ad.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 06:25:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035955; cv=none;
        d=google.com; s=arc-20260327;
        b=osCZ4Q7oFe5b7EUOA1tUyD6wOj9W1Ur3KS3mxGZ7pirHt5ofl8mooSsPWRzbe8jo8n
         RlfihkcZ5Cj5HFdTvkvmPkVkdZ6ogXa7QLxqVhzGOkpmK9txdqbu1Q1p7DL/7Qf3aw/6
         TDsdNaAyYEyuUJQF/a6F3czyKfgbE3vcweJT1js3uH6mHEkN8DkNHaq831F2tmjl9Ldq
         hgLvwpsaG0nwhn1R9jKzaFH790OuV/YHdO+YAAJzcx5wTH84DcwEYt5qUAFq8J8yHhjT
         58eEadp8tdTKuIyHC1h32P8gk5OHYPMig5kmWypMrwyr3brlIiMxUvTb8h3HxFnzRu9j
         gW7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
        fh=GPLTB+mcLm37Cnv6C+jfUj8yB0m44Cscneu0Sl1VUR8=;
        b=AoygW4eswQefXaNG/c0FzY2MAIKIw1iF/w8TdDGFCjj5kd2wg5Xdxd+xYg7ft1bJ+P
         3DJ7buVIlLvk6tPNaUTighEM3KiSYXFSM7CbSJR2QSEdAYJUI1s3GQgjA2///Ny8+G0I
         g6TuXp4jBYiOPn5hH1jQt2BqlrgtFZBiR/FHDDwodTe1yxTbDZB+zVjUMUVH7Qcm8HHI
         sE50anF20+NoFMmI7T5KX/LDAgVcyB2DehONnFWDbVaIEyq1DiQXco4ihIN24c7tJ3o/
         I6MzM8yhz/g3ro0nD8BeqStxTqczYPK1WQFcrosi6DIyms8gQpF5Olr1N6LeheNlEN7M
         C6Og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798035955; x=1798640755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
        b=RBjNSxDvgygaSExuMab8SyHlVTqNy+gmjO6z/ite5OKT1+4+GKTDFOOgPH12wkFRIl
         UtVEPbkVSBGVKoohl/53dip+XD0R8ePE16WYMVRp7w6FQACagw4XhcM2jNnm0OKh7xxS
         EjcTaWHf8uluVa72ezDZ1MD0pDF4I7bnCR4ds=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035955; x=1798640755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TlfJMd0eTfCZj6xc+xyv4z/NwKzdYKbeYRPXhhF5Do=;
        b=LKfGJJCj6W2A9B6ZNtsfCTr5jCAPG256hMCDsmIGlhuf1joyfdTfheeVA+8ieX0GA1
         6BSOa/UuWV+KYUaYdo7NPQhAFBqtHY5Sm00iLa0/JfExJ2dBFvwbPnZFIo+OK3m4ssq8
         HZkB/d1d9kXP2xvKsc64tSpY5DWWgUHfggaK3HP2Jm5qJ5CvnwaDlR8/sVx5TWryZnzX
         6Ro+ORLzdqKLhUCLCIf0n4tThXJXCUyT+8D/0jczm4/LlT586bHi2jzY9ePh/yppheoP
         4KSCp9SQeg/SFkbmT15MkBYO8x/uZyvMPMpLNzIdbXAyviCDr0LARWhP0BREqPKig/hf
         S/rg==
X-Forwarded-Encrypted: i=1; AL+hErEpVgDvOUzgn4FDHsk5PPjQ1WzUxggETQ+hnNAkQfswY3WAeDC+RE+gpz0OjVCTAHNQeMo/yzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdRaXBNapBpq1pAFaMb1AJeX5rg3gyFIHeu8DVLRuK0w4Dfz5A
	shNtkyGtWSZ1nlr5t0vVxHSvEEXNDnCllPzJ2/tjUcxEegzzq7HU4dKTX8oUx7N2TcFG4c+NNSN
	u6euaQZBVFqf3+Z6HgQg2x+QZVy0OZ+5loUrj56Di
X-Gm-Gg: AZFdTZeF/DBDUiN1bQaBf8S3ActKitETJ4kAScHEX/JfIQ/NtQNV7i2e/M+z4sb4HYP
	f2YH+JRWF4fIBprvfjfVY/0G4iA1zKW9aW3qvkv8Llto3qtA11+IucatpceqptoHa8Qp5BDexsA
	BV3+vwQCxodu4252hk7fCKcS1Dhq0ZrBpExJ92JAYglYo97c+xcNqjRO8hyoLU2OswrQFg+St7w
	6fQAjT4A9kP13QDk7Prt6vj5Y5AnxcFRFVd3Mv4rqBc1yCUgekrNGgGR2AcCkLic7mnFgyWib1N
	Lq+tm9p+qOajUgAb6CS1emWON2utXuR3mYz/LHuU5f9eNIxn+6ZGWtOd07jKnX6LMv4vJ4IINGH
	1YzHSFDGek10uK7pEYTzsGCBM/bVrVc4p5Sh3JRXHj3KVj/OiTtmhrJamzsDpJgKwVfNd41+6VA
	l848WVwTpCOgI2
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id
 d9443c01a7336-2f77210e1afmr48322955ad.20.1798035954693; Wed, 23 Dec 2026
 06:25:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261018023438.3902617-1-mhun512@gmail.com> <CAMMMRMcBT1TgmOYyYO8dJsLsdzqBiyUU4=S7XzE2zhYh_hpP_A@mail.gmail.com>
 <CAMMMRMeA76TfQnCJN66K6+VtNGE5YG1cNi-TcVhrEJpdT9EdnA@mail.gmail.com>
In-Reply-To: <CAMMMRMeA76TfQnCJN66K6+VtNGE5YG1cNi-TcVhrEJpdT9EdnA@mail.gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Wed, 23 Dec 2026 15:25:43 +0100
X-Gm-Features: Aa3M54po3MjoyxYJyRiCtApyLA13AFiSQaNEiqAgukDV8Sn0VYybZPouS2D2sr0
Message-ID: <CAMMMRMfHBcXfgaZUsJTtjgqwiLch7C=W8RqV0QgA6MpvtoKUAg@mail.gmail.com>
Subject: Re: [PATCH v3] platform/chrome: cros_ec_typec: Stop altmode work
 during partner removal
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Benson Leung <bleung@chromium.org>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Jameson Thies <jthies@google.com>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, Guenter Roeck <groeck@chromium.org>, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Ijae Kim <ae878000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 10:33=E2=80=AFAM Andrei Kuchynski
<akuchynski@chromium.org> wrote:
>
> On Tue, Oct 20, 2026 at 10:21=E2=80=AFAM Andrei Kuchynski
> <akuchynski@chromium.org> wrote:
> >
> > On Sun, Oct 18, 2026 at 4:34=E2=80=AFAM Myeonghun Pak <mhun512@gmail.co=
m> wrote:
> > >
> > > DisplayPort and Thunderbolt port altmodes queue work to deliver VDM
> > > responses to partner drivers. Partner altmode unregistration does not
> > > drain this work, so it can run while the partner driver is being remo=
ved
> > > and access released driver data.
> > >
> > > Look up the corresponding port altmode with typec_altmode_get_partner=
()
> > > and disable its work before unregistering the partner altmode. Keep t=
he
> > > work disabled while the partner driver is removed, then clear pending
> > > response and DP status state before re-enabling it for a new connecti=
on.
> > > Use the same cleanup when list-node allocation fails after registerin=
g
> > > an altmode.
> > >
> > > This issue was identified as part of our ongoing research while
> > > reviewing kernel code.
> > >
> > > Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport sup=
port")
> > > Cc: stable@vger.kernel.org
> > > Assisted-by: LLM
> > > Co-developed-by: Ijae Kim <ae878000@gmail.com>
> > > Signed-off-by: Ijae Kim <ae878000@gmail.com>
> > > Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
> >
> > Tested-by: Andrei Kuchynski <akuchynski@chromium.org>
> > ---
> > > +void cros_typec_enable_altmode(const struct typec_altmode *alt, bool=
 enable)
> > > +{
> > > +       struct cros_typec_altmode_data *adata =3D dev_get_drvdata(&al=
t->dev);
> > > +       struct cros_typec_dp_data *dp_data;
> > > +
> > > +       /* An altmode without its optional implementation has no work=
. */
> > > +       if (!adata)
> > > +               return;
> > > +
> > > +       if (!enable) {
> > > +               disable_work_sync(&adata->work);
> > > +               return;
> > > +       }
> > > +
> > > +       mutex_lock(&adata->lock);
> >
> > That won't be necessary, as there is no activity at the moment.
>
> Hi Myeonghun,
>
> Could you please send V4 without `mutex_lock`?

Hi Tzung-Bi,

What if we apply this patch and remove `mutex_lock` as part of
a subsequent fix?

Thanks,
Andrei
