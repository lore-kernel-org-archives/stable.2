Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005991;
	b=QoZ5ySSn4Rz2wuLskYgtxDMG9ajueQhXJ+RXDIh/7Ze72p4usvKsXYjamtXUqPtbbTay
	 R8qZf+ErpdxaFQPr7TnK9wq6FOuJYVWOeV9dK5aRKhCsyEt44O8E2v7NXk1UhnaMDkwPp
	 A4oHJ8m4kPI8DfnBLUhP4rt+i2zSf0KN9W3N2a5DK+F/37EySbWh2lec4HKHH0H0QOCwd
	 4CoWsGAKSytBGljdU+arVDVMEC6j8IcoUXNN/LFGazW1HLAt+sLbVHTIFpW4BbP4AHzlJ
	 +3fsTaBY4Itbs9FH+KYVkb/sFL3NsdtX39fE7lG94GaLR+6ouzzg5ZlBYONhtTGMYxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
	b=40lwD8bBUTbAW3C9LRdtxBGIg2l1D1HVE7y8ujafLWYsyHk4G4ek4wKpImU+XpIlVpn+
	 Dmd3UQvSE0jUsM6FJOCpsHpSPdZvKPK64XhTXfrf5kAFUlvj6MWgkKicpoigyVXdZPaYW
	 7pAwN0S6vgkuxp04Rz/nLRjEZNicaMBGJif4n7bZY/L9DL9jmBWCSggGJzm1TDIM1woF8
	 zK/WJGk3L249Es9XQ14oW9qjKPuMy51R2TYoZyiiyIsWSvkF0haZvyjTKRCo9DLjQzF8K
	 74/PtKY/qnSl4gU+a/yy6geMxNVRX2KERcnYpNfVsGATEPuILpTr04gQBYoeosQuTGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=7NV7TvmA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BC7606A338
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BC7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=7NV7TvmA
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5578d07096so132925866b.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:19:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005989; cv=none;
        d=google.com; s=arc-20260327;
        b=pBQYvNP9riYIhm/tVEdEQ3JZmtt+k4taCIfXPmZ58FKmplk7tPLOy96t+A4jczF6u6
         TFpLqIE55NUepI6hDbPs2ltf91Uy4pYi/uxIoBuK1tzUcsErUGTLIUxjd/KM/OACPrRj
         t26ZZBkspvdA4TKm0FZ+nqnchwUxlfqqHjq0kkVFWV58vX+JqYhhxnDRZmV7cQEPNuaO
         dTiPLjzBPZQc9ILaYYJqEXnPNdfadWtL4nMyCuH4YIZiqCbl6GknVnI5eAZQ5/hUfJFY
         PMpOayvRSum4qe12HvRNNt5veeGtobTwg82B1/cH7WsNFJc5cnltInhvcPQHzdsz0VL2
         I81w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
        fh=rh3D1Df/ax2x48awyO7cs18NGO3AP8902gmyUcJkq+4=;
        b=eWqeWJ3FPMgIdRiB0DKgYO1FmgIBPoVZV4V17Q8W5WFz9gtWSi8IVJzW4ck92yLpjn
         nYjMWM0/M3ki249U71PjIpLNwDAdKJNxEFFDyacfsfu6KRyH36A56yVaQ4A5tWXTs/3W
         Eg8Y/NWvL9CvmnJOpX/RuGF/XnP2p7+r9urWlF/W93wGrxUb4avT93O99N2Qz8aqpbMd
         Hxy2yq2VjnaArUT8XW5HSh1fD+TKdNdtCPfJ/fF03s6ltQXH8wzGl+ryZYf4jNJE+Rcb
         94hCIALyIR2cfcWR7At04pFYKJ8K6LZW4X4mpIlIsQOjd+DlBaOUijV8hoizMSfE+uFO
         vm6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797005989; x=1797610789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
        b=7NV7TvmAjyn2PsfKZnMGSE7f+XCDwrWqM+i0OLxF0wkBmRs1Y9QX5D50UXBiqgXYfR
         d6S7kP9gnol/CG+HYG1sX2gRTNo0pr8klmCPO07M0Ew3R/FgZE4dw7pEorgWXM8WPMXT
         BHhlxeJLn9u7pORv65s4xD0Aon0ceBqyCGJePiFHyr3e0/FBwCD/W8twFWgXPAXHMi9Q
         4FANbV0Si4f/yd6n3mXrOrFSnKx8KAj14NMPbtrNtXn6DqeB6jWe7pphDnJm3NhwNIn+
         /j1L/qz2N/kjKI6VnkIBJ9MMwWZVteOZGuSs7QTuxTzulaIzlV0cr2gBRKhweUCHL9RA
         wHzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005989; x=1797610789;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIVf0EBcSLAWGEIEmkYyWUBCvPGHzyXBmdsSFl+VHtY=;
        b=CwnV1/B4+F+cEaWAq/Tdro4QTg6XEpPdag1kpZWGmeXOsXWEswMEfb6XLt8Fw9gLhu
         /d8iUS1O+Yr6Xr/AAiVPq+T91/cHgV77aoebuoYTWI6epNHEz+FequiKjCb/xB/l/vwh
         /s5obJ6BHYVknNnLhPsXnEINrS28In6juIXZxCgr8Z/BvCKF2GSSdUkrDZrzQq5vrEkj
         8e7KBNi9fWMYmA6Sga/aoijD0OXJ8vcLwA3iJ17HQ5qcGZflpOCe39ncTklhZ9VwfjZC
         BaZQf30AgCn1fzHrOeafPuslyGqRT6/Dt4O6l1XSfrRaGxT3x0LGG1TBlrw54fvAnCDz
         +flQ==
