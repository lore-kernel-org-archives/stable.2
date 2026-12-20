Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751633;
	b=xTk2PyEAUf7lYQ+7vXuK/fDv+kdJBmygEiVtU5N47WPIQAELAindB6XAY4sHCXOqZW8b
	 ZhR1SoBPNGqdVl3y10FsmTlgrhVvNMhXRD8KhO1dZbcK9ur8r7phESSFQA1swx0xWIw3f
	 aZxUeQ1h/xeVUpQEjCpA2m/hjM5ZZQgiNCkuqMsbMFmJuk3mlLdyYViSOiVh9pFPSV+gS
	 SFIN0xcOs53egcBB2VtFnzZ8Y4b0tLZwKv2MtD9vJVMptlassiyhocXiaJCalWEAPRpDd
	 YZRctlSU2sB597+XE32tiU1oZAv+Z3kO3OmdVH/5Vs2wYoHDdNC4O+joXIpiMcRdhAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
	b=WQfPVTbIzGbAfMl74wDRuu7ScfeDNKOPE3UCmIO2K63ARkO4IoFwV4RKibD2XpgvcaOC
	 gV+rStwqiMqtSZXTuz34KyIvbxFeSE6FoyUdwWA5eO8W+2OzZ0rKuGbV6hlhGxhsxIFZO
	 WFL4iSYv24+Mmj9I8/twZnY3Kikpl8ZpMxjZVNww2SPghJiK7Mfdn8DAL+zJ4R7Y5+K5u
	 XNJxYjAfKEawchrUowSsm7KgiKM2r+2qx3aGDOL9qAmBaIbiqfyqn+6peoPL3KH5r0yFQ
	 FQGyxlACSrTPX3s7h0a9127omHoBeeA6OVw/azh076WQjPG5X5lQBqZeP4FJxJJZzig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tFHk9/MU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3565D606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3565D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFHk9/MU
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7996517b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751632; cv=none;
        d=google.com; s=arc-20260327;
        b=Jux69gObtAXcH11mXDLCugkvmmaioi/PSELsj040C2NnaQjpTbHfst1SwtbJ+T6WUg
         OEM+tchLnzo2Ig3SrwmyaCjAip6jjPJX13ZaOe+mxVDb0r+PRQgq6stk5//8DAddc0Tk
         CjTNSwGDaxp8xYv0wRlEfuld+Dx5WbppP5KT3ZDPebQLzA1qgcRyD5OGMIKF0/SO+5Jr
         XK9dCLa/Ekq6r72/Ybf6fZpjmXu7IHDOgTp4HG6L+HpKej746qhf5uTmxt4B+skGgceD
         YA/TjdGi0XGyF3zJERIZw37Rk9HRUtnYc5K+RFK0kg+svtvxwBf8im5W65BI75ZxPVBS
         2RhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
        fh=PO/ieZuLKnnza+B6hvz2tKF+PlULdOhkAsvgSVso75o=;
        b=GJZ7WGSU2AP1vY2MyHhtUKP8O5LQlYOD+AOSxHRjZahyMM2Q+bJSpwiZP4fQJSQH2L
         yjiOffqKl3sj8e8BUSB84yOwjjxMRUdnVPAD30xqCsxXqcb66cSnXFFGiJQDtdaWYz0f
         b2WkcN7Yar1EZCOW2Tc5Nu9nLjEOxABHj32An74fRINCHZt3HvSknbPGtMe4iUAbwFM1
         ijTmdk6PkWrJQ2472pqEdwAxPu5dlmKftlPZpBGdPXMZ19dIOjo/zRhdpb0acNYe/GJa
         ZIu8dcR8cgp47Qy8k3ZD0Ae3uCroQWApy7ch+SONlDXN366DEZwo8u8wd0oOklx4Q12L
         ieLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751632; x=1798356432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
        b=tFHk9/MUK2ctkEngWZip71dC5/aNQhhIhk0HMQcbJNcvyz54ah4lW/ScuzahjmXMAg
         6mMOuERSyDw/LCaDYcWMk9DwQZKXDVmkvOTQZG1BOts2Ko563K7WHKRT7YE3ChnJjcPR
         45GexDN49gAgQaRsMuyGQxX0Y1S+qqx0rrV3vRiFGxAcgm4Tw3WMiLXy+o2ZtnOluoZ2
         ko6ceZzhRCUoLHOc8Rflzc7Rk3Fx9kFS/wEjJzhxMM9I4KEknZji5wRjuUaqjETaGTnc
         bjkK4nz5Yj2HjfDaPtjJSq6xusyfJKqq20oxNaCFmz9vnN4V6Poq/GOLGo74ThPoKE2v
         Snyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751632; x=1798356432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCeiiua9n6d7tjrXERMsLoC4IacDcnnt+2PwBkqLOks=;
        b=Jq8r05sKgF8TWRSC0W63YDGBr2Jqt2JQir4G8oI9PanJ9YWgCj0YBgMTA7Rh3fMqp0
         io2wCMaxz6GOlUyNXi8k4GHdc0Yx+4MqOL4QAmoQTaMvk+kTCimbOqy4lp5CvfpMKAw9
         neoWrGY0z5dcgsKh+qBIhp3TYWwZoFCdZVjVLjkCONEMmBo6BnEsCwGP20Qo+f6sPcmx
         0CAOeWpKccqtRUf+sIri2InVx4Y4/wRmC7lwWSHIGlpMb+Y779MdRyZQ6aplDXUdKtA2
         yB8AoF3SCIrC+ducmzCD4YLk8Jp6iRU950ECsFi9pBtNpdgThRimkpVBQ/lJ03ChgKF2
         FtIw==
