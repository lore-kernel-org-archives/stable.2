Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950727;
	b=qi5gPvPYw1ZeMNOBaQCDFgc/AeKpHiruItLoosU7DYsuhS9yBZbcjBYeh767F83zy0jS
	 +ckBgozGNbhH5dtafI6nLNBPb0xhcFoCtL+ATMgFcqvp02Fmplq5Ppc9W03b/HDq62z6l
	 G0dT66yANlUGa85U0zouwLZJjpqT4jb31NaRrOUnPCaNsWTAnhqo/Uu48qWtFXU+zjcWa
	 +xCbgts1//cKfx77ChwmS8kDtGp2CmIasIJSvlWTK2aOSeMrJxGIrEVUfvvrJHU6P7GE2
	 yq3fF7XJi4i6K+YehGLQ/wCiI7G1xzntEBWLxxsUvgdZ8x3n5XZtlq5Qe49hZIg6/oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
	b=wdefPnxavCmSpxALdAu+g0/jCUcK1VIH+3mAAeoIHOeY28C/W/tc8Lhv5GUic++lNDtp
	 bbLgV85DbgW3q+8aAdZ9xhzEJ12cvCVGYUiwYLG+JqjigY/pssGg5vJ+ZFnUNiPEi7MA5
	 nBQigaqDU1TRgYP9Z2lz8k7kFeJwe6m0WEl8EY8qHIKxopBoyyqKvaqfntRifGsEnGkEb
	 n4Ifek+XKpqhg+Z0453fQ+JHO6fCyDubfW5bbTwoAcv5W7G6DcRbg4JTQWGsGzgIgF28g
	 +j0hPHjga/IDdjY9hxTVcp0dl5y6HwXuHGzlscRyPbb8w1RnJv8bYCz+cKFEEW/o4Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suPl98Rz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286B6606A33A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286B6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suPl98Rz
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b921092397so957247b3.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:45:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950725; cv=none;
        d=google.com; s=arc-20260327;
        b=L2jh5JhIVvvqnf5N1qt1a+gOU0uuIj4TfLkMjeuYZtO+VDhWoZBoWUNePoYx3AFSZc
         oRE/nOJzBaPs2jc/THi6LR3Te41u8VGQHvDdtguScX/6qpezequZlp4e8XHn+JNpysEr
         9hHq9g3kfwvIBAUIRW1FtUExIKVX2k9gUwNlUCOZqHNKPymHd6oGyXSF9sZh4tR2Cn/C
         1Bw18P22bql5Jn+WRTiLDgDD6t+5Y7V3C6rca7MZOZhdqPSbgkAUc7n2yytbc4XuOJ50
         C86Ssp+LbqudLQ7EZ0j1RQS8ntOyTOAI1vJvXOGyECzv3VClnJ/EzGK9J7yaGOuxmb/c
         5d6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
        fh=Jj4jIDwbeeUkNU50mcBq0x6Dmeyau0S0iXuiP4iEfag=;
        b=dBCGvkKq12nR7GNPPSNzLic/FIRpA5LSx6j/mGRCOyEXU3i9SpcGEtZhD3tFTljNHg
         NY8g4jVIlGU7EKw5LXXWSHbk/nIrpFOPPSdeNz1FKK+NLUJTk0GroMfT06gZ2m+nx/lK
         ZHQnE0iFj/ibjgyhFuiE2SV21wiXFmCvvGC5Fz+dvj+6uihwTyEjAt0fQCnnNqdCkLsL
         R04c3Rgpochds4V5728VRotbFzS83x3ueDEilUpzZ7m/7eWNEjit2lLs2lqD+NJLvV6x
         oPCJUywzWZ7iveu5okcqR/ZI6tnBqSaYuzOl6EPLKxWT08qjF5cZjnnV7AMAsok6cXcg
         k6bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950725; x=1798555525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
        b=suPl98RzEKVkvWk1kvQYuXWqZdY0R1vdREVVRHdEZrUlVLjMi2Mc2KeGORS6QBbhqg
         wR1+8qtkMdvyIA2aHFApox0Gzb4tee9icMtIk0Em/ZOr6jJhof+TjEqy3dgbj069+zy1
         YcxeqkwV30crDqF/gbV4jVjH7XMMAp5Xsgyf7v3KxBkgzQHdsBf8EG5maBNZiitx2drV
         /pSRbzPTEwgjLIwF2deSeCUDkLfYuEVage3NUtvuHYTmjd4KbqdlAh7RPcNzzyNnOLlE
         3dCElTkGO2nwdtZNZVgjAbkJBSCm1XJA8XamyUZdIMp61viHnsErsMW9g93FF+RTivrD
         hbJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950725; x=1798555525;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9eFGjQf4Rz4m7IT9XJeA3Td7PT8UF76vVVwNuxeFiA=;
        b=jGurm2flncOD+R3M7ZQrm3sCfJ+tWAX6PqJYkIXogW1Rt/umjwt4VIo7kXbdonilip
         JnC3nlkBNFQC2vYLahwRnNbTQuvXnz+mWfyF+uYPVvwEpQ4L/e/IMORTZZ66svZwzeGg
         4/P1awd8+JGD04UMuVsPQ7ffG2dxk89WymZYdu1BlPbDrIwvxEej5ia9duDJiVCeqrYU
         Ul4lox6s7Fd/uNlj+c0z9yTiEwoS4yHaIMNgRau1I1Ml1uSbu1gHLhrhAZp+pV7CSjeb
         azcRgNzApykTO18SxW3yQU+vdzuUSUlZqKIIa9Y0gEYiC+jew6Sx/JbH1Ws4hEEi4Vwo
         r8tw==
