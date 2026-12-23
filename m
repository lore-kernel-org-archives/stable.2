Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044989;
	b=ZqX+ahlnHbqq5MLeQiVUkYDTtBSlQVBuOAP/hWv/Zr6E2iLZtb3y3wAoRVc6PmdRU/XI
	 cKhbed170flrXl0K8daSE6gWNTXsb077fN6vUY3tOqluICrUvnq7jP3HquSPn2IoXRGJy
	 K7tDrBZPvtTSLUGzv1qo1glO7Q4AUz3N1igeoHohEM8pEgC90bxEt8JHjFgBAgjq/9TU8
	 BoA28w5OfiE0AR0OD6MuwzoXBYqo1QBo/zHCzSL1m1I5YFlgHfPlLWAfaw/GqNNWYjYfn
	 vz+iTgEnJplRXGsneUKZyDtiOxnAmKgyyaJy1zodERudOqWnQH7xKPDKOTTGnQWnMeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
	b=I5IV9fiMouZyzb78NuWC/KvLnjczq8WMtIjFHKH/d7eofNcJq3KOrUwD9l7Ox7qUYoxy
	 CnSMahowu1u/6/H77YyaqcbE54OALX7vV7D/iVsGfhp0g3tNQnEq/3YeJf5A+aCdq3yW9
	 dOrYE1w0YckPpBFPkdBQs5rY+EUVc64HXTTWq17YPEes2YecsfnDoKnnppKETl4ovZMfD
	 QFoWlNz73T+9Jt+wx72NriZU9YFWX0q9fi0joNegWIWCs3c1axTObaGAWeL9et80dVPUA
	 PF033neGFoV5G+QQQLmSWDHyvleoK6Lf2pVZ3tmKs2rHVccbOzu/Ls9c1ET3N/Xr9og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlbixtuJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49858606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 16:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49858606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlbixtuJ
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681d79e0330so740437d50.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 08:56:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798044988; cv=none;
        d=google.com; s=arc-20260327;
        b=b5G8PnJe269b2yHK65GJwTVFsR6m6XzMN9d4ywLalcuc0goMQr9Rk80Oy0gniFZwX+
         lcuvgAxAsvkqettb9ZUwnurZNHNOOyuJT3qoZ/yQhRyqtuC6T9Qm4AFaB1roGbQ5rk3S
         1aE+PKOy60xLuESwP+h1BAJt9gChFooSo7rosKxyQG/f5YmYdxG1STYexnjBZZgNsW/u
         J5VeqFM8QXix8SgCTX8EIK7I9CRmHMIp/T4+wxdBMZKa2cTqw8rx2yjEttb72hkyBtwK
         ylLRqEcVUeB/3RxXLBIvlYpsbZQWmEur+UFZ91Q/50UoOK7XuFmF0V5SgQOWGzHnCR78
         LNhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
        fh=OUroqygydnm36aH86KIT73WItWxUDEMUV07fLjr11UE=;
        b=ciHZscwndNPLE7LXlFvce4FsXK+sjXsiY+4LA+KDu0G+qkI7pb1dlaF0FTqoho1mc7
         rwIy9x/KPHzmey8ekD43V3Eqg1y5bQM3O5XBoOB7Uo0aaiakw2r/CHdQMKQce0UscNLz
         YGokrQcuayiVe5xmKr0lWZkbbpPGKy3SsUCkavOj6AVl+JxHbVN+D/Ymy2JfKOCtwLEA
         U35BXtGVUnBoVqXcjsEy3LS4X2GhSBXF+5SWVrWbtjfpaRUGpV0JFkNo5stoDu3Ow4Z8
         I0d5lJtsaUxVfU6U8J2+E4VOycYm9PgcjLjJXuJ84zjrWWvRslC53TALn5Bq+Ule7Bgf
         n71A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798044988; x=1798649788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
        b=nlbixtuJpbn8dy2nrwHgu+iZsvxFfnAn8Ll9MYJF5qDWczwJxhe/Zwmt03/LHSx5T1
         43pOS/iH2be/wcTjkprYel/Y9dXAge9jiOyF+AQNdVpc/g8s0+SfWBy/p55PuirQ5bM1
         CoPGnccySQLZL7FVxLD3q2POgmExkvDXBLXs62EHd6srs2uT/Wz4NSZ0NMUhHMmAayYa
         tQo3quEP3q2WvjQ6boOAsjUfMIPrsCkLRBxmeXmEpJam08crY4wyGFgoMG9D0HVfOwMF
         4VXaZQH4jZ9T87V4w3d0Vk9mckx8rJ0EHbzwytKAX4B74U5nhsFwIpjf31JAm1v0rO8p
         pQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044988; x=1798649788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/X1e/2SStPzP1B3uktYR+H4bQBICgsLTtf5O30BVE1I=;
        b=A5jUz5TQrd3YDVFT6yhrcxYTefnFP9Fh1T1L2H7U0r8dR8O8JH51lGD0eHZ/kFWhJM
         28AOIlIEfzvsipzT7ySyWknNJNnr9RdkVEZDK2tz8mvDLbx946Md+L3aPn6woY5mLD1d
         DueJZ74M/wqnnUyfo+UAKK3SYeTzmblZiwuYwosUXNKcU6v78R2EZsw6StfzP+y7nu1V
         BjOiBuU40xCgXurzqt9tv6GQfUT6hN6oQFQ4zKVvAjr1MiFzaIKCHp+sDgr3OyTgKDrx
         XgeNfA5ChxjbmBdIgdxV6MIKP2+eWvwcJOeeJcnx+Mb693zrcJUXxYgBiBFfKQQ7jbKH
         b8eA==
