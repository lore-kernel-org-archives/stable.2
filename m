Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736044;
	b=ZmWjHuvkAelFHIJtm8OLbQwxb7xwcuNJCDEmTpLc0SgdtnqJYni9j4kGsXne05Qqc3z6
	 d0gkGHT5WbGPqxGCtoQ/pFI0bQRHZmsYxghIXtjNzKvftTDWgChUfeuL7dnY+Ge/3nJzG
	 tyu247gHftnzkymawgDdYIwFJNGcnWFaqfYtCiiHLUyIEaWHaO6mGpFCvbH0/l9e36GIB
	 XdCvRJYcD8eea22Yqq7Tl3XVS8EvGMV9Qsprb+6TIe90yW8595hlE8G6mjzefESFC8nbL
	 cFooW3mBuTKp878WA3glhC5oAmODItbpcol23l84za4DNwTpOOIQZdMdu14My8icSng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
	b=RGTKgY2Wx5F4VDg5tb9qMmtYUKMXC1EILZKHXo1RPJ871Pc8SozDxF6xbapeInysPwJJ
	 tYZDmo6+upqb8wC2NKZU2zOkK1PhzgFVw/NyEFpeqs4R5FS/USDw6T+/edqSv5/fYlEEa
	 7A16rDS7PaLapZ1nY4AXLxy3N607t/nI6toUIYOJ5o3JXE8DK+OHApbJ8z8KIX9IZecxx
	 C7R6aFQkEK1j8gE2pVJiB7nLKX0BWmRXSySAr9PFsI4NFUUjPli+m2YOx/YmDuQ/R05p8
	 LDfjptYWEEXDyAlYWpNHP5R7U5+v2zWgoZHuOurQdWo45fluQdAjr7MMF6Mpqm6FsAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JGCkY91V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C998606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C998606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JGCkY91V
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so2280425a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:20:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736044; cv=none;
        d=google.com; s=arc-20260327;
        b=hv7hIPjbFkErBnXMw8R7hwl3VVfLpJC21T2UT1RTCCj1iI82Gq75kkb0gFUvhgJPet
         bXmgnO59tXDsZKSXomdK3MfGyuMouizmSsBZJk/IC07V21gWGRjY+vRxNSLCbuKQc7QV
         yohTBUL8nPOX20Kxsbsar3Bm2/Df+sKs7cBy43g+5ZHDJ6AM+vjLI542UXSwotJWbc6q
         Lk3wa6gUJPQ7Xxtku2QfZN2e5oIbWzWcVfq0ub19gIxKzlBGOo0VNqnPcJzJMMeYBn9N
         mXpBCEZgN90boMYWdchOMA/Jr5YZhaA6IvzPM7uYetlhOlWrVzfyVRaHU8UMkYziYZsZ
         rxuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
        fh=zZ8VOJ/zm+lPmVCCa7L9mugqJinOhGTNej7gKTGCfmE=;
        b=BNqBref2SasAqSSP2fpqDTYhaTFyyBEXnsLo1ksYbU4KPZ+IggMmBl2MKrpFTcrqws
         KKKjt/7jGf5IPWtaplR/1ofsq9sPNViwMbPXTpUZPJszk8fv/w9r+sSH7bMCF09tMOgd
         1wS2HJh+QN/9vLKpvSGhBBoDA+ff/oa2MrSeVFVw7G3jL8hufi1xXaWISRJnSeWiPdqV
         Sd91Wk6pWr+B+Jf3kSGU4jVd/VpIGB0r+PvN1vxGVKVNHwm5Ow/uzCy6apTPzF7V2H5G
         KS+DQl7udi+grPenPwhDbJUaJRLi0F1XnemHUhSxEN7LFve9XXbrrQfGASy0wjBb2xdK
         FDag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796736044; x=1797340844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
        b=JGCkY91VyUzPRrnl8dU6Uy5sTS6J4PVkJGl07BNF1t4WlI61/HEdFhalm+EHM00Nbs
         7TwptL1xhBXsqwDEjRxI9kIyuikJ6KwVdVBSiUd+AP5d031hIpy8rtwnmGnCGEW77EqR
         3ajUz2X60GtoXEZv6DlCxoi/5t5yr0lZ09//A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736044; x=1797340844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYBu6PyM7P/IJL0hQf9z5jCW3fAY4t/nYteDNpObflo=;
        b=edyXLkpjf3rboOzNea5fhXHpQ0Ln6Dw2g5Y0Fitl1GX+VC2TQGHDOQYQA0EoHDEVBa
         p2A+1PN778iwj4G4/tq1fhXGM3HorHJzgOSRmL5uyRCQU1xDriCm+AE0hksRDuLuN/NS
         fJcxZLNMQ1dm+iC5iaQUhBWxGTHKJhzb33hTUQ+ZlN6gE2RA3dA7lTiovk2N1rz+HdbU
         Pd67gNeJqahVRttres20Ge6VRZe1gagtplAnDNUCr5aq9qRNM4RTs1cXoorlXAASzsPr
         Nq+ZKEsayZ3dRAMg4lz/AK9btKqafSHqePucyllK0jGVbXBaweotjY9fidLqKSfStfEV
         nkzA==