X-Forwarded-Encrypted: i=1; AL+hErER5Re7EHCWqFPkvWx7xDNAWQsbvIJcBKd/3Udeolx7+e1KsTNcAX3DLU34K/fh9LeDurDLxss=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWyMNXhnjAIdx+OsGqKSiZ6fUqSe1N8zNzA5K+kVsE68LqBCdw
	iF2FazsV0pSYvYiGaQkhMs+G/qw9rrEnaUlbKqVCh7gdmZqbrBpe1LbmufIPBnlgcZMOycplKel
	eCEb+A8qSYd6C3XTWcw7QNphy3jnPzCQ=
X-Gm-Gg: AZFdTZcwm/cWF4tR6RrrzJRh5jrMwAQtbDRhQ4n5eJPgBUhe7FeRhDg+EUoKtcBJfBF
	romqITIEctfjQ4kIfLd6q+gZ14jPxsNF3qhubcaZROc4AoyhIB8RUbpJjBY1tn9ubud/eQbHzOL
	UkMQx7wZukKTSgsTQMlQrEnYZ9nZpjrGcjMH/v/SOVAOr6iJi0Km+x07UjGppYT2qzNZYPb/eXn
	aBv4GunK/S4BBNF7Od0BXrm1GROhwPmpdxNYQ5kfXTtytk+ArYUobXcHAh2IGID5x92e5dLjhq/
	poac0xo94UCh8gPqIpsLWO7BVvUdH/Nyr9C9QbUYRglNU82K4U7v1qCX41/ywtSAAbye0k4KQVV
	C7PU3SSpJABTBGMhwslONFRltgZdMcbvmBVACyzbJ3ZYjfXWVH+7p5m+y1W4=
X-Received: by 2002:a05:690c:3481:b0:8b9:228f:15d9 with SMTP id
 00721157ae682-8b9228f1829mr1990277b3.13.1797950724905; Tue, 22 Dec 2026
 06:45:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044056.3893997-1-l1za0.sec@gmail.com> <179792726131.28453.10068065467947831204.b4-review@b4>
