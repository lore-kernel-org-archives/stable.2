Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755826;
	b=yCs52YDbxBmhFzM1v9iV6NvVVyNKz97EcJR+q29JXMZ8mAhQLkb0/cl/fID3VKs4UDNo
	 kFJldGwotrWb0ABL9dXag3BQwxXAkiUCjHmtLup1Fx+xr2zsbU4dgS/JK8rb16ooGPvpW
	 OqEuRTV9zrFfaC+le78UoBT5NaHWk97VdvaxYaCSmRDjljAV4hr363vorTWMUxGabJjg3
	 L2Mc6aDELgb6XhocyEcFpF4BHPtAj8wVT0UJZZu9auojpEi9Nd9me4ZYxpckIss8FODtO
	 fPBwHMUxUK3RWzDYvDWWjJ389K/va6MNlUyrugxUHxEzPopkwxVUC0sz0IKyoAXZ+Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
	b=z3tOLDsRElZJxLDj9hbmJOfZRJ55qryqR9ZcLWKJ5TE73Ocs21p9aJOuT4LICkRMeq/F
	 sN0KkG2n5BKEnDmfG0t5ufaKWmJZCvPWkJkZ/S4rwhD+4PBfVnusG1Sbg+/49ERnqR1HQ
	 MnO3WIGXYzdGdbX/43akdpkxgC6Unb2sxLe3CjL8xl/Cr+/CsO0l5iGhU0IrEP/AeOCFs
	 t+tSQIXilcbRmdScrE5LeU6HmCR0Akn9F7kqDR4tO58n2kpvABgCTvAuKmanOV/LLHfFB
	 Me3XQrWWJkTOsZcTTQDRJh8FYmRfF2hlPA7wMXi7twmRXG9G7h1n3JAqBKercBO2zSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw4OjSu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F1D606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 08:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F1D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw4OjSu2
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b35e6f613dso8583397b3.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 00:37:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797755825; cv=none;
        d=google.com; s=arc-20260327;
        b=rM6Pwr/Op/J8d/hwZY9Vli68uQtFRzoRHv12U9vnkE6rhSP+j3KBqSW20b2TxRUn/Z
         fpCtfSTVszBkl+cJZtMRh1NqLcL44mVUpa2tRO/a9mWWeaWOL/EG4z6ooj6kBOu58CtC
         eF9FpE2/thcqWLL4EYGRsH1kOwbjHIzQ8DRhrDnFFq+YpxQjxYI3bTH2EP/uF6+kZAyM
         kmX1CxGQEQ4vpihD4usCCjh2+1SDuUf/vl/4qvYwyCQgE5SH7eV3ehA59YDzAZ3otuW9
         u7+z9iKO8ovAB4z5ahqg+YGhNn1w/tBpf0D7zYQITQn6D8nNSZjmh8kyubXRBwOh8Rls
         U6RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
        fh=SDSQZ7/9vlWGuxI8JtXkkaaMefhkzGROqEH8KMCyfvU=;
        b=G/yd0FmMw855JkcCl8Y0NJJ7lVM/bKsDazYgijWDsKJP7LcnbEyp57XphQcU44ARcf
         uc1hD2TczpfjdmlUwiXfATIo3gOSbqUA1ics7XuP06uogpY2s01EJvXaZrsTd06DW/9Y
         b0E8L06Vp+TuBEZzBCC0yl+z0O8Tnuh4S/95AiVzZPSehV2zl+Na/Pk6bnfQGomClHNl
         hCEhEccF21oSyHXfXxZh06PNQ5QMRB11rtyfI7ff2KQjZGfMUQ0QlTafuqNlHwNBf3Si
         syIy1hAO4hE5JIsyaYZOPMqDJ88H3lWmM/aHeJuYdWrzXOEhuai7ZogHK5FyTh72Lflh
         TaNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797755825; x=1798360625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
        b=Pw4OjSu2WdRvxY8B+AIPkUONJsrQaCvZu741WzpeRAXRgHAOUZv8wVVPXcBMUFeHCR
         alNmhrkn8EaIhtGjX0WNSanxaOL+l1kQuojE1rrWiRIIg/Dqr/W8amSXW1qZvMyt7uQL
         nz5E498Eyfe4sfyTsevzXdtyM0UDpSYOtv9Sj1eiC1Jthh9dksVMECAkEPkZOr0yzV1I
         sh1FDNDWxVBNJm8Cfh8+F/jJkKjZgZ5wosQw+pveDVJVjyZVAH4F7Wjg6xO4H+7r+TF5
         /jJbmZKe8eYO9c1ghpkN3qFlPvtQmtWcEsgSF1IZhztVIJM9mCBEnfJ4xmX0PaciJp+9
         f8/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755825; x=1798360625;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SX8C35JYyBiOQNLzeHt3PPmxca2c1fQNilLdw1j2nA=;
        b=Yl8zu9A3KRxSsWnbEOmtS56LmFCY38PDNWpCHV074fhUYD5o+7X1E03hXyItKg0p7u
         Pu/BceSPpbi7iT+m7Pzg3phjEZfwVe8BviGYp5WTI0LoqsBdT1DkZajFlzvyfu1jk0py
         +La0aJLDkjrkihYGw9G0Wy/O8hKbFyjwvA7yMLr+1NER5MJ//f33fI1VtV8X/p13nASH
         HNUlr+2FfSY8NUJe1LFb16DdDoIg9YEyhs6/phInOdJuFRVqy9LHX1ChyerwToGB7i04
         zEKfEhK1Z7f/uaEIKXPPVGpqcXfeWzkBs7vB0AaFvsVtX1mY7NYDHYVZx7REFbRDE/sB
         DiHQ==