X-Forwarded-Encrypted: i=1; AL+hErFejVT3DCGVanaLUaSgJZGtjrrfbBSOqbl2tZkA/MA2TWsEySg+QPB+k5W4UbXtqG+ZD0/kaVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqnr+7tfVegzrjTtKwmbhgtvmrvT5NcqbNM10Xeub+7h3cvKgB
	UOOJFeii3BUeuD4GQ0wRfXWS1v8En/ZzxhFfrN5KNyF7yQX7O+g0hd3Eyi4UPIysYK72l6sWuCV
	MGKiH7ajgn2Tsla1ZsRVlItU5ubujgv4=
X-Gm-Gg: AZFdTZdIou0CoGNo4/kMv/FudiH8ryJ4Zp7YlB+Rz3342GdyzvInjOR+WmT6XNuGWm5
	MOWKjs99IbC1jUN9TwwnjYe3rMaF1GQAEG5hd0A5oreRS9zkbij/Ri25hTSXUwi5HvL1t6SIFa6
	ShUHSpSxgWKG+p8HsfRa4MyK/lXqlSrga28qT4CeLWQKjX13vUuJv6dL+Fg5W4jP6xTu85pzyFj
	IZavvoFY5AZhdx5ULP8jFSDtWBVdeeQmFPIkioKQbuxCDa3BS3+nkEmdua9rsGvKfALbp4IXMml
	C0hxEHn1heamDIsftfQ6jjxrEYbRm4Yj8dKZLJnQ7Clbo0LSPXNAKKXeAv0avEJ0P58YjTh5ZWj
	4CHpjPYeRUk0I6FZ+B/k69gZQpLBc+c5lTvzEItboRINHJrG62/UID1gL3kwi9lXZx/UhUztIgc
	lbuP+eRQ==
X-Received: by 2002:a05:690c:a20a:10b0:8b9:19ff:355d with SMTP id
 00721157ae682-8b919ff36f1mr10919847b3.70.1798044988015; Wed, 23 Dec 2026
 08:56:28 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219081937.720847-1-l1za0.sec@gmail.com> <ayr5VmdfX23zpobN@kernel.org>
 <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
 <ayvxZYWqiM_gV4GK@kernel.org> <ayvxpTCxC6f7Onhx@kernel.org> <ayvyR6vufmwkMiyb@kernel.org>