X-Forwarded-Encrypted: i=1; AL+hErElBPPVwJYEn0y/eFNCfVgk/LySw8RnS2M/I6Z1iUpNB4SckJ23LK8IzthHEd1FV7QbUi3aLjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDiYVWBH/2OUbMz0hZIBgxRZJWoNDH1OjC7WW0wdkAWqaZX1fi
	sFAroiMERmC9byrlG8XTxfWjjlWMh+o6Qjn7TNKWISwZ7QhA0ruQK6zH7SdFRdk7zBP27ZGzyeU
	Uqzrzyzci6/6PkFf92zehj2XSf2yyAD7dcvuwPug3tA==
X-Gm-Gg: AZFdTZeXPq4jqyYZXN1HAWGPH3bC8YNPsPpmZPRehX0DX+fYjMxDjbm2tbul6tG0cbZ
	PJupcmRJ9QGGY+LyXVl/AF6JzBRPlHeNAjDiPr1b1aucBVBHlHqhN6tXwaJUIpmJFx10pN6Vp8X
	fW0VbZG9NANXCSQpH/S9E7tNbNsdrWn4avFxinZ3SJ3m4+PzLpKN7CPSfI3lcmILgQ++RT0tISw
	aaet9PxHLiGO+zxA0iRrvkIgJBJpRObDerHekOUnQwtgT/cxHFIEOVY//5aeqm+YCJwZihLNl1F
	r8faXMlRHqArh6lG6f3GhR24CsoNZQmDqlYtryR76f+x4cfpZxD/D9YzmulQPM3lbQ+Av/hjEzd
	zxcovZMSPAsKgvnF29vtbnD9Qj91ISryKs7DJtDeS/8DwdKAx75++6Fdvny+7cncinueayR1LrC
	etZn/MllW5q/AStkQ=
X-Received: by 2002:a17:907:da5:b0:c2e:4397:7c82 with SMTP id
 a640c23a62f3a-c55d7b2995fmr155409166b.6.1797005989151; Fri, 11 Dec 2026
 08:19:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-1-5faa8dccbddb@flipper.net> <axwReOHVfbXb35LH@ashevche-desk.local>
In-Reply-To: <axwReOHVfbXb35LH@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 20:19:37 +0400
X-Gm-Features: Aa3M54p2DdJr9ujpq37yvZFVTm12hytuJk10Em7Ok5C8KmljxakML1GNJuvho_0
Message-ID: <CAKTNdwGjdknqfip4ohvqSVuh0L0Xt9qLCm+9zWok4mAXuLpW8Q@mail.gmail.com>
Subject: Re: [PATCH v3 1/6] gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Potin Lai <potin.lai.pt@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:06=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Fri, Dec 11, 2026 at 12:39:32PM +0400, Alexey Charkov wrote:
> > pca953x_save_context(), and pca953x_restore_context() when the register
> > sync fails, call disable_irq() with i2c_lock held. disable_irq() waits =
for
> > the interrupt thread, which takes i2c_lock to read the inputs, so an
> > interrupt that comes in between the two deadlocks suspend, or a resume
> > that fails to sync the registers.
> >
> > Disable the interrupt before taking i2c_lock on suspend instead, and
> > enable it on resume only once the registers are synced, so that a faile=
d
> > sync leaves it disabled rather than disabling it again. It still stays
> > off for as long as the regmap is cache-only, and a still-asserted
> > interrupt cannot keep the thread spinning on unreadable inputs before a
> > failed resume disables it.
>
> ...
>
> > -     guard(mutex)(&chip->i2c_lock);
> > +     scoped_guard(mutex, &chip->i2c_lock) {
> > +             regcache_cache_only(chip->regmap, false);
> > +             regcache_mark_dirty(chip->regmap);
> > +             ret =3D pca953x_regcache_sync(chip);
> > +             if (!ret)
> > +                     ret =3D regcache_sync(chip->regmap);
> > +             if (ret) {
> > +                     regcache_cache_only(chip->regmap, true);
> > +                     return ret;
> > +             }
>
> So, this can be written in more traditional pattern

Indeed, this reads cleaner, thanks for the suggestion.

>                 ret =3D pca953x_regcache_sync(chip);
>                 if (ret) {
>                         regcache_cache_only(chip->regmap, true);
>
> First question: do we still need this since we don't call disable_irq()? =
Is it
> just to restore from previously marked dirty cache?

If context restoration failed, it means effectively the driver hasn't
taken over the registers yet, so GPIO accesses should still be in the
cache until the next resume succeeds and syncs them in the correct
order. It's not directly related to the IRQ itself, from what I can
tell - so yes, I believe we still need it.

>                         return ret;
>                 }
>                 ret =3D regcache_sync(chip->regmap);
>                 if (ret) {
>                         regcache_cache_only(chip->regmap, true);
>                         return ret;
>                 }
>
> And second, with this, better to split the whole body to a helper and cal=
l it
> here as
>
>         scoped_guard(mutex, &chip->i2c_lock) {
>                 // find the better name
>                 ret =3D pca953x_restore_regcache(chip);
>                 if (ret)
>                         return ret;
>         }

Will do, thanks.

> > +     }
>
> ...
>
> >  static void pca953x_save_context(struct pca953x_chip *chip)
> >  {
> > -     guard(mutex)(&chip->i2c_lock);
> > -
> >       /* Disable IRQ to prevent early triggering while regmap "cache on=
ly" is on */
> >       if (chip->client->irq > 0)
> >               disable_irq(chip->client->irq);
> > +
> > +     /* Only now: disable_irq() waits for the IRQ thread, which takes =
it */
>
> s/Only now/Lock now/

Ack

> > +     guard(mutex)(&chip->i2c_lock);
>
> + blank line here.

Ack

Thank you for your review!

Best regards,
Alexey