In-Reply-To: <179792726131.28453.10068065467947831204.b4-review@b4>
From: Li Zao <l1za0.sec@gmail.com>
Date: Tue, 22 Dec 2026 22:45:13 +0800
X-Gm-Features: Aa3M54qJ5yvoALA16kXVSbKlO3keV7amwfMu23qjof6aQXrRtEtccZCnB56SYpw
Message-ID: <CAAwbnpfhoL-grZtE+zy1CDPj2J7sduSutBhPC5kJwzqK+X3QbA@mail.gmail.com>
Subject: Re: [PATCH] net: ena: report a generic reason for unencodable resets
To: Gilad Ben Yakov <giladben@amazon.com>
Cc: akiyano@amazon.com, darinzon@amazon.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	vadim.fedorenko@linux.dev, horms@kernel.org, itzko@amazon.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 4:14=E2=80=AFPM Gilad Ben Yakov <giladben@amazon.co=
m> wrote:
>
> > The device control register has only four bits for a reset reason, but
> > RX_DESCRIPTOR_MALFORMED is 16. Shifting and masking that value reports =
a
> > normal reset to the device instead of an error.
> >
> > Map reasons that do not fit the device field to the existing generic
> > reset reason. This retains a distinct driver-side reason while avoiding
> > an incorrect normal reset report, without inventing a device protocol
> > value.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: b37b98a3a0c1 ("net: ena: Add validation for completion descripto=
rs consistency")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/et=
hernet/amazon/ena/ena_com.c
> > index 9b14cddf4432..9f644f29fe66 100644
> > --- a/drivers/net/ethernet/amazon/ena/ena_com.c
> > +++ b/drivers/net/ethernet/amazon/ena/ena_com.c
> > @@ -2381,6 +2381,11 @@ int ena_com_dev_reset(struct ena_com_dev *ena_de=
v,
> >               return -EINVAL;
> >       }
> >
> > +     /* The device reset reason field is only four bits wide. */
> > +     if (reset_reason > (ENA_REGS_DEV_CTL_RESET_REASON_MASK >>
> > +                         ENA_REGS_DEV_CTL_RESET_REASON_SHIFT))
> > +             reset_reason =3D ENA_REGS_RESET_GENERIC;
> > +
> >       /* start reset */
> >       reset_val =3D ENA_REGS_DEV_CTL_DEV_RESET_MASK;
> >       reset_val |=3D (reset_reason << ENA_REGS_DEV_CTL_RESET_REASON_SHI=
FT) &
>
> Hi Haocheng, Yihe,
>
> Thanks for the report and the patch.
>
> Agreed, this is a real issue. Reason 16 is shifted out of the mask, so
> the device receives 0 (normal reset).
>
> The device does have a way to carry reasons above 15: an extended reason
> field, advertised through a device capability. We already handle this in
> our out-of-tree driver. The driver splits the reason into two parts and
> writes the upper part to the extended field when the device advertises
> the capability. Only when the device does not advertise it does the
> driver fall back to ENA_REGS_RESET_GENERIC. The change is in our public
> amzn-drivers repository:
>
>   https://github.com/amzn/amzn-drivers/commit/7975b2ed3235b243d6d012c3ee4=
9ce28f1a18381
>
> With this patch, reason 16 is always reported as GENERIC, so the device
> never learns the real reason, even on devices that could carry it.
>
> Thank you for catching this and for sending a patch. We would prefer to
> fix it with the complete encoding instead of the GENERIC fallback, so
> that the device receives the real reason when it supports it. We are
> preparing that change for upstream and will send it soon
>
> Gilad
>
> --
> Gilad Ben Yakov <giladben@amazon.com>

That makes sense. Using the extended reason field when supported is
definitely a better
solution than falling back to GENERIC, as it preserves the actual reset rea=
son.

We'll leave this to your upcoming upstream change.

Thanks for the clarification and for working on the complete fix.

Best,
Haocheng, Yihe