In-Reply-To: <ayvyR6vufmwkMiyb@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Wed, 23 Dec 2026 08:56:16 -0800
X-Gm-Features: Aa3M54oF2d2-iJR_hz9qUJ1dsoiXBTucJZHiaQ7r-CeeqC7RAQLaRH5Odov_2os
Message-ID: <CAAwbnpcb5ziEZ1p4ae2wKX_+qxBi=td-sB4xjO-gAWa_1t2SvA@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jarkko,

Got it, sorry about that.

I checked your table against myself the code and it is right.
The last enable_irq() is from the next wait. It only gets the depth down
to 1, so the IRQ is still off. That wait times out, disable_irq() puts
it back to 2, and it just stays stuck like that.

With the patch we undo the extra disable right away, so depth is back
to 1 before the next wait and enable_irq() really turns the IRQ on.
disable_irq() already waits for the handler to finish, so it's safe to
check intrs after it. I think the patch is correct.

Sorry again and thanks a lot for looking into this, we learned a lot from i=
t.

Yihe


On Wed, Dec 23, 2026 at 8:09=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 23, 2026 at 06:07:05PM +0200, Jarkko Sakkinen wrote:
> > On Wed, Dec 23, 2026 at 06:06:01PM +0200, Jarkko Sakkinen wrote:
> > > On Wed, Dec 23, 2026 at 10:46:01PM +0800, Li Zao wrote:
> > > > On Wed, Dec 23, 2026 at 6:27=E2=80=AFAM Jarkko Sakkinen <jarkko@ker=
nel.org> wrote:
> > > > >
> > > > > On Sat, Dec 19, 2026 at 04:19:37PM +0800, l1za0.sec@gmail.com wro=
te:
> > > > > > From: Haocheng Yu <l1za0.sec@gmail.com>
> > > > > >
> > > > > > An interrupt can arrive after the wait expires but before disab=
le_irq().
> > > > > > The handler also disables the IRQ, leaving its disable depth at=
 two.
> > > > > > After synchronizing with the handler, detect this race and bala=
nce the
> > > > > > extra disable so future commands can enable interrupts.
> > > > > >
> > > > > > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > > > > > Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait=
 timeout")
> > > > > > Cc: stable@vger.kernel.org
> > > > > > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > > > >
> > > > > I checked this through in detail because your resource manager ch=
ange
> > > > > was unconsidered.
> > > > >
> > > > > I think this holds but this would help:
> > > > >
> > > > >   Caller                       IRQ                    IRQ depth
> > > > >
> > > > >   enable_irq()                                        0
> > > > >   Wait expires                                        0
> > > > >                                priv->intrs++          0
> > > > >                                disable_irq_nosync()   1
> > > > >   disable_irq()                                       2
> > > > >   enable_irq()                                        1
> > > > >
> > > > > Also, check that I got it right at first. Did not spend enormous
> > > > > amount of time so mistakes are possible.
> > > > >
> > > > > > ---
> > > > > > diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/=
tpm/tpm_i2c_nuvoton.c
> > > > > > --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > > > +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > > > > > @@ -184,6 +184,10 @@
> > > > > >                       return 0;
> > > > > >
> > > > > >               disable_irq(priv->irq);
> > > > > > +             if (priv->intrs !=3D cur_intrs) {
> > > > > > +                     enable_irq(priv->irq);
> > > > > > +                     return 0;
> > > > > > +             }
> > > > > >               if (rc < 0)
> > > > > >                       return rc;
> > > > > >       } else {
> > > > > >
> > > > > > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > > > > > --
> > > > > > 2.43.0
> > > > >
> > > > >
> > > > > Br, Jarkko
> > > >
> > > > Thanks for checking this. I agree with your analysis.
> > > >
> > > > I added a deterministic runtime reproducer and testing notes to ver=
ify the fix.
> > >
> > > Please keep these to your own.
> >
> > Because it is totally irelevant piece of information.
> >
> > I'm never gonna run it or read it or do anything else with it.
>
> I.e., please find backing for your rationale from your own brains.
> These LLM slop reproduceers are only code pollution. That was the
> whole point.
>
> Same goes for AI model you used, Debian version that LLM and QEMU
> etc.
>
> Br, Jarkko