X-Forwarded-Encrypted: i=1; AL+hErEQ7bt/1f6iDndtsulVvk7vIXkW/OssLZY/FdFF4nG9SLhi/vntrAZH3MbdEPfO7MMPtGutACQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6vjIeTDg2y2MHYCvxQEBhyMNIzxPww+monNAplemuoKWcDrkp
	77pozmysPLKymgt9y8EVywd+vcLAbzzI5wL6R9vH+R7NmJcWkhfJGSfwN8zYkCgvuoWx8b+N4i6
	zQa/IkZ2+B2H3/Kz4vpAkxotRW4nkw5Z3PbyXxwqG9QaY0toD1J7i
X-Gm-Gg: AZFdTZdAConPLkEu4t1ptk262taM2myL4Nb9Sonc1eJosYzVuUd6k2xzkGzObQttgOt
	Km+rfpmFniLESBxbv5rtn5dU0xjBEkYjRh24Y6tDDN7y+tPb94aJQVhrs6Xo913WudcIg68DtAc
	0SkhCsoWYOhLLBVIM8i0HJs+mC0CM+ugy6OgRcLKS+6Dz9K3SzGCv+WFcYamFwGGwFImV7P2Yx0
	FhBQNsEHR9wl5kBXz9F1UO/enUbZYqT44+LkfDGWc0e1Z8VqpHJZBxXyhD4DPwe96h9TEw+Oe1o
	y8xDemqTgxXUfDn6OzFu8daml/sR8MUP8tzGFBlzHcTU9ag13FQ+z2PgUeckRKnBebQzpwWCMT5
	tMLFFOlYM7SDxdYyPOXIAwodHxeqTmzKg88t0kWBTScZJteTJnkqzP00O+d8=
X-Received: by 2002:a05:690c:6607:b0:8b7:5d38:1f18 with SMTP id
 00721157ae682-8b8e33db3admr12999007b3.61.1797751632446; Sat, 19 Dec 2026
 23:27:12 -0800 (PST)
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
In-Reply-To: <5ad3e3b0-e072-43ab-b2be-fea9d42ebee3@app.fastmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:27:00 +0800
X-Gm-Features: Aa3M54rm0sbr308trkE8UC6B3jklkSoOiSQ22TEzhFD1qujVmt1fggCr1flaLts
Message-ID: <CAAwbnpdG2C9b6hb9xmLMYkfFxxUoyqCQHTan_wvYT7qrkxbb+w@mail.gmail.com>
Subject: Re: [PATCH] efivarfs: initialize statfs ratelimit flags once
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Jeremy Kerr <jk@ozlabs.org>, Anisse Astier <anisse@astier.eu>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:45=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wr=
ote:
>
>
>
> On Sat, 19 Dec 2026, at 09:22, l1za0.sec@gmail.com wrote:
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > Setting ratelimit flags after every rejected request clears the interna=
l
> > initialization flag and replenishes the budget on the next call. Set th=
e
> > message flag in the initializer to preserve the active rate window.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
>
> Queued up in efi/next, thanks.
>
> > ---
> > diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
> > --- a/fs/efivarfs/super.c
> > +++ b/fs/efivarfs/super.c
> > @@ -96,12 +96,13 @@
> >       storage_space =3D remaining_space =3D 0;
> >       if (!sfi->mount_opts.nostatfs &&
> >           efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INF=
O)) {
> > -             static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
> > +             static struct ratelimit_state _rs =3D
> > +                     RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
> > +                                                RATELIMIT_MSG_ON_RELEA=
SE);
> >               static u64 storage, remaining;
> >               static DEFINE_SPINLOCK(lock);
> >
> >               if (!__ratelimit(&_rs)) {
> > -                     ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEAS=
E);
> >
> >                       spin_lock(&lock);
> >                       storage_space =3D storage;
> >
> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > --
> > 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