X-Forwarded-Encrypted: i=1; AL+hErEjYVq/BPKq0vTNaQEowFNOtlKSXdvMG3WTY/b3LQReQWDa59kjX3NalFzKbahI5xvKjMSFXRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmwLxYnDHWrW4i2HhGufzGoDon2y+usaxRy7yuTsjVvUSanrmQ
	jGwvCChuZpCudWnRi66GVc7o480raPjlQ23Oht83hZigWCcWDOypS3dpcn7YVCOFvK2uM4BwJD/
	mGgzUA7pULxC2T1Cry4st/n/4Kmh4ATsBVLJOGFEc
X-Gm-Gg: AZFdTZchORLe0U66jCH++KqtyoyP7iyxfe/DaBQOrNreJCX+nWovPf/G8Vw17tgEm43
	WMNx6W254bm2nvDdxAJA7VYX1SgSpfjFw2bPEaxl4o9TWev5BUZR54s6LJ2frEEYbZ1kdeM40iC
	G5PnLAAccL6zAkk+kE3WenlXXTp8klHmXwtwC5QPKC6SFHW9yZa+1wweKAR9lmPU9roJCGtDhEm
	gtR4ZR8jPoQbGFKgL8xeQtPPY6jvOU5EoCGgRBKKQJRANqUay0JioJV//uqt5ncRiNs21aNTVFA
	oFqIS/SK9rM/XdwV2SBoJomy93URpTZtB7cYluopM9S0hVuCLAinUO8cPUbanqinHiiSCphKvqn
	6zdLBEFH1jKonWyPzwTWrfxkQ4F4HL5OhW40h4ZFVlPDh5EG6HD+j8LgNfNeffP54Vdg=
X-Received: by 2002:a17:90b:4c0a:b0:3b3:afdc:2e5 with SMTP id
 98e67ed59e1d1-3b5e0622a72mr12287145a91.30.1796736043436; Tue, 08 Dec 2026
 05:20:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207105439.380-1-luob87709@gmail.com> <20261207105439.380-2-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-2-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 8 Dec 2026 14:20:30 +0100
X-Gm-Features: Aa3M54o6lzpqYQLWlEofbPcVFXwWX2YbyDwXGuoBPILCHlDmfFDkrv2b_bdn1yA
Message-ID: <CAMMMRMcw0tdrGQMHbmjV3AHXzMxPXBrOGv-Y9qOOfc6ke=J6-w@mail.gmail.com>
Subject: Re: [PATCH 1/3] platform/chrome: cros_typec_altmode: drop lock before typec_altmode_vdm()
To: luob87709@gmail.com
Cc: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org, 
	jthies@google.com, groeck@chromium.org, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:54=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e=
0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>
> Snapshot header, vdo_size, and the single VDO word (when vdo_data is
> non-NULL) under &data->lock, clear the fields, and unlock &data->lock
> before calling typec_altmode_vdm().

Hi Bin,

Thanks for the patch.
Agree, there is no reason to call typec_altmode_vdm while holding a mutex.

>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Fixes: 3b00be26b16a ("platform/chrome: cros_ec_typec: Thunderbolt support=
")

How does this patch fix 3b00be26b16a?

> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/platform/chrome/cros_typec_altmode.c | 22 ++++++++++++++------
>  1 file changed, 16 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index 0d06fb2..a93f80f 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -41,18 +41,28 @@ static void cros_typec_altmode_work(struct work_struc=
t *work)
>  {
>         struct cros_typec_altmode_data *data =3D
>                 container_of(work, struct cros_typec_altmode_data, work);
> +       u32 header;
> +       u32 vdo_data =3D 0;

Could you treat vdo_data as an array of length VDO_MAX_OBJECTS?
We risk a stack buffer overread if vdo_size is ever greater than 1.

Thanks,
Andrei