X-Forwarded-Encrypted: i=1; AL+hErFmd7mNl0k8WTEkJd1i4LKAN7BZx0rBmvj0RdPQR+ITq4EhORvQWgDSsIoec7oeD9LpoVZhmbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn0yEvX78tkBut+qnvrTKVmuiLt7xMDqaQnXQVSeilzRDQ6Z7r
	2bfdvj6tEoLHpYsPvngDAK9snju3YKFCo2KxSPerE3O1LC+aLrF6/hlzXtqeieTPbw1pgKoyB+h
	VM4bwaoWK0M2C4JpuObvP5+DI0rpksVn/Ca8SAJotKAd+aGsgLFPJ
X-Gm-Gg: AZFdTZdZ9eFvrgSf+JlGeWUXy7KaMcMPhu6Hci9ntJqO/V9kvKdo00EOdzO1gjOqLCZ
	beCj1aT91+fhoGZ8ypDHWZp/8h5wDLIG/R3oQwRJZZn02vM24SRSchp72y9kBbpO/poQ15TGmdg
	H7hziyqCS0S8OBEQLoXTKYjvbWzAu75sjrq4Oxyd13iXLdQ8GRCfuiKiT5RikZ93wY5Ie2r2i7x
	4NgzrAtUCrj8MfXtUpaIqIg60RNyjuhA9+FwSZjHzSwz1pAzQzY7eDSktrnYRwF6JdyZVaiIZ+I
	8Yu0Hq4gXLSJgPa4qU8INaEsiQSXysXdB137M7fNtuz1g21bDJ0MUzz4hU7gIWYAZ7DgPeT8MaB
	uNRU5SBxnWjDRGDKG9TrXdvrUaP8b1IwKiNkUoYcOASVP1n2Nvj1TM7Vg62Q=
X-Received: by 2002:a05:690c:c95:b0:8b8:dfa9:50bd with SMTP id
 00721157ae682-8b8e3395bbemr14416867b3.33.1797755824658; Sun, 20 Dec 2026
 00:37:04 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082233.735061-1-l1za0.sec@gmail.com> <5ad3e3b0-e072-43ab-b2be-fea9d42ebee3@app.fastmail.com>
 <CAAwbnpdG2C9b6hb9xmLMYkfFxxUoyqCQHTan_wvYT7qrkxbb+w@mail.gmail.com> <93e943cb-03dd-408c-91ae-ccb36e5ca69c@app.fastmail.com>
In-Reply-To: <93e943cb-03dd-408c-91ae-ccb36e5ca69c@app.fastmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 16:36:53 +0800
X-Gm-Features: Aa3M54qCqRGRNybGs5zWZVmSnT-JdRY9I-gshfXHOj2cj3W1g1cjYtlzF54QRrI
Message-ID: <CAAwbnpeQ1_UVcx6EMko551hnESmTJy-FFxioa+hJ7e9AJ5qZ5Q@mail.gmail.com>
Subject: Re: [PATCH] efivarfs: initialize statfs ratelimit flags once
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Jeremy Kerr <jk@ozlabs.org>, Anisse Astier <anisse@astier.eu>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 4:22=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wr=
ote:
>
>
>
> On Sun, 20 Dec 2026, at 08:27, Li Zao wrote:
> > On Sat, Dec 19, 2026 at 9:45=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org=
> wrote:
> >>
> >>
> >>
> >> On Sat, 19 Dec 2026, at 09:22, l1za0.sec@gmail.com wrote:
> >> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >> >
> >> > Setting ratelimit flags after every rejected request clears the inte=
rnal
> >> > initialization flag and replenishes the budget on the next call. Set=
 the
> >> > message flag in the initializer to preserve the active rate window.
> >> >
> >> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> >> > Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
> >> > Cc: stable@vger.kernel.org
> >> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> >>
> >> Queued up in efi/next, thanks.
> >>
> >> > ---
> >> > diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
> >> > --- a/fs/efivarfs/super.c
> >> > +++ b/fs/efivarfs/super.c
> >> > @@ -96,12 +96,13 @@
> >> >       storage_space =3D remaining_space =3D 0;
> >> >       if (!sfi->mount_opts.nostatfs &&
> >> >           efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_=
INFO)) {
> >> > -             static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
> >> > +             static struct ratelimit_state _rs =3D
> >> > +                     RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
> >> > +                                                RATELIMIT_MSG_ON_RE=
LEASE);
> >> >               static u64 storage, remaining;
> >> >               static DEFINE_SPINLOCK(lock);
> >> >
> >> >               if (!__ratelimit(&_rs)) {
> >> > -                     ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_REL=
EASE);
> >> >
> >> >                       spin_lock(&lock);
> >> >                       storage_space =3D storage;
> >> >
> >> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> >> > --
> >> > 2.43.0
> >
> > Please hold off on applying this patch for now. I need to properly repr=
oduce
> > and verify the issue before resending it.
> >
>
> How so? ratelimit_set_flags() does clear the RATELIMIT_INITIALIZED flag, =
which
> should not happen, right?

You're right. But I have only analyzed this issue theoretically and
haven't tested it yet.
I'll follow up once I have implemented and tested a PoC.

Thanks for your feedback.
